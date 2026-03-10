import SwiftUI

struct SessionInputView: View {
    @State private var entries: [SubstanceSessionEntry] = []
    @State private var showingSubstancePicker = false
    @State private var calculatedEffects: CalculatedEffects?

    private let database = SubstanceDatabase.shared
    private let effectDB = EffectDataDatabase.shared

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    // Header
                    headerSection

                    // Entries
                    ForEach($entries) { $entry in
                        SubstanceEntryCard(entry: $entry) {
                            removeEntry(entry)
                        }
                    }

                    // Add substance button
                    addSubstanceButton

                    // Calculate button
                    if !entries.isEmpty && hasValidEntries {
                        calculateButton
                    }

                    // Disclaimer
                    disclaimerBanner
                }
                .padding()
            }
            .background(Color.black)
            .navigationTitle("What did you take?")
            .sheet(isPresented: $showingSubstancePicker) {
                SubstancePickerSheet { substance in
                    addEntry(for: substance)
                }
            }
            .fullScreenCover(item: $calculatedEffects) { effects in
                EffectsResultsView(effects: effects) {
                    calculatedEffects = nil
                }
            }
            .preferredColorScheme(.dark)
        }
    }

    private var hasValidEntries: Bool {
        entries.contains { $0.hasValidDose }
    }

    // MARK: - Header

    private var headerSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Log your session")
                .font(.headline)
                .foregroundColor(.white)

            Text("Add substances you've consumed to see educational information about expected effects, timing, and interactions.")
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    // MARK: - Add Substance Button

    private var addSubstanceButton: some View {
        Button {
            showingSubstancePicker = true
        } label: {
            HStack {
                Image(systemName: "plus.circle.fill")
                    .font(.title2)
                Text(entries.isEmpty ? "Add Substance" : "Add Another Substance")
                    .fontWeight(.medium)
            }
            .foregroundColor(.blue)
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.blue.opacity(0.1))
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.blue.opacity(0.3), style: StrokeStyle(lineWidth: 1, dash: [5]))
            )
        }
    }

    // MARK: - Calculate Button

    private var calculateButton: some View {
        Button {
            calculateEffects()
        } label: {
            HStack {
                Image(systemName: "waveform.path.ecg")
                Text("Show Effects Breakdown")
            }
            .font(.headline)
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.blue)
            .cornerRadius(12)
        }
    }

    // MARK: - Disclaimer

    private var disclaimerBanner: some View {
        HStack(alignment: .top, spacing: 10) {
            Image(systemName: "info.circle.fill")
                .foregroundColor(.blue)

            Text("This is harm reduction education, not medical advice. Effects shown are educational ranges from published research, not personalized predictions.")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding()
        .background(Color(white: 0.1))
        .cornerRadius(8)
    }

    // MARK: - Actions

    private func addEntry(for substance: Substance) {
        let entry = SubstanceSessionEntry(
            substance: substance,
            consumedAt: Date()
        )
        entries.append(entry)
    }

    private func removeEntry(_ entry: SubstanceSessionEntry) {
        entries.removeAll { $0.id == entry.id }
    }

    private func calculateEffects() {
        let sessionEntries = entries.compactMap { entry -> SessionEntry? in
            guard entry.hasValidDose else { return nil }

            let dose = Dose(value: entry.doseInput.standardUnits, unit: .units)
            let route = entry.selectedRoute

            return SessionEntry(
                substanceID: entry.substance.id,
                dose: dose,
                consumedAt: entry.consumedAt,
                route: route
            )
        }

        guard !sessionEntries.isEmpty else { return }

        calculatedEffects = EffectsCalculator.shared.calculateEffects(for: sessionEntries)
    }
}

// MARK: - Substance Session Entry Model

struct SubstanceSessionEntry: Identifiable {
    let id: UUID
    let substance: Substance
    var doseInput: SubstanceSpecificDose
    var consumedAt: Date
    var selectedRoute: RouteOfAdministration

    var hasValidDose: Bool {
        doseInput.standardUnits > 0
    }

    init(id: UUID = UUID(), substance: Substance, consumedAt: Date) {
        self.id = id
        self.substance = substance
        self.doseInput = SubstanceSpecificDose.defaultInput(for: substance)
        self.consumedAt = consumedAt
        self.selectedRoute = substance.routes.first ?? .oral
    }
}

// MARK: - Substance Entry Card

struct SubstanceEntryCard: View {
    @Binding var entry: SubstanceSessionEntry
    let onRemove: () -> Void

    @State private var isExpanded = true

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // Header
            Button {
                withAnimation {
                    isExpanded.toggle()
                }
            } label: {
                HStack {
                    Image(systemName: entry.substance.category.icon)
                        .foregroundColor(categoryColor)
                        .frame(width: 30)

                    VStack(alignment: .leading, spacing: 2) {
                        Text(entry.substance.name)
                            .font(.headline)
                            .foregroundColor(.white)

                        if entry.hasValidDose {
                            Text(entry.doseInput.displayDescription)
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }

                    Spacer()

                    Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                        .foregroundColor(.secondary)

                    Button(action: onRemove) {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundColor(.secondary)
                    }
                    .padding(.leading, 8)
                }
            }
            .padding()

            if isExpanded {
                Divider()
                    .background(Color(white: 0.2))

                // Substance-specific input
                VStack(alignment: .leading, spacing: 16) {
                    substanceSpecificInput

                    // Route picker (if multiple routes available)
                    if entry.substance.routes.count > 1 {
                        routePicker
                    }

                    // Time picker
                    timePicker
                }
                .padding()
            }
        }
        .background(Color(white: 0.1))
        .cornerRadius(12)
    }

    private var categoryColor: Color {
        switch entry.substance.category {
        case .alcohol: return .orange
        case .cannabinoid: return .green
        case .stimulant: return .orange
        case .depressant: return .purple
        case .opioid: return .red
        case .benzodiazepine: return .indigo
        case .psychedelic: return .pink
        case .dissociative: return .cyan
        case .empathogen: return .pink
        default: return .blue
        }
    }

    @ViewBuilder
    private var substanceSpecificInput: some View {
        switch entry.doseInput {
        case .alcohol(var input):
            AlcoholDoseInputView(input: Binding(
                get: { input },
                set: { newValue in
                    input = newValue
                    entry.doseInput = .alcohol(newValue)
                }
            ))
        case .cannabis(var input):
            CannabisDoseInputView(input: Binding(
                get: { input },
                set: { newValue in
                    input = newValue
                    entry.doseInput = .cannabis(newValue)
                }
            ))
        case .thcEdible(var input):
            THCEdibleDoseInputView(input: Binding(
                get: { input },
                set: { newValue in
                    input = newValue
                    entry.doseInput = .thcEdible(newValue)
                }
            ))
        case .thcSmoked(var input):
            THCSmokedDoseInputView(input: Binding(
                get: { input },
                set: { newValue in
                    input = newValue
                    entry.doseInput = .thcSmoked(newValue)
                }
            ))
        case .thcConcentrate(var input):
            THCConcentrateDoseInputView(input: Binding(
                get: { input },
                set: { newValue in
                    input = newValue
                    entry.doseInput = .thcConcentrate(newValue)
                }
            ))
        case .mdma(var input):
            MDMADoseInputView(input: Binding(
                get: { input },
                set: { newValue in
                    input = newValue
                    entry.doseInput = .mdma(newValue)
                }
            ))
        case .cocaine(var input):
            CocaineDoseInputView(input: Binding(
                get: { input },
                set: { newValue in
                    input = newValue
                    entry.doseInput = .cocaine(newValue)
                }
            ))
        case .ketamine(var input):
            KetamineDoseInputView(input: Binding(
                get: { input },
                set: { newValue in
                    input = newValue
                    entry.doseInput = .ketamine(newValue)
                }
            ))
        case .psychedelics(var input):
            PsychedelicsDoseInputView(input: Binding(
                get: { input },
                set: { newValue in
                    input = newValue
                    entry.doseInput = .psychedelics(newValue)
                }
            ))
        case .lsd(var input):
            LSDDoseInputView(input: Binding(
                get: { input },
                set: { newValue in
                    input = newValue
                    entry.doseInput = .lsd(newValue)
                }
            ))
        case .mushroom(var input):
            MushroomDoseInputView(input: Binding(
                get: { input },
                set: { newValue in
                    input = newValue
                    entry.doseInput = .mushroom(newValue)
                }
            ))
        case .dmt(var input):
            DMTDoseInputView(input: Binding(
                get: { input },
                set: { newValue in
                    input = newValue
                    entry.doseInput = .dmt(newValue)
                }
            ))
        case .psychedelicMg(var input):
            PsychedelicMgDoseInputView(input: Binding(
                get: { input },
                set: { newValue in
                    input = newValue
                    entry.doseInput = .psychedelicMg(newValue)
                }
            ))
        case .ayahuasca(var input):
            AyahuascaDoseInputView(input: Binding(
                get: { input },
                set: { newValue in
                    input = newValue
                    entry.doseInput = .ayahuasca(newValue)
                }
            ))
        case .salvia(var input):
            SalviaDoseInputView(input: Binding(
                get: { input },
                set: { newValue in
                    input = newValue
                    entry.doseInput = .salvia(newValue)
                }
            ))
        case .dxm(var input):
            DXMDoseInputView(input: Binding(
                get: { input },
                set: { newValue in
                    input = newValue
                    entry.doseInput = .dxm(newValue)
                }
            ))
        case .nitrousOxide(var input):
            NitrousOxideDoseInputView(input: Binding(
                get: { input },
                set: { newValue in
                    input = newValue
                    entry.doseInput = .nitrousOxide(newValue)
                }
            ))
        case .poppers(var input):
            PoppersDoseInputView(input: Binding(
                get: { input },
                set: { newValue in
                    input = newValue
                    entry.doseInput = .poppers(newValue)
                }
            ))
        case .stimulant(var input):
            StimulantDoseInputView(
                input: Binding(
                    get: { input },
                    set: { newValue in
                        input = newValue
                        entry.doseInput = .stimulant(newValue)
                    }
                ),
                showTypeSelector: !isSpecificStimulant(entry.substance.id)
            )
        case .opioid(var input):
            OpioidDoseInputView(
                input: Binding(
                    get: { input },
                    set: { newValue in
                        input = newValue
                        entry.doseInput = .opioid(newValue)
                    }
                ),
                showTypeSelector: !isSpecificOpioid(entry.substance.id)
            )
        case .nicotine(var input):
            NicotineDoseInputView(input: Binding(
                get: { input },
                set: { newValue in
                    input = newValue
                    entry.doseInput = .nicotine(newValue)
                }
            ))
        case .benzodiazepine(var input):
            BenzodiazepineDoseInputView(
                input: Binding(
                    get: { input },
                    set: { newValue in
                        input = newValue
                        entry.doseInput = .benzodiazepine(newValue)
                    }
                ),
                showTypeSelector: !isSpecificBenzodiazepine(entry.substance.id)
            )
        case .generic(var input):
            GenericDoseInputView(input: Binding(
                get: { input },
                set: { newValue in
                    input = newValue
                    entry.doseInput = .generic(newValue)
                }
            ))
        }
    }

    // Helper to check if substance is a specific opioid (not generic "opioid" category)
    private func isSpecificOpioid(_ substanceID: UUID) -> Bool {
        let specificOpioidIDs: [UUID] = [
            SubstanceIDs.heroin,
            SubstanceIDs.oxycodone,
            SubstanceIDs.fentanyl,
            SubstanceIDs.codeine,
            SubstanceIDs.tramadol,
            SubstanceIDs.morphine,
            SubstanceIDs.hydrocodone
        ]
        return specificOpioidIDs.contains(substanceID)
    }

    // Helper to check if substance is a specific benzodiazepine
    private func isSpecificBenzodiazepine(_ substanceID: UUID) -> Bool {
        let specificBenzoIDs: [UUID] = [
            SubstanceIDs.alprazolam,
            SubstanceIDs.diazepam,
            SubstanceIDs.clonazepam,
            SubstanceIDs.lorazepam
        ]
        return specificBenzoIDs.contains(substanceID)
    }

    // Helper to check if substance is a specific stimulant
    private func isSpecificStimulant(_ substanceID: UUID) -> Bool {
        let specificStimulantIDs: [UUID] = [
            SubstanceIDs.amphetamine,
            SubstanceIDs.methamphetamine,
            SubstanceIDs.adderall
        ]
        return specificStimulantIDs.contains(substanceID)
    }

    private var routePicker: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Route")
                .font(.subheadline)
                .foregroundColor(.secondary)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(entry.substance.routes, id: \.self) { route in
                        Button {
                            entry.selectedRoute = route
                        } label: {
                            Text(route.abbreviation)
                                .font(.subheadline)
                                .fontWeight(entry.selectedRoute == route ? .semibold : .regular)
                                .foregroundColor(entry.selectedRoute == route ? .white : .secondary)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 6)
                                .background(entry.selectedRoute == route ? Color.blue : Color(white: 0.15))
                                .cornerRadius(6)
                        }
                    }
                }
            }
        }
    }

    private var timePicker: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("When consumed")
                .font(.subheadline)
                .foregroundColor(.secondary)

            DatePicker(
                "",
                selection: $entry.consumedAt,
                in: ...Date(),
                displayedComponents: [.date, .hourAndMinute]
            )
            .labelsHidden()
            .tint(.blue)
        }
    }
}

// MARK: - Stimulant Dose Input View (for amphetamines specifically)

struct StimulantDoseInputView: View {
    @Binding var input: StimulantDoseInput
    var showTypeSelector: Bool = true  // Hide when specific stimulant already selected

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // Type selector (only show if not pre-selected)
            if showTypeSelector {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Type")
                        .font(.subheadline)
                        .foregroundColor(.secondary)

                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 8) {
                            ForEach(StimulantType.allCases) { type in
                                Button {
                                    input.type = type
                                } label: {
                                    Text(type.shortName)
                                        .font(.caption)
                                        .foregroundColor(input.type == type ? .white : .secondary)
                                        .padding(.horizontal, 10)
                                        .padding(.vertical, 8)
                                        .background(input.type == type ? Color.orange : Color(white: 0.15))
                                        .cornerRadius(6)
                                }
                            }
                        }
                    }
                }
            }

            // Method selector
            VStack(alignment: .leading, spacing: 8) {
                Text("Method")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                HStack(spacing: 8) {
                    ForEach(StimulantMethod.allCases) { method in
                        Button {
                            input.method = method
                        } label: {
                            Text(method.rawValue)
                                .font(.caption)
                                .foregroundColor(input.method == method ? .white : .secondary)
                                .padding(.horizontal, 10)
                                .padding(.vertical, 8)
                                .background(input.method == method ? Color.orange.opacity(0.8) : Color(white: 0.15))
                                .cornerRadius(6)
                        }
                    }
                }
            }

            // Amount
            VStack(alignment: .leading, spacing: 8) {
                Text("Amount (mg)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                HStack {
                    TextField("20", value: $input.mg, format: .number)
                        .keyboardType(.numberPad)
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .frame(width: 80)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(Color(white: 0.15))
                        .cornerRadius(8)

                    Text("mg")
                        .foregroundColor(.secondary)
                }
            }
        }
    }
}

// MARK: - Effects Results View (Full Screen)

struct EffectsResultsView: View {
    let effects: CalculatedEffects
    let onDismiss: () -> Void

    init(effects: CalculatedEffects, onDismiss: @escaping () -> Void) {
        self.effects = effects
        self.onDismiss = onDismiss
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Critical warnings at top
                if !effects.criticalWarnings.isEmpty {
                    criticalWarningsBanner
                }

                // Tabbed content
                EffectsTabsView(effects: effects)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.black)
            .navigationTitle("Effects Breakdown")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        onDismiss()
                    }
                    .foregroundColor(.blue)
                }
            }
            .preferredColorScheme(.dark)
        }
    }

    private var criticalWarningsBanner: some View {
        VStack(alignment: .leading, spacing: 8) {
            ForEach(effects.criticalWarnings, id: \.self) { warning in
                HStack(spacing: 10) {
                    Image(systemName: "exclamationmark.octagon.fill")
                        .foregroundColor(.white)
                    Text(warning)
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                }
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.red)
    }
}

// MARK: - Substance Picker Sheet

struct SubstancePickerSheet: View {
    @Environment(\.dismiss) private var dismiss
    let onSelect: (Substance) -> Void

    @State private var searchText = ""
    @State private var selectedCategory: SubstanceCategory?

    private let database = SubstanceDatabase.shared
    private let effectDB = EffectDataDatabase.shared

    private var filteredSubstances: [Substance] {
        var substances = database.substances

        // Only show substances that have effect data
        substances = substances.filter { effectDB.data(for: $0.id) != nil }

        // Filter by category if selected
        if let category = selectedCategory {
            substances = substances.filter { $0.category == category }
        }

        // Filter by search text
        if !searchText.isEmpty {
            substances = substances.filter { substance in
                substance.allNames.contains { $0.localizedCaseInsensitiveContains(searchText) }
            }
        }

        return substances.sorted { $0.name < $1.name }
    }

    private var groupedSubstances: [(SubstanceCategory, [Substance])] {
        let grouped = Dictionary(grouping: filteredSubstances) { $0.category }
        return SubstanceCategory.allCases
            .compactMap { category in
                guard let substances = grouped[category], !substances.isEmpty else { return nil }
                return (category, substances)
            }
    }

    private var availableCategories: [SubstanceCategory] {
        let categories = Set(database.substances.compactMap { substance -> SubstanceCategory? in
            effectDB.data(for: substance.id) != nil ? substance.category : nil
        })
        return SubstanceCategory.allCases.filter { categories.contains($0) }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 0, pinnedViews: [.sectionHeaders]) {
                    // Category Pills
                    categoryFilterSection

                    // Substance List
                    if selectedCategory != nil {
                        // Flat list when filtered by category
                        ForEach(filteredSubstances) { substance in
                            Button {
                                onSelect(substance)
                                dismiss()
                            } label: {
                                PickerSubstanceRow(substance: substance)
                            }
                            .buttonStyle(.plain)
                        }
                    } else {
                        // Grouped by category
                        ForEach(groupedSubstances, id: \.0) { category, substances in
                            Section {
                                ForEach(substances) { substance in
                                    Button {
                                        onSelect(substance)
                                        dismiss()
                                    } label: {
                                        PickerSubstanceRow(substance: substance)
                                    }
                                    .buttonStyle(.plain)
                                }
                            } header: {
                                categoryHeader(category)
                            }
                        }
                    }
                }
            }
            .background(Color.black)
            .navigationTitle("Select Substance")
            .navigationBarTitleDisplayMode(.inline)
            .searchable(text: $searchText, prompt: "Search substances...")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
            .preferredColorScheme(.dark)
        }
    }

    // MARK: - Category Filter Section

    private var categoryFilterSection: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                categoryPill(nil, label: "All")

                ForEach(availableCategories, id: \.self) { category in
                    categoryPill(category, label: category.rawValue)
                }
            }
            .padding(.horizontal)
            .padding(.vertical, 12)
        }
        .background(Color.black)
    }

    private func categoryPill(_ category: SubstanceCategory?, label: String) -> some View {
        let isSelected = selectedCategory == category

        return Button {
            withAnimation(.easeInOut(duration: 0.2)) {
                selectedCategory = category
            }
        } label: {
            Text(label)
                .font(.subheadline)
                .fontWeight(isSelected ? .semibold : .regular)
                .foregroundColor(isSelected ? .white : .secondary)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(isSelected ? Color.blue : Color(white: 0.15))
                .cornerRadius(20)
        }
    }

    private func categoryHeader(_ category: SubstanceCategory) -> some View {
        HStack {
            Image(systemName: category.icon)
                .foregroundColor(.blue)
            Text(category.rawValue)
                .font(.headline)
                .foregroundColor(.white)
            Spacer()
        }
        .padding(.horizontal)
        .padding(.vertical, 12)
        .background(Color.black)
    }
}

// MARK: - Picker Substance Row

struct PickerSubstanceRow: View {
    let substance: Substance

    var body: some View {
        HStack(spacing: 12) {
            // Category Icon
            ZStack {
                Circle()
                    .fill(categoryColor.opacity(0.2))
                    .frame(width: 44, height: 44)

                Image(systemName: substance.category.icon)
                    .foregroundColor(categoryColor)
            }

            // Content
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text(substance.name)
                        .font(.body)
                        .fontWeight(.medium)
                        .foregroundColor(.white)

                    if substance.hasLimitedData {
                        Image(systemName: "exclamationmark.triangle.fill")
                            .font(.caption)
                            .foregroundColor(.yellow)
                    }
                }

                if !substance.commonNames.isEmpty {
                    Text(substance.commonNames.prefix(3).joined(separator: ", "))
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .lineLimit(1)
                }
            }

            Spacer()

            // Risk Badge
            riskBadge

            Image(systemName: "plus.circle.fill")
                .font(.title2)
                .foregroundColor(.blue)
        }
        .padding()
        .background(Color(white: 0.1))
        .cornerRadius(12)
        .padding(.horizontal)
        .padding(.vertical, 4)
    }

    private var categoryColor: Color {
        switch substance.category {
        case .alcohol: return .orange
        case .cannabinoid: return .green
        case .stimulant: return .orange
        case .depressant: return .purple
        case .opioid: return .red
        case .benzodiazepine: return .indigo
        case .psychedelic: return .pink
        case .dissociative: return .cyan
        case .inhalant: return .gray
        case .empathogen: return .pink
        case .researchChemical: return .yellow
        case .anabolic: return .blue
        case .peptide: return .teal
        case .nootropic: return .mint
        case .prescription: return .white
        }
    }

    private var riskBadge: some View {
        Text(substance.riskLevel.rawValue)
            .font(.caption2)
            .fontWeight(.semibold)
            .foregroundColor(.white)
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(riskColor)
            .cornerRadius(4)
    }

    private var riskColor: Color {
        switch substance.riskLevel {
        case .low: return .green
        case .moderate: return .yellow
        case .high: return .orange
        case .veryHigh: return .red
        case .extreme: return .red
        }
    }
}

#Preview {
    SessionInputView()
}
