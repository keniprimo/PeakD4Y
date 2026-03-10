import SwiftUI

struct SubstanceDetailView: View {
    let substance: Substance

    @State private var expandedSections: Set<String> = ["overview"]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                // Header
                headerSection

                // Data Quality Warning
                if substance.hasLimitedData {
                    limitedDataWarning
                }

                // Warnings
                if !substance.warnings.isEmpty {
                    warningsSection
                }

                // Collapsible Sections
                overviewSection
                pharmacokineticsSection
                mechanismsSection
                effectsSection
                citationsSection
            }
            .padding()
        }
        .background(Color.black)
        .navigationTitle(substance.name)
        .navigationBarTitleDisplayMode(.inline)
        .preferredColorScheme(.dark)
    }

    // MARK: - Header Section

    private var headerSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                // Category Badge
                HStack(spacing: 6) {
                    Image(systemName: substance.category.icon)
                    Text(substance.category.rawValue)
                }
                .font(.caption)
                .fontWeight(.semibold)
                .foregroundColor(.white)
                .padding(.horizontal, 10)
                .padding(.vertical, 6)
                .background(Color.blue)
                .cornerRadius(6)

                // Risk Level
                Text(substance.riskLevel.rawValue)
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(riskColor)
                    .cornerRadius(6)

                // Legal Status
                if substance.legalStatus.isControlled {
                    Text(substance.legalStatus.rawValue)
                        .font(.caption)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(Color.red.opacity(0.8))
                        .cornerRadius(6)
                }
            }

            Text(substance.description)
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
    }

    private var riskColor: Color {
        switch substance.riskLevel {
        case .low: return .green
        case .moderate: return .yellow.opacity(0.8)
        case .high: return .orange
        case .veryHigh: return .red
        case .extreme: return .red
        }
    }

    // MARK: - Limited Data Warning

    private var limitedDataWarning: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: "exclamationmark.triangle.fill")
                .foregroundColor(.yellow)
                .font(.title2)

            VStack(alignment: .leading, spacing: 4) {
                Text("Limited Research Data")
                    .font(.headline)
                    .foregroundColor(.yellow)

                Text(substance.dataQuality.description)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.yellow.opacity(0.1))
        .cornerRadius(12)
    }

    // MARK: - Warnings Section

    private var warningsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "exclamationmark.triangle.fill")
                    .foregroundColor(.red)
                Text("Warnings")
                    .font(.headline)
                    .foregroundColor(.white)
            }

            VStack(alignment: .leading, spacing: 8) {
                ForEach(substance.warnings, id: \.self) { warning in
                    HStack(alignment: .top, spacing: 8) {
                        Circle()
                            .fill(Color.red)
                            .frame(width: 6, height: 6)
                            .padding(.top, 6)

                        Text(warning)
                            .font(.subheadline)
                            .foregroundColor(.white)
                    }
                }
            }
        }
        .padding()
        .background(Color.red.opacity(0.1))
        .cornerRadius(12)
    }

    // MARK: - Overview Section

    private var overviewSection: some View {
        CollapsibleSection(
            title: "Overview",
            icon: "info.circle.fill",
            isExpanded: expandedSections.contains("overview"),
            toggle: { toggleSection("overview") }
        ) {
            VStack(alignment: .leading, spacing: 16) {
                if !substance.commonNames.isEmpty {
                    infoRow(label: "Common Names", value: substance.commonNames.joined(separator: ", "))
                }

                if !substance.streetNames.isEmpty {
                    infoRow(label: "Street Names", value: substance.streetNames.joined(separator: ", "))
                }

                infoRow(label: "Legal Status", value: substance.legalStatus.rawValue)

                infoRow(label: "Routes of Administration", value: substance.routes.map { $0.rawValue }.joined(separator: ", "))

                infoRow(label: "Data Quality", value: substance.dataQuality.rawValue)
            }
        }
    }

    // MARK: - Pharmacokinetics Section

    private var pharmacokineticsSection: some View {
        CollapsibleSection(
            title: "Pharmacokinetics",
            icon: "waveform.path.ecg",
            isExpanded: expandedSections.contains("pk"),
            toggle: { toggleSection("pk") }
        ) {
            VStack(alignment: .leading, spacing: 16) {
                // Half-life
                VStack(alignment: .leading, spacing: 4) {
                    Text("Half-Life")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Text(substance.pharmacokinetics.halfLife.parentCompound.displayString)
                        .font(.body)
                        .foregroundColor(.white)

                    if let notes = substance.pharmacokinetics.halfLife.notes {
                        Text(notes)
                            .font(.caption)
                            .foregroundColor(.secondary)
                            .padding(.top, 2)
                    }
                }

                // Active Metabolites
                if !substance.pharmacokinetics.activeMetabolites.isEmpty {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Active Metabolites")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        ForEach(substance.pharmacokinetics.activeMetabolites, id: \.self) { metabolite in
                            Text("• \(metabolite)")
                                .font(.subheadline)
                                .foregroundColor(.white)
                        }
                    }
                }

                // Metabolism Pathway
                if !substance.pharmacokinetics.metabolismPathway.isEmpty {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Metabolism (CYP450 Enzymes)")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        HStack {
                            ForEach(substance.pharmacokinetics.metabolismPathway) { enzyme in
                                Text(enzyme.rawValue)
                                    .font(.caption)
                                    .fontWeight(.semibold)
                                    .foregroundColor(.white)
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 4)
                                    .background(Color.blue.opacity(0.3))
                                    .cornerRadius(4)
                            }
                        }
                    }
                }

                // Elimination
                infoRow(label: "Elimination", value: substance.pharmacokinetics.eliminationRoute.rawValue)

                // Protein Binding
                if let binding = substance.pharmacokinetics.proteinBinding {
                    infoRow(label: "Protein Binding", value: binding.displayString)
                }

                // Lipophilicity
                if let lipo = substance.pharmacokinetics.lipophilicity {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Lipophilicity")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        Text(lipo.rawValue)
                            .font(.body)
                            .foregroundColor(.white)
                        Text(lipo.description)
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }

                // Route-specific data
                routeSpecificDataSection
            }
        }
    }

    private var routeSpecificDataSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("By Route of Administration")
                .font(.subheadline)
                .fontWeight(.semibold)
                .foregroundColor(.white)

            ForEach(substance.routes) { route in
                VStack(alignment: .leading, spacing: 8) {
                    Text(route.rawValue)
                        .font(.caption)
                        .fontWeight(.semibold)
                        .foregroundColor(.blue)

                    HStack(spacing: 16) {
                        if let bio = substance.pharmacokinetics.bioavailabilityByRoute[route] {
                            miniInfoBox(label: "Bioavailability", value: bio.displayString)
                        }
                        if let onset = substance.pharmacokinetics.onsetByRoute[route] {
                            miniInfoBox(label: "Onset", value: onset.displayString)
                        }
                        if let peak = substance.pharmacokinetics.peakByRoute[route] {
                            miniInfoBox(label: "Peak", value: peak.displayString)
                        }
                        if let duration = substance.pharmacokinetics.durationByRoute[route] {
                            miniInfoBox(label: "Duration", value: duration.displayString)
                        }
                    }
                }
                .padding()
                .background(Color(white: 0.08))
                .cornerRadius(8)
            }
        }
    }

    private func miniInfoBox(label: String, value: String) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(label)
                .font(.caption2)
                .foregroundColor(.secondary)
            Text(value)
                .font(.caption)
                .fontWeight(.medium)
                .foregroundColor(.white)
        }
    }

    // MARK: - Mechanisms Section

    private var mechanismsSection: some View {
        CollapsibleSection(
            title: "Mechanism of Action",
            icon: "brain.head.profile",
            isExpanded: expandedSections.contains("mechanisms"),
            toggle: { toggleSection("mechanisms") }
        ) {
            VStack(alignment: .leading, spacing: 12) {
                ForEach(substance.mechanisms, id: \.system) { mechanism in
                    VStack(alignment: .leading, spacing: 4) {
                        HStack {
                            Text(mechanism.system.rawValue)
                                .font(.subheadline)
                                .fontWeight(.semibold)
                                .foregroundColor(.white)

                            Text(mechanism.action.rawValue)
                                .font(.caption)
                                .foregroundColor(.blue)
                                .padding(.horizontal, 6)
                                .padding(.vertical, 2)
                                .background(Color.blue.opacity(0.2))
                                .cornerRadius(4)
                        }

                        if !mechanism.description.isEmpty {
                            Text(mechanism.description)
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                    .padding()
                    .background(Color(white: 0.08))
                    .cornerRadius(8)
                }

                // Neurotransmitter Systems
                if !substance.neurotransmitters.isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Neurotransmitter Systems Affected")
                            .font(.caption)
                            .foregroundColor(.secondary)

                        FlowLayout(spacing: 6) {
                            ForEach(substance.neurotransmitters) { nt in
                                Text(nt.rawValue)
                                    .font(.caption)
                                    .foregroundColor(.white)
                                    .padding(.horizontal, 10)
                                    .padding(.vertical, 6)
                                    .background(Color.purple.opacity(0.3))
                                    .cornerRadius(6)
                            }
                        }
                    }
                }
            }
        }
    }

    // MARK: - Effects Section

    private var effectsSection: some View {
        CollapsibleSection(
            title: "Effects",
            icon: "sparkles",
            isExpanded: expandedSections.contains("effects"),
            toggle: { toggleSection("effects") }
        ) {
            VStack(alignment: .leading, spacing: 16) {
                if !substance.effects.desiredEffects.isEmpty {
                    effectsList(title: "Reported Effects", items: substance.effects.desiredEffects, color: .green)
                }

                if !substance.effects.sideEffects.isEmpty {
                    effectsList(title: "Side Effects", items: substance.effects.sideEffects, color: .yellow)
                }

                if !substance.effects.comedownEffects.isEmpty {
                    effectsList(title: "Comedown / After Effects", items: substance.effects.comedownEffects, color: .orange)
                }

                if !substance.effects.overdoseSymptoms.isEmpty {
                    effectsList(title: "Overdose Symptoms", items: substance.effects.overdoseSymptoms, color: .red)
                }
            }
        }
    }

    private func effectsList(title: String, items: [String], color: Color) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.subheadline)
                .fontWeight(.semibold)
                .foregroundColor(color)

            ForEach(items, id: \.self) { item in
                HStack(alignment: .top, spacing: 8) {
                    Circle()
                        .fill(color)
                        .frame(width: 6, height: 6)
                        .padding(.top, 6)

                    Text(item)
                        .font(.subheadline)
                        .foregroundColor(.white)
                }
            }
        }
    }

    // MARK: - Citations Section

    private var citationsSection: some View {
        CollapsibleSection(
            title: "Research Citations",
            icon: "book.fill",
            isExpanded: expandedSections.contains("citations"),
            toggle: { toggleSection("citations") }
        ) {
            VStack(alignment: .leading, spacing: 12) {
                ForEach(substance.citations) { citation in
                    VStack(alignment: .leading, spacing: 4) {
                        Text(citation.title)
                            .font(.subheadline)
                            .foregroundColor(.white)

                        Text(citation.shortCitation)
                            .font(.caption)
                            .foregroundColor(.secondary)

                        if let url = citation.bestURL {
                            Link(destination: url) {
                                HStack {
                                    Text("View Source")
                                    Image(systemName: "arrow.up.right.square")
                                }
                                .font(.caption)
                                .foregroundColor(.blue)
                            }
                        }
                    }
                    .padding()
                    .background(Color(white: 0.08))
                    .cornerRadius(8)
                }
            }
        }
    }

    // MARK: - Helpers

    private func infoRow(label: String, value: String) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(label)
                .font(.caption)
                .foregroundColor(.secondary)
            Text(value)
                .font(.body)
                .foregroundColor(.white)
        }
    }

    private func toggleSection(_ id: String) {
        withAnimation(.easeInOut(duration: 0.2)) {
            if expandedSections.contains(id) {
                expandedSections.remove(id)
            } else {
                expandedSections.insert(id)
            }
        }
    }
}

// MARK: - Collapsible Section

struct CollapsibleSection<Content: View>: View {
    let title: String
    let icon: String
    let isExpanded: Bool
    let toggle: () -> Void
    @ViewBuilder let content: () -> Content

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Button(action: toggle) {
                HStack {
                    Image(systemName: icon)
                        .foregroundColor(.blue)
                    Text(title)
                        .font(.headline)
                        .foregroundColor(.white)
                    Spacer()
                    Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                        .foregroundColor(.secondary)
                }
                .padding()
                .background(Color(white: 0.1))
            }
            .buttonStyle(.plain)

            if isExpanded {
                content()
                    .padding()
                    .background(Color(white: 0.08))
            }
        }
        .cornerRadius(12)
    }
}

#Preview {
    NavigationStack {
        SubstanceDetailView(substance: SubstanceDatabase.shared.substances.first!)
    }
}
