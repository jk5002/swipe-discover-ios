import SwiftUI

struct SettingsView: View {
    @Environment(AppViewModel.self) private var viewModel
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            List {
                // Appearance
                Section {
                    HStack {
                        Label {
                            Text("Dark Mode")
                        } icon: {
                            Image(systemName: "moon.fill")
                                .foregroundStyle(Color(hex: "#6366f1"))
                        }
                        Spacer()
                        Toggle("", isOn: Bindable(viewModel).isDarkMode)
                            .labelsHidden()
                            .tint(Color(hex: "#6366f1"))
                    }
                } header: {
                    Text("Appearance")
                }

                // Notifications
                Section {
                    HStack {
                        Label {
                            VStack(alignment: .leading, spacing: 2) {
                                Text("Push Notifications")
                                Text("Get updates about new venues")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                        } icon: {
                            Image(systemName: "bell.fill")
                                .foregroundStyle(Color(hex: "#f97316"))
                        }
                        Spacer()
                        Toggle("", isOn: Bindable(viewModel).notificationsEnabled)
                            .labelsHidden()
                            .tint(Color(hex: "#6366f1"))
                    }

                    HStack {
                        Label {
                            VStack(alignment: .leading, spacing: 2) {
                                Text("Event Reminders")
                                Text("Reminders for saved venues")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                        } icon: {
                            Image(systemName: "calendar.badge.clock")
                                .foregroundStyle(Color(hex: "#22c55e"))
                        }
                        Spacer()
                        Toggle("", isOn: Bindable(viewModel).eventReminders)
                            .labelsHidden()
                            .tint(Color(hex: "#6366f1"))
                            .disabled(!viewModel.notificationsEnabled)
                            .opacity(viewModel.notificationsEnabled ? 1 : 0.5)
                    }
                } header: {
                    Text("Notifications")
                }

                // Privacy
                Section {
                    HStack {
                        Label {
                            VStack(alignment: .leading, spacing: 2) {
                                Text("Location Services")
                                Text("Used to find nearby venues")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                        } icon: {
                            Image(systemName: "location.fill")
                                .foregroundStyle(Color(hex: "#6366f1"))
                        }
                        Spacer()
                        Toggle("", isOn: Bindable(viewModel).locationServices)
                            .labelsHidden()
                            .tint(Color(hex: "#6366f1"))
                    }

                    HStack {
                        Label {
                            VStack(alignment: .leading, spacing: 2) {
                                Text("Analytics")
                                Text("Help us improve the app")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                        } icon: {
                            Image(systemName: "chart.bar.fill")
                                .foregroundStyle(Color(hex: "#94a3b8"))
                        }
                        Spacer()
                        Toggle("", isOn: Bindable(viewModel).analyticsEnabled)
                            .labelsHidden()
                            .tint(Color(hex: "#6366f1"))
                    }
                } header: {
                    Text("Privacy")
                } footer: {
                    Text("Analytics data is anonymised and never sold to third parties.")
                }

                // About
                Section {
                    HStack {
                        Label("Version", systemImage: "info.circle")
                        Spacer()
                        Text("1.0.0 (Beta)")
                            .foregroundStyle(.secondary)
                            .font(.system(size: 14))
                    }

                    Button {
                    } label: {
                        Label("Privacy Policy", systemImage: "doc.text")
                            .foregroundStyle(.primary)
                    }

                    Button {
                    } label: {
                        Label("Terms of Service", systemImage: "doc.badge.gearshape")
                            .foregroundStyle(.primary)
                    }
                } header: {
                    Text("About")
                }
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        dismiss()
                    } label: {
                        HStack(spacing: 4) {
                            Image(systemName: "chevron.left")
                                .font(.system(size: 14, weight: .semibold))
                            Text("Back")
                        }
                        .foregroundStyle(Color(hex: "#6366f1"))
                    }
                }
            }
        }
    }
}

#Preview {
    SettingsView()
        .environment(AppViewModel())
}
