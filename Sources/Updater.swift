import AppKit
import SwiftUI
import Sparkle
import Combine

@MainActor final class Updater: ObservableObject {
    static let shared = Updater()
    let controller = SPUStandardUpdaterController(startingUpdater: false, updaterDelegate: nil, userDriverDelegate: nil)
    var updater: SPUUpdater { controller.updater }
    @Published private(set) var ready = false
    @Published private(set) var checks = false
    @Published private(set) var downloads = false

    private init() {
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
    func check() {
        guard updater.canCheckForUpdates else { return }
        controller.checkForUpdates(nil)
    }
}
