import SwiftUI

// MARK: - Combined Effects Tabs View
/// Tabs showing combined substance effects for sleep, brain, body, and long-term

struct CombinedEffectsTabsView: View {
    let timeline: SessionTimeline
    @State private var selectedTab = 0

    var body: some View {
        VStack(spacing: 0) {
            // Tab selector
            HStack(spacing: 0) {
                CombinedTabButton(title: "Sleep", icon: "moon.fill", isSelected: selectedTab == 0) {
                    selectedTab = 0
                }
                CombinedTabButton(title: "Brain", icon: "brain.head.profile", isSelected: selectedTab == 1) {
                    selectedTab = 1
                }
                CombinedTabButton(title: "Body", icon: "heart.fill", isSelected: selectedTab == 2) {
                    selectedTab = 2
                }
                CombinedTabButton(title: "Long-term", icon: "calendar", isSelected: selectedTab == 3) {
                    selectedTab = 3
                }
            }
            .padding(.horizontal)

            // Tab content
            TabView(selection: $selectedTab) {
                CombinedSleepTab(
                    impact: timeline.combinedSleepImpact,
                    substanceTimelines: timeline.substanceTimelines
                )
                .tag(0)

                CombinedBrainTab(
                    impact: timeline.combinedBrainImpact,
                    serotonergicProfile: timeline.serotonergicProfile,
                    substanceTimelines: timeline.substanceTimelines
                )
                .tag(1)

                CombinedBodyTab(
                    impact: timeline.combinedBodyImpact,
                    bodyLoadCurve: timeline.bodyLoadCurve,
                    interactionZones: timeline.interactionZones
                )
                .tag(2)

                CombinedLongTermTab(
                    impact: timeline.combinedLongTermImpact,
                    substanceTimelines: timeline.substanceTimelines
                )
                .tag(3)
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
        }
        .background(Color.black)
    }
}

struct CombinedTabButton: View {
    let title: String
    let icon: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 4) {
                Image(systemName: icon)
                    .font(.system(size: 16))

                Text(title)
                    .font(.system(size: 10))
            }
            .foregroundColor(isSelected ? .blue : .secondary)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 8)
            .background(isSelected ? Color.blue.opacity(0.15) : Color.clear)
            .cornerRadius(8)
        }
    }
}

// MARK: - Combined Sleep Tab

struct CombinedSleepTab: View {
    let impact: CombinedSleepImpact
    let substanceTimelines: [SubstanceTimeline]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                // Header
                HStack {
                    Image(systemName: "moon.fill")
                        .foregroundColor(.purple)
                        .font(.title2)

                    Text("Sleep Impact")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                }
                .padding(.horizontal)

                // Combined impact card
                VStack(alignment: .leading, spacing: 12) {
                    Text("Combined Effects")
                        .font(.headline)
                        .foregroundColor(.white)

                    // Quality reduction
                    HStack {
                        Text("Sleep Quality Reduction")
                            .foregroundColor(.secondary)
                        Spacer()
                        Text("-\(impact.worstQualityReductionPercent)%")
                            .fontWeight(.semibold)
                            .foregroundColor(qualityColor)
                    }

                    // REM suppression
                    HStack {
                        Text("REM Sleep Suppression")
                            .foregroundColor(.secondary)
                        Spacer()
                        Text("-\(impact.worstREMSuppressionPercent)%")
                            .fontWeight(.semibold)
                            .foregroundColor(.orange)
                    }

                    // Recovery nights
                    HStack {
                        Text("Recovery Nights")
                            .foregroundColor(.secondary)
                        Spacer()
                        Text("\(impact.totalRecoveryNights) nights")
                            .fontWeight(.semibold)
                            .foregroundColor(.blue)
                    }

                    Divider().background(Color.gray.opacity(0.5))

                    // Dominant substance
                    if !impact.dominantSubstance.isEmpty {
                        HStack {
                            Image(systemName: "arrow.right.circle.fill")
                                .foregroundColor(.yellow)
                            Text("Primary sleep disruptor: \(impact.dominantSubstance)")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }

                    // Stimulant overlap warning
                    if impact.stimulantResidualOverlapsSleep {
                        HStack(alignment: .top, spacing: 8) {
                            Image(systemName: "exclamationmark.triangle.fill")
                                .foregroundColor(.orange)

                            Text("Stimulant effects may still be active at typical sleep time. Expect delayed sleep onset.")
                                .font(.caption)
                                .foregroundColor(.orange)
                        }
                        .padding()
                        .background(Color.orange.opacity(0.15))
                        .cornerRadius(8)
                    }

                    // Compounding note
                    if let note = impact.compoundingNote {
                        HStack(alignment: .top, spacing: 8) {
                            Image(systemName: "info.circle.fill")
                                .foregroundColor(.blue)

                            Text(note)
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                }
                .padding()
                .background(Color(white: 0.12))
                .cornerRadius(12)
                .padding(.horizontal)

                // Per-substance breakdown
                if substanceTimelines.count > 1 {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Per-Substance Sleep Impact")
                            .font(.headline)
                            .foregroundColor(.white)
                            .padding(.horizontal)

                        ForEach(substanceTimelines) { timeline in
                            if let effectData = EffectDataDatabase.shared.data(for: timeline.substanceID) {
                                SubstanceSleepRow(
                                    name: timeline.substanceName,
                                    sleepImpact: effectData.sleepImpact
                                )
                            }
                        }
                    }
                }

                Spacer()
            }
            .padding(.vertical)
        }
    }

    var qualityColor: Color {
        if impact.worstQualityReductionPercent >= 40 {
            return .red
        } else if impact.worstQualityReductionPercent >= 25 {
            return .orange
        } else {
            return .yellow
        }
    }
}

struct SubstanceSleepRow: View {
    let name: String
    let sleepImpact: SleepImpact

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(name)
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundColor(.white)

            HStack {
                Text("Quality: -\(Int(sleepImpact.qualityReduction.max))%")
                    .font(.caption)
                    .foregroundColor(.secondary)

                Text("•")
                    .foregroundColor(.secondary)

                Text("REM: -\(Int(sleepImpact.remSuppression.max))%")
                    .font(.caption)
                    .foregroundColor(.secondary)

                Text("•")
                    .foregroundColor(.secondary)

                Text("Recovery: \(sleepImpact.recoveryNights) nights")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .padding()
        .background(Color(white: 0.1))
        .cornerRadius(8)
        .padding(.horizontal)
    }
}

// MARK: - Combined Brain Tab

struct CombinedBrainTab: View {
    let impact: CombinedBrainImpact
    let serotonergicProfile: SerotonergicLoadProfile
    let substanceTimelines: [SubstanceTimeline]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                // Header
                HStack {
                    Image(systemName: "brain.head.profile")
                        .foregroundColor(.pink)
                        .font(.title2)

                    Text("Neurochemistry")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                }
                .padding(.horizontal)

                // Serotonin danger warning
                if serotonergicProfile.dangerThresholdCrossed {
                    HStack(alignment: .top, spacing: 12) {
                        Image(systemName: "exclamationmark.octagon.fill")
                            .foregroundColor(.red)
                            .font(.title2)

                        VStack(alignment: .leading, spacing: 4) {
                            Text("SEROTONIN SYNDROME RISK")
                                .font(.headline)
                                .fontWeight(.bold)
                                .foregroundColor(.red)

                            Text("Combined serotonergic load exceeds danger threshold during this session.")
                                .font(.caption)
                                .foregroundColor(.secondary)

                            if let window = serotonergicProfile.dangerWindow {
                                Text("Risk window: \(formatTimeRange(window))")
                                    .font(.caption)
                                    .foregroundColor(.red)
                            }

                            Text("Watch for: hyperthermia, rapid heart rate, muscle rigidity, confusion, agitation. Seek emergency care if symptoms appear.")
                                .font(.caption)
                                .foregroundColor(.orange)
                        }
                    }
                    .padding()
                    .background(Color.red.opacity(0.2))
                    .cornerRadius(12)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.red, lineWidth: 2)
                    )
                    .padding(.horizontal)
                }

                // Neurotransmitter load
                VStack(alignment: .leading, spacing: 12) {
                    Text("Total Neurotransmitter Load")
                        .font(.headline)
                        .foregroundColor(.white)

                    ForEach(sortedNeurotransmitters, id: \.0) { system, load in
                        NeurotransmitterLoadRow(
                            system: system,
                            load: load
                        )
                    }
                }
                .padding()
                .background(Color(white: 0.12))
                .cornerRadius(12)
                .padding(.horizontal)

                // Depletion risks
                if !impact.depletionRisks.isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Depletion Risks")
                            .font(.headline)
                            .foregroundColor(.white)

                        ForEach(impact.depletionRisks, id: \.self) { risk in
                            HStack(alignment: .top, spacing: 8) {
                                Image(systemName: "arrow.down.circle.fill")
                                    .foregroundColor(.orange)
                                    .font(.caption)

                                Text(risk)
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                        }
                    }
                    .padding()
                    .background(Color(white: 0.12))
                    .cornerRadius(12)
                    .padding(.horizontal)
                }

                // Crash timing
                VStack(alignment: .leading, spacing: 8) {
                    Text("Recovery Timeline")
                        .font(.headline)
                        .foregroundColor(.white)

                    HStack {
                        Text("Last substance clears:")
                            .foregroundColor(.secondary)
                        Spacer()
                        Text(formatTime(impact.lastSubstanceClearTime))
                            .fontWeight(.medium)
                            .foregroundColor(.white)
                    }

                    if let crashNote = impact.crashNote {
                        HStack(alignment: .top, spacing: 8) {
                            Image(systemName: "exclamationmark.triangle.fill")
                                .foregroundColor(.yellow)

                            Text(crashNote)
                                .font(.caption)
                                .foregroundColor(.yellow)
                        }
                        .padding(.top, 8)
                    }
                }
                .padding()
                .background(Color(white: 0.12))
                .cornerRadius(12)
                .padding(.horizontal)

                Spacer()
            }
            .padding(.vertical)
        }
    }

    var sortedNeurotransmitters: [(NeurotransmitterSystem, Double)] {
        impact.totalNeurotransmitterLoad
            .sorted { $0.value > $1.value }
            .filter { $0.value > 0.1 }
    }

    func formatTime(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .none
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }

    func formatTimeRange(_ range: ClosedRange<Date>) -> String {
        "\(formatTime(range.lowerBound)) - \(formatTime(range.upperBound))"
    }
}

struct NeurotransmitterLoadRow: View {
    let system: NeurotransmitterSystem
    let load: Double

    var body: some View {
        HStack {
            Text(system.rawValue)
                .font(.subheadline)
                .foregroundColor(.white)

            Spacer()

            // Load bar
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    Rectangle()
                        .fill(Color(white: 0.2))
                        .frame(height: 8)
                        .cornerRadius(4)

                    Rectangle()
                        .fill(loadColor)
                        .frame(width: geometry.size.width * min(load, 2) / 2, height: 8)
                        .cornerRadius(4)
                }
            }
            .frame(width: 100, height: 8)

            Text(String(format: "%.1fx", load))
                .font(.caption)
                .foregroundColor(loadColor)
                .frame(width: 40, alignment: .trailing)
        }
    }

    var loadColor: Color {
        if load >= 1.5 {
            return .red
        } else if load >= 1.0 {
            return .orange
        } else if load >= 0.5 {
            return .yellow
        } else {
            return .green
        }
    }
}

// MARK: - Combined Body Tab

struct CombinedBodyTab: View {
    let impact: CombinedBodyImpact
    let bodyLoadCurve: BodyLoadCurve
    let interactionZones: [InteractionZone]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                // Header
                HStack {
                    Image(systemName: "heart.fill")
                        .foregroundColor(.red)
                        .font(.title2)

                    Text("Body Impact")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                }
                .padding(.horizontal)

                // Cardiovascular stress
                VStack(alignment: .leading, spacing: 12) {
                    Text("Cardiovascular Stress")
                        .font(.headline)
                        .foregroundColor(.white)

                    HStack {
                        Text("Peak Stress Level")
                            .foregroundColor(.secondary)
                        Spacer()
                        Text(String(format: "%.1fx baseline", impact.peakCardiovascularStress))
                            .fontWeight(.semibold)
                            .foregroundColor(cardiovascularColor)
                    }

                    if let peakTime = impact.peakCardiovascularTime {
                        HStack {
                            Text("Peak Time")
                                .foregroundColor(.secondary)
                            Spacer()
                            Text(formatTime(peakTime))
                                .fontWeight(.medium)
                                .foregroundColor(.white)
                        }
                    }

                    if impact.peakCardiovascularStress > 1.5 {
                        HStack(alignment: .top, spacing: 8) {
                            Image(systemName: "exclamationmark.triangle.fill")
                                .foregroundColor(.orange)

                            Text("Elevated cardiovascular strain. Monitor for chest pain, extreme shortness of breath, or irregular heartbeat.")
                                .font(.caption)
                                .foregroundColor(.orange)
                        }
                        .padding(.top, 4)
                    }
                }
                .padding()
                .background(Color(white: 0.12))
                .cornerRadius(12)
                .padding(.horizontal)

                // Temperature/thermal risk
                if impact.peakThermalLoad > 0.5 {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Image(systemName: "thermometer.high")
                                .foregroundColor(.orange)
                            Text("Temperature Risk")
                                .font(.headline)
                                .foregroundColor(.white)
                        }

                        Text(String(format: "Peak thermal load: %.1fx", impact.peakThermalLoad))
                            .foregroundColor(.secondary)

                        if impact.compoundedTemperatureRisk {
                            HStack(alignment: .top, spacing: 8) {
                                Image(systemName: "exclamationmark.triangle.fill")
                                    .foregroundColor(.red)

                                VStack(alignment: .leading, spacing: 4) {
                                    Text("COMPOUNDED HYPERTHERMIA RISK")
                                        .font(.caption)
                                        .fontWeight(.bold)
                                        .foregroundColor(.red)

                                    Text("Multiple substances elevating body temperature simultaneously. Stay cool, avoid hot environments, and monitor temperature.")
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }
                            }
                        }
                    }
                    .padding()
                    .background(Color(white: 0.12))
                    .cornerRadius(12)
                    .padding(.horizontal)
                }

                // Hydration
                if !impact.dehydratingSubstances.isEmpty {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Image(systemName: "drop.fill")
                                .foregroundColor(.blue)
                            Text("Hydration")
                                .font(.headline)
                                .foregroundColor(.white)
                        }

                        Text("Dehydrating substances: \(impact.dehydratingSubstances.joined(separator: ", "))")
                            .font(.caption)
                            .foregroundColor(.secondary)

                        if impact.compoundedDehydrationRisk {
                            HStack(alignment: .top, spacing: 8) {
                                Image(systemName: "exclamationmark.triangle.fill")
                                    .foregroundColor(.yellow)

                                Text("Multiple dehydrating substances — increased fluid loss. Stay hydrated, but avoid overhydration with MDMA (aim for ~500ml/hour maximum during activity).")
                                    .font(.caption)
                                    .foregroundColor(.yellow)
                            }
                        }
                    }
                    .padding()
                    .background(Color(white: 0.12))
                    .cornerRadius(12)
                    .padding(.horizontal)
                }

                // Recovery window
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Image(systemName: "arrow.down.heart.fill")
                            .foregroundColor(.purple)
                        Text("Hardest Recovery Window")
                            .font(.headline)
                            .foregroundColor(.white)
                    }

                    Text(formatTimeRange(impact.hardestRecoveryWindow))
                        .fontWeight(.medium)
                        .foregroundColor(.white)

                    Text("This is when your body will be under the most stress from coming down. Plan to rest during this period.")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                .padding()
                .background(Color(white: 0.12))
                .cornerRadius(12)
                .padding(.horizontal)

                Spacer()
            }
            .padding(.vertical)
        }
    }

    var cardiovascularColor: Color {
        if impact.peakCardiovascularStress >= 2.0 {
            return .red
        } else if impact.peakCardiovascularStress >= 1.5 {
            return .orange
        } else {
            return .yellow
        }
    }

    func formatTime(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }

    func formatTimeRange(_ range: ClosedRange<Date>) -> String {
        "\(formatTime(range.lowerBound)) - \(formatTime(range.upperBound))"
    }
}

// MARK: - Combined Long-Term Tab

struct CombinedLongTermTab: View {
    let impact: CombinedLongTermImpact
    let substanceTimelines: [SubstanceTimeline]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                // Header
                HStack {
                    Image(systemName: "calendar")
                        .foregroundColor(.green)
                        .font(.title2)

                    Text("Long-Term Effects")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                }
                .padding(.horizontal)

                // Recovery timeline
                VStack(alignment: .leading, spacing: 12) {
                    Text("Neurochemical Recovery")
                        .font(.headline)
                        .foregroundColor(.white)

                    HStack {
                        Text("Estimated Recovery Time")
                            .foregroundColor(.secondary)
                        Spacer()
                        Text("\(impact.longestRecoveryWeeks) weeks")
                            .fontWeight(.semibold)
                            .foregroundColor(.blue)
                    }

                    if let reason = impact.recoveryExtensionReason {
                        HStack(alignment: .top, spacing: 8) {
                            Image(systemName: "info.circle.fill")
                                .foregroundColor(.blue)

                            Text(reason)
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }

                    // Recovery timeline visualization
                    RecoveryTimelineBar(weeks: impact.longestRecoveryWeeks)
                }
                .padding()
                .background(Color(white: 0.12))
                .cornerRadius(12)
                .padding(.horizontal)

                // Neurotoxicity risks
                if !impact.neurotoxicityRisks.isEmpty {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Image(systemName: "exclamationmark.triangle.fill")
                                .foregroundColor(.red)
                            Text("Neurotoxicity Risks")
                                .font(.headline)
                                .foregroundColor(.white)
                        }

                        ForEach(impact.neurotoxicityRisks, id: \.self) { risk in
                            HStack(alignment: .top, spacing: 8) {
                                Image(systemName: "xmark.circle.fill")
                                    .foregroundColor(.red)
                                    .font(.caption)

                                Text(risk)
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                        }

                        Text("Consider antioxidant supplementation (NAC, ALA, vitamin C) and adequate rest between uses.")
                            .font(.caption)
                            .foregroundColor(.blue)
                            .padding(.top, 4)
                    }
                    .padding()
                    .background(Color.red.opacity(0.1))
                    .cornerRadius(12)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.red.opacity(0.5), lineWidth: 1)
                    )
                    .padding(.horizontal)
                }

                // Per-substance long-term effects
                VStack(alignment: .leading, spacing: 12) {
                    Text("Per-Substance Recovery")
                        .font(.headline)
                        .foregroundColor(.white)

                    ForEach(substanceTimelines) { timeline in
                        if let effectData = EffectDataDatabase.shared.data(for: timeline.substanceID) {
                            SubstanceLongTermRow(
                                name: timeline.substanceName,
                                effects: effectData.longTermEffects
                            )
                        }
                    }
                }
                .padding()
                .background(Color(white: 0.12))
                .cornerRadius(12)
                .padding(.horizontal)

                Spacer()
            }
            .padding(.vertical)
        }
    }
}

struct RecoveryTimelineBar: View {
    let weeks: Int

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text("Now")
                    .font(.system(size: 9))
                    .foregroundColor(.secondary)

                Spacer()

                Text("Full recovery")
                    .font(.system(size: 9))
                    .foregroundColor(.green)
            }

            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    // Background
                    Rectangle()
                        .fill(Color(white: 0.2))
                        .frame(height: 8)
                        .cornerRadius(4)

                    // Progress gradient
                    LinearGradient(
                        colors: [.red, .orange, .yellow, .green],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                    .frame(height: 8)
                    .cornerRadius(4)

                    // Week markers
                    ForEach(0..<weeks + 1, id: \.self) { week in
                        let position = geometry.size.width * Double(week) / Double(weeks)
                        Rectangle()
                            .fill(Color.white.opacity(0.5))
                            .frame(width: 1, height: 12)
                            .offset(x: position, y: -2)
                    }
                }
            }
            .frame(height: 8)

            // Week labels
            HStack {
                ForEach(Array(stride(from: 0, through: weeks, by: max(1, weeks / 4))), id: \.self) { week in
                    Text("W\(week)")
                        .font(.system(size: 8))
                        .foregroundColor(.secondary)
                    if week < weeks {
                        Spacer()
                    }
                }
            }
        }
    }
}

struct SubstanceLongTermRow: View {
    let name: String
    let effects: LongTermEffects

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(name)
                .font(.subheadline)
                .fontWeight(.medium)
                .foregroundColor(.white)

            HStack {
                Text("Tolerance: \(effects.toleranceBuildup.developmentRate.rawValue)")
                    .font(.caption)
                    .foregroundColor(.secondary)

                Text("•")
                    .foregroundColor(.secondary)

                Text("Dependence: \(effects.dependenceRisk.psychologicalDependence.rawValue)")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Text("Recovery: \(effects.recoveryTimeline.neurochemicalRecoveryWeeks) weeks")
                .font(.caption)
                .foregroundColor(.blue)
        }
        .padding()
        .background(Color(white: 0.1))
        .cornerRadius(8)
    }
}

// MARK: - Preview

#Preview {
    CombinedEffectsTabsView(timeline: .empty)
        .preferredColorScheme(.dark)
}
