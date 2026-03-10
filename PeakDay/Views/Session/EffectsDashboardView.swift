import SwiftUI

struct EffectsDashboardView: View {
    let effects: CalculatedEffects
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    // Critical warnings (if any)
                    if !effects.criticalWarnings.isEmpty || effects.combinationRisk != nil {
                        criticalWarningsSection
                    }

                    // Current phase banner
                    currentPhaseBanner

                    // Sleep Impact
                    sleepImpactSection

                    // Brain Activity & Neurochemistry
                    neurochemistrySection

                    // Cognitive Impact
                    cognitiveImpactSection

                    // Long-Term Effects
                    longTermSection

                    // Body Timeline
                    bodyTimelineSection

                    // Combination Interactions
                    if !effects.interactions.isEmpty {
                        interactionsSection
                    }

                    // Persistent disclaimer
                    disclaimerFooter
                }
                .padding()
            }
            .background(Color.black)
            .navigationTitle("Effects Breakdown")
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

    // MARK: - Critical Warnings

    private var criticalWarningsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            ForEach(effects.criticalWarnings, id: \.self) { warning in
                HStack(alignment: .top, spacing: 12) {
                    Image(systemName: "exclamationmark.octagon.fill")
                        .foregroundColor(.red)
                        .font(.title2)

                    Text(warning)
                        .font(.headline)
                        .foregroundColor(.white)
                }
            }

            if let risk = effects.combinationRisk {
                HStack {
                    Text("Combination Risk Level:")
                        .foregroundColor(.white)
                    Text(risk.rawValue)
                        .fontWeight(.bold)
                        .foregroundColor(riskColor(for: risk))
                }
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.red.opacity(0.2))
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.red, lineWidth: 2)
        )
    }

    // MARK: - Current Phase Banner

    private var currentPhaseBanner: some View {
        VStack(spacing: 12) {
            HStack {
                Image(systemName: effects.currentPhase.icon)
                    .font(.title)
                    .foregroundColor(.blue)

                VStack(alignment: .leading) {
                    Text("Current Phase")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Text(effects.currentPhase.rawValue)
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                }

                Spacer()

                if let endTime = effects.phaseEndTime {
                    VStack(alignment: .trailing) {
                        Text("Until")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        Text(endTime, style: .relative)
                            .font(.subheadline)
                            .foregroundColor(.white)
                    }
                }
            }

            Text(effects.currentPhase.description)
                .font(.subheadline)
                .foregroundColor(.secondary)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding()
        .background(Color(white: 0.1))
        .cornerRadius(12)
    }

    // MARK: - Sleep Impact Section

    private var sleepImpactSection: some View {
        EffectSection(
            icon: "moon.zzz.fill",
            title: "Sleep Impact",
            iconColor: .purple
        ) {
            VStack(alignment: .leading, spacing: 16) {
                // Quality reduction
                MetricRow(
                    label: "Sleep Quality Reduction",
                    value: "\(effects.sleepImpact.qualityReductionPercent.lowerBound)-\(effects.sleepImpact.qualityReductionPercent.upperBound)%",
                    severity: severityFromPercent(effects.sleepImpact.qualityReductionPercent.upperBound)
                )

                // REM suppression
                MetricRow(
                    label: "REM Sleep Suppression",
                    value: "\(effects.sleepImpact.remSuppressionPercent.lowerBound)-\(effects.sleepImpact.remSuppressionPercent.upperBound)%",
                    severity: severityFromPercent(effects.sleepImpact.remSuppressionPercent.upperBound)
                )

                // Onset delay
                InfoRow(label: "Sleep Onset", value: effects.sleepImpact.onsetDelayDescription)

                // Affected hours
                if effects.sleepImpact.affectedHours.upperBound > 0 {
                    InfoRow(
                        label: "Hours Affected",
                        value: "\(effects.sleepImpact.affectedHours.lowerBound)-\(effects.sleepImpact.affectedHours.upperBound) hours"
                    )
                }

                // Recovery
                InfoRow(
                    label: "Recovery Time",
                    value: "\(effects.sleepImpact.recoveryNights) night(s) to normalize"
                )

                // Rebound effects
                if !effects.sleepImpact.reboundEffects.isEmpty {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Rebound Effects")
                            .font(.caption)
                            .foregroundColor(.secondary)

                        ForEach(effects.sleepImpact.reboundEffects, id: \.self) { effect in
                            HStack(alignment: .top, spacing: 6) {
                                Text("•")
                                    .foregroundColor(.purple)
                                Text(effect)
                                    .font(.subheadline)
                                    .foregroundColor(.white)
                            }
                        }
                    }
                }

                // Summary
                Text(effects.sleepImpact.summary)
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .foregroundColor(.purple)
                    .padding(.top, 4)
            }
        }
    }

    // MARK: - Neurochemistry Section

    private var neurochemistrySection: some View {
        EffectSection(
            icon: "brain.head.profile",
            title: "Brain Activity & Neurochemistry",
            iconColor: .pink
        ) {
            VStack(alignment: .leading, spacing: 16) {
                // Affected systems
                ForEach(effects.neurochemistry.affectedSystems, id: \.system.rawValue) { item in
                    VStack(alignment: .leading, spacing: 4) {
                        HStack {
                            Text(item.system.rawValue)
                                .font(.subheadline)
                                .fontWeight(.semibold)
                                .foregroundColor(.white)

                            Text(item.action)
                                .font(.caption)
                                .foregroundColor(.pink)
                                .padding(.horizontal, 6)
                                .padding(.vertical, 2)
                                .background(Color.pink.opacity(0.2))
                                .cornerRadius(4)
                        }

                        if !item.description.isEmpty {
                            Text(item.description)
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                    .padding(.vertical, 4)
                }

                // Rebound/crash
                if effects.neurochemistry.reboundExpected {
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Image(systemName: "arrow.down.circle.fill")
                                .foregroundColor(.orange)
                            Text("Rebound/Crash Expected")
                                .font(.subheadline)
                                .fontWeight(.semibold)
                                .foregroundColor(.orange)
                        }

                        if let onset = effects.neurochemistry.reboundOnset {
                            InfoRow(label: "Onset", value: onset)
                        }
                        if let duration = effects.neurochemistry.reboundDuration {
                            InfoRow(label: "Duration", value: duration)
                        }
                    }
                    .padding()
                    .background(Color.orange.opacity(0.1))
                    .cornerRadius(8)
                }

                // Depletion risks
                if !effects.neurochemistry.depletionRisk.isEmpty {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Depletion Warnings")
                            .font(.caption)
                            .foregroundColor(.secondary)

                        ForEach(effects.neurochemistry.depletionRisk, id: \.self) { risk in
                            HStack(alignment: .top, spacing: 6) {
                                Image(systemName: "exclamationmark.triangle.fill")
                                    .foregroundColor(.yellow)
                                    .font(.caption)
                                Text(risk)
                                    .font(.subheadline)
                                    .foregroundColor(.white)
                            }
                        }
                    }
                }
            }
        }
    }

    // MARK: - Cognitive Impact Section

    private var cognitiveImpactSection: some View {
        EffectSection(
            icon: "lightbulb.fill",
            title: "Cognitive Impact",
            iconColor: .yellow
        ) {
            VStack(alignment: .leading, spacing: 16) {
                // Impairment duration
                InfoRow(label: "Impairment Duration", value: effects.cognitiveImpact.impairmentDuration)

                // Affected domains
                if !effects.cognitiveImpact.affectedDomains.isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Affected Domains")
                            .font(.caption)
                            .foregroundColor(.secondary)

                        ForEach(effects.cognitiveImpact.affectedDomains) { domain in
                            HStack {
                                Text(domain.name)
                                    .font(.subheadline)
                                    .foregroundColor(.white)

                                Spacer()

                                Text(domain.impairmentLevel.rawValue)
                                    .font(.caption)
                                    .fontWeight(.semibold)
                                    .foregroundColor(.white)
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 4)
                                    .background(impairmentColor(domain.impairmentLevel))
                                    .cornerRadius(4)
                            }
                        }
                    }
                }

                // Crash
                if effects.cognitiveImpact.crashExpected {
                    VStack(alignment: .leading, spacing: 4) {
                        HStack {
                            Image(systemName: "arrow.down.circle.fill")
                                .foregroundColor(.orange)
                            Text("Crash Expected")
                                .font(.subheadline)
                                .fontWeight(.semibold)
                                .foregroundColor(.white)
                        }

                        if let window = effects.cognitiveImpact.crashWindow {
                            Text(window)
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                }

                // Fog duration
                if let fog = effects.cognitiveImpact.fogDuration {
                    InfoRow(label: "Cognitive Fog", value: fog)
                }
            }
        }
    }

    // MARK: - Long-Term Section

    private var longTermSection: some View {
        EffectSection(
            icon: "chart.line.uptrend.xyaxis",
            title: "Long-Term Effects (if used repeatedly)",
            iconColor: .red
        ) {
            VStack(alignment: .leading, spacing: 16) {
                // Tolerance
                VStack(alignment: .leading, spacing: 4) {
                    Text("Tolerance Buildup")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Text(effects.longTermRisks.toleranceRate.rawValue)
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                    Text(effects.longTermRisks.toleranceRate.description)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }

                // Dependence risk
                MetricRow(
                    label: "Dependence Risk",
                    value: effects.longTermRisks.dependenceRisk.rawValue,
                    severity: severityFromRisk(effects.longTermRisks.dependenceRisk)
                )

                // Withdrawal
                if effects.longTermRisks.withdrawalSeverity != .none {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Withdrawal Severity")
                            .font(.caption)
                            .foregroundColor(.secondary)

                        HStack {
                            Text(effects.longTermRisks.withdrawalSeverity.rawValue)
                                .font(.subheadline)
                                .fontWeight(.semibold)
                                .foregroundColor(withdrawalColor(effects.longTermRisks.withdrawalSeverity))

                            if effects.longTermRisks.withdrawalSeverity.requiresMedicalSupervision {
                                Text("• Medical supervision required")
                                    .font(.caption)
                                    .foregroundColor(.red)
                            }
                        }
                    }
                }

                // Neurological concerns
                if !effects.longTermRisks.neurologicalConcerns.isEmpty {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Neurological Concerns")
                            .font(.caption)
                            .foregroundColor(.secondary)

                        ForEach(effects.longTermRisks.neurologicalConcerns, id: \.self) { concern in
                            HStack(alignment: .top, spacing: 6) {
                                Text("•")
                                    .foregroundColor(.red)
                                Text(concern)
                                    .font(.subheadline)
                                    .foregroundColor(.white)
                            }
                        }
                    }
                }

                // Recovery
                InfoRow(label: "Recovery Timeline", value: effects.longTermRisks.recoveryTimeline)
            }
        }
    }

    // MARK: - Body Timeline Section

    private var bodyTimelineSection: some View {
        EffectSection(
            icon: "heart.fill",
            title: "Body Timeline",
            iconColor: .red
        ) {
            VStack(alignment: .leading, spacing: 16) {
                // Peak effects
                InfoRow(label: "Peak Physical Effects", value: effects.bodyTimeline.peakWindow)

                // Cardiovascular
                if let cvPeak = effects.bodyTimeline.cardiovascularPeak {
                    InfoRow(label: "Cardiovascular Stress Peak", value: cvPeak)
                }

                // Temperature risks
                if !effects.bodyTimeline.temperatureRisks.isEmpty {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Temperature Risks")
                            .font(.caption)
                            .foregroundColor(.secondary)

                        ForEach(effects.bodyTimeline.temperatureRisks, id: \.self) { risk in
                            HStack(alignment: .top, spacing: 6) {
                                Image(systemName: "thermometer.high")
                                    .foregroundColor(.orange)
                                    .font(.caption)
                                Text(risk)
                                    .font(.subheadline)
                                    .foregroundColor(.white)
                            }
                        }
                    }
                }

                // Hydration
                if !effects.bodyTimeline.hydrationNotes.isEmpty {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Hydration")
                            .font(.caption)
                            .foregroundColor(.secondary)

                        ForEach(effects.bodyTimeline.hydrationNotes, id: \.self) { note in
                            HStack(alignment: .top, spacing: 6) {
                                Image(systemName: "drop.fill")
                                    .foregroundColor(.blue)
                                    .font(.caption)
                                Text(note)
                                    .font(.subheadline)
                                    .foregroundColor(.white)
                            }
                        }
                    }
                }

                // Comedown
                if let comedown = effects.bodyTimeline.comedownExpected {
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Image(systemName: "arrow.down.circle")
                                .foregroundColor(.orange)
                            Text("Comedown Expected")
                                .font(.subheadline)
                                .fontWeight(.semibold)
                                .foregroundColor(.white)
                            Spacer()
                            Text(comedown)
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }

                        if !effects.bodyTimeline.comedownSymptoms.isEmpty {
                            FlowLayout(spacing: 6) {
                                ForEach(effects.bodyTimeline.comedownSymptoms, id: \.self) { symptom in
                                    Text(symptom)
                                        .font(.caption)
                                        .foregroundColor(.white)
                                        .padding(.horizontal, 8)
                                        .padding(.vertical, 4)
                                        .background(Color.orange.opacity(0.3))
                                        .cornerRadius(4)
                                }
                            }
                        }
                    }
                }
            }
        }
    }

    // MARK: - Interactions Section

    private var interactionsSection: some View {
        EffectSection(
            icon: "exclamationmark.triangle.fill",
            title: "Combination Warnings",
            iconColor: .red
        ) {
            VStack(alignment: .leading, spacing: 16) {
                ForEach(effects.interactions) { interaction in
                    InteractionCard(data: interaction)
                }
            }
        }
    }

    // MARK: - Disclaimer Footer

    private var disclaimerFooter: some View {
        HStack(alignment: .top, spacing: 10) {
            Image(systemName: "info.circle.fill")
                .foregroundColor(.blue)

            Text("This is harm reduction education, not medical advice. All information is based on published research and represents typical ranges, not personalized predictions.")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding()
        .background(Color(white: 0.1))
        .cornerRadius(8)
    }

    // MARK: - Helpers

    private func riskColor(for risk: InteractionRisk) -> Color {
        switch risk {
        case .synergistic: return .blue
        case .low: return .green
        case .moderate: return .yellow
        case .high: return .orange
        case .dangerous, .lifeThreatening: return .red
        }
    }

    private func severityFromPercent(_ percent: Int) -> Severity {
        switch percent {
        case 0..<20: return .low
        case 20..<40: return .moderate
        case 40..<60: return .high
        default: return .severe
        }
    }

    private func severityFromRisk(_ risk: RiskLevel) -> Severity {
        switch risk {
        case .low: return .low
        case .moderate: return .moderate
        case .high: return .high
        case .veryHigh: return .severe
        case .extreme: return .severe
        }
    }

    private func impairmentColor(_ level: ImpairmentLevel) -> Color {
        switch level {
        case .none: return .green
        case .mild: return .yellow
        case .moderate: return .orange
        case .significant: return .red
        case .severe: return .red
        }
    }

    private func withdrawalColor(_ severity: WithdrawalSeverity) -> Color {
        switch severity {
        case .none: return .green
        case .mild: return .yellow
        case .moderate: return .orange
        case .severe, .lifeThreatening: return .red
        }
    }
}

// MARK: - Effect Section

struct EffectSection<Content: View>: View {
    let icon: String
    let title: String
    let iconColor: Color
    @ViewBuilder let content: () -> Content

    @State private var isExpanded = true

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Button {
                withAnimation {
                    isExpanded.toggle()
                }
            } label: {
                HStack {
                    Image(systemName: icon)
                        .foregroundColor(iconColor)
                        .font(.title2)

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

// MARK: - Metric Row

enum Severity {
    case low, moderate, high, severe
}

struct MetricRow: View {
    let label: String
    let value: String
    let severity: Severity

    var body: some View {
        HStack {
            Text(label)
                .font(.subheadline)
                .foregroundColor(.secondary)

            Spacer()

            Text(value)
                .font(.subheadline)
                .fontWeight(.semibold)
                .foregroundColor(severityColor)
        }
    }

    private var severityColor: Color {
        switch severity {
        case .low: return .green
        case .moderate: return .yellow
        case .high: return .orange
        case .severe: return .red
        }
    }
}

// MARK: - Info Row

struct InfoRow: View {
    let label: String
    let value: String

    var body: some View {
        HStack {
            Text(label)
                .font(.subheadline)
                .foregroundColor(.secondary)

            Spacer()

            Text(value)
                .font(.subheadline)
                .foregroundColor(.white)
        }
    }
}

// MARK: - Interaction Card

struct InteractionCard: View {
    let data: InteractionWithSubstances

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Header with substances and risk level
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("\(data.substanceA.name) + \(data.substanceB.name)")
                        .font(.headline)
                        .foregroundColor(.white)

                    Text(data.interaction.interactionType.rawValue)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }

                Spacer()

                riskBadge
            }

            // Mechanism
            if !data.interaction.mechanism.isEmpty {
                Text(data.interaction.mechanism)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }

            // Effects
            if !data.interaction.effects.isEmpty {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Effects")
                        .font(.caption)
                        .fontWeight(.semibold)
                        .foregroundColor(.secondary)

                    ForEach(data.interaction.effects, id: \.self) { effect in
                        HStack(alignment: .top, spacing: 6) {
                            Image(systemName: "circle.fill")
                                .font(.system(size: 4))
                                .foregroundColor(.secondary)
                                .padding(.top, 6)
                            Text(effect)
                                .font(.caption)
                                .foregroundColor(.white)
                        }
                    }
                }
            }

            // Warnings
            if !data.interaction.warnings.isEmpty {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Warnings")
                        .font(.caption)
                        .fontWeight(.semibold)
                        .foregroundColor(.orange)

                    ForEach(data.interaction.warnings, id: \.self) { warning in
                        HStack(alignment: .top, spacing: 6) {
                            Image(systemName: "exclamationmark.triangle.fill")
                                .font(.caption2)
                                .foregroundColor(.orange)
                            Text(warning)
                                .font(.caption)
                                .foregroundColor(.orange)
                        }
                    }
                }
            }
        }
        .padding()
        .background(Color(white: 0.12))
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(riskColor.opacity(0.5), lineWidth: 1)
        )
    }

    private var riskBadge: some View {
        Text(data.interaction.riskLevel.rawValue)
            .font(.caption)
            .fontWeight(.semibold)
            .foregroundColor(.white)
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(riskColor)
            .cornerRadius(6)
    }

    private var riskColor: Color {
        switch data.interaction.riskLevel {
        case .synergistic: return .blue
        case .low: return .green
        case .moderate: return .yellow
        case .high: return .orange
        case .dangerous, .lifeThreatening: return .red
        }
    }
}

#Preview {
    let mockEffects = CalculatedEffects(
        entries: [],
        substances: [],
        currentPhase: .peak,
        phaseEndTime: Date().addingTimeInterval(3600),
        peakWindow: nil,
        comedownWindow: nil,
        afterEffectsEnd: nil,
        sleepImpact: AggregateSleepImpact(
            qualityReductionPercent: 20...40,
            remSuppressionPercent: 15...30,
            onsetDelayDescription: "Sleep onset may be delayed by up to 60 minutes",
            affectedHours: 1...2,
            reboundEffects: ["REM rebound on night 2"],
            recoveryNights: 2,
            summary: "Moderate sleep quality impact"
        ),
        neurochemistry: NeurochemistryProfile(
            affectedSystems: [
                (system: .dopamine, action: "Releaser", description: "Increases dopamine release")
            ],
            reboundExpected: true,
            reboundOnset: "24-48 hours",
            reboundDuration: "2-3 days",
            depletionRisk: ["Dopamine depletion possible"]
        ),
        cognitiveImpact: AggregateCognitiveImpact(
            impairmentDuration: "4-6 hours",
            affectedDomains: [.workingMemory, .reactionTime],
            crashExpected: true,
            crashWindow: "6-8 hours after use",
            fogDuration: "Up to 24 hours"
        ),
        longTermRisks: AggregateLongTermRisks(
            toleranceRate: .moderate,
            dependenceRisk: .moderate,
            withdrawalSeverity: .mild,
            neurologicalConcerns: ["Possible memory effects with chronic use"],
            recoveryTimeline: "2-4 weeks"
        ),
        bodyTimeline: AggregateBodyTimeline(
            currentPhase: "Peak",
            peakWindow: "Now until 2 hours",
            cardiovascularPeak: "30-60 minutes",
            temperatureRisks: ["Hyperthermia possible in hot environments"],
            hydrationNotes: ["Stay hydrated"],
            comedownExpected: "In 4 hours",
            comedownSymptoms: ["Fatigue", "Low mood"]
        ),
        interactions: [],
        criticalWarnings: [],
        combinationRisk: nil
    )

    return EffectsDashboardView(effects: mockEffects)
}
