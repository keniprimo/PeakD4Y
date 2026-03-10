import SwiftUI

// MARK: - Effects Tabs Container

struct EffectsTabsView: View {
    let effects: CalculatedEffects
    @State private var selectedTab = 0

    private var showCombinationsTab: Bool {
        effects.entries.count > 1 && !effects.interactions.isEmpty
    }

    var body: some View {
        VStack(spacing: 0) {
            // Tab bar
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 4) {
                    TabButton(title: "Timeline", icon: "clock.fill", index: 0, selectedTab: $selectedTab)
                    TabButton(title: "Sleep", icon: "moon.fill", index: 1, selectedTab: $selectedTab)
                    TabButton(title: "Brain", icon: "brain.head.profile", index: 2, selectedTab: $selectedTab)
                    TabButton(title: "Body", icon: "heart.fill", index: 3, selectedTab: $selectedTab)
                    TabButton(title: "Long-Term", icon: "calendar", index: 4, selectedTab: $selectedTab)
                    if showCombinationsTab {
                        TabButton(title: "Combos", icon: "exclamationmark.triangle.fill", index: 5, selectedTab: $selectedTab, isWarning: true)
                    }
                }
                .padding(.horizontal)
            }
            .padding(.vertical, 8)
            .background(Color(white: 0.08))

            // Tab content
            Group {
                switch selectedTab {
                case 0:
                    TimelineTabView(effects: effects)
                case 1:
                    SleepTabView(effects: effects)
                case 2:
                    BrainTabView(effects: effects)
                case 3:
                    BodyTabView(effects: effects)
                case 4:
                    LongTermTabView(effects: effects)
                case 5:
                    if showCombinationsTab {
                        CombinationsTabView(effects: effects)
                    } else {
                        EmptyView()
                    }
                default:
                    TimelineTabView(effects: effects)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }
}

struct TabButton: View {
    let title: String
    let icon: String
    let index: Int
    @Binding var selectedTab: Int
    var isWarning: Bool = false

    var body: some View {
        Button {
            withAnimation(.easeInOut(duration: 0.2)) {
                selectedTab = index
            }
        } label: {
            HStack(spacing: 6) {
                Image(systemName: icon)
                    .font(.caption)
                Text(title)
                    .font(.caption)
                    .fontWeight(selectedTab == index ? .semibold : .regular)
            }
            .foregroundColor(selectedTab == index ? .white : .secondary)
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(
                selectedTab == index
                    ? (isWarning ? Color.red : Color.blue)
                    : Color(white: 0.15)
            )
            .cornerRadius(8)
        }
    }
}

// MARK: - Timeline Tab

struct TimelineTabView: View {
    let effects: CalculatedEffects

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Current phase indicator
                currentPhaseCard

                // Multi-substance visual timeline (separate rows per substance)
                if let timeline = effects.sessionTimeline, !timeline.substanceTimelines.isEmpty {
                    multiSubstanceTimeline(timeline)
                } else {
                    // Fallback to simple timeline if no session timeline
                    simplifiedTimelineVisualization
                }

                // Phase details
                phaseDetailsSection

                // Disclaimer
                disclaimerBanner

                Spacer(minLength: 40)
            }
            .padding()
        }
        .background(Color.black)
    }

    private var currentPhaseCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: effects.currentPhase.icon)
                    .font(.title2)
                    .foregroundColor(phaseColor(for: effects.currentPhase))

                VStack(alignment: .leading, spacing: 2) {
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
                    VStack(alignment: .trailing, spacing: 2) {
                        Text("Until")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        Text(endTime, style: .time)
                            .font(.headline)
                            .foregroundColor(.white)
                    }
                }
            }

            Text(effects.currentPhase.description)
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .padding()
        .background(phaseColor(for: effects.currentPhase).opacity(0.15))
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(phaseColor(for: effects.currentPhase).opacity(0.3), lineWidth: 1)
        )
    }

    // MARK: - Multi-Substance Timeline (Separate Rows)

    @ViewBuilder
    private func multiSubstanceTimeline(_ timeline: SessionTimeline) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Substance Timelines")
                .font(.headline)
                .foregroundColor(.white)

            // Use SessionTimelineView for full multi-substance visualization
            SessionTimelineView(timeline: timeline)
                .frame(minHeight: CGFloat(timeline.substanceTimelines.count * 60 + 200))
        }
        .padding()
        .background(Color(white: 0.1))
        .cornerRadius(12)
    }

    // Fallback simple timeline for single substance
    private var simplifiedTimelineVisualization: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Effect Timeline")
                .font(.headline)
                .foregroundColor(.white)

            // Timeline bar
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    // Background track
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Color(white: 0.15))
                        .frame(height: 40)

                    // Phase segments
                    HStack(spacing: 2) {
                        ForEach(timelinePhases, id: \.phase) { segment in
                            RoundedRectangle(cornerRadius: 4)
                                .fill(phaseColor(for: segment.phase).opacity(0.8))
                                .frame(width: geometry.size.width * segment.widthRatio - 2, height: 36)
                                .overlay(
                                    Text(segment.phase.rawValue)
                                        .font(.caption2)
                                        .foregroundColor(.white)
                                        .lineLimit(1)
                                        .minimumScaleFactor(0.5)
                                )
                        }
                    }
                    .padding(.horizontal, 2)

                    // Current position indicator
                    if let currentPosition = currentTimelinePosition {
                        Circle()
                            .fill(Color.white)
                            .frame(width: 12, height: 12)
                            .shadow(color: .black.opacity(0.3), radius: 2)
                            .offset(x: geometry.size.width * currentPosition - 6)
                    }
                }
            }
            .frame(height: 40)

            // Time labels
            HStack {
                if let firstEntry = effects.entries.first {
                    Text(firstEntry.consumedAt, style: .time)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }

                Spacer()

                if let afterEnd = effects.afterEffectsEnd {
                    Text(afterEnd, style: .time)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
        }
        .padding()
        .background(Color(white: 0.1))
        .cornerRadius(12)
    }

    private var phaseDetailsSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Phase Timing")
                .font(.headline)
                .foregroundColor(.white)

            VStack(spacing: 12) {
                if let peak = effects.peakWindow {
                    PhaseRow(
                        phase: .peak,
                        timeRange: formatTimeRange(peak),
                        isActive: effects.currentPhase == .peak
                    )
                }

                if let comedown = effects.comedownWindow {
                    PhaseRow(
                        phase: .comeDown,
                        timeRange: formatTimeRange(comedown),
                        isActive: effects.currentPhase == .comeDown
                    )
                }

                if let afterEnd = effects.afterEffectsEnd {
                    PhaseRow(
                        phase: .afterEffects,
                        timeRange: "Until \(formatTime(afterEnd))",
                        isActive: effects.currentPhase == .afterEffects
                    )
                }

                PhaseRow(
                    phase: .baseline,
                    timeRange: effects.afterEffectsEnd != nil ? "After \(formatTime(effects.afterEffectsEnd!))" : "Later",
                    isActive: effects.currentPhase == .baseline
                )
            }
        }
        .padding()
        .background(Color(white: 0.1))
        .cornerRadius(12)
    }

    private var timelinePhases: [(phase: EffectPhase, widthRatio: CGFloat)] {
        // Simplified proportional timeline
        [
            (.onset, 0.1),
            (.comeUp, 0.15),
            (.peak, 0.25),
            (.comeDown, 0.25),
            (.afterEffects, 0.25)
        ]
    }

    private var currentTimelinePosition: CGFloat? {
        guard let firstEntry = effects.entries.first,
              let afterEnd = effects.afterEffectsEnd else { return nil }

        let totalDuration = afterEnd.timeIntervalSince(firstEntry.consumedAt)
        let elapsed = Date().timeIntervalSince(firstEntry.consumedAt)

        return min(max(CGFloat(elapsed / totalDuration), 0), 1)
    }

    private func phaseColor(for phase: EffectPhase) -> Color {
        switch phase {
        case .onset: return .yellow
        case .comeUp: return .orange
        case .peak: return .red
        case .plateau: return .orange
        case .comeDown: return .purple
        case .afterEffects: return .blue
        case .baseline: return .green
        }
    }

    private func formatTimeRange(_ interval: DateInterval) -> String {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return "\(formatter.string(from: interval.start)) - \(formatter.string(from: interval.end))"
    }

    private func formatTime(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }

    private var disclaimerBanner: some View {
        HStack(alignment: .top, spacing: 8) {
            Image(systemName: "info.circle")
                .foregroundColor(.blue)
                .font(.caption)

            Text("Harm reduction education only — not medical advice")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(white: 0.08))
        .cornerRadius(8)
    }
}

struct PhaseRow: View {
    let phase: EffectPhase
    let timeRange: String
    let isActive: Bool

    var body: some View {
        HStack {
            Image(systemName: phase.icon)
                .foregroundColor(isActive ? .white : .secondary)
                .frame(width: 24)

            Text(phase.rawValue)
                .font(.subheadline)
                .foregroundColor(isActive ? .white : .secondary)

            Spacer()

            Text(timeRange)
                .font(.caption)
                .foregroundColor(isActive ? .blue : .secondary)
        }
        .padding(.vertical, 8)
        .padding(.horizontal, 12)
        .background(isActive ? Color.blue.opacity(0.2) : Color.clear)
        .cornerRadius(8)
    }
}

// MARK: - Sleep Tab

struct SleepTabView: View {
    let effects: CalculatedEffects

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Sleep quality impact
                impactCard(
                    title: "Sleep Quality Impact",
                    icon: "bed.double.fill",
                    value: "\(effects.sleepImpact.qualityReductionPercent.lowerBound)-\(effects.sleepImpact.qualityReductionPercent.upperBound)%",
                    subtitle: "reduction expected",
                    color: impactColor(percent: effects.sleepImpact.qualityReductionPercent.upperBound)
                )

                // REM suppression
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Image(systemName: "sparkles")
                            .foregroundColor(.purple)
                        Text("REM Sleep")
                            .font(.headline)
                            .foregroundColor(.white)
                    }

                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Text("Suppression:")
                                .foregroundColor(.secondary)
                            Text("\(effects.sleepImpact.remSuppressionPercent.lowerBound)-\(effects.sleepImpact.remSuppressionPercent.upperBound)%")
                                .fontWeight(.semibold)
                                .foregroundColor(.white)
                        }

                        if !effects.sleepImpact.reboundEffects.isEmpty {
                            Text("Rebound effects on subsequent nights:")
                                .font(.caption)
                                .foregroundColor(.secondary)
                                .padding(.top, 4)

                            ForEach(effects.sleepImpact.reboundEffects, id: \.self) { effect in
                                HStack(alignment: .top, spacing: 8) {
                                    Text("•")
                                        .foregroundColor(.purple)
                                    Text(effect)
                                        .font(.caption)
                                        .foregroundColor(.white)
                                }
                            }
                        }
                    }
                }
                .padding()
                .background(Color(white: 0.1))
                .cornerRadius(12)

                // Sleep onset
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Image(systemName: "clock.badge.exclamationmark")
                            .foregroundColor(.orange)
                        Text("Sleep Onset")
                            .font(.headline)
                            .foregroundColor(.white)
                    }

                    Text(effects.sleepImpact.onsetDelayDescription)
                        .foregroundColor(.white)
                }
                .padding()
                .background(Color(white: 0.1))
                .cornerRadius(12)

                // What to expect
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Image(systemName: "exclamationmark.bubble")
                            .foregroundColor(.yellow)
                        Text("If You Sleep During Peak")
                            .font(.headline)
                            .foregroundColor(.white)
                    }

                    VStack(alignment: .leading, spacing: 6) {
                        sleepDuringPeakBullet("Sleep architecture will be disrupted")
                        sleepDuringPeakBullet("Deep sleep may be reduced or absent")
                        sleepDuringPeakBullet("You may wake frequently or feel unrested")
                        sleepDuringPeakBullet("Dreams may be suppressed or altered")
                    }
                }
                .padding()
                .background(Color(white: 0.1))
                .cornerRadius(12)

                // Recovery
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Image(systemName: "arrow.counterclockwise")
                            .foregroundColor(.green)
                        Text("Recovery")
                            .font(.headline)
                            .foregroundColor(.white)
                    }

                    Text("Sleep patterns typically normalize within **\(effects.sleepImpact.recoveryNights)** night\(effects.sleepImpact.recoveryNights > 1 ? "s" : "")")
                        .foregroundColor(.white)
                }
                .padding()
                .background(Color(white: 0.1))
                .cornerRadius(12)

                // Summary
                Text(effects.sleepImpact.summary)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .padding()
                    .background(Color(white: 0.08))
                    .cornerRadius(8)

                disclaimerBanner

                Spacer(minLength: 40)
            }
            .padding()
        }
        .background(Color.black)
    }

    private func impactCard(title: String, icon: String, value: String, subtitle: String, color: Color) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: icon)
                    .foregroundColor(color)
                Text(title)
                    .font(.headline)
                    .foregroundColor(.white)
            }

            HStack(alignment: .firstTextBaseline, spacing: 8) {
                Text(value)
                    .font(.system(size: 36, weight: .bold))
                    .foregroundColor(color)
                Text(subtitle)
                    .foregroundColor(.secondary)
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(color.opacity(0.1))
        .cornerRadius(12)
    }

    private func impactColor(percent: Int) -> Color {
        switch percent {
        case 0..<20: return .green
        case 20..<40: return .yellow
        case 40..<60: return .orange
        default: return .red
        }
    }

    private func sleepDuringPeakBullet(_ text: String) -> some View {
        HStack(alignment: .top, spacing: 8) {
            Text("•")
                .foregroundColor(.yellow)
            Text(text)
                .font(.subheadline)
                .foregroundColor(.white)
        }
    }

    private var disclaimerBanner: some View {
        HStack(alignment: .top, spacing: 8) {
            Image(systemName: "info.circle")
                .foregroundColor(.blue)
                .font(.caption)

            Text("Harm reduction education only — not medical advice")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(white: 0.08))
        .cornerRadius(8)
    }
}

// MARK: - Brain Tab

struct BrainTabView: View {
    let effects: CalculatedEffects

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Affected neurotransmitter systems
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Image(systemName: "brain")
                            .foregroundColor(.purple)
                        Text("Neurotransmitters Affected")
                            .font(.headline)
                            .foregroundColor(.white)
                    }

                    ForEach(effects.neurochemistry.affectedSystems.indices, id: \.self) { index in
                        let system = effects.neurochemistry.affectedSystems[index]
                        NeurotransmitterRow(
                            system: system.system.rawValue,
                            action: system.action,
                            description: system.description
                        )
                    }
                }
                .padding()
                .background(Color(white: 0.1))
                .cornerRadius(12)

                // Rebound/Crash section
                if effects.neurochemistry.reboundExpected {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Image(systemName: "arrow.down.right.circle.fill")
                                .foregroundColor(.orange)
                            Text("Rebound / Crash Expected")
                                .font(.headline)
                                .foregroundColor(.white)
                        }

                        if let onset = effects.neurochemistry.reboundOnset {
                            HStack {
                                Text("When:")
                                    .foregroundColor(.secondary)
                                Text(onset)
                                    .foregroundColor(.white)
                            }
                        }

                        if let duration = effects.neurochemistry.reboundDuration {
                            HStack {
                                Text("Duration:")
                                    .foregroundColor(.secondary)
                                Text(duration)
                                    .foregroundColor(.white)
                            }
                        }

                        Text("You may experience low mood, fatigue, irritability, or anhedonia as neurotransmitter levels recover.")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .padding()
                    .background(Color.orange.opacity(0.1))
                    .cornerRadius(12)
                }

                // Depletion risks
                if !effects.neurochemistry.depletionRisk.isEmpty {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Image(systemName: "exclamationmark.triangle")
                                .foregroundColor(.yellow)
                            Text("Depletion Warnings")
                                .font(.headline)
                                .foregroundColor(.white)
                        }

                        ForEach(effects.neurochemistry.depletionRisk, id: \.self) { risk in
                            HStack(alignment: .top, spacing: 8) {
                                Text("•")
                                    .foregroundColor(.yellow)
                                Text(risk)
                                    .font(.subheadline)
                                    .foregroundColor(.white)
                            }
                        }
                    }
                    .padding()
                    .background(Color.yellow.opacity(0.1))
                    .cornerRadius(12)
                }

                // Cognitive impairment
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Image(systemName: "clock.badge.questionmark")
                            .foregroundColor(.blue)
                        Text("Cognitive Impairment Window")
                            .font(.headline)
                            .foregroundColor(.white)
                    }

                    HStack {
                        Text("Duration:")
                            .foregroundColor(.secondary)
                        Text(effects.cognitiveImpact.impairmentDuration)
                            .fontWeight(.semibold)
                            .foregroundColor(.white)
                    }

                    if !effects.cognitiveImpact.affectedDomains.isEmpty {
                        Text("Affected areas:")
                            .font(.caption)
                            .foregroundColor(.secondary)
                            .padding(.top, 4)

                        FlowLayout(spacing: 6) {
                            ForEach(effects.cognitiveImpact.affectedDomains) { domain in
                                DomainTag(domain: domain)
                            }
                        }
                    }

                    if let fogDuration = effects.cognitiveImpact.fogDuration {
                        HStack {
                            Text("Brain fog duration:")
                                .foregroundColor(.secondary)
                            Text(fogDuration)
                                .foregroundColor(.white)
                        }
                        .padding(.top, 4)
                    }
                }
                .padding()
                .background(Color(white: 0.1))
                .cornerRadius(12)

                // Mood impact
                if effects.cognitiveImpact.crashExpected {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Image(systemName: "heart.slash")
                                .foregroundColor(.red)
                            Text("Mood Impact")
                                .font(.headline)
                                .foregroundColor(.white)
                        }

                        if let crashWindow = effects.cognitiveImpact.crashWindow {
                            HStack {
                                Text("Crash expected:")
                                    .foregroundColor(.secondary)
                                Text(crashWindow)
                                    .foregroundColor(.white)
                            }
                        }

                        Text("Low mood, anxiety, or depression may occur during the crash period. This is a neurochemical effect and typically resolves within days.")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .padding()
                    .background(Color.red.opacity(0.1))
                    .cornerRadius(12)
                }

                disclaimerBanner

                Spacer(minLength: 40)
            }
            .padding()
        }
        .background(Color.black)
    }

    private var disclaimerBanner: some View {
        HStack(alignment: .top, spacing: 8) {
            Image(systemName: "info.circle")
                .foregroundColor(.blue)
                .font(.caption)

            Text("Harm reduction education only — not medical advice")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(white: 0.08))
        .cornerRadius(8)
    }
}

struct NeurotransmitterRow: View {
    let system: String
    let action: String
    let description: String

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text(system)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .foregroundColor(.white)

                Spacer()

                Text(action)
                    .font(.caption)
                    .foregroundColor(actionColor)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 2)
                    .background(actionColor.opacity(0.2))
                    .cornerRadius(4)
            }

            Text(description)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding()
        .background(Color(white: 0.12))
        .cornerRadius(8)
    }

    private var actionColor: Color {
        switch action.lowercased() {
        case let a where a.contains("release"): return .red
        case let a where a.contains("inhibit") || a.contains("block"): return .blue
        case let a where a.contains("agonist"): return .green
        case let a where a.contains("antagonist"): return .orange
        default: return .purple
        }
    }
}

struct DomainTag: View {
    let domain: CognitiveDomain

    var body: some View {
        HStack(spacing: 4) {
            Circle()
                .fill(impairmentColor)
                .frame(width: 6, height: 6)
            Text(domain.name)
                .font(.caption)
        }
        .foregroundColor(.white)
        .padding(.horizontal, 8)
        .padding(.vertical, 4)
        .background(impairmentColor.opacity(0.2))
        .cornerRadius(6)
    }

    private var impairmentColor: Color {
        switch domain.impairmentLevel {
        case .none: return .green
        case .mild: return .yellow
        case .moderate: return .orange
        case .significant: return .red
        case .severe: return .red
        }
    }
}

// MARK: - Body Tab

struct BodyTabView: View {
    let effects: CalculatedEffects

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Current phase
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Image(systemName: "figure.stand")
                            .foregroundColor(.blue)
                        Text("Current Physical State")
                            .font(.headline)
                            .foregroundColor(.white)
                    }

                    Text(effects.bodyTimeline.currentPhase)
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.blue)

                    HStack {
                        Text("Peak effects window:")
                            .foregroundColor(.secondary)
                        Text(effects.bodyTimeline.peakWindow)
                            .foregroundColor(.white)
                    }
                }
                .padding()
                .background(Color(white: 0.1))
                .cornerRadius(12)

                // Cardiovascular
                if let cvPeak = effects.bodyTimeline.cardiovascularPeak {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Image(systemName: "heart.fill")
                                .foregroundColor(.red)
                            Text("Cardiovascular Stress")
                                .font(.headline)
                                .foregroundColor(.white)
                        }

                        HStack {
                            Text("Peak stress window:")
                                .foregroundColor(.secondary)
                            Text(cvPeak)
                                .fontWeight(.semibold)
                                .foregroundColor(.white)
                        }

                        Text("Heart rate and blood pressure may be elevated during this window.")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .padding()
                    .background(Color.red.opacity(0.1))
                    .cornerRadius(12)
                }

                // Temperature
                if !effects.bodyTimeline.temperatureRisks.isEmpty {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Image(systemName: "thermometer.sun.fill")
                                .foregroundColor(.orange)
                            Text("Temperature Regulation")
                                .font(.headline)
                                .foregroundColor(.white)
                        }

                        ForEach(effects.bodyTimeline.temperatureRisks, id: \.self) { risk in
                            HStack(alignment: .top, spacing: 8) {
                                Image(systemName: "exclamationmark.triangle.fill")
                                    .foregroundColor(.orange)
                                    .font(.caption)
                                Text(risk)
                                    .font(.subheadline)
                                    .foregroundColor(.white)
                            }
                        }
                    }
                    .padding()
                    .background(Color.orange.opacity(0.1))
                    .cornerRadius(12)
                }

                // Hydration
                if !effects.bodyTimeline.hydrationNotes.isEmpty {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Image(systemName: "drop.fill")
                                .foregroundColor(.cyan)
                            Text("Hydration")
                                .font(.headline)
                                .foregroundColor(.white)
                        }

                        ForEach(effects.bodyTimeline.hydrationNotes, id: \.self) { note in
                            HStack(alignment: .top, spacing: 8) {
                                Text("•")
                                    .foregroundColor(.cyan)
                                Text(note)
                                    .font(.subheadline)
                                    .foregroundColor(.white)
                            }
                        }
                    }
                    .padding()
                    .background(Color.cyan.opacity(0.1))
                    .cornerRadius(12)
                }

                // Comedown
                if let comedownExpected = effects.bodyTimeline.comedownExpected {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Image(systemName: "arrow.down.circle")
                                .foregroundColor(.purple)
                            Text("Comedown")
                                .font(.headline)
                                .foregroundColor(.white)
                        }

                        HStack {
                            Text("Expected:")
                                .foregroundColor(.secondary)
                            Text(comedownExpected)
                                .foregroundColor(.white)
                        }

                        if !effects.bodyTimeline.comedownSymptoms.isEmpty {
                            Text("Potential symptoms:")
                                .font(.caption)
                                .foregroundColor(.secondary)
                                .padding(.top, 4)

                            FlowLayout(spacing: 6) {
                                ForEach(effects.bodyTimeline.comedownSymptoms, id: \.self) { symptom in
                                    Text(symptom)
                                        .font(.caption)
                                        .foregroundColor(.white)
                                        .padding(.horizontal, 8)
                                        .padding(.vertical, 4)
                                        .background(Color.purple.opacity(0.3))
                                        .cornerRadius(4)
                                }
                            }
                        }
                    }
                    .padding()
                    .background(Color.purple.opacity(0.1))
                    .cornerRadius(12)
                }

                disclaimerBanner

                Spacer(minLength: 40)
            }
            .padding()
        }
        .background(Color.black)
    }

    private var disclaimerBanner: some View {
        HStack(alignment: .top, spacing: 8) {
            Image(systemName: "info.circle")
                .foregroundColor(.blue)
                .font(.caption)

            Text("Harm reduction education only — not medical advice")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(white: 0.08))
        .cornerRadius(8)
    }
}

// MARK: - Long-Term Tab

struct LongTermTabView: View {
    let effects: CalculatedEffects

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Header warning
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Image(systemName: "calendar.badge.clock")
                            .foregroundColor(.blue)
                        Text("If Used Regularly")
                            .font(.headline)
                            .foregroundColor(.white)
                    }

                    Text("The following effects are associated with repeated or chronic use, not single-use occasions.")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                .padding()
                .background(Color(white: 0.1))
                .cornerRadius(12)

                // Tolerance
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Image(systemName: "chart.line.uptrend.xyaxis")
                            .foregroundColor(.orange)
                        Text("Tolerance Build-up")
                            .font(.headline)
                            .foregroundColor(.white)
                    }

                    HStack {
                        Text("Development rate:")
                            .foregroundColor(.secondary)
                        Text(effects.longTermRisks.toleranceRate.rawValue)
                            .fontWeight(.semibold)
                            .foregroundColor(toleranceColor)
                    }

                    Text(effects.longTermRisks.toleranceRate.description)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                .padding()
                .background(toleranceColor.opacity(0.1))
                .cornerRadius(12)

                // Dependence risk
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Image(systemName: "link")
                            .foregroundColor(dependenceColor)
                        Text("Dependence / Addiction Risk")
                            .font(.headline)
                            .foregroundColor(.white)
                    }

                    HStack {
                        Text("Risk level:")
                            .foregroundColor(.secondary)
                        Text(effects.longTermRisks.dependenceRisk.rawValue)
                            .fontWeight(.bold)
                            .foregroundColor(dependenceColor)
                    }

                    // Severity scale
                    HStack(spacing: 4) {
                        ForEach(["Low", "Moderate", "High", "Dangerous"], id: \.self) { level in
                            Rectangle()
                                .fill(levelColor(level))
                                .frame(height: 8)
                                .opacity(effects.longTermRisks.dependenceRisk.rawValue == level ? 1 : 0.3)
                        }
                    }
                    .cornerRadius(4)
                }
                .padding()
                .background(dependenceColor.opacity(0.1))
                .cornerRadius(12)

                // Withdrawal
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Image(systemName: "arrow.uturn.backward.circle")
                            .foregroundColor(withdrawalColor)
                        Text("Withdrawal Severity")
                            .font(.headline)
                            .foregroundColor(.white)
                    }

                    Text(effects.longTermRisks.withdrawalSeverity.rawValue)
                        .font(.title3)
                        .fontWeight(.semibold)
                        .foregroundColor(withdrawalColor)

                    if effects.longTermRisks.withdrawalSeverity.requiresMedicalSupervision {
                        HStack(spacing: 8) {
                            Image(systemName: "cross.case.fill")
                                .foregroundColor(.red)
                            Text("Medical supervision recommended for discontinuation")
                                .font(.caption)
                                .foregroundColor(.red)
                        }
                        .padding()
                        .background(Color.red.opacity(0.1))
                        .cornerRadius(8)
                    }
                }
                .padding()
                .background(Color(white: 0.1))
                .cornerRadius(12)

                // Neurological concerns
                if !effects.longTermRisks.neurologicalConcerns.isEmpty {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Image(systemName: "brain.head.profile")
                                .foregroundColor(.purple)
                            Text("Neurological Concerns")
                                .font(.headline)
                                .foregroundColor(.white)
                        }

                        ForEach(effects.longTermRisks.neurologicalConcerns, id: \.self) { concern in
                            HStack(alignment: .top, spacing: 8) {
                                Text("•")
                                    .foregroundColor(.purple)
                                Text(concern)
                                    .font(.subheadline)
                                    .foregroundColor(.white)
                            }
                        }
                    }
                    .padding()
                    .background(Color.purple.opacity(0.1))
                    .cornerRadius(12)
                }

                // Recovery timeline
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Image(systemName: "arrow.counterclockwise.circle")
                            .foregroundColor(.green)
                        Text("Recovery Timeline")
                            .font(.headline)
                            .foregroundColor(.white)
                    }

                    Text(effects.longTermRisks.recoveryTimeline)
                        .foregroundColor(.white)

                    Text("Neurochemical balance typically restores with abstinence, though timeline varies by individual and usage patterns.")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                .padding()
                .background(Color.green.opacity(0.1))
                .cornerRadius(12)

                disclaimerBanner

                Spacer(minLength: 40)
            }
            .padding()
        }
        .background(Color.black)
    }

    private var toleranceColor: Color {
        switch effects.longTermRisks.toleranceRate {
        case .none, .slow: return .green
        case .moderate: return .yellow
        case .rapid, .veryRapid: return .orange
        }
    }

    private var dependenceColor: Color {
        switch effects.longTermRisks.dependenceRisk {
        case .low: return .green
        case .moderate: return .yellow
        case .high: return .orange
        case .veryHigh, .extreme: return .red
        }
    }

    private var withdrawalColor: Color {
        switch effects.longTermRisks.withdrawalSeverity {
        case .none: return .green
        case .mild: return .yellow
        case .moderate: return .orange
        case .severe, .lifeThreatening: return .red
        }
    }

    private func levelColor(_ level: String) -> Color {
        switch level {
        case "Low": return .green
        case "Moderate": return .yellow
        case "High": return .orange
        case "Dangerous": return .red
        default: return .gray
        }
    }

    private var disclaimerBanner: some View {
        HStack(alignment: .top, spacing: 8) {
            Image(systemName: "info.circle")
                .foregroundColor(.blue)
                .font(.caption)

            Text("Harm reduction education only — not medical advice")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(white: 0.08))
        .cornerRadius(8)
    }
}

// MARK: - Combinations Tab

struct CombinationsTabView: View {
    let effects: CalculatedEffects

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Critical warnings banner
                if !effects.criticalWarnings.isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        ForEach(effects.criticalWarnings, id: \.self) { warning in
                            HStack(spacing: 10) {
                                Image(systemName: "exclamationmark.octagon.fill")
                                    .foregroundColor(.red)
                                Text(warning)
                                    .font(.headline)
                                    .foregroundColor(.white)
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

                // Overall risk level
                if let risk = effects.combinationRisk {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Image(systemName: riskIcon(for: risk))
                                .foregroundColor(riskColor(for: risk))
                            Text("Overall Combination Risk")
                                .font(.headline)
                                .foregroundColor(.white)
                        }

                        Text(risk.rawValue)
                            .font(.title)
                            .fontWeight(.bold)
                            .foregroundColor(riskColor(for: risk))

                        Text(risk.description)
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .padding()
                    .background(riskColor(for: risk).opacity(0.1))
                    .cornerRadius(12)
                }

                // Individual interactions
                ForEach(effects.interactions) { interaction in
                    InteractionDetailCard(data: interaction)
                }

                // Common dangerous combos people miss
                commonMissedCombosSection

                disclaimerBanner

                Spacer(minLength: 40)
            }
            .padding()
        }
        .background(Color.black)
    }

    private var commonMissedCombosSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "lightbulb.fill")
                    .foregroundColor(.yellow)
                Text("Commonly Overlooked Risks")
                    .font(.headline)
                    .foregroundColor(.white)
            }

            VStack(alignment: .leading, spacing: 8) {
                MissedComboRow(
                    combo: "Alcohol + Benzodiazepines",
                    risk: "Both enhance GABA — combined CNS depression can be fatal"
                )
                MissedComboRow(
                    combo: "MDMA + SSRIs",
                    risk: "Serotonin syndrome risk — can be life-threatening"
                )
                MissedComboRow(
                    combo: "Cocaine + Alcohol",
                    risk: "Forms cocaethylene — more cardiotoxic than either alone"
                )
                MissedComboRow(
                    combo: "Opioids + Benzodiazepines",
                    risk: "Leading cause of overdose deaths — respiratory depression"
                )
            }
        }
        .padding()
        .background(Color(white: 0.1))
        .cornerRadius(12)
    }

    private func riskIcon(for risk: InteractionRisk) -> String {
        switch risk {
        case .synergistic: return "arrow.triangle.merge"
        case .low: return "checkmark.circle"
        case .moderate: return "exclamationmark.circle"
        case .high: return "exclamationmark.triangle"
        case .dangerous: return "exclamationmark.octagon"
        case .lifeThreatening: return "xmark.octagon.fill"
        }
    }

    private func riskColor(for risk: InteractionRisk) -> Color {
        switch risk {
        case .synergistic: return .blue
        case .low: return .green
        case .moderate: return .yellow
        case .high: return .orange
        case .dangerous: return .red
        case .lifeThreatening: return .red
        }
    }

    private var disclaimerBanner: some View {
        HStack(alignment: .top, spacing: 8) {
            Image(systemName: "info.circle")
                .foregroundColor(.blue)
                .font(.caption)

            Text("Harm reduction education only — not medical advice")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(white: 0.08))
        .cornerRadius(8)
    }
}

struct MissedComboRow: View {
    let combo: String
    let risk: String

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(combo)
                .font(.subheadline)
                .fontWeight(.semibold)
                .foregroundColor(.white)
            Text(risk)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding(.vertical, 4)
    }
}

struct InteractionDetailCard: View {
    let data: InteractionWithSubstances

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Header
            HStack {
                VStack(alignment: .leading, spacing: 2) {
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
            Text(data.interaction.mechanism)
                .font(.subheadline)
                .foregroundColor(.secondary)

            // Effects
            if !data.interaction.effects.isEmpty {
                VStack(alignment: .leading, spacing: 6) {
                    Text("Potential Effects:")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    ForEach(data.interaction.effects, id: \.self) { effect in
                        HStack(alignment: .top, spacing: 6) {
                            Text("•")
                                .foregroundColor(riskColor)
                            Text(effect)
                                .font(.caption)
                                .foregroundColor(.white)
                        }
                    }
                }
            }

            // Warnings
            if !data.interaction.warnings.isEmpty {
                VStack(alignment: .leading, spacing: 6) {
                    ForEach(data.interaction.warnings, id: \.self) { warning in
                        HStack(alignment: .top, spacing: 6) {
                            Image(systemName: "exclamationmark.triangle.fill")
                                .foregroundColor(.yellow)
                                .font(.caption)
                            Text(warning)
                                .font(.caption)
                                .foregroundColor(.white)
                        }
                    }
                }
            }

            // Recommendations
            if !data.interaction.recommendations.isEmpty {
                VStack(alignment: .leading, spacing: 6) {
                    Text("Recommendations:")
                        .font(.caption)
                        .foregroundColor(.secondary)

                    ForEach(data.interaction.recommendations, id: \.self) { rec in
                        HStack(alignment: .top, spacing: 6) {
                            Image(systemName: "checkmark.circle")
                                .foregroundColor(.green)
                                .font(.caption)
                            Text(rec)
                                .font(.caption)
                                .foregroundColor(.white)
                        }
                    }
                }
            }
        }
        .padding()
        .background(riskColor.opacity(0.1))
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(riskColor.opacity(0.3), lineWidth: 1)
        )
    }

    private var riskBadge: some View {
        Text(data.interaction.riskLevel.rawValue)
            .font(.caption)
            .fontWeight(.bold)
            .foregroundColor(.white)
            .padding(.horizontal, 10)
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

// MARK: - Flow Layout

struct FlowLayout: Layout {
    var spacing: CGFloat = 8

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let result = arrangeSubviews(proposal: proposal, subviews: subviews)
        return result.size
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let result = arrangeSubviews(proposal: proposal, subviews: subviews)

        for (index, subview) in subviews.enumerated() {
            subview.place(at: CGPoint(x: bounds.minX + result.positions[index].x,
                                       y: bounds.minY + result.positions[index].y),
                          proposal: .unspecified)
        }
    }

    private func arrangeSubviews(proposal: ProposedViewSize, subviews: Subviews) -> (size: CGSize, positions: [CGPoint]) {
        let maxWidth = proposal.width ?? .infinity
        var positions: [CGPoint] = []
        var x: CGFloat = 0
        var y: CGFloat = 0
        var rowHeight: CGFloat = 0

        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)

            if x + size.width > maxWidth && x > 0 {
                x = 0
                y += rowHeight + spacing
                rowHeight = 0
            }

            positions.append(CGPoint(x: x, y: y))
            rowHeight = max(rowHeight, size.height)
            x += size.width + spacing
        }

        return (CGSize(width: maxWidth, height: y + rowHeight), positions)
    }
}
