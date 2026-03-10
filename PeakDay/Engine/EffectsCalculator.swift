import Foundation
import SwiftData

// MARK: - Effects Calculator

final class EffectsCalculator {
    static let shared = EffectsCalculator()

    private let substanceDB = SubstanceDatabase.shared
    private let effectDB = EffectDataDatabase.shared
    private let interactionMatrix = InteractionMatrix.shared
    private let profileEngine = ProfileModifierEngine.shared

    private init() {}

    // MARK: - Profile Integration

    /// Calculate effects with profile data for personalized results
    func calculateEffects(for entries: [SessionEntry], with profile: UserProfile?) -> CalculatedEffects {
        var effects = calculateEffects(for: entries)

        guard let profile = profile else { return effects }

        // Get substances for profile engine
        let substances = entries.compactMap { substanceDB.substance(byID: $0.substanceID) }

        // Use the comprehensive ProfileModifierEngine
        let comprehensiveModifiers = profileEngine.calculateModifiers(
            profile: profile,
            substances: substances,
            entries: entries
        )

        // Store comprehensive modifiers
        effects.comprehensiveModifiers = comprehensiveModifiers

        // Also populate legacy fields for backwards compatibility
        var profileWarnings: [String] = []

        // Convert ProfileWarningItems to string warnings (legacy format)
        for warning in comprehensiveModifiers.sortedWarnings {
            let severityPrefix = warning.severity.rawValue
            profileWarnings.append("\(severityPrefix): \(warning.title) - \(warning.message)")
        }

        // Add notes as lower-priority warnings
        for note in comprehensiveModifiers.notes {
            profileWarnings.append("NOTE: \(note)")
        }

        effects.profileWarnings = profileWarnings

        // Create legacy ProfileModifiers for backwards compatibility
        var toleranceNote: String? = nil
        if let firstEntry = entries.first,
           let substance = substanceDB.substance(byID: firstEntry.substanceID),
           let tolerances = profile.substanceTolerances {

            let toleranceCategory = mapSubstanceCategoryToTolerance(substance.category)
            if let category = toleranceCategory,
               let tolerance = tolerances.first(where: { $0.category == category }) {
                let level = tolerance.toleranceLevel
                if level != .none {
                    let reductionPercent = Int((1 - level.effectMultiplier) * 100)
                    toleranceNote = "\(level.rawValue) tolerance - effects may be \(reductionPercent)% reduced"
                }
            }
        }

        effects.profileModifiers = ProfileModifiers(
            durationMultiplier: comprehensiveModifiers.durationMultiplier,
            toleranceNote: toleranceNote,
            recoveryMultiplier: comprehensiveModifiers.recoveryMultiplier
        )

        return effects
    }

    // MARK: - Helper for Tolerance Mapping

    private func mapSubstanceCategoryToTolerance(_ category: SubstanceCategory) -> ToleranceCategory? {
        switch category {
        case .alcohol: return .alcohol
        case .cannabinoid: return .cannabis
        case .stimulant: return .stimulants
        case .opioid: return .opioids
        case .benzodiazepine: return .benzodiazepines
        case .psychedelic: return .psychedelics
        case .dissociative: return .dissociatives
        case .empathogen: return .mdmaEmpathogens
        case .nootropic: return .caffeine
        default: return nil
        }
    }

    // MARK: - Calculate Effects

    func calculateEffects(for entries: [SessionEntry]) -> CalculatedEffects {
        let now = Date()

        // Get substances
        let substances = entries.compactMap { substanceDB.substance(byID: $0.substanceID) }
        let substanceIDs = entries.map { $0.substanceID }

        // Calculate current phase for first substance (simplified)
        let (currentPhase, phaseEndTime) = calculateCurrentPhase(for: entries.first, at: now)

        // Calculate windows
        let (peakWindow, comedownWindow, afterEffectsEnd) = calculateTimeWindows(for: entries, at: now)

        // Generate full session timeline for multi-substance visualization
        let sessionTimeline = MixingEngine.shared.calculateSessionTimeline(entries: entries, profile: nil)

        // Aggregate effects
        let sleepImpact = aggregateSleepImpact(for: entries)
        let neurochemistry = aggregateNeurochemistry(for: substances)
        let cognitiveImpact = aggregateCognitiveImpact(for: entries)
        let longTermRisks = aggregateLongTermRisks(for: entries)
        let bodyTimeline = aggregateBodyTimeline(for: entries, at: now)

        // Check interactions
        let interactionResult = interactionMatrix.checkCombination(substanceIDs: substanceIDs)

        // Generate critical warnings
        var criticalWarnings: [String] = []
        if interactionResult.hasLifeThreateningRisk {
            criticalWarnings.append("LIFE-THREATENING COMBINATION DETECTED")
        }
        if interactionResult.hasDangerousRisk {
            criticalWarnings.append("Dangerous interaction detected - review warnings carefully")
        }

        return CalculatedEffects(
            entries: entries,
            substances: substances,
            currentPhase: currentPhase,
            phaseEndTime: phaseEndTime,
            peakWindow: peakWindow,
            comedownWindow: comedownWindow,
            afterEffectsEnd: afterEffectsEnd,
            sessionTimeline: sessionTimeline,
            sleepImpact: sleepImpact,
            neurochemistry: neurochemistry,
            cognitiveImpact: cognitiveImpact,
            longTermRisks: longTermRisks,
            bodyTimeline: bodyTimeline,
            interactions: interactionResult.interactions,
            criticalWarnings: criticalWarnings,
            combinationRisk: interactionResult.interactions.isEmpty ? nil : interactionResult.overallRisk
        )
    }

    // MARK: - Phase Calculation

    private func calculateCurrentPhase(for entry: SessionEntry?, at now: Date) -> (EffectPhase, Date?) {
        guard let entry = entry,
              let substance = substanceDB.substance(byID: entry.substanceID) else {
            return (.baseline, nil)
        }

        let pk = substance.pharmacokinetics
        let route = entry.route
        let consumedAt = entry.consumedAt
        let minutesSinceConsumption = now.timeIntervalSince(consumedAt) / 60

        // Get timing data
        let onsetMinutes = pk.onsetByRoute[route]?.typicalMinutes ?? pk.onsetByRoute[.oral]?.typicalMinutes ?? 30
        let peakMinutes = pk.peakByRoute[route]?.typicalMinutes ?? pk.peakByRoute[.oral]?.typicalMinutes ?? 60
        let durationMinutes = pk.durationByRoute[route]?.typicalMinutes ?? pk.durationByRoute[.oral]?.typicalMinutes ?? 240

        // Determine phase
        if minutesSinceConsumption < onsetMinutes {
            let phaseEnd = consumedAt.addingTimeInterval(onsetMinutes * 60)
            return (.onset, phaseEnd)
        } else if minutesSinceConsumption < peakMinutes {
            let phaseEnd = consumedAt.addingTimeInterval(peakMinutes * 60)
            return (.comeUp, phaseEnd)
        } else if minutesSinceConsumption < peakMinutes + 60 { // Peak window ~1 hour
            let phaseEnd = consumedAt.addingTimeInterval((peakMinutes + 60) * 60)
            return (.peak, phaseEnd)
        } else if minutesSinceConsumption < durationMinutes {
            let phaseEnd = consumedAt.addingTimeInterval(durationMinutes * 60)
            return (.comeDown, phaseEnd)
        } else if minutesSinceConsumption < durationMinutes * 1.5 {
            let phaseEnd = consumedAt.addingTimeInterval(durationMinutes * 1.5 * 60)
            return (.afterEffects, phaseEnd)
        } else {
            return (.baseline, nil)
        }
    }

    private func calculateTimeWindows(for entries: [SessionEntry], at now: Date) -> (DateInterval?, DateInterval?, Date?) {
        guard let firstEntry = entries.first,
              let substance = substanceDB.substance(byID: firstEntry.substanceID) else {
            return (nil, nil, nil)
        }

        let pk = substance.pharmacokinetics
        let route = firstEntry.route
        let consumedAt = firstEntry.consumedAt

        let peakStart = pk.peakByRoute[route]?.minMinutes ?? 30
        let peakEnd = pk.peakByRoute[route]?.maxMinutes ?? 120
        let duration = pk.durationByRoute[route]?.maxMinutes ?? 300

        let peakWindow = DateInterval(
            start: consumedAt.addingTimeInterval(peakStart * 60),
            end: consumedAt.addingTimeInterval(peakEnd * 60)
        )

        let comedownWindow = DateInterval(
            start: consumedAt.addingTimeInterval(peakEnd * 60),
            end: consumedAt.addingTimeInterval(duration * 60)
        )

        let afterEffectsEnd = consumedAt.addingTimeInterval(duration * 1.5 * 60)

        return (peakWindow, comedownWindow, afterEffectsEnd)
    }

    // MARK: - Aggregate Sleep Impact

    private func aggregateSleepImpact(for entries: [SessionEntry]) -> AggregateSleepImpact {
        var totalQualityReduction: ClosedRange<Int> = 0...0
        var totalRemSuppression: ClosedRange<Int> = 0...0
        var maxOnsetDelay = 0
        var affectedHours: ClosedRange<Int> = 0...0
        var allReboundEffects: [String] = []
        var maxRecoveryNights = 1

        for entry in entries {
            guard let effectData = effectDB.data(for: entry.substanceID) else { continue }
            let sleep = effectData.sleepImpact

            // Combine effects (simplified - in reality would be more complex)
            let qualityMin = Int(sleep.qualityReduction.min)
            let qualityMax = Int(sleep.qualityReduction.max)
            totalQualityReduction = min(100, Int(totalQualityReduction.lowerBound) + qualityMin)...min(100, Int(totalQualityReduction.upperBound) + qualityMax)

            let remMin = Int(sleep.remSuppression.min)
            let remMax = Int(sleep.remSuppression.max)
            totalRemSuppression = min(100, Int(totalRemSuppression.lowerBound) + remMin)...min(100, Int(totalRemSuppression.upperBound) + remMax)

            maxOnsetDelay = max(maxOnsetDelay, Int(sleep.onsetDelayMinutes.maxMinutes))

            let hoursMin = Int(sleep.totalSleepReduction.minMinutes / 60)
            let hoursMax = Int(sleep.totalSleepReduction.maxMinutes / 60)
            affectedHours = (Int(affectedHours.lowerBound) + hoursMin)...(Int(affectedHours.upperBound) + hoursMax)

            allReboundEffects.append(contentsOf: sleep.reboundEffects)
            maxRecoveryNights = max(maxRecoveryNights, sleep.recoveryNights)
        }

        // Generate onset delay description
        let onsetDelayDesc: String
        if maxOnsetDelay <= 0 {
            onsetDelayDesc = "May help with sleep onset"
        } else if maxOnsetDelay < 60 {
            onsetDelayDesc = "Sleep onset may be delayed by up to \(maxOnsetDelay) minutes"
        } else {
            onsetDelayDesc = "Sleep onset likely delayed by \(maxOnsetDelay / 60)-\(maxOnsetDelay / 60 + 2) hours"
        }

        // Generate summary
        let summary: String
        if totalQualityReduction.upperBound > 50 {
            summary = "Significant sleep disruption expected. Plan for reduced productivity tomorrow."
        } else if totalQualityReduction.upperBound > 25 {
            summary = "Moderate sleep quality impact. You may feel less rested."
        } else if totalQualityReduction.upperBound > 0 {
            summary = "Minor sleep impact expected."
        } else {
            summary = "Minimal expected impact on sleep."
        }

        return AggregateSleepImpact(
            qualityReductionPercent: totalQualityReduction,
            remSuppressionPercent: totalRemSuppression,
            onsetDelayDescription: onsetDelayDesc,
            affectedHours: affectedHours,
            reboundEffects: Array(Set(allReboundEffects)),
            recoveryNights: maxRecoveryNights,
            summary: summary
        )
    }

    // MARK: - Aggregate Neurochemistry

    private func aggregateNeurochemistry(for substances: [Substance]) -> NeurochemistryProfile {
        var systems: [(system: NeurotransmitterSystem, action: String, description: String)] = []
        var depletionRisks: [String] = []
        var reboundExpected = false
        var reboundOnset: String? = nil
        var reboundDuration: String? = nil

        for substance in substances {
            for mechanism in substance.mechanisms {
                systems.append((
                    system: mechanism.system,
                    action: mechanism.action.rawValue,
                    description: mechanism.description
                ))
            }

            // Check for depletion-prone substances
            if substance.category == .stimulant || substance.category == .empathogen {
                if substance.neurotransmitters.contains(.dopamine) {
                    depletionRisks.append("Dopamine depletion possible - may cause low mood/anhedonia")
                }
                if substance.neurotransmitters.contains(.serotonin) {
                    depletionRisks.append("Serotonin depletion likely - expect mood dip in 1-3 days")
                    reboundExpected = true
                    reboundOnset = "24-72 hours after use"
                    reboundDuration = "2-7 days"
                }
            }
        }

        return NeurochemistryProfile(
            affectedSystems: systems,
            reboundExpected: reboundExpected,
            reboundOnset: reboundOnset,
            reboundDuration: reboundDuration,
            depletionRisk: Array(Set(depletionRisks))
        )
    }

    // MARK: - Aggregate Cognitive Impact

    private func aggregateCognitiveImpact(for entries: [SessionEntry]) -> AggregateCognitiveImpact {
        var maxImpairmentMinutes: Double = 0
        var allDomains: [CognitiveDomain] = []
        var crashExpected = false
        var crashWindow: String? = nil
        var fogDuration: String? = nil

        for entry in entries {
            guard let effectData = effectDB.data(for: entry.substanceID) else { continue }
            let cognitive = effectData.cognitiveImpact

            maxImpairmentMinutes = max(maxImpairmentMinutes, cognitive.acuteImpairmentHours.maxMinutes)
            allDomains.append(contentsOf: cognitive.affectedDomains)

            if let onset = cognitive.crashOnset {
                crashExpected = true
                let typicalMinutes = onset.typicalMinutes ?? onset.minMinutes
                let hours = Int(typicalMinutes / 60)
                crashWindow = "\(hours)-\(hours + 2) hours after use"
            }

            if let fog = cognitive.fogDuration {
                let fogHours = Int(fog.maxMinutes / 60)
                fogDuration = "Up to \(fogHours) hours"
            }
        }

        let impairmentHours = Int(maxImpairmentMinutes / 60)
        let impairmentDesc = impairmentHours > 0 ? "\(impairmentHours)-\(impairmentHours + 2) hours" : "Minimal"

        // Deduplicate domains by name
        var seenDomains: Set<String> = []
        let uniqueDomains = allDomains.filter { domain in
            if seenDomains.contains(domain.name) { return false }
            seenDomains.insert(domain.name)
            return true
        }

        return AggregateCognitiveImpact(
            impairmentDuration: impairmentDesc,
            affectedDomains: uniqueDomains,
            crashExpected: crashExpected,
            crashWindow: crashWindow,
            fogDuration: fogDuration
        )
    }

    // MARK: - Aggregate Long-Term Risks

    private func aggregateLongTermRisks(for entries: [SessionEntry]) -> AggregateLongTermRisks {
        var worstToleranceRate: ToleranceRate = .none
        var worstDependenceRisk: RiskLevel = .low
        var worstWithdrawalSeverity: WithdrawalSeverity = .none
        var allNeurologicalConcerns: [String] = []
        var longestRecoveryWeeks = 1

        for entry in entries {
            guard let effectData = effectDB.data(for: entry.substanceID) else { continue }
            let longTerm = effectData.longTermEffects

            // Get worst values
            if toleranceRateOrder(longTerm.toleranceBuildup.developmentRate) > toleranceRateOrder(worstToleranceRate) {
                worstToleranceRate = longTerm.toleranceBuildup.developmentRate
            }

            if longTerm.dependenceRisk.physicalDependence > worstDependenceRisk {
                worstDependenceRisk = longTerm.dependenceRisk.physicalDependence
            }
            if longTerm.dependenceRisk.psychologicalDependence > worstDependenceRisk {
                worstDependenceRisk = longTerm.dependenceRisk.psychologicalDependence
            }

            if withdrawalOrder(longTerm.dependenceRisk.withdrawalSeverity) > withdrawalOrder(worstWithdrawalSeverity) {
                worstWithdrawalSeverity = longTerm.dependenceRisk.withdrawalSeverity
            }

            allNeurologicalConcerns.append(contentsOf: longTerm.neurologicalImpact)
            longestRecoveryWeeks = max(longestRecoveryWeeks, longTerm.recoveryTimeline.neurochemicalRecoveryWeeks)
        }

        let recoveryDesc = longestRecoveryWeeks <= 1 ? "1-2 days" : "\(longestRecoveryWeeks) weeks for neurochemical normalization"

        return AggregateLongTermRisks(
            toleranceRate: worstToleranceRate,
            dependenceRisk: worstDependenceRisk,
            withdrawalSeverity: worstWithdrawalSeverity,
            neurologicalConcerns: Array(Set(allNeurologicalConcerns)),
            recoveryTimeline: recoveryDesc
        )
    }

    private func toleranceRateOrder(_ rate: ToleranceRate) -> Int {
        switch rate {
        case .none: return 0
        case .slow: return 1
        case .moderate: return 2
        case .rapid: return 3
        case .veryRapid: return 4
        }
    }

    private func withdrawalOrder(_ severity: WithdrawalSeverity) -> Int {
        switch severity {
        case .none: return 0
        case .mild: return 1
        case .moderate: return 2
        case .severe: return 3
        case .lifeThreatening: return 4
        }
    }

    // MARK: - Aggregate Body Timeline

    private func aggregateBodyTimeline(for entries: [SessionEntry], at now: Date) -> AggregateBodyTimeline {
        guard let firstEntry = entries.first,
              let effectData = effectDB.data(for: firstEntry.substanceID) else {
            return AggregateBodyTimeline(
                currentPhase: "Unknown",
                peakWindow: "Unknown",
                cardiovascularPeak: nil,
                temperatureRisks: [],
                hydrationNotes: [],
                comedownExpected: nil,
                comedownSymptoms: []
            )
        }

        let body = effectData.bodyTimeline
        let consumedAt = firstEntry.consumedAt

        // Calculate peak window time
        let peakStart = consumedAt.addingTimeInterval(body.peakPhysicalEffects.minMinutes * 60)
        let peakEnd = consumedAt.addingTimeInterval(body.peakPhysicalEffects.maxMinutes * 60)
        let peakWindow = formatTimeRange(from: peakStart, to: peakEnd, relativeTo: now)

        // Cardiovascular peak
        var cardiovascularPeak: String? = nil
        if let cvPeak = body.cardiovascularStressPeak {
            let cvStart = consumedAt.addingTimeInterval(cvPeak.minMinutes * 60)
            let cvEnd = consumedAt.addingTimeInterval(cvPeak.maxMinutes * 60)
            cardiovascularPeak = formatTimeRange(from: cvStart, to: cvEnd, relativeTo: now)
        }

        // Comedown
        var comedownExpected: String? = nil
        if let comedownOnset = body.comedownOnset {
            let typicalMinutes = comedownOnset.typicalMinutes ?? comedownOnset.minMinutes
            let comedownStart = consumedAt.addingTimeInterval(typicalMinutes * 60)
            comedownExpected = formatTime(comedownStart, relativeTo: now)
        }

        // Current phase
        let (phase, _) = calculateCurrentPhase(for: firstEntry, at: now)

        return AggregateBodyTimeline(
            currentPhase: phase.rawValue,
            peakWindow: peakWindow,
            cardiovascularPeak: cardiovascularPeak,
            temperatureRisks: body.temperatureRisks,
            hydrationNotes: body.hydrationConcerns,
            comedownExpected: comedownExpected,
            comedownSymptoms: body.comedownSymptoms
        )
    }

    // MARK: - Formatting Helpers

    private func formatTimeRange(from start: Date, to end: Date, relativeTo now: Date) -> String {
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .abbreviated

        if now < start {
            return "In \(formatter.localizedString(for: start, relativeTo: now)) to \(formatter.localizedString(for: end, relativeTo: now))"
        } else if now < end {
            return "Now until \(formatter.localizedString(for: end, relativeTo: now))"
        } else {
            return "Passed"
        }
    }

    private func formatTime(_ date: Date, relativeTo now: Date) -> String {
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .full
        return formatter.localizedString(for: date, relativeTo: now)
    }
}
