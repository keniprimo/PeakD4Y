import SwiftUI

struct TermsGateView: View {
    @Binding var hasAcceptedTerms: Bool
    @State private var hasCheckedAge = false
    @State private var hasCheckedDisclaimer = false
    @State private var hasCheckedResponsibility = false
    @State private var showEmergencyInfo = false

    private var canProceed: Bool {
        hasCheckedAge && hasCheckedDisclaimer && hasCheckedResponsibility
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    // Header
                    headerSection

                    // Important Notice
                    importantNoticeSection

                    // Checkboxes
                    checkboxSection

                    // Emergency Resources
                    emergencyResourcesSection

                    // Accept Button
                    acceptButton
                }
                .padding()
            }
            .background(Color.black)
            .navigationTitle("Welcome")
            .navigationBarTitleDisplayMode(.large)
            .preferredColorScheme(.dark)
            .sheet(isPresented: $showEmergencyInfo) {
                EmergencyInfoSheet()
            }
        }
    }

    // MARK: - Header Section

    private var headerSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("PeakDay")
                .font(.system(size: 42, weight: .bold))
                .foregroundColor(.white)

            Text("Harm Reduction Reference")
                .font(.title2)
                .foregroundColor(.gray)

            Text("Educational pharmacology information")
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
    }

    // MARK: - Important Notice

    private var importantNoticeSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Image(systemName: "exclamationmark.triangle.fill")
                    .foregroundColor(.orange)
                Text("Important Notice")
                    .font(.headline)
                    .foregroundColor(.white)
            }

            VStack(alignment: .leading, spacing: 12) {
                noticeItem(
                    icon: "xmark.circle.fill",
                    color: .red,
                    text: "This app does NOT provide medical advice"
                )

                noticeItem(
                    icon: "xmark.circle.fill",
                    color: .red,
                    text: "This app does NOT calculate safe doses or timing"
                )

                noticeItem(
                    icon: "checkmark.circle.fill",
                    color: .green,
                    text: "This app provides educational reference information from peer-reviewed research"
                )

                noticeItem(
                    icon: "checkmark.circle.fill",
                    color: .green,
                    text: "This app shows known drug interactions and their mechanisms"
                )
            }
        }
        .padding()
        .background(Color(white: 0.1))
        .cornerRadius(12)
    }

    private func noticeItem(icon: String, color: Color, text: String) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(color)
                .frame(width: 20)

            Text(text)
                .font(.subheadline)
                .foregroundColor(.white)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    // MARK: - Checkbox Section

    private var checkboxSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Please confirm the following:")
                .font(.headline)
                .foregroundColor(.white)

            checkboxRow(
                isChecked: $hasCheckedAge,
                text: "I am 18 years of age or older"
            )

            checkboxRow(
                isChecked: $hasCheckedDisclaimer,
                text: "I understand this is educational information only and NOT medical advice"
            )

            checkboxRow(
                isChecked: $hasCheckedResponsibility,
                text: "I accept full personal responsibility for how I use this information"
            )
        }
        .padding()
        .background(Color(white: 0.1))
        .cornerRadius(12)
    }

    private func checkboxRow(isChecked: Binding<Bool>, text: String) -> some View {
        Button {
            isChecked.wrappedValue.toggle()
        } label: {
            HStack(alignment: .top, spacing: 12) {
                Image(systemName: isChecked.wrappedValue ? "checkmark.square.fill" : "square")
                    .foregroundColor(isChecked.wrappedValue ? .blue : .gray)
                    .font(.title2)

                Text(text)
                    .font(.subheadline)
                    .foregroundColor(.white)
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)

                Spacer()
            }
        }
        .buttonStyle(.plain)
    }

    // MARK: - Emergency Resources

    private var emergencyResourcesSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "phone.fill")
                    .foregroundColor(.green)
                Text("Emergency Resources")
                    .font(.headline)
                    .foregroundColor(.white)
            }

            Text("If you or someone else is in danger, please seek help immediately.")
                .font(.subheadline)
                .foregroundColor(.secondary)

            VStack(spacing: 12) {
                emergencyButton(
                    title: "Emergency Services",
                    subtitle: "Call 911",
                    phone: "911",
                    color: .red
                )

                emergencyButton(
                    title: "SAMHSA National Helpline",
                    subtitle: "1-800-662-4357 (24/7, free, confidential)",
                    phone: "18006624357",
                    color: .blue
                )

                Button {
                    showEmergencyInfo = true
                } label: {
                    HStack {
                        Image(systemName: "info.circle.fill")
                        Text("More Emergency Information")
                        Spacer()
                        Image(systemName: "chevron.right")
                    }
                    .font(.subheadline)
                    .foregroundColor(.blue)
                    .padding()
                    .background(Color(white: 0.15))
                    .cornerRadius(8)
                }
            }
        }
        .padding()
        .background(Color(white: 0.1))
        .cornerRadius(12)
    }

    private func emergencyButton(title: String, subtitle: String, phone: String, color: Color) -> some View {
        Link(destination: URL(string: "tel://\(phone)")!) {
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                    Text(subtitle)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                Spacer()
                Image(systemName: "phone.fill")
                    .foregroundColor(color)
            }
            .padding()
            .background(Color(white: 0.15))
            .cornerRadius(8)
        }
    }

    // MARK: - Accept Button

    private var acceptButton: some View {
        Button {
            withAnimation {
                hasAcceptedTerms = true
            }
        } label: {
            Text("I Understand — Continue")
                .font(.headline)
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding()
                .background(canProceed ? Color.blue : Color.gray)
                .cornerRadius(12)
        }
        .disabled(!canProceed)
        .padding(.top, 8)
    }
}

// MARK: - Emergency Info Sheet

struct EmergencyInfoSheet: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    emergencySection(
                        title: "If Someone Is Unresponsive",
                        items: [
                            "Call 911 immediately",
                            "Check for breathing",
                            "If not breathing and naloxone is available, administer it",
                            "Place in recovery position (on their side)",
                            "Stay with them until help arrives"
                        ]
                    )

                    emergencySection(
                        title: "Signs of Opioid Overdose",
                        items: [
                            "Pinpoint (very small) pupils",
                            "Unconscious or unresponsive",
                            "Slow, shallow, or no breathing",
                            "Blue or gray lips and fingernails",
                            "Choking or gurgling sounds"
                        ]
                    )

                    emergencySection(
                        title: "Signs of Stimulant Overdose",
                        items: [
                            "Chest pain",
                            "Very high temperature",
                            "Seizures",
                            "Severe agitation or paranoia",
                            "Difficulty breathing"
                        ]
                    )

                    VStack(alignment: .leading, spacing: 12) {
                        Text("Good Samaritan Laws")
                            .font(.headline)
                            .foregroundColor(.white)

                        Text("Many jurisdictions have laws protecting people who call for help during an overdose from prosecution. Getting help can save a life.")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding()
                    .background(Color(white: 0.1))
                    .cornerRadius(12)
                }
                .padding()
            }
            .background(Color.black)
            .navigationTitle("Emergency Information")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
            .preferredColorScheme(.dark)
        }
    }

    private func emergencySection(title: String, items: [String]) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.headline)
                .foregroundColor(.white)

            VStack(alignment: .leading, spacing: 8) {
                ForEach(items, id: \.self) { item in
                    HStack(alignment: .top, spacing: 8) {
                        Text("•")
                            .foregroundColor(.red)
                        Text(item)
                            .font(.subheadline)
                            .foregroundColor(.white)
                    }
                }
            }
        }
        .padding()
        .background(Color(white: 0.1))
        .cornerRadius(12)
    }
}

#Preview {
    TermsGateView(hasAcceptedTerms: .constant(false))
}
