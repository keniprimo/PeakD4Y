import SwiftUI

struct SubstanceListView: View {
    @State private var searchText = ""
    @State private var selectedCategory: SubstanceCategory?
    @State private var showingFilters = false

    private var database = SubstanceDatabase.shared

    private var filteredSubstances: [Substance] {
        var results = database.substances

        if let category = selectedCategory {
            results = results.filter { $0.category == category }
        }

        if !searchText.isEmpty {
            results = results.filter { substance in
                substance.allNames.contains { name in
                    name.localizedCaseInsensitiveContains(searchText)
                }
            }
        }

        return results.sorted { $0.name < $1.name }
    }

    private var groupedSubstances: [(SubstanceCategory, [Substance])] {
        let grouped = Dictionary(grouping: filteredSubstances) { $0.category }
        return SubstanceCategory.allCases
            .compactMap { category in
                guard let substances = grouped[category], !substances.isEmpty else { return nil }
                return (category, substances)
            }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(spacing: 0, pinnedViews: [.sectionHeaders]) {
                    // Category Pills
                    categoryFilterSection

                    // Substance List
                    if selectedCategory != nil {
                        // Flat list when filtered
                        ForEach(filteredSubstances) { substance in
                            NavigationLink(destination: SubstanceDetailView(substance: substance)) {
                                SubstanceRow(substance: substance)
                            }
                            .buttonStyle(.plain)
                        }
                    } else {
                        // Grouped by category
                        ForEach(groupedSubstances, id: \.0) { category, substances in
                            Section {
                                ForEach(substances) { substance in
                                    NavigationLink(destination: SubstanceDetailView(substance: substance)) {
                                        SubstanceRow(substance: substance)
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
            .navigationTitle("Substances")
            .searchable(text: $searchText, prompt: "Search substances...")
            .preferredColorScheme(.dark)
        }
    }

    // MARK: - Category Filter Section

    private var categoryFilterSection: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                categoryPill(nil, label: "All")

                ForEach(SubstanceCategory.allCases) { category in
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

// MARK: - Substance Row

struct SubstanceRow: View {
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

            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundColor(.secondary)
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
    SubstanceListView()
}
