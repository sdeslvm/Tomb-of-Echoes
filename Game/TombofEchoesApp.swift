import SwiftUI

@main
struct TombofEchoesApp: App {
  @UIApplicationDelegateAdaptor(TombofEchoesAppDelegate.self) private var appDelegate

  var body: some Scene {
    WindowGroup {
      TombofEchoesGameInitialView()
    }
  }
}
