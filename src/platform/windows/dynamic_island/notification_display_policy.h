#pragma once
#include <windows.h>
#include <shellapi.h>
#include <shlobj.h>

namespace lume::platform::windows {
// QUNS_BUSY/APP describe global application activity. The caller separately
// determines fullscreen protection on the island's target display and checks
// the input desktop before showing content.
inline bool AllowIslandNotificationState(QUERY_USER_NOTIFICATION_STATE state, bool protectedOnTarget) {
    if (protectedOnTarget) return false;
    // QUNS_APP (7) is missing from the Windows 7 SDK enum, so compare by value
    // instead of a switch to keep the Win7-target build warning-free.
    if (state == QUNS_ACCEPTS_NOTIFICATIONS) return true;
    if (state == QUNS_BUSY) return true;
    if (static_cast<int>(state) == static_cast<int>(QUNS_APP)) return true;
    // Absent user, exclusive games, presentations, quiet time and unknown
    // states continue to suppress notifications.
    return false;
}
} // namespace lume::platform::windows
