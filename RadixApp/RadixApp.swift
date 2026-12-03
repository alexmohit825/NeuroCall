import SwiftUI

@main
struct NeuroCallApp: App {
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding: Bool = false

    private var shouldSkipOnboarding: Bool {
        hasCompletedOnboarding || ProcessInfo.processInfo.arguments.contains("-skipOnboarding")
    }

    var body: some Scene {
        WindowGroup {
            Group {
                if shouldSkipOnboarding {
                    MainContainerView()
                } else {
                    OnboardingFlowView(isOnboardingComplete: $hasCompletedOnboarding)
                }
            }
            .preferredColorScheme(.light) // Ceramic light aesthetic standard
        }
    }
}
