import SwiftUI
import SwiftData

// MARK: - Body & Physiology Section

struct BodyPhysiologySection: View {
    @Bindable var profile: UserProfile
    let onSave: () -> Void

    @State private var ageText: String = ""
    @State private var heightText: String = ""
    @State private var weightText: String = ""

    var body: some View {
        Form {
            Section {
                HStack {
                    Text("Age")
                    Spacer()
                    TextField("Years", text: $ageText)
                        .keyboardType(.numberPad)
                        .multilineTextAlignment(.trailing)
                        .frame(width: 80)
                        .onChange(of: ageText) { _, newValue in
                            if let age = Int(newValue), age > 0 && age < 150 {
                                profile.age = age
                                onSave()
                            } else if newValue.isEmpty {
                                profile.age = nil
                                onSave()
                            }
                        }
                }

                Picker("Biological Sex", selection: Binding(
                    get: { profile.biologicalSex ?? .other },
                    set: { profile.biologicalSex = $0; onSave() }
                )) {
                    Text("Not specified").tag(BiologicalSex.other)
                    ForEach(BiologicalSex.allCases, id: \.self) { sex in
                        Text(sex.description).tag(sex)
                    }
                }

                HStack {
                    Text("Height")
                    Spacer()
                    TextField("cm", text: $heightText)
                        .keyboardType(.decimalPad)
                        .multilineTextAlignment(.trailing)
                        .frame(width: 80)
                        .onChange(of: heightText) { _, newValue in
                            if let height = Double(newValue), height > 0 && height < 300 {
                                profile.heightCm = height
                                onSave()
                            } else if newValue.isEmpty {
                                profile.heightCm = nil
                                onSave()
                            }
                        }
                    Text("cm")
                        .foregroundColor(.secondary)
                }

                HStack {
                    Text("Weight")
                    Spacer()
                    TextField("kg", text: $weightText)
                        .keyboardType(.decimalPad)
                        .multilineTextAlignment(.trailing)
                        .frame(width: 80)
                        .onChange(of: weightText) { _, newValue in
                            if let weight = Double(newValue), weight > 0 && weight < 500 {
                                profile.weightKg = weight
                                onSave()
                            } else if newValue.isEmpty {
                                profile.weightKg = nil
                                onSave()
                            }
                        }
                    Text("kg")
                        .foregroundColor(.secondary)
                }

                Picker("Body Composition", selection: Binding(
                    get: { profile.bodyComposition },
                    set: { profile.bodyComposition = $0; onSave() }
                )) {
                    Text("Not specified").tag(BodyComposition?.none)
                    ForEach(BodyComposition.allCases, id: \.self) { composition in
                        Text(composition.description).tag(BodyComposition?.some(composition))
                    }
                }
            } header: {
                Text("Body & Physiology")
            } footer: {
                VStack(alignment: .leading, spacing: 8) {
                    Text("This information helps personalize effect duration estimates. Weight affects substance distribution.")

                    if let bmi = profile.bmi {
                        Text("Calculated BMI: \(String(format: "%.1f", bmi))")
                            .foregroundColor(.secondary)
                    }

                    if let composition = profile.bodyComposition {
                        Text(composition.effectNote)
                            .foregroundColor(.secondary)
                            .font(.caption)
                    }
                }
            }
        }
        .navigationTitle("Body & Physiology")
        .navigationBarTitleDisplayMode(.inline)
        .preferredColorScheme(.dark)
        .onAppear {
            if let age = profile.age {
                ageText = String(age)
            }
            if let height = profile.heightCm {
                heightText = String(format: "%.0f", height)
            }
            if let weight = profile.weightKg {
                weightText = String(format: "%.1f", weight)
            }
        }
    }
}

// MARK: - Liver & Metabolism Section

struct LiverMetabolismSection: View {
    @Bindable var profile: UserProfile
    let onSave: () -> Void

    var body: some View {
        Form {
            Section {
                Picker("Liver Health", selection: Binding(
                    get: { profile.liverCondition },
                    set: { profile.liverCondition = $0; onSave() }
                )) {
                    Text("Not specified").tag(LiverCondition?.none)
                    ForEach(LiverCondition.allCases, id: \.self) { condition in
                        Text(condition.description).tag(LiverCondition?.some(condition))
                    }
                }

                if let liver = profile.liverCondition {
                    Text(liver.effectNote)
                        .font(.caption)
                        .foregroundColor(liver.warningLevel >= 2 ? .orange : .secondary)
                }

                Picker("Metabolism Speed", selection: Binding(
                    get: { profile.metabolismSpeed },
                    set: { profile.metabolismSpeed = $0; onSave() }
                )) {
                    Text("Not specified").tag(MetabolismSpeed?.none)
                    ForEach(MetabolismSpeed.allCases, id: \.self) { speed in
                        Text(speed.description).tag(MetabolismSpeed?.some(speed))
                    }
                }

                if let metabolism = profile.metabolismSpeed {
                    Text(metabolism.effectNote)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            } header: {
                Text("Liver & Metabolism")
            }

            Section {
                Toggle("Regular alcohol use", isOn: Binding(
                    get: { profile.regularAlcoholUse ?? false },
                    set: { profile.regularAlcoholUse = $0; onSave() }
                ))

                Toggle("Regular tobacco/nicotine use", isOn: Binding(
                    get: { profile.regularTobaccoUse ?? false },
                    set: { profile.regularTobaccoUse = $0; onSave() }
                ))
            } header: {
                Text("Regular Use")
            } footer: {
                Text("Regular alcohol use affects liver enzyme activity. Tobacco/nicotine affects metabolism of many substances through CYP enzyme induction.")
            }
        }
        .navigationTitle("Liver & Metabolism")
        .navigationBarTitleDisplayMode(.inline)
        .preferredColorScheme(.dark)
        .onAppear {
            // Initialize toggle values if nil so they count as "filled"
            if profile.regularAlcoholUse == nil {
                profile.regularAlcoholUse = false
                onSave()
            }
            if profile.regularTobaccoUse == nil {
                profile.regularTobaccoUse = false
                onSave()
            }
        }
    }
}

// MARK: - Mental Health Section

struct MentalHealthSection: View {
    @Bindable var profile: UserProfile
    let onSave: () -> Void

    @State private var selectedConditions: Set<MentalHealthCondition> = []

    private var hasNoConditions: Bool {
        profile.hasNoMentalHealthConditions == true
    }

    var body: some View {
        Form {
            Section {
                Toggle("I don't have any mental health conditions", isOn: Binding(
                    get: { hasNoConditions },
                    set: { newValue in
                        if newValue {
                            profile.hasNoMentalHealthConditions = true
                            profile.mentalHealthConditions = nil
                            selectedConditions.removeAll()
                        } else {
                            profile.hasNoMentalHealthConditions = nil
                        }
                        onSave()
                    }
                ))
                .tint(.green)
            } footer: {
                if hasNoConditions {
                    Text("Great! This section is complete.")
                        .foregroundColor(.green)
                }
            }

            if !hasNoConditions {
                Section {
                    ForEach(MentalHealthCondition.allCases, id: \.self) { condition in
                        Toggle(condition.description, isOn: Binding(
                            get: { selectedConditions.contains(condition) },
                            set: { isSelected in
                                if isSelected {
                                    selectedConditions.insert(condition)
                                    profile.hasNoMentalHealthConditions = nil
                                } else {
                                    selectedConditions.remove(condition)
                                }
                                profile.mentalHealthConditions = selectedConditions.isEmpty ? nil : Array(selectedConditions)
                                onSave()
                            }
                        ))
                    }
                } header: {
                    Text("Mental Health Conditions")
                } footer: {
                    Text("Select any conditions that apply. This helps identify potential risks with certain substances.")
                }

                if !selectedConditions.isEmpty {
                    Section {
                        ForEach(Array(selectedConditions), id: \.self) { condition in
                            VStack(alignment: .leading, spacing: 4) {
                                Text(condition.description)
                                    .font(.subheadline)
                                    .fontWeight(.medium)
                                Text(condition.warningNote)
                                    .font(.caption)
                                    .foregroundColor(.orange)
                            }
                            .padding(.vertical, 4)
                        }
                    } header: {
                        Text("Relevant Warnings")
                    }
                }
            }
        }
        .navigationTitle("Mental Health")
        .navigationBarTitleDisplayMode(.inline)
        .preferredColorScheme(.dark)
        .onAppear {
            if let conditions = profile.mentalHealthConditions {
                selectedConditions = Set(conditions)
            }
        }
    }
}

// MARK: - Psychiatric Medications Section

struct PsychiatricMedicationsSection: View {
    @Bindable var profile: UserProfile
    let onSave: () -> Void

    @State private var showingAddSheet = false
    @State private var newMedName = ""
    @State private var newMedCategory: PsychiatricMedicationCategory = .ssri

    private var hasNoMeds: Bool {
        profile.hasNoPsychiatricMedications == true
    }

    var body: some View {
        Form {
            Section {
                Toggle("I don't take any psychiatric medications", isOn: Binding(
                    get: { hasNoMeds },
                    set: { newValue in
                        if newValue {
                            profile.hasNoPsychiatricMedications = true
                            profile.psychiatricMedications = nil
                        } else {
                            profile.hasNoPsychiatricMedications = nil
                        }
                        onSave()
                    }
                ))
                .tint(.green)
            } footer: {
                if hasNoMeds {
                    Text("Great! This section is complete.")
                        .foregroundColor(.green)
                }
            }

            if !hasNoMeds {
                Section {
                    if let meds = profile.psychiatricMedications, !meds.isEmpty {
                        ForEach(meds) { med in
                            VStack(alignment: .leading, spacing: 4) {
                                HStack {
                                    Text(med.name.isEmpty ? med.category.description : med.name)
                                        .font(.body)
                                    Spacer()
                                    if med.category.severeInteractionRisk {
                                        Image(systemName: "exclamationmark.triangle.fill")
                                            .foregroundColor(.red)
                                    }
                                }
                                Text(med.category.description)
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                            .swipeActions(edge: .trailing) {
                                Button(role: .destructive) {
                                    if var meds = profile.psychiatricMedications {
                                        meds.removeAll { $0.id == med.id }
                                        profile.psychiatricMedications = meds.isEmpty ? nil : meds
                                        onSave()
                                    }
                                } label: {
                                    Label("Delete", systemImage: "trash")
                                }
                            }
                        }
                    } else {
                        Text("No psychiatric medications added")
                            .foregroundColor(.secondary)
                    }

                    Button {
                        showingAddSheet = true
                    } label: {
                        Label("Add Medication", systemImage: "plus.circle.fill")
                    }
                } header: {
                    Text("Psychiatric Medications")
                } footer: {
                    Text("Important for identifying serotonin syndrome risk and other critical interactions.")
                }

                // Show warnings for current medications
                if let meds = profile.psychiatricMedications, !meds.isEmpty {
                    Section {
                        ForEach(meds.filter { $0.category.severeInteractionRisk }) { med in
                            VStack(alignment: .leading, spacing: 4) {
                                HStack {
                                    Image(systemName: "exclamationmark.triangle.fill")
                                        .foregroundColor(.red)
                                    Text(med.category.description)
                                        .font(.subheadline)
                                        .fontWeight(.medium)
                                }
                                Text(med.category.interactionWarning)
                                    .font(.caption)
                                    .foregroundColor(.red)
                            }
                            .padding(.vertical, 4)
                        }
                    } header: {
                        Text("Critical Interaction Warnings")
                    }
                }
            }
        }
        .navigationTitle("Psychiatric Medications")
        .navigationBarTitleDisplayMode(.inline)
        .preferredColorScheme(.dark)
        .sheet(isPresented: $showingAddSheet) {
            NavigationStack {
                Form {
                    Section {
                        TextField("Medication name (optional)", text: $newMedName)

                        Picker("Category", selection: $newMedCategory) {
                            ForEach(PsychiatricMedicationCategory.allCases, id: \.self) { category in
                                Text(category.description).tag(category)
                            }
                        }
                    }

                    Section {
                        Text(newMedCategory.interactionWarning)
                            .font(.caption)
                            .foregroundColor(newMedCategory.severeInteractionRisk ? .red : .orange)
                    } header: {
                        Text("Interaction Warning")
                    }
                }
                .navigationTitle("Add Medication")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Cancel") {
                            showingAddSheet = false
                            newMedName = ""
                        }
                    }
                    ToolbarItem(placement: .confirmationAction) {
                        Button("Add") {
                            let newMed = PsychiatricMedication(
                                name: newMedName,
                                category: newMedCategory
                            )
                            if profile.psychiatricMedications == nil {
                                profile.psychiatricMedications = []
                            }
                            profile.psychiatricMedications?.append(newMed)
                            onSave()
                            showingAddSheet = false
                            newMedName = ""
                        }
                    }
                }
            }
            .preferredColorScheme(.dark)
        }
    }
}

// MARK: - Current Medications Section

struct CurrentMedicationsSection: View {
    @Bindable var profile: UserProfile
    let onSave: () -> Void

    @State private var showingAddSheet = false
    @State private var newMedName = ""
    @State private var newMedCategory: CurrentMedicationCategory = .other

    private var hasNoMeds: Bool {
        profile.hasNoCurrentMedications == true
    }

    var body: some View {
        Form {
            Section {
                Toggle("I don't take any regular medications", isOn: Binding(
                    get: { hasNoMeds },
                    set: { newValue in
                        if newValue {
                            profile.hasNoCurrentMedications = true
                            profile.currentMedications = nil
                        } else {
                            profile.hasNoCurrentMedications = nil
                        }
                        onSave()
                    }
                ))
                .tint(.green)
            } footer: {
                if hasNoMeds {
                    Text("Great! This section is complete.")
                        .foregroundColor(.green)
                }
            }

            if !hasNoMeds {
                Section {
                    if let meds = profile.currentMedications, !meds.isEmpty {
                        ForEach(meds) { med in
                            VStack(alignment: .leading, spacing: 4) {
                                Text(med.name.isEmpty ? med.category.description : med.name)
                                    .font(.body)
                                Text(med.category.description)
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                            .swipeActions(edge: .trailing) {
                                Button(role: .destructive) {
                                    if var meds = profile.currentMedications {
                                        meds.removeAll { $0.id == med.id }
                                        profile.currentMedications = meds.isEmpty ? nil : meds
                                        onSave()
                                    }
                                } label: {
                                    Label("Delete", systemImage: "trash")
                                }
                            }
                        }
                    } else {
                        Text("No medications added")
                            .foregroundColor(.secondary)
                    }

                    Button {
                        showingAddSheet = true
                    } label: {
                        Label("Add Medication", systemImage: "plus.circle.fill")
                    }
                } header: {
                    Text("Current Medications")
                } footer: {
                    Text("Include any regular medications you take for physical health conditions.")
                }
            }
        }
        .navigationTitle("Current Medications")
        .navigationBarTitleDisplayMode(.inline)
        .preferredColorScheme(.dark)
        .sheet(isPresented: $showingAddSheet) {
            NavigationStack {
                Form {
                    Section {
                        TextField("Medication name (optional)", text: $newMedName)

                        Picker("Category", selection: $newMedCategory) {
                            ForEach(CurrentMedicationCategory.allCases, id: \.self) { category in
                                Text(category.description).tag(category)
                            }
                        }
                    }

                    Section {
                        Text(newMedCategory.interactionNote)
                            .font(.caption)
                            .foregroundColor(.orange)
                    } header: {
                        Text("Interaction Note")
                    }
                }
                .navigationTitle("Add Medication")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Cancel") {
                            showingAddSheet = false
                            newMedName = ""
                        }
                    }
                    ToolbarItem(placement: .confirmationAction) {
                        Button("Add") {
                            let newMed = CurrentMedication(
                                name: newMedName,
                                category: newMedCategory
                            )
                            if profile.currentMedications == nil {
                                profile.currentMedications = []
                            }
                            profile.currentMedications?.append(newMed)
                            onSave()
                            showingAddSheet = false
                            newMedName = ""
                        }
                    }
                }
            }
            .preferredColorScheme(.dark)
        }
    }
}

// MARK: - Sleep Section

struct SleepSection: View {
    @Bindable var profile: UserProfile
    let onSave: () -> Void

    @State private var sleepHoursText: String = ""

    var body: some View {
        Form {
            Section {
                HStack {
                    Text("Average sleep per night")
                    Spacer()
                    TextField("Hours", text: $sleepHoursText)
                        .keyboardType(.decimalPad)
                        .multilineTextAlignment(.trailing)
                        .frame(width: 60)
                        .onChange(of: sleepHoursText) { _, newValue in
                            if let hours = Double(newValue), hours > 0 && hours <= 24 {
                                profile.averageSleepHours = hours
                                onSave()
                            } else if newValue.isEmpty {
                                profile.averageSleepHours = nil
                                onSave()
                            }
                        }
                    Text("hrs")
                        .foregroundColor(.secondary)
                }

                Toggle("Insomnia or sleep difficulties", isOn: Binding(
                    get: { profile.hasInsomnia ?? false },
                    set: { profile.hasInsomnia = $0; onSave() }
                ))

                Picker("Sleep Schedule", selection: Binding(
                    get: { profile.sleepSchedule },
                    set: { profile.sleepSchedule = $0; onSave() }
                )) {
                    Text("Not specified").tag(SleepSchedule?.none)
                    ForEach(SleepSchedule.allCases, id: \.self) { schedule in
                        Text(schedule.description).tag(SleepSchedule?.some(schedule))
                    }
                }

                if let schedule = profile.sleepSchedule {
                    Text(schedule.effectNote)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            } header: {
                Text("Sleep")
            } footer: {
                Text("Sleep affects recovery time and overall experience. Sleep deprivation can intensify effects and prolong comedowns.")
            }
        }
        .navigationTitle("Sleep")
        .navigationBarTitleDisplayMode(.inline)
        .preferredColorScheme(.dark)
        .onAppear {
            if let hours = profile.averageSleepHours {
                sleepHoursText = String(format: "%.1f", hours)
            }
            // Initialize insomnia toggle if nil so it counts as "filled"
            if profile.hasInsomnia == nil {
                profile.hasInsomnia = false
                onSave()
            }
        }
    }
}

// MARK: - Substance Tolerance Section

struct SubstanceToleranceSection: View {
    @Bindable var profile: UserProfile
    let onSave: () -> Void

    private var hasNoHistory: Bool {
        profile.hasNoSubstanceHistory == true
    }

    var body: some View {
        Form {
            Section {
                Toggle("No prior substance use history", isOn: Binding(
                    get: { hasNoHistory },
                    set: { newValue in
                        if newValue {
                            profile.hasNoSubstanceHistory = true
                            profile.substanceTolerances = nil
                        } else {
                            profile.hasNoSubstanceHistory = nil
                        }
                        onSave()
                    }
                ))
                .tint(.green)
            } footer: {
                if hasNoHistory {
                    Text("Great! This section is complete. No tolerance expected.")
                        .foregroundColor(.green)
                } else {
                    Text("Or specify your history with each category below.")
                }
            }

            if !hasNoHistory {
                ForEach(ToleranceCategory.allCases, id: \.self) { category in
                    Section {
                        let binding = toleranceBinding(for: category)

                        Picker("Frequency", selection: Binding(
                            get: { binding.wrappedValue?.frequency ?? .never },
                            set: { newFrequency in
                                updateTolerance(category: category, frequency: newFrequency)
                            }
                        )) {
                            ForEach(UseFrequency.allCases, id: \.self) { frequency in
                                Text(frequency.description).tag(frequency)
                            }
                        }

                        if let tolerance = binding.wrappedValue, tolerance.frequency != .never {
                            Picker("Last use", selection: Binding(
                                get: { tolerance.lastUse },
                                set: { newLastUse in
                                    updateToleranceLastUse(category: category, lastUse: newLastUse)
                                }
                            )) {
                                Text("Not specified").tag(LastUseTimeframe?.none)
                                ForEach(LastUseTimeframe.allCases, id: \.self) { timeframe in
                                    Text(timeframe.description).tag(LastUseTimeframe?.some(timeframe))
                                }
                            }

                            let level = tolerance.toleranceLevel
                            HStack {
                                Text("Tolerance level")
                                Spacer()
                                Text(level.rawValue)
                                    .foregroundColor(toleranceColor(level))
                            }

                            Text(level.note)
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    } header: {
                        Text(category.description)
                    }
                }
            }
        }
        .navigationTitle("Substance Tolerance")
        .navigationBarTitleDisplayMode(.inline)
        .preferredColorScheme(.dark)
    }

    private func toleranceBinding(for category: ToleranceCategory) -> Binding<SubstanceTolerance?> {
        Binding(
            get: {
                profile.substanceTolerances?.first { $0.category == category }
            },
            set: { _ in }
        )
    }

    private func updateTolerance(category: ToleranceCategory, frequency: UseFrequency) {
        var tolerances = profile.substanceTolerances ?? []

        if let index = tolerances.firstIndex(where: { $0.category == category }) {
            if frequency == .never {
                tolerances.remove(at: index)
            } else {
                tolerances[index].frequency = frequency
            }
        } else if frequency != .never {
            tolerances.append(SubstanceTolerance(category: category, frequency: frequency))
        }

        profile.substanceTolerances = tolerances.isEmpty ? nil : tolerances
        onSave()
    }

    private func updateToleranceLastUse(category: ToleranceCategory, lastUse: LastUseTimeframe?) {
        guard var tolerances = profile.substanceTolerances,
              let index = tolerances.firstIndex(where: { $0.category == category }) else { return }

        tolerances[index].lastUse = lastUse
        profile.substanceTolerances = tolerances
        onSave()
    }

    private func toleranceColor(_ level: ToleranceLevel) -> Color {
        switch level {
        case .none: return .green
        case .minimal: return .green
        case .low: return .yellow
        case .moderate: return .orange
        case .high: return .red
        }
    }
}

// MARK: - Exercise & Lifestyle Section

struct ExerciseLifestyleSection: View {
    @Bindable var profile: UserProfile
    let onSave: () -> Void

    var body: some View {
        Form {
            Section {
                Picker("Exercise Frequency", selection: Binding(
                    get: { profile.exerciseFrequency },
                    set: { profile.exerciseFrequency = $0; onSave() }
                )) {
                    Text("Not specified").tag(ExerciseFrequency?.none)
                    ForEach(ExerciseFrequency.allCases, id: \.self) { frequency in
                        Text(frequency.description).tag(ExerciseFrequency?.some(frequency))
                    }
                }

                if let exercise = profile.exerciseFrequency {
                    Text(exercise.metabolismNote)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            } header: {
                Text("Exercise")
            }

            Section {
                Picker("Hydration Level", selection: Binding(
                    get: { profile.hydrationLevel },
                    set: { profile.hydrationLevel = $0; onSave() }
                )) {
                    Text("Not specified").tag(HydrationLevel?.none)
                    ForEach(HydrationLevel.allCases, id: \.self) { level in
                        Text(level.description).tag(HydrationLevel?.some(level))
                    }
                }

                if let hydration = profile.hydrationLevel {
                    Text(hydration.note)
                        .font(.caption)
                        .foregroundColor(hydration == .poor ? .orange : .secondary)
                }
            } header: {
                Text("Hydration")
            }

            Section {
                Picker("Diet Quality", selection: Binding(
                    get: { profile.dietQuality },
                    set: { profile.dietQuality = $0; onSave() }
                )) {
                    Text("Not specified").tag(DietQuality?.none)
                    ForEach(DietQuality.allCases, id: \.self) { quality in
                        Text(quality.description).tag(DietQuality?.some(quality))
                    }
                }

                if let diet = profile.dietQuality {
                    Text(diet.note)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            } header: {
                Text("Diet")
            }

            Section {
                Picker("Stress Level", selection: Binding(
                    get: { profile.stressLevel },
                    set: { profile.stressLevel = $0; onSave() }
                )) {
                    Text("Not specified").tag(StressLevel?.none)
                    ForEach(StressLevel.allCases, id: \.self) { level in
                        Text(level.description).tag(StressLevel?.some(level))
                    }
                }

                if let stress = profile.stressLevel {
                    Text(stress.note)
                        .font(.caption)
                        .foregroundColor(stress == .high || stress == .extreme ? .orange : .secondary)
                }
            } header: {
                Text("Stress")
            } footer: {
                Text("High stress levels can increase risk of negative experiences and prolong recovery time.")
            }
        }
        .navigationTitle("Exercise & Lifestyle")
        .navigationBarTitleDisplayMode(.inline)
        .preferredColorScheme(.dark)
    }
}

// MARK: - Allergies & Sensitivities Section

struct AllergiesSensitivitiesSection: View {
    @Bindable var profile: UserProfile
    let onSave: () -> Void

    private var hasNoAllergies: Bool {
        profile.hasNoAllergies == true
    }

    private var hasNoSensitivities: Bool {
        profile.hasNoSensitivities == true
    }

    var body: some View {
        Form {
            Section {
                Toggle("I have no known allergies", isOn: Binding(
                    get: { hasNoAllergies },
                    set: { newValue in
                        if newValue {
                            profile.hasNoAllergies = true
                            profile.allergiesNotes = nil
                        } else {
                            profile.hasNoAllergies = nil
                        }
                        onSave()
                    }
                ))
                .tint(.green)

                if !hasNoAllergies {
                    TextField("Allergies", text: Binding(
                        get: { profile.allergiesNotes ?? "" },
                        set: {
                            profile.allergiesNotes = $0.isEmpty ? nil : $0
                            if !$0.isEmpty {
                                profile.hasNoAllergies = nil
                            }
                            onSave()
                        }
                    ), axis: .vertical)
                    .lineLimit(3...6)
                }
            } header: {
                Text("Allergies")
            } footer: {
                if hasNoAllergies {
                    Text("Great! This section is complete.")
                        .foregroundColor(.green)
                } else {
                    Text("List any known drug allergies or adverse reactions.")
                }
            }

            Section {
                Toggle("I have no known sensitivities", isOn: Binding(
                    get: { hasNoSensitivities },
                    set: { newValue in
                        if newValue {
                            profile.hasNoSensitivities = true
                            profile.sensitivitiesNotes = nil
                        } else {
                            profile.hasNoSensitivities = nil
                        }
                        onSave()
                    }
                ))
                .tint(.green)

                if !hasNoSensitivities {
                    TextField("Sensitivities", text: Binding(
                        get: { profile.sensitivitiesNotes ?? "" },
                        set: {
                            profile.sensitivitiesNotes = $0.isEmpty ? nil : $0
                            if !$0.isEmpty {
                                profile.hasNoSensitivities = nil
                            }
                            onSave()
                        }
                    ), axis: .vertical)
                    .lineLimit(3...6)
                }
            } header: {
                Text("Sensitivities")
            } footer: {
                if hasNoSensitivities {
                    Text("Great! This section is complete.")
                        .foregroundColor(.green)
                } else {
                    Text("Note any unusual sensitivities or strong reactions to substances (e.g., \"very sensitive to caffeine\", \"alcohol causes flushing\").")
                }
            }
        }
        .navigationTitle("Allergies & Sensitivities")
        .navigationBarTitleDisplayMode(.inline)
        .preferredColorScheme(.dark)
    }
}

// MARK: - Profile Completeness View

struct ProfileCompletenessView: View {
    let percentage: Int

    var body: some View {
        HStack(spacing: 12) {
            ZStack {
                Circle()
                    .stroke(Color.gray.opacity(0.3), lineWidth: 4)
                    .frame(width: 44, height: 44)

                Circle()
                    .trim(from: 0, to: CGFloat(percentage) / 100)
                    .stroke(completenessColor, style: StrokeStyle(lineWidth: 4, lineCap: .round))
                    .frame(width: 44, height: 44)
                    .rotationEffect(.degrees(-90))

                Text("\(percentage)%")
                    .font(.caption2)
                    .fontWeight(.medium)
            }

            VStack(alignment: .leading, spacing: 2) {
                Text("Profile Completeness")
                    .font(.subheadline)
                    .fontWeight(.medium)
                Text(completenessMessage)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
    }

    private var completenessColor: Color {
        switch percentage {
        case 0..<25: return .red
        case 25..<50: return .orange
        case 50..<75: return .yellow
        default: return .green
        }
    }

    private var completenessMessage: String {
        switch percentage {
        case 0..<25: return "Add more info for better results"
        case 25..<50: return "Good start! More data helps"
        case 50..<75: return "Profile is fairly complete"
        default: return "Profile is well documented"
        }
    }
}

// MARK: - Privacy Notice View

struct ProfilePrivacyNotice: View {
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: "lock.fill")
                .foregroundColor(.green)
                .font(.title2)

            VStack(alignment: .leading, spacing: 4) {
                Text("Your data stays on your device")
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .foregroundColor(.white)

                Text("Everything you enter here is stored locally only. No servers, no accounts, no cloud sync. Your profile never leaves your phone.")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .padding()
        .background(Color(.systemGray6).opacity(0.5))
        .cornerRadius(12)
    }
}
