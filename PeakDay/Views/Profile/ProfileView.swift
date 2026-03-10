import SwiftUI
import SwiftData

struct ProfileView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var profiles: [UserProfile]
    @AppStorage("hasAcceptedTerms") private var hasAcceptedTerms = true
    @State private var showingResetAlert = false
    @State private var showingDeleteProfileAlert = false
    @State private var showingEmergencyInfo = false

    private var profile: UserProfile? {
        profiles.first
    }

    var body: some View {
        NavigationStack {
            List {
                // Privacy Notice
                Section {
                    ProfilePrivacyNotice()
                        .listRowInsets(EdgeInsets())
                        .listRowBackground(Color.clear)
                }
                .listSectionSeparator(.hidden)

                // Profile Completeness
                if let profile = profile {
                    Section {
                        ProfileCompletenessView(percentage: profile.completenessPercentage)
                    }
                }

                // Personal Profile Sections
                Section {
                    NavigationLink {
                        if let profile = profile {
                            BodyPhysiologySection(profile: profile, onSave: saveContext)
                        }
                    } label: {
                        profileRow(
                            icon: "figure.stand",
                            title: "Body & Physiology",
                            subtitle: bodySubtitle,
                            iconColor: .blue
                        )
                    }

                    NavigationLink {
                        if let profile = profile {
                            LiverMetabolismSection(profile: profile, onSave: saveContext)
                        }
                    } label: {
                        profileRow(
                            icon: "liver.fill",
                            title: "Liver & Metabolism",
                            subtitle: metabolismSubtitle,
                            iconColor: .purple
                        )
                    }

                    NavigationLink {
                        if let profile = profile {
                            MentalHealthSection(profile: profile, onSave: saveContext)
                        }
                    } label: {
                        profileRow(
                            icon: "brain.head.profile",
                            title: "Mental Health",
                            subtitle: mentalHealthSubtitle,
                            iconColor: .pink
                        )
                    }

                    NavigationLink {
                        if let profile = profile {
                            PsychiatricMedicationsSection(profile: profile, onSave: saveContext)
                        }
                    } label: {
                        profileRow(
                            icon: "pills.fill",
                            title: "Psychiatric Medications",
                            subtitle: psychiatricMedsSubtitle,
                            iconColor: .red,
                            hasWarning: profile?.hasSSRI == true || profile?.hasMAOI == true || profile?.hasSNRI == true
                        )
                    }

                    NavigationLink {
                        if let profile = profile {
                            CurrentMedicationsSection(profile: profile, onSave: saveContext)
                        }
                    } label: {
                        profileRow(
                            icon: "cross.case.fill",
                            title: "Current Medications",
                            subtitle: currentMedsSubtitle,
                            iconColor: .green
                        )
                    }

                    NavigationLink {
                        if let profile = profile {
                            SleepSection(profile: profile, onSave: saveContext)
                        }
                    } label: {
                        profileRow(
                            icon: "bed.double.fill",
                            title: "Sleep",
                            subtitle: sleepSubtitle,
                            iconColor: .indigo
                        )
                    }

                    NavigationLink {
                        if let profile = profile {
                            SubstanceToleranceSection(profile: profile, onSave: saveContext)
                        }
                    } label: {
                        profileRow(
                            icon: "chart.line.uptrend.xyaxis",
                            title: "Substance Tolerance",
                            subtitle: toleranceSubtitle,
                            iconColor: .orange
                        )
                    }

                    NavigationLink {
                        if let profile = profile {
                            ExerciseLifestyleSection(profile: profile, onSave: saveContext)
                        }
                    } label: {
                        profileRow(
                            icon: "figure.run",
                            title: "Exercise & Lifestyle",
                            subtitle: lifestyleSubtitle,
                            iconColor: .cyan
                        )
                    }

                    NavigationLink {
                        if let profile = profile {
                            AllergiesSensitivitiesSection(profile: profile, onSave: saveContext)
                        }
                    } label: {
                        profileRow(
                            icon: "allergens",
                            title: "Allergies & Sensitivities",
                            subtitle: allergiesSubtitle,
                            iconColor: .yellow
                        )
                    }
                } header: {
                    Text("Personal Profile")
                } footer: {
                    Text("All fields are optional. More complete profiles provide more personalized information.")
                }

                // Emergency Section
                Section {
                    Button {
                        showingEmergencyInfo = true
                    } label: {
                        HStack {
                            Image(systemName: "phone.fill")
                                .foregroundColor(.green)
                                .frame(width: 30)
                            VStack(alignment: .leading) {
                                Text("Emergency Resources")
                                    .foregroundColor(.white)
                                Text("Hotlines and emergency information")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                            Spacer()
                            Image(systemName: "chevron.right")
                                .foregroundColor(.secondary)
                        }
                    }

                    Link(destination: URL(string: "tel://18006624357")!) {
                        HStack {
                            Image(systemName: "heart.fill")
                                .foregroundColor(.red)
                                .frame(width: 30)
                            VStack(alignment: .leading) {
                                Text("SAMHSA Helpline")
                                    .foregroundColor(.white)
                                Text("1-800-662-4357")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                            Spacer()
                            Image(systemName: "phone.arrow.up.right")
                                .foregroundColor(.blue)
                        }
                    }
                } header: {
                    Text("Help")
                }

                // About Section
                Section {
                    aboutRow(
                        icon: "info.circle.fill",
                        title: "About PeakDay",
                        subtitle: "Educational harm reduction reference"
                    )

                    aboutRow(
                        icon: "book.fill",
                        title: "Data Sources",
                        subtitle: "Peer-reviewed research and clinical guidelines"
                    )
                } header: {
                    Text("About")
                }

                // Legal Section
                Section {
                    NavigationLink {
                        DisclaimerView()
                    } label: {
                        HStack {
                            Image(systemName: "doc.text.fill")
                                .foregroundColor(.blue)
                                .frame(width: 30)
                            Text("Disclaimer")
                        }
                    }

                    NavigationLink {
                        PrivacyView()
                    } label: {
                        HStack {
                            Image(systemName: "lock.fill")
                                .foregroundColor(.blue)
                                .frame(width: 30)
                            Text("Privacy")
                        }
                    }
                } header: {
                    Text("Legal")
                }

                // Data Section
                Section {
                    Button(role: .destructive) {
                        showingDeleteProfileAlert = true
                    } label: {
                        HStack {
                            Image(systemName: "trash.fill")
                                .foregroundColor(.red)
                                .frame(width: 30)
                            Text("Delete All Profile Data")
                                .foregroundColor(.red)
                        }
                    }

                    Button(role: .destructive) {
                        showingResetAlert = true
                    } label: {
                        HStack {
                            Image(systemName: "arrow.counterclockwise")
                                .foregroundColor(.red)
                                .frame(width: 30)
                            Text("Reset App Completely")
                                .foregroundColor(.red)
                        }
                    }
                } header: {
                    Text("Data")
                } footer: {
                    Text("Delete Profile Data clears all profile information. Reset App clears everything and shows the terms screen again.")
                }

                // Version Section
                Section {
                    HStack {
                        Text("Version")
                        Spacer()
                        Text("1.0.0")
                            .foregroundColor(.secondary)
                    }

                    HStack {
                        Text("Database Version")
                        Spacer()
                        Text("2024.1")
                            .foregroundColor(.secondary)
                    }
                }
            }
            .navigationTitle("Profile")
            .preferredColorScheme(.dark)
            .onAppear {
                ensureProfileExists()
            }
            .alert("Delete Profile Data?", isPresented: $showingDeleteProfileAlert) {
                Button("Cancel", role: .cancel) { }
                Button("Delete", role: .destructive) {
                    profile?.resetAllData()
                    saveContext()
                }
            } message: {
                Text("This will clear all your profile information including body data, medications, mental health conditions, and tolerance history. This cannot be undone.")
            }
            .alert("Reset App?", isPresented: $showingResetAlert) {
                Button("Cancel", role: .cancel) { }
                Button("Reset", role: .destructive) {
                    profile?.resetAllData()
                    saveContext()
                    hasAcceptedTerms = false
                }
            } message: {
                Text("This will clear all data and show the welcome screen again.")
            }
            .sheet(isPresented: $showingEmergencyInfo) {
                EmergencyInfoSheet()
            }
        }
    }

    // MARK: - Helper Functions

    private func ensureProfileExists() {
        if profiles.isEmpty {
            let newProfile = UserProfile()
            modelContext.insert(newProfile)
            try? modelContext.save()
        }
    }

    private func saveContext() {
        profile?.updatedAt = Date()
        try? modelContext.save()
    }

    private func profileRow(icon: String, title: String, subtitle: String, iconColor: Color, hasWarning: Bool = false) -> some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(iconColor)
                .frame(width: 30)

            VStack(alignment: .leading) {
                HStack {
                    Text(title)
                    if hasWarning {
                        Image(systemName: "exclamationmark.triangle.fill")
                            .foregroundColor(.red)
                            .font(.caption)
                    }
                }
                Text(subtitle)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
    }

    private func aboutRow(icon: String, title: String, subtitle: String) -> some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(.blue)
                .frame(width: 30)
            VStack(alignment: .leading) {
                Text(title)
                Text(subtitle)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
    }

    // MARK: - Subtitle Computations

    private var bodySubtitle: String {
        guard let profile = profile else { return "Not configured" }
        var parts: [String] = []
        if let age = profile.age { parts.append("\(age) years") }
        if let sex = profile.biologicalSex, sex != .other { parts.append(sex.description) }
        if let weight = profile.weightKg { parts.append("\(Int(weight)) kg") }
        return parts.isEmpty ? "Not configured" : parts.joined(separator: ", ")
    }

    private var metabolismSubtitle: String {
        guard let profile = profile else { return "Not configured" }
        var parts: [String] = []
        if let liver = profile.liverCondition { parts.append(liver.description) }
        if let speed = profile.metabolismSpeed { parts.append(speed.description) }
        return parts.isEmpty ? "Not configured" : parts.joined(separator: ", ")
    }

    private var mentalHealthSubtitle: String {
        guard let profile = profile,
              let conditions = profile.mentalHealthConditions,
              !conditions.isEmpty else { return "None specified" }
        return "\(conditions.count) condition\(conditions.count == 1 ? "" : "s")"
    }

    private var psychiatricMedsSubtitle: String {
        guard let profile = profile,
              let meds = profile.psychiatricMedications,
              !meds.isEmpty else { return "None" }

        if profile.hasSSRI || profile.hasMAOI || profile.hasSNRI {
            return "\(meds.count) medication\(meds.count == 1 ? "" : "s") - Critical interactions"
        }
        return "\(meds.count) medication\(meds.count == 1 ? "" : "s")"
    }

    private var currentMedsSubtitle: String {
        guard let profile = profile,
              let meds = profile.currentMedications,
              !meds.isEmpty else { return "None" }
        return "\(meds.count) medication\(meds.count == 1 ? "" : "s")"
    }

    private var sleepSubtitle: String {
        guard let profile = profile else { return "Not configured" }
        var parts: [String] = []
        if let hours = profile.averageSleepHours { parts.append("\(String(format: "%.1f", hours)) hrs/night") }
        if profile.hasInsomnia == true { parts.append("Insomnia") }
        return parts.isEmpty ? "Not configured" : parts.joined(separator: ", ")
    }

    private var toleranceSubtitle: String {
        guard let profile = profile,
              let tolerances = profile.substanceTolerances,
              !tolerances.isEmpty else { return "None recorded" }
        let highTolerance = tolerances.filter { $0.toleranceLevel == .high || $0.toleranceLevel == .moderate }
        if !highTolerance.isEmpty {
            return "\(highTolerance.count) with tolerance"
        }
        return "\(tolerances.count) categor\(tolerances.count == 1 ? "y" : "ies") tracked"
    }

    private var lifestyleSubtitle: String {
        guard let profile = profile else { return "Not configured" }
        var parts: [String] = []
        if let exercise = profile.exerciseFrequency { parts.append(exercise.description) }
        if let stress = profile.stressLevel { parts.append("Stress: \(stress.description)") }
        return parts.isEmpty ? "Not configured" : parts.joined(separator: ", ")
    }

    private var allergiesSubtitle: String {
        guard let profile = profile else { return "None noted" }
        let hasAllergies = profile.allergiesNotes != nil && !profile.allergiesNotes!.isEmpty
        let hasSensitivities = profile.sensitivitiesNotes != nil && !profile.sensitivitiesNotes!.isEmpty
        if hasAllergies && hasSensitivities {
            return "Allergies & sensitivities noted"
        } else if hasAllergies {
            return "Allergies noted"
        } else if hasSensitivities {
            return "Sensitivities noted"
        }
        return "None noted"
    }
}

// MARK: - Disclaimer View

struct DisclaimerView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text("Disclaimer")
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundColor(.white)

                Group {
                    sectionText(
                        title: "Educational Purpose Only",
                        content: "PeakDay is an educational reference application that provides information about substance pharmacology based on peer-reviewed research. This information is provided for educational and harm reduction purposes only."
                    )

                    sectionText(
                        title: "Not Medical Advice",
                        content: "The information provided in this app does not constitute medical advice, diagnosis, or treatment recommendations. Always consult with qualified healthcare professionals regarding any medical conditions or substance use concerns."
                    )

                    sectionText(
                        title: "No Safety Guarantees",
                        content: "This app does not calculate 'safe' doses, 'safe' times to drive, or 'when you will be back to normal.' Individual responses to substances vary dramatically based on genetics, health conditions, tolerance, and other factors that cannot be accounted for in an app."
                    )

                    sectionText(
                        title: "Data Limitations",
                        content: "While we strive to present accurate information based on peer-reviewed sources, pharmacological data can be incomplete, vary between studies, and may not apply to all individuals. Some substances have limited human research data."
                    )

                    sectionText(
                        title: "Legal Status",
                        content: "Legal status information is based on United States federal law and may vary by state or country. Users are responsible for understanding and complying with laws in their jurisdiction."
                    )

                    sectionText(
                        title: "Emergency Situations",
                        content: "If you or someone else is experiencing a medical emergency, call 911 (US) or your local emergency number immediately. Do not rely on this app for emergency guidance."
                    )
                }
            }
            .padding()
        }
        .background(Color.black)
        .navigationTitle("Disclaimer")
        .navigationBarTitleDisplayMode(.inline)
        .preferredColorScheme(.dark)
    }

    private func sectionText(title: String, content: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.headline)
                .foregroundColor(.white)
            Text(content)
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
    }
}

// MARK: - Privacy View

struct PrivacyView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text("Privacy")
                    .font(.title)
                    .fontWeight(.bold)
                    .foregroundColor(.white)

                Group {
                    sectionText(
                        title: "Local Storage Only",
                        content: "All data in PeakDay is stored locally on your device. We do not collect, transmit, or store any data on external servers."
                    )

                    sectionText(
                        title: "No Analytics",
                        content: "We do not use analytics services that could track your substance-related searches or interactions. Your privacy is paramount."
                    )

                    sectionText(
                        title: "No Account Required",
                        content: "PeakDay does not require you to create an account or provide any personal information to use the app."
                    )

                    sectionText(
                        title: "No Network Requests",
                        content: "The substance database is included within the app. No network requests are made to fetch data, ensuring your searches remain completely private."
                    )

                    sectionText(
                        title: "Profile Data",
                        content: "Any personal profile information you choose to enter (body measurements, medications, mental health conditions) is stored only on your device and is never transmitted anywhere. You can delete this data at any time from the Profile settings."
                    )

                    sectionText(
                        title: "Device Security",
                        content: "We recommend using your device's built-in security features (Face ID, Touch ID, or passcode) to protect access to your device and all apps on it."
                    )
                }
            }
            .padding()
        }
        .background(Color.black)
        .navigationTitle("Privacy")
        .navigationBarTitleDisplayMode(.inline)
        .preferredColorScheme(.dark)
    }

    private func sectionText(title: String, content: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.headline)
                .foregroundColor(.white)
            Text(content)
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
    }
}

#Preview {
    ProfileView()
}
