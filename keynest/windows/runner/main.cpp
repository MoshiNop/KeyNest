#include <flutter/dart_project.h>
#include <flutter/flutter_view_controller.h>
#include <windows.h>

#include <algorithm>
#include <cstdint>
#include <cwchar>
#include <cwctype>
#include <string>
#include <vector>

#include "flutter_window.h"
#include "utils.h"

namespace {

// Window class registered by win32_window.cpp. Every Flutter desktop app uses
// the same class name, so a match is only accepted when the owning process
// runs the same executable as this one.
constexpr const wchar_t kRunnerWindowClassName[] =
    L"FLUTTER_RUNNER_WIN32_WINDOW";

constexpr const wchar_t kSingleInstanceMutexPrefix[] =
    L"Local\\com.moshinop.keynest.single_instance.";

// Argument the portable build accepts to relocate its data directory, see
// lib/utils/path_utils_portable.dart.
constexpr const char kDataArgumentPrefix[] = "--data=";

std::wstring ToLower(std::wstring value) {
  std::transform(value.begin(), value.end(), value.begin(),
                 [](wchar_t c) {
                   return static_cast<wchar_t>(std::towlower(c));
                 });
  return value;
}

std::wstring ProcessImagePath(HANDLE process) {
  std::wstring buffer(32768, L'\0');
  DWORD size = static_cast<DWORD>(buffer.size());
  if (!::QueryFullProcessImageNameW(process, 0, buffer.data(), &size)) {
    return std::wstring();
  }
  buffer.resize(size);
  return ToLower(std::move(buffer));
}

uint64_t Fnv1a(uint64_t hash, const void* data, size_t length) {
  const auto* bytes = static_cast<const unsigned char*>(data);
  for (size_t i = 0; i < length; i++) {
    hash ^= bytes[i];
    hash *= 1099511628211ULL;
  }
  return hash;
}

// The guard exists to stop two processes writing the same vault and the same
// AppData.json. An installed copy and a portable copy (or two portable copies
// in different folders, or one portable copy started with different `--data=`
// directories) keep separate data, so they must not block each other: the
// mutex name is derived from the executable path and the data argument.
std::wstring SingleInstanceMutexName(
    const std::wstring& executable_path,
    const std::vector<std::string>& arguments) {
  uint64_t hash = 14695981039346656037ULL;
  hash = Fnv1a(hash, executable_path.data(),
               executable_path.size() * sizeof(wchar_t));
  const size_t prefix_length = sizeof(kDataArgumentPrefix) - 1;
  for (const std::string& argument : arguments) {
    if (argument.compare(0, prefix_length, kDataArgumentPrefix) == 0) {
      hash = Fnv1a(hash, argument.data(), argument.size());
      break;
    }
  }
  wchar_t suffix[17];
  swprintf_s(suffix, L"%016llx", static_cast<unsigned long long>(hash));
  return std::wstring(kSingleInstanceMutexPrefix) + suffix;
}

struct FindWindowContext {
  const std::wstring* executable_path;
  HWND window;
};

BOOL CALLBACK FindRunningInstanceWindow(HWND window, LPARAM param) {
  auto* context = reinterpret_cast<FindWindowContext*>(param);
  wchar_t class_name[64];
  if (::GetClassNameW(window, class_name, 64) == 0 ||
      wcscmp(class_name, kRunnerWindowClassName) != 0) {
    return TRUE;
  }
  DWORD process_id = 0;
  ::GetWindowThreadProcessId(window, &process_id);
  if (process_id == 0 || process_id == ::GetCurrentProcessId()) {
    return TRUE;
  }
  HANDLE process =
      ::OpenProcess(PROCESS_QUERY_LIMITED_INFORMATION, FALSE, process_id);
  if (process == nullptr) {
    return TRUE;
  }
  const std::wstring path = ProcessImagePath(process);
  ::CloseHandle(process);
  if (path.empty() || path != *context->executable_path) {
    return TRUE;
  }
  context->window = window;
  return FALSE;
}

// Brings the window of the already running instance to the front. The first
// instance may still be starting up (mutex taken, window not created yet), so
// this retries for a short while.
void ActivateRunningInstance(const std::wstring& executable_path) {
  for (int attempt = 0; attempt < 30; attempt++) {
    FindWindowContext context{&executable_path, nullptr};
    ::EnumWindows(FindRunningInstanceWindow,
                  reinterpret_cast<LPARAM>(&context));
    if (context.window != nullptr) {
      if (::IsIconic(context.window)) {
        ::ShowWindow(context.window, SW_RESTORE);
      } else if (!::IsWindowVisible(context.window)) {
        ::ShowWindow(context.window, SW_SHOW);
      }
      ::SetForegroundWindow(context.window);
      return;
    }
    ::Sleep(100);
  }
}

}  // namespace

int APIENTRY wWinMain(_In_ HINSTANCE instance, _In_opt_ HINSTANCE prev,
                      _In_ wchar_t *command_line, _In_ int show_command) {
  std::vector<std::string> command_line_arguments =
      GetCommandLineArguments();

  // Single instance guard. Nothing in the app consumes a second process'
  // command line (OAuth on desktop uses a loopback HTTP listener, not a custom
  // URL scheme), so a second launch only has to surface the first window.
  // The handle is deliberately kept until the process exits.
  const std::wstring executable_path = ProcessImagePath(::GetCurrentProcess());
  HANDLE single_instance_mutex = nullptr;
  if (!executable_path.empty()) {
    single_instance_mutex = ::CreateMutexW(
        nullptr, FALSE,
        SingleInstanceMutexName(executable_path, command_line_arguments)
            .c_str());
    if (single_instance_mutex != nullptr &&
        ::GetLastError() == ERROR_ALREADY_EXISTS) {
      ActivateRunningInstance(executable_path);
      ::CloseHandle(single_instance_mutex);
      return EXIT_SUCCESS;
    }
  }

  // Attach to console when present (e.g., 'flutter run') or create a
  // new console when running with a debugger.
  if (!::AttachConsole(ATTACH_PARENT_PROCESS) && ::IsDebuggerPresent()) {
    CreateAndAttachConsole();
  }

  // Initialize COM, so that it is available for use in the library and/or
  // plugins.
  ::CoInitializeEx(nullptr, COINIT_APARTMENTTHREADED);

  flutter::DartProject project(L"data");

  project.set_dart_entrypoint_arguments(std::move(command_line_arguments));

  FlutterWindow window(project);
  Win32Window::Point origin(10, 10);
  Win32Window::Size size(1280, 720);
  if (!window.CreateAndShow(L"KeyNest", origin, size)) {
    return EXIT_FAILURE;
  }
  window.SetQuitOnClose(true);

  ::MSG msg;
  while (::GetMessage(&msg, nullptr, 0, 0)) {
    ::TranslateMessage(&msg);
    ::DispatchMessage(&msg);
  }

  ::CoUninitialize();
  if (single_instance_mutex != nullptr) {
    ::CloseHandle(single_instance_mutex);
  }
  return EXIT_SUCCESS;
}
