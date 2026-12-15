import AppKit
import SwiftUI
import Sparkle
import Combine

@MainActor final class Updater: NSObject, ObservableObject, SPUUpdaterDelegate {
    static let shared = Updater()
    lazy var controller = SPUStandardUpdaterController(startingUpdater: false, updaterDelegate: self, userDriverDelegate: nil)
    var updater: SPUUpdater { controller.updater }
    @Published private(set) var ready = false
    @Published private(set) var checks = false
    @Published private(set) var downloads = false

    private override init() {
        super.init()
        updater.publisher(for: \.canCheckForUpdates).receive(on: RunLoop.main).assign(to: &$ready)
        updater.publisher(for: \.automaticallyChecksForUpdates).receive(on: RunLoop.main).assign(to: &$checks)
        updater.publisher(for: \.automaticallyDownloadsUpdates).receive(on: RunLoop.main).assign(to: &$downloads)
    }
    func start() {
        guard !Monitor.demoMode else { return }
        updater.automaticallyChecksForUpdates = Prefs.shared.c.checkUpdates
        updater.automaticallyDownloadsUpdates = Prefs.shared.c.autoInstallUpdates
        controller.startUpdater()
    }

    private let restart = IdleRestart()
    private var safeToRelaunch: Bool {
        guard let app = AppDelegate.shared else { return false }
        let monitor = app.monitor
        return !app.popover.isShown && app.settingsWindow?.isVisible != true
            && !monitor.detailed && !monitor.awake.isActive && monitor.awake.autoReason == nil
            && !monitor.mixer.hasActiveTaps
    }

    // Sparkle supplies this callback only after staging an automatic update.
    func updater(_ updater: SPUUpdater, willInstallUpdateOnQuit item: SUAppcastItem,
                 immediateInstallationBlock install: @escaping () -> Void) -> Bool {
        guard IdleRestart.enabled else { return false }
        restart.schedule(when: { [weak self] in
            guard let self else { return false }
            return self.updater.automaticallyChecksForUpdates
                && self.updater.automaticallyDownloadsUpdates && self.safeToRelaunch
        }, install: install)
        return true
    }

    func updater(_ updater: SPUUpdater, didAbortWithError error: Error) {
        restart.cancel()
    }

    func check() {
        guard updater.canCheckForUpdates else { return }
        controller.checkForUpdates(nil)
    }
}
