import SwiftUI
import SwiftData
import CanakinStaffShared

/// iOS staff shell: sign in, then rota and shift tools.
struct StaffHomeView: View {
    @Environment(\.modelContext) private var modelContext
    @EnvironmentObject private var authorityManager: AuthorityManager
    @EnvironmentObject private var companyContext: CompanyContext

    var body: some View {
        Group {
            if authorityManager.isAuthenticated, let user = authorityManager.currentUser {
                if companyContext.isModuleEntitled(.rota) {
                    TabView {
                        UserShiftManagementView(user: user)
                            .tabItem {
                                Label("My Shifts", systemImage: "calendar")
                            }

                        NavigationStack {
                            EnhancedMobileRotaView()
                        }
                        .tabItem {
                            Label("Rota", systemImage: "calendar.badge.clock")
                        }

                        NavigationStack {
                            MyWorkAvailabilityView(user: user)
                        }
                        .tabItem {
                            Label("Availability", systemImage: "calendar.badge.checkmark")
                        }

                        NavigationStack {
                            SettingsTabView(onSignOut: {
                                authorityManager.signOut(modelContext: modelContext)
                            })
                        }
                        .tabItem {
                            Label("Settings", systemImage: "gearshape")
                        }
                    }
                    .tint(.blue)
                } else {
                    ContentUnavailableView(
                        "Rota not enabled",
                        systemImage: "calendar.badge.exclamationmark",
                        description: Text("This company is not entitled to the Rota module. Ask your Canakin administrator to enable it.")
                    )
                }
            } else {
                SignInView()
            }
        }
    }
}
