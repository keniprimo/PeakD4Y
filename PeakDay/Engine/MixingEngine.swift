import Foundation

// MARK: - Multi-Substance Mixing Engine
/// Comprehensive engine for computing temporal interactions between multiple substances.
/// Handles synergistic, antagonistic, and serotonergic interactions across time.

final class MixingEngine {
    static let shared = MixingEngine()

    private let substanceDB = SubstanceDatabase.shared
    private let interactionMatrix = InteractionMatrix.shared
    private let profileEngine = ProfileModifierEngine.shared

    private init() {}

    // MARK: - Main Entry Point

    /// Calculate complete session timeline with all interactions
    func calculateSessionTimeline(
        entries: [SessionEntry],
        profile: UserProfile?
    ) -> SessionTimeline {
        guard !entries.isEmpty else {
            return SessionTimeline.empty
        }

        // Get substances for all entries
        let substances = entries.compactMap { substanceDB.substance(byID: $0.substanceID) }

        // Calculate individual substance timelines
        var substanceTimelines: [SubstanceTimeline] = []
        for (entry, substance) in zip(entries, substances) {
            let timeline = calculateSubstanceTimeline(
                entry: entry,
                substance: substance,
                profile: profile
            )
            substanceTimelines.append(timeline)
        }

        // Find the overall session window
        let sessionStart = entries.map { $0.consumedAt }.min() ?? Date()
        let sessionEnd = substanceTimelines.map { $0.residualEnd }.max() ?? sessionStart.addingTimeInterval(24 * 3600)

        // Calculate overlap windows where multiple substances are active
        let overlapWindows = calculateOverlapWindows(timelines: substanceTimelines)

        // Calculate interaction effects for each overlap
        let interactionZones = calculateInteractionZones(
            overlaps: overlapWindows,
            timelines: substanceTimelines,
            entries: entries,
            profile: profile
        )

        // Calculate total body load curve
        let bodyLoadCurve = calculateBodyLoadCurve(
            timelines: substanceTimelines,
            interactionZones: interactionZones,
            sessionStart: sessionStart,
            sessionEnd: sessionEnd
        )

        // Calculate serotonergic load across time
        let serotonergicProfile = calculateSerotonergicProfile(
            timelines: substanceTimelines,
            profile: profile,
            sessionStart: sessionStart,
            sessionEnd: sessionEnd
        )

        // Calculate combined impacts
        let combinedSleepImpact = calculateCombinedSleepImpact(
            timelines: substanceTimelines,
            interactionZones: interactionZones
        )

        let combinedBrainImpact = calculateCombinedBrainImpact(
            timelines: substanceTimelines,
            interactionZones: interactionZones,
            serotonergicProfile: serotonergicProfile
        )

        let combinedBodyImpact = calculateCombinedBodyImpact(
            timelines: substanceTimelines,
            interactionZones: interactionZones,
            bodyLoadCurve: bodyLoadCurve
        )

        let combinedLongTermImpact = calculateCombinedLongTermImpact(
            timelines: substanceTimelines,
            interactionZones: interactionZones
        )

        return SessionTimeline(
            sessionStart: sessionStart,
            sessionEnd: sessionEnd,
            substanceTimelines: substanceTimelines,
            overlapWindows: overlapWindows,
            interactionZones: interactionZones,
            bodyLoadCurve: bodyLoadCurve,
            serotonergicProfile: serotonergicProfile,
            combinedSleepImpact: combinedSleepImpact,
            combinedBrainImpact: combinedBrainImpact,
            combinedBodyImpact: combinedBodyImpact,
            combinedLongTermImpact: combinedLongTermImpact
        )
    }

    // MARK: - Individual Substance Timeline

    private func calculateSubstanceTimeline(
        entry: SessionEntry,
        substance: Substance,
        profile: UserProfile?
    ) -> SubstanceTimeline {
        let pk = substance.pharmacokinetics
        let route = entry.route
        let consumedAt = entry.consumedAt

        // Get timing data for this route
        let onset = pk.onsetByRoute[route] ?? TimeRange(minMinutes: 15, maxMinutes: 45, typicalMinutes: 30)
        let peak = pk.peakByRoute[route] ?? TimeRange(minMinutes: 60, maxMinutes: 180, typicalMinutes: 120)
        let duration = pk.durationByRoute[route] ?? TimeRange(minMinutes: 180, maxMinutes: 360, typicalMinutes: 240)

        // Apply profile modifiers if available
        var durationMultiplier = 1.0
        if let profile = profile {
            let mods = profileEngine.calculateModifiers(
                profile: profile,
                substances: [substance],
                entries: [entry]
            )
            durationMultiplier = mods.durationMultiplier
        }

        // Calculate phase boundaries
        let onsetStart = consumedAt
        let onsetEnd = consumedAt.addingTimeInterval(onset.typicalMinutes ?? onset.minMinutes * 60)

        let comeUpEnd = consumedAt.addingTimeInterval((peak.minMinutes) * 60 * durationMultiplier)

        let peakStart = comeUpEnd
        let peakEnd = consumedAt.addingTimeInterval((peak.maxMinutes) * 60 * durationMultiplier)

        let comedownStart = peakEnd
        let comedownEnd = consumedAt.addingTimeInterval((duration.typicalMinutes ?? duration.maxMinutes) * 60 * durationMultiplier)

        // Residual effects typically last 0.5-1x the main duration
        let residualMultiplier = getResidualMultiplier(for: substance.category)
        let residualEnd = comedownEnd.addingTimeInterval(
            (duration.typicalMinutes ?? duration.maxMinutes) * 60 * residualMultiplier * durationMultiplier
        )

        // Create phase windows
        let phases: [PhaseWindow] = [
            PhaseWindow(
                phase: .onset,
                start: onsetStart,
                end: onsetEnd,
                intensity: 0.2
            ),
            PhaseWindow(
                phase: .comeUp,
                start: onsetEnd,
                end: comeUpEnd,
                intensity: 0.6
            ),
            PhaseWindow(
                phase: .peak,
                start: peakStart,
                end: peakEnd,
                intensity: 1.0
            ),
            PhaseWindow(
                phase: .comeDown,
                start: comedownStart,
                end: comedownEnd,
                intensity: 0.5
            ),
            PhaseWindow(
                phase: .afterEffects,
                start: comedownEnd,
                end: residualEnd,
                intensity: 0.15
            )
        ]

        // Calculate neurotransmitter activity profile
        let neurotransmitterProfile = calculateNeurotransmitterProfile(
            substance: substance,
            phases: phases
        )

        // Calculate dose intensity factor (relative to typical dose)
        let doseIntensity = calculateDoseIntensity(entry: entry, substance: substance)

        return SubstanceTimeline(
            entryID: entry.id,
            substanceID: substance.id,
            substanceName: substance.name,
            category: substance.category,
            consumedAt: consumedAt,
            dose: entry.dose,
            route: route,
            phases: phases,
            onsetStart: onsetStart,
            peakStart: peakStart,
            peakEnd: peakEnd,
            comedownEnd: comedownEnd,
            residualEnd: residualEnd,
            neurotransmitterProfile: neurotransmitterProfile,
            doseIntensity: doseIntensity,
            durationMultiplier: durationMultiplier
        )
    }

    private func getResidualMultiplier(for category: SubstanceCategory) -> Double {
        switch category {
        case .stimulant: return 0.8 // Crash period
        case .empathogen: return 1.2 // Extended recovery
        case .psychedelic: return 0.6 // Gradual return
        case .opioid: return 0.5
        case .benzodiazepine: return 0.7
        case .alcohol: return 0.6 // Hangover
        case .cannabinoid: return 0.4
        case .dissociative: return 0.5
        default: return 0.5
        }
    }

    private func calculateNeurotransmitterProfile(
        substance: Substance,
        phases: [PhaseWindow]
    ) -> NeurotransmitterActivityProfile {
        var activities: [NeurotransmitterSystem: Double] = [:]

        for nt in substance.neurotransmitters {
            // Base activity level from substance's mechanism
            let activity = getBaseNeurotransmitterActivity(substance: substance, system: nt)
            activities[nt] = activity
        }

        return NeurotransmitterActivityProfile(
            baseActivities: activities,
            serotonergicLoad: getSerotonergicLoad(substance),
            dopaminergicLoad: getDopaminergicLoad(substance),
            gabaergicLoad: getGABAergicLoad(substance),
            noradrenergicLoad: getNoradrenergicLoad(substance)
        )
    }

    private func getBaseNeurotransmitterActivity(substance: Substance, system: NeurotransmitterSystem) -> Double {
        // Return relative activity 0-1 based on substance category and known mechanisms
        switch (substance.category, system) {
        case (.empathogen, .serotonin): return 0.9
        case (.empathogen, .dopamine): return 0.7
        case (.empathogen, .norepinephrine): return 0.6
        case (.stimulant, .dopamine): return 0.9
        case (.stimulant, .norepinephrine): return 0.8
        case (.stimulant, .serotonin): return 0.3
        case (.psychedelic, .serotonin): return 0.8
        case (.opioid, .opioidSystem): return 0.95
        case (.opioid, .dopamine): return 0.4
        case (.benzodiazepine, .gaba): return 0.9
        case (.alcohol, .gaba): return 0.7
        case (.alcohol, .glutamate): return 0.5 // Inhibition
        case (.cannabinoid, .endocannabinoid): return 0.8
        case (.dissociative, .glutamate): return 0.8
        default: return 0.3
        }
    }

    private func getSerotonergicLoad(_ substance: Substance) -> Double {
        switch substance.category {
        case .empathogen: return 0.95 // MDMA is extremely serotonergic
        case .psychedelic: return 0.7 // 5-HT2A agonists
        case .stimulant:
            // Some stimulants are more serotonergic than others
            if substance.name.lowercased().contains("methamphetamine") {
                return 0.5
            }
            return 0.2
        default: return 0.0
        }
    }

    private func getDopaminergicLoad(_ substance: Substance) -> Double {
        switch substance.category {
        case .stimulant: return 0.9
        case .empathogen: return 0.7
        case .opioid: return 0.4
        case .alcohol: return 0.3
        default: return 0.1
        }
    }

    private func getGABAergicLoad(_ substance: Substance) -> Double {
        switch substance.category {
        case .benzodiazepine: return 0.95
        case .alcohol: return 0.8
        case .depressant: return 0.85
        case .opioid: return 0.3
        default: return 0.0
        }
    }

    private func getNoradrenergicLoad(_ substance: Substance) -> Double {
        switch substance.category {
        case .stimulant: return 0.85
        case .empathogen: return 0.7
        case .psychedelic: return 0.4
        default: return 0.1
        }
    }

    private func calculateDoseIntensity(entry: SessionEntry, substance: Substance) -> Double {
        // This would ideally compare to known dose ranges
        // For now, return 1.0 as baseline (average dose)
        // Could be enhanced with actual dose comparison logic
        return 1.0
    }

    // MARK: - Overlap Window Detection

    private func calculateOverlapWindows(timelines: [SubstanceTimeline]) -> [OverlapWindow] {
        guard timelines.count >= 2 else { return [] }

        var overlaps: [OverlapWindow] = []

        // Collect all time points where any substance phase changes
        var timePoints: Set<Date> = []
        for timeline in timelines {
            for phase in timeline.phases {
                timePoints.insert(phase.start)
                timePoints.insert(phase.end)
            }
        }

        let sortedTimes = timePoints.sorted()

        // Check each interval between time points
        for i in 0..<(sortedTimes.count - 1) {
            let intervalStart = sortedTimes[i]
            let intervalEnd = sortedTimes[i + 1]
            let midpoint = intervalStart.addingTimeInterval(intervalEnd.timeIntervalSince(intervalStart) / 2)

            // Find which substances are active during this interval
            var activeSubstances: [(SubstanceTimeline, PhaseWindow)] = []

            for timeline in timelines {
                if let phase = timeline.phaseAt(time: midpoint) {
                    activeSubstances.append((timeline, phase))
                }
            }

            // If 2+ substances are active, this is an overlap window
            if activeSubstances.count >= 2 {
                let overlap = OverlapWindow(
                    start: intervalStart,
                    end: intervalEnd,
                    activeSubstances: activeSubstances.map { ($0.0, $0.1) }
                )
                overlaps.append(overlap)
            }
        }

        // Merge adjacent overlaps with same active substances
        return mergeAdjacentOverlaps(overlaps)
    }

    private func mergeAdjacentOverlaps(_ overlaps: [OverlapWindow]) -> [OverlapWindow] {
        guard !overlaps.isEmpty else { return [] }

        var merged: [OverlapWindow] = []
        var current = overlaps[0]

        for i in 1..<overlaps.count {
            let next = overlaps[i]

            // Check if same set of substances and adjacent in time
            let currentIDs = Set(current.activeSubstances.map { $0.0.substanceID })
            let nextIDs = Set(next.activeSubstances.map { $0.0.substanceID })

            if currentIDs == nextIDs && current.end == next.start {
                // Merge
                current = OverlapWindow(
                    start: current.start,
                    end: next.end,
                    activeSubstances: current.activeSubstances
                )
            } else {
                merged.append(current)
                current = next
            }
        }
        merged.append(current)

        return merged
    }

    // MARK: - Interaction Zone Calculation

    private func calculateInteractionZones(
        overlaps: [OverlapWindow],
        timelines: [SubstanceTimeline],
        entries: [SessionEntry],
        profile: UserProfile?
    ) -> [InteractionZone] {
        var zones: [InteractionZone] = []

        for overlap in overlaps {
            let substanceIDs = overlap.activeSubstances.map { $0.0.substanceID }
            let substances = substanceIDs.compactMap { substanceDB.substance(byID: $0) }

            // Determine interaction type and severity
            let interactionType = determineInteractionType(substances: substances, overlap: overlap)
            let severity = calculateInteractionSeverity(
                substances: substances,
                overlap: overlap,
                profile: profile
            )

            // Generate warnings for this overlap
            let warnings = generateOverlapWarnings(
                substances: substances,
                overlap: overlap,
                interactionType: interactionType,
                profile: profile
            )

            // Calculate combined intensity during this overlap
            let combinedIntensity = calculateCombinedIntensity(
                overlap: overlap,
                interactionType: interactionType
            )

            zones.append(InteractionZone(
                start: overlap.start,
                end: overlap.end,
                involvedSubstances: substances.map { $0.name },
                interactionType: interactionType,
                severity: severity,
                combinedIntensity: combinedIntensity,
                warnings: warnings,
                description: generateOverlapDescription(
                    substances: substances,
                    overlap: overlap,
                    interactionType: interactionType
                )
            ))
        }

        // Also detect sequential effects (one ending while another continues)
        let sequentialEffects = detectSequentialEffects(timelines: timelines)
        zones.append(contentsOf: sequentialEffects)

        return zones.sorted { $0.start < $1.start }
    }

    private func determineInteractionType(
        substances: [Substance],
        overlap: OverlapWindow
    ) -> CombinedInteractionType {
        let categories = Set(substances.map { $0.category })

        // Check for synergistic CNS depression
        let cnsDepressants: Set<SubstanceCategory> = [.alcohol, .opioid, .benzodiazepine, .depressant]
        let depressantCount = categories.intersection(cnsDepressants).count
        if depressantCount >= 2 {
            return .synergisticCNSDepression
        }

        // Check for serotonergic synergy
        let serotonergicCategories: Set<SubstanceCategory> = [.empathogen, .psychedelic]
        if !categories.intersection(serotonergicCategories).isEmpty {
            // Check for serotonin syndrome risk
            let hasEmpathogen = categories.contains(.empathogen)
            let hasPsychedelic = categories.contains(.psychedelic)
            if hasEmpathogen || hasPsychedelic {
                return .serotonergicSynergy
            }
        }

        // Check for cardiovascular synergy (stimulants)
        if categories.contains(.stimulant) && categories.contains(.empathogen) {
            return .cardiovascularSynergy
        }

        // Check for antagonistic effects
        if categories.contains(.stimulant) && !categories.intersection(cnsDepressants).isEmpty {
            return .antagonistic
        }

        // Check for psychedelic + cannabis amplification
        if categories.contains(.psychedelic) && categories.contains(.cannabinoid) {
            return .psychedelicAmplification
        }

        return .additive
    }

    private func calculateInteractionSeverity(
        substances: [Substance],
        overlap: OverlapWindow,
        profile: UserProfile?
    ) -> InteractionSeverity {
        // Check known dangerous combinations
        let substanceIDs = substances.map { $0.id }
        let result = interactionMatrix.checkCombination(substanceIDs: substanceIDs)

        // Map interaction risk to severity
        switch result.overallRisk {
        case .lifeThreatening:
            return .lifeThreatening
        case .dangerous:
            return .dangerous
        case .high:
            return .high
        case .moderate:
            return .moderate
        case .low, .synergistic:
            return .low
        }
    }

    private func calculateCombinedIntensity(
        overlap: OverlapWindow,
        interactionType: CombinedInteractionType
    ) -> Double {
        let baseIntensities = overlap.activeSubstances.map { $0.1.intensity }
        let sumIntensity = baseIntensities.reduce(0, +)

        switch interactionType {
        case .synergisticCNSDepression:
            // Effects multiply, not add
            return min(baseIntensities.reduce(1.0) { $0 * (1 + $1) }, 2.5)
        case .serotonergicSynergy:
            return sumIntensity * 1.5
        case .cardiovascularSynergy:
            return sumIntensity * 1.4
        case .psychedelicAmplification:
            return sumIntensity * 1.6
        case .antagonistic:
            // Partial blunting
            return sumIntensity * 0.8
        case .additive:
            return sumIntensity
        case .sequential:
            // Sequential effects compound over time
            return sumIntensity * 1.2
        }
    }

    private func generateOverlapWarnings(
        substances: [Substance],
        overlap: OverlapWindow,
        interactionType: CombinedInteractionType,
        profile: UserProfile?
    ) -> [InteractionWarning] {
        var warnings: [InteractionWarning] = []

        switch interactionType {
        case .synergisticCNSDepression:
            warnings.append(InteractionWarning(
                severity: .critical,
                title: "CNS Depression Synergy",
                message: "Multiple CNS depressants active simultaneously. Respiratory depression risk is greatly elevated.",
                recommendation: "This combination can be fatal. Do not use together.",
                activeWindow: overlap.start...overlap.end
            ))

        case .serotonergicSynergy:
            warnings.append(InteractionWarning(
                severity: .critical,
                title: "Serotonin Syndrome Risk",
                message: "Combined serotonergic activity during this window increases risk of serotonin syndrome.",
                recommendation: "Watch for symptoms: hyperthermia, muscle rigidity, rapid heart rate, confusion. Seek emergency care if present.",
                activeWindow: overlap.start...overlap.end
            ))

            // Check if profile has SSRIs
            if let profile = profile, profile.hasSSRI || profile.hasSNRI {
                warnings.append(InteractionWarning(
                    severity: .lethal,
                    title: "SSRI/SNRI + Serotonergic Substance",
                    message: "Your psychiatric medication combined with these substances creates LETHAL serotonin syndrome risk.",
                    recommendation: "Do NOT proceed. This combination can be fatal.",
                    activeWindow: overlap.start...overlap.end
                ))
            }

        case .cardiovascularSynergy:
            warnings.append(InteractionWarning(
                severity: .high,
                title: "Cardiovascular Strain",
                message: "Stimulant + empathogen combination significantly elevates heart rate, blood pressure, and body temperature.",
                recommendation: "Monitor for chest pain, extreme overheating. Stay hydrated but don't overhydrate. Rest when possible.",
                activeWindow: overlap.start...overlap.end
            ))

            if let profile = profile, profile.hasHeartMedication || profile.hasBloodPressureMedication {
                warnings.append(InteractionWarning(
                    severity: .critical,
                    title: "Cardiac Medication Interaction",
                    message: "Your cardiac medications combined with this cardiovascular strain is extremely dangerous.",
                    recommendation: "Avoid this combination entirely.",
                    activeWindow: overlap.start...overlap.end
                ))
            }

        case .psychedelicAmplification:
            warnings.append(InteractionWarning(
                severity: .moderate,
                title: "Intensified Psychedelic Effects",
                message: "Cannabis amplifies psychedelic intensity during this window. Anxiety and disorientation risk increased.",
                recommendation: "The experience may become more intense than expected. Have a safe environment.",
                activeWindow: overlap.start...overlap.end
            ))

        case .antagonistic:
            warnings.append(InteractionWarning(
                severity: .moderate,
                title: "Masked Effects",
                message: "Stimulant effects may mask the depressant effects, but the depressant is still affecting your body.",
                recommendation: "Do not take more of either substance thinking it isn't working. Cardiovascular strain remains high.",
                activeWindow: overlap.start...overlap.end
            ))

        case .additive:
            if substances.count >= 2 {
                warnings.append(InteractionWarning(
                    severity: .low,
                    title: "Multiple Substances Active",
                    message: "Combined effects may be unpredictable.",
                    recommendation: "Exercise caution.",
                    activeWindow: overlap.start...overlap.end
                ))
            }

        case .sequential:
            warnings.append(InteractionWarning(
                severity: .moderate,
                title: "Sequential Effects",
                message: "One substance is in comedown while another is active. This can cause unpredictable mood swings and physical discomfort.",
                recommendation: "Be prepared for overlapping comedown and onset effects. Rest when possible.",
                activeWindow: overlap.start...overlap.end
            ))
        }

        return warnings
    }

    private func generateOverlapDescription(
        substances: [Substance],
        overlap: OverlapWindow,
        interactionType: CombinedInteractionType
    ) -> String {
        let names = substances.map { $0.name }.joined(separator: " + ")
        let phases = overlap.activeSubstances.map { "\($0.0.substanceName) (\($0.1.phase.rawValue))" }

        switch interactionType {
        case .synergisticCNSDepression:
            return "\(names) — CNS depression compounds during this window. \(phases.joined(separator: ", "))"
        case .serotonergicSynergy:
            return "\(names) — Serotonergic load elevated. \(phases.joined(separator: ", "))"
        case .cardiovascularSynergy:
            return "\(names) — Cardiovascular strain multiplied. \(phases.joined(separator: ", "))"
        case .psychedelicAmplification:
            return "\(names) — Psychedelic intensity amplified. \(phases.joined(separator: ", "))"
        case .antagonistic:
            return "\(names) — Effects partially mask each other. \(phases.joined(separator: ", "))"
        case .additive:
            return "\(names) — Combined activity. \(phases.joined(separator: ", "))"
        case .sequential:
            return "\(names) — Sequential overlap. \(phases.joined(separator: ", "))"
        }
    }

    // MARK: - Sequential Effects Detection

    private func detectSequentialEffects(timelines: [SubstanceTimeline]) -> [InteractionZone] {
        var sequentialZones: [InteractionZone] = []

        for i in 0..<timelines.count {
            for j in (i+1)..<timelines.count {
                let t1 = timelines[i]
                let t2 = timelines[j]

                // Check if t1 comedown overlaps with t2 peak
                if t1.comedownEnd > t2.peakStart && t1.comedownEnd < t2.peakEnd {
                    let effect = detectComedownPeakInteraction(ending: t1, peaking: t2)
                    if let zone = effect {
                        sequentialZones.append(zone)
                    }
                }

                // Check if t2 comedown overlaps with t1 peak
                if t2.comedownEnd > t1.peakStart && t2.comedownEnd < t1.peakEnd {
                    let effect = detectComedownPeakInteraction(ending: t2, peaking: t1)
                    if let zone = effect {
                        sequentialZones.append(zone)
                    }
                }

                // Check for residual overlap with active phase
                if t1.residualEnd > t2.peakStart && t1.comedownEnd < t2.peakStart {
                    let effect = detectResidualActiveInteraction(residual: t1, active: t2)
                    if let zone = effect {
                        sequentialZones.append(zone)
                    }
                }
            }
        }

        return sequentialZones
    }

    private func detectComedownPeakInteraction(
        ending: SubstanceTimeline,
        peaking: SubstanceTimeline
    ) -> InteractionZone? {
        let start = max(ending.phases.first(where: { $0.phase == .comeDown })?.start ?? ending.peakEnd, peaking.peakStart)
        let end = min(ending.comedownEnd, peaking.peakEnd)

        guard start < end else { return nil }

        var description = ""
        var severity: InteractionSeverity = .moderate
        var warnings: [InteractionWarning] = []

        // Alcohol comedown + psychedelic peak
        if ending.category == .alcohol && peaking.category == .psychedelic {
            description = "Alcohol comedown during \(peaking.substanceName) peak — alcohol withdrawal effects (anxiety, irritability) amplified by psychedelic emotional sensitivity"
            severity = .high
            warnings.append(InteractionWarning(
                severity: .high,
                title: "Emotional Amplification Window",
                message: "Alcohol's withdrawal anxiety hits while \(peaking.substanceName) is amplifying all emotions. High risk of difficult experience.",
                recommendation: "Have support available. This window may be emotionally challenging.",
                activeWindow: start...end
            ))
        }

        // Stimulant crash + MDMA residual
        if ending.category == .stimulant && peaking.category == .empathogen {
            description = "Stimulant crash compounds \(peaking.substanceName) comedown — dopamine and serotonin depletion overlap"
            severity = .moderate
            warnings.append(InteractionWarning(
                severity: .moderate,
                title: "Extended Low Mood Window",
                message: "Dopamine crash from stimulant coincides with serotonin depletion from MDMA. Extended depression/anhedonia risk.",
                recommendation: "Plan for recovery. This may be a difficult 24-48 hours.",
                activeWindow: start...end
            ))
        }

        if description.isEmpty {
            description = "\(ending.substanceName) comedown during \(peaking.substanceName) peak"
        }

        return InteractionZone(
            start: start,
            end: end,
            involvedSubstances: [ending.substanceName, peaking.substanceName],
            interactionType: .sequential,
            severity: severity,
            combinedIntensity: 0.8,
            warnings: warnings,
            description: description
        )
    }

    private func detectResidualActiveInteraction(
        residual: SubstanceTimeline,
        active: SubstanceTimeline
    ) -> InteractionZone? {
        let start = active.peakStart
        let end = min(residual.residualEnd, active.peakEnd)

        guard start < end else { return nil }

        var description = ""
        var severity: InteractionSeverity = .low
        var warnings: [InteractionWarning] = []

        // Cannabis wearing off during psychedelic peak
        if residual.category == .cannabinoid && active.category == .psychedelic {
            description = "\(residual.substanceName) grounding effect fading during \(active.substanceName) peak — intensity and disorientation may increase"
            severity = .moderate
            warnings.append(InteractionWarning(
                severity: .moderate,
                title: "Grounding Effect Removed",
                message: "Cannabis's grounding/sedating effect is wearing off while psychedelic intensity remains high. Experience may feel more intense.",
                recommendation: "Be prepared for increased intensity as cannabis effects fade.",
                activeWindow: start...end
            ))
        }

        if description.isEmpty {
            return nil
        }

        return InteractionZone(
            start: start,
            end: end,
            involvedSubstances: [residual.substanceName, active.substanceName],
            interactionType: .sequential,
            severity: severity,
            combinedIntensity: 0.6,
            warnings: warnings,
            description: description
        )
    }

    // MARK: - Body Load Curve

    private func calculateBodyLoadCurve(
        timelines: [SubstanceTimeline],
        interactionZones: [InteractionZone],
        sessionStart: Date,
        sessionEnd: Date
    ) -> BodyLoadCurve {
        // Sample every 15 minutes
        let interval: TimeInterval = 15 * 60
        var points: [BodyLoadPoint] = []

        var currentTime = sessionStart
        while currentTime <= sessionEnd {
            var totalLoad = 0.0
            var cardiovascularLoad = 0.0
            var neurologicalLoad = 0.0
            var thermalLoad = 0.0

            // Sum contributions from each active substance
            for timeline in timelines {
                if let phase = timeline.phaseAt(time: currentTime) {
                    let intensity = phase.intensity * timeline.doseIntensity

                    // Cardiovascular load
                    if timeline.category == .stimulant || timeline.category == .empathogen {
                        cardiovascularLoad += intensity * 0.9
                    } else if timeline.category == .alcohol || timeline.category == .cannabinoid {
                        cardiovascularLoad += intensity * 0.3
                    }

                    // Neurological load
                    if timeline.category == .psychedelic || timeline.category == .dissociative {
                        neurologicalLoad += intensity * 0.9
                    } else if timeline.category == .stimulant || timeline.category == .empathogen {
                        neurologicalLoad += intensity * 0.7
                    }

                    // Thermal load (hyperthermia risk)
                    if timeline.category == .empathogen {
                        thermalLoad += intensity * 1.0
                    } else if timeline.category == .stimulant {
                        thermalLoad += intensity * 0.6
                    }

                    totalLoad += intensity
                }
            }

            // Apply interaction multipliers
            for zone in interactionZones {
                if currentTime >= zone.start && currentTime <= zone.end {
                    let multiplier = zone.combinedIntensity
                    totalLoad *= multiplier

                    switch zone.interactionType {
                    case .synergisticCNSDepression:
                        neurologicalLoad *= multiplier * 1.5
                    case .cardiovascularSynergy:
                        cardiovascularLoad *= multiplier * 1.5
                        thermalLoad *= multiplier * 1.3
                    case .serotonergicSynergy:
                        thermalLoad *= multiplier * 1.4
                    default:
                        break
                    }
                }
            }

            points.append(BodyLoadPoint(
                time: currentTime,
                totalLoad: min(totalLoad, 3.0), // Cap at 3x baseline
                cardiovascularLoad: min(cardiovascularLoad, 2.5),
                neurologicalLoad: min(neurologicalLoad, 2.5),
                thermalLoad: min(thermalLoad, 2.0)
            ))

            currentTime = currentTime.addingTimeInterval(interval)
        }

        // Find peak load point
        let peakPoint = points.max { $0.totalLoad < $1.totalLoad }

        // Find hardest recovery window (when load is dropping fastest after peak)
        var hardestRecoveryStart: Date = sessionEnd
        var hardestRecoveryEnd: Date = sessionEnd

        if let peakIndex = points.firstIndex(where: { $0.time == peakPoint?.time }) {
            // Look for steepest decline after peak
            var steepestDecline = 0.0
            for i in peakIndex..<(points.count - 1) {
                let decline = points[i].totalLoad - points[i + 1].totalLoad
                if decline > steepestDecline {
                    steepestDecline = decline
                    hardestRecoveryStart = points[i].time
                }
            }
            // Recovery window is ~2 hours from steepest decline
            hardestRecoveryEnd = hardestRecoveryStart.addingTimeInterval(2 * 3600)
        }

        return BodyLoadCurve(
            points: points,
            peakLoadTime: peakPoint?.time ?? sessionStart,
            peakLoadValue: peakPoint?.totalLoad ?? 0,
            hardestRecoveryWindow: hardestRecoveryStart...hardestRecoveryEnd
        )
    }

    // MARK: - Serotonergic Profile

    private func calculateSerotonergicProfile(
        timelines: [SubstanceTimeline],
        profile: UserProfile?,
        sessionStart: Date,
        sessionEnd: Date
    ) -> SerotonergicLoadProfile {
        let interval: TimeInterval = 15 * 60
        var points: [SerotonergicLoadPoint] = []

        // Baseline serotonergic load from medications
        var baselineLoad = 0.0
        if let profile = profile {
            if profile.hasSSRI { baselineLoad += 0.4 }
            if profile.hasSNRI { baselineLoad += 0.5 }
            if profile.hasMAOI { baselineLoad += 0.7 } // MAOIs prevent serotonin breakdown
        }

        var currentTime = sessionStart
        var peakLoad = baselineLoad
        var peakTime = sessionStart
        var dangerThresholdCrossed = false
        var dangerWindowStart: Date?
        var dangerWindowEnd: Date?

        while currentTime <= sessionEnd {
            var load = baselineLoad

            for timeline in timelines {
                if let phase = timeline.phaseAt(time: currentTime) {
                    let serotonergicContribution = timeline.neurotransmitterProfile.serotonergicLoad
                    load += serotonergicContribution * phase.intensity * timeline.doseIntensity
                }
            }

            // Danger threshold (empirical estimate)
            let dangerThreshold = 1.2

            if load > peakLoad {
                peakLoad = load
                peakTime = currentTime
            }

            if load >= dangerThreshold {
                if !dangerThresholdCrossed {
                    dangerThresholdCrossed = true
                    dangerWindowStart = currentTime
                }
                dangerWindowEnd = currentTime
            }

            points.append(SerotonergicLoadPoint(
                time: currentTime,
                load: load,
                inDangerZone: load >= dangerThreshold
            ))

            currentTime = currentTime.addingTimeInterval(interval)
        }

        return SerotonergicLoadProfile(
            points: points,
            baselineLoad: baselineLoad,
            peakLoad: peakLoad,
            peakTime: peakTime,
            dangerThresholdCrossed: dangerThresholdCrossed,
            dangerWindow: dangerWindowStart != nil ? dangerWindowStart!...dangerWindowEnd! : nil
        )
    }

    // MARK: - Combined Impact Calculations

    private func calculateCombinedSleepImpact(
        timelines: [SubstanceTimeline],
        interactionZones: [InteractionZone]
    ) -> CombinedSleepImpact {
        // Find the substance with worst sleep impact
        var worstQualityReduction = 0
        var worstREMSuppression = 0
        var dominantSubstance = ""
        var stimulantResidualOverlapsSleep = false

        let now = Date()
        let typicalSleepTime = Calendar.current.date(bySettingHour: 23, minute: 0, second: 0, of: now) ?? now

        for timeline in timelines {
            if let effectData = EffectDataDatabase.shared.data(for: timeline.substanceID) {
                let quality = effectData.sleepImpact.qualityReduction.max
                if Int(quality) > worstQualityReduction {
                    worstQualityReduction = Int(quality)
                    dominantSubstance = timeline.substanceName
                }

                let rem = effectData.sleepImpact.remSuppression.max
                if Int(rem) > worstREMSuppression {
                    worstREMSuppression = Int(rem)
                }
            }

            // Check if stimulant residual overlaps with sleep time
            if timeline.category == .stimulant && timeline.residualEnd > typicalSleepTime {
                stimulantResidualOverlapsSleep = true
            }
        }

        // Interaction zones compound sleep problems
        var interactionCompounding = 1.0
        for zone in interactionZones {
            if zone.severity == .high || zone.severity == .dangerous || zone.severity == .lifeThreatening {
                interactionCompounding *= 1.2
            }
        }

        let totalRecoveryNights = timelines.compactMap {
            EffectDataDatabase.shared.data(for: $0.substanceID)?.sleepImpact.recoveryNights
        }.max() ?? 1

        return CombinedSleepImpact(
            worstQualityReductionPercent: Int(Double(worstQualityReduction) * interactionCompounding),
            worstREMSuppressionPercent: Int(Double(worstREMSuppression) * interactionCompounding),
            dominantSubstance: dominantSubstance,
            stimulantResidualOverlapsSleep: stimulantResidualOverlapsSleep,
            totalRecoveryNights: Int(Double(totalRecoveryNights) * interactionCompounding),
            compoundingNote: interactionCompounding > 1.0 ? "Substance interactions extend sleep disruption" : nil
        )
    }

    private func calculateCombinedBrainImpact(
        timelines: [SubstanceTimeline],
        interactionZones: [InteractionZone],
        serotonergicProfile: SerotonergicLoadProfile
    ) -> CombinedBrainImpact {
        var neurotransmitterLoads: [NeurotransmitterSystem: Double] = [:]
        var depletionRisks: [String] = []

        for timeline in timelines {
            for (system, activity) in timeline.neurotransmitterProfile.baseActivities {
                neurotransmitterLoads[system, default: 0] += activity
            }

            // Add depletion risks
            switch timeline.category {
            case .empathogen:
                depletionRisks.append("Serotonin depletion from \(timeline.substanceName)")
            case .stimulant:
                depletionRisks.append("Dopamine depletion from \(timeline.substanceName)")
            default:
                break
            }
        }

        // Find when last substance clears for crash timing
        let lastClearTime = timelines.map { $0.residualEnd }.max() ?? Date()

        // Check for compounding crashes
        let stimulantCrashes = timelines.filter { $0.category == .stimulant }.count
        let empathogenCrashes = timelines.filter { $0.category == .empathogen }.count

        var crashNote: String? = nil
        if stimulantCrashes > 0 && empathogenCrashes > 0 {
            crashNote = "Stimulant dopamine crash + MDMA serotonin depletion = extended low mood period"
        } else if stimulantCrashes > 1 {
            crashNote = "Multiple stimulant crashes compound dopamine depletion"
        }

        return CombinedBrainImpact(
            totalNeurotransmitterLoad: neurotransmitterLoads,
            serotonergicLoadPeak: serotonergicProfile.peakLoad,
            serotonergicDangerWindow: serotonergicProfile.dangerWindow,
            depletionRisks: depletionRisks,
            lastSubstanceClearTime: lastClearTime,
            crashNote: crashNote
        )
    }

    private func calculateCombinedBodyImpact(
        timelines: [SubstanceTimeline],
        interactionZones: [InteractionZone],
        bodyLoadCurve: BodyLoadCurve
    ) -> CombinedBodyImpact {
        // Find peak cardiovascular stress point
        let cardiovascularPeak = bodyLoadCurve.points.max { $0.cardiovascularLoad < $1.cardiovascularLoad }

        // Count dehydrating substances
        var dehydratingSubstances: [String] = []
        var temperatureRiskSubstances: [String] = []

        for timeline in timelines {
            switch timeline.category {
            case .stimulant, .empathogen:
                dehydratingSubstances.append(timeline.substanceName)
                temperatureRiskSubstances.append(timeline.substanceName)
            case .alcohol:
                dehydratingSubstances.append(timeline.substanceName)
            default:
                break
            }
        }

        let compoundedDehydration = dehydratingSubstances.count >= 2
        let compoundedTemperature = temperatureRiskSubstances.count >= 2

        return CombinedBodyImpact(
            peakCardiovascularStress: cardiovascularPeak?.cardiovascularLoad ?? 0,
            peakCardiovascularTime: cardiovascularPeak?.time,
            peakThermalLoad: bodyLoadCurve.points.max { $0.thermalLoad < $1.thermalLoad }?.thermalLoad ?? 0,
            dehydratingSubstances: dehydratingSubstances,
            compoundedDehydrationRisk: compoundedDehydration,
            compoundedTemperatureRisk: compoundedTemperature,
            hardestRecoveryWindow: bodyLoadCurve.hardestRecoveryWindow
        )
    }

    private func calculateCombinedLongTermImpact(
        timelines: [SubstanceTimeline],
        interactionZones: [InteractionZone]
    ) -> CombinedLongTermImpact {
        var neurotoxicityRisks: [String] = []
        var longestRecoveryWeeks = 0

        // Check for combinations that increase neurotoxicity
        let hasStimulant = timelines.contains { $0.category == .stimulant }
        let hasEmpathogen = timelines.contains { $0.category == .empathogen }

        if hasStimulant && hasEmpathogen {
            neurotoxicityRisks.append("Stimulant + MDMA combination increases oxidative stress and neurotoxicity risk")
        }

        for timeline in timelines {
            if let effectData = EffectDataDatabase.shared.data(for: timeline.substanceID) {
                let recovery = effectData.longTermEffects.recoveryTimeline.neurochemicalRecoveryWeeks
                if recovery > longestRecoveryWeeks {
                    longestRecoveryWeeks = recovery
                }
            }
        }

        // Interaction zones can extend recovery
        var recoveryExtension = 0
        for zone in interactionZones {
            if zone.severity == .dangerous || zone.severity == .lifeThreatening {
                recoveryExtension += 1
            }
        }

        return CombinedLongTermImpact(
            neurotoxicityRisks: neurotoxicityRisks,
            longestRecoveryWeeks: longestRecoveryWeeks + recoveryExtension,
            recoveryExtensionReason: recoveryExtension > 0 ? "Dangerous combinations extend neurochemical recovery time" : nil
        )
    }
}

// MARK: - Supporting Types

struct SessionTimeline {
    let sessionStart: Date
    let sessionEnd: Date
    let substanceTimelines: [SubstanceTimeline]
    let overlapWindows: [OverlapWindow]
    let interactionZones: [InteractionZone]
    let bodyLoadCurve: BodyLoadCurve
    let serotonergicProfile: SerotonergicLoadProfile
    let combinedSleepImpact: CombinedSleepImpact
    let combinedBrainImpact: CombinedBrainImpact
    let combinedBodyImpact: CombinedBodyImpact
    let combinedLongTermImpact: CombinedLongTermImpact

    var totalDurationHours: Double {
        sessionEnd.timeIntervalSince(sessionStart) / 3600
    }

    var hasDangerousInteractions: Bool {
        interactionZones.contains { $0.severity == .dangerous || $0.severity == .lifeThreatening }
    }

    var hasCriticalWarnings: Bool {
        interactionZones.flatMap { $0.warnings }.contains { $0.severity == .critical || $0.severity == .lethal }
    }

    static var empty: SessionTimeline {
        SessionTimeline(
            sessionStart: Date(),
            sessionEnd: Date(),
            substanceTimelines: [],
            overlapWindows: [],
            interactionZones: [],
            bodyLoadCurve: BodyLoadCurve(points: [], peakLoadTime: Date(), peakLoadValue: 0, hardestRecoveryWindow: Date()...Date()),
            serotonergicProfile: SerotonergicLoadProfile(points: [], baselineLoad: 0, peakLoad: 0, peakTime: Date(), dangerThresholdCrossed: false, dangerWindow: nil),
            combinedSleepImpact: CombinedSleepImpact(worstQualityReductionPercent: 0, worstREMSuppressionPercent: 0, dominantSubstance: "", stimulantResidualOverlapsSleep: false, totalRecoveryNights: 0, compoundingNote: nil),
            combinedBrainImpact: CombinedBrainImpact(totalNeurotransmitterLoad: [:], serotonergicLoadPeak: 0, serotonergicDangerWindow: nil, depletionRisks: [], lastSubstanceClearTime: Date(), crashNote: nil),
            combinedBodyImpact: CombinedBodyImpact(peakCardiovascularStress: 0, peakCardiovascularTime: nil, peakThermalLoad: 0, dehydratingSubstances: [], compoundedDehydrationRisk: false, compoundedTemperatureRisk: false, hardestRecoveryWindow: Date()...Date()),
            combinedLongTermImpact: CombinedLongTermImpact(neurotoxicityRisks: [], longestRecoveryWeeks: 0, recoveryExtensionReason: nil)
        )
    }
}

struct SubstanceTimeline: Identifiable {
    let id = UUID()
    let entryID: UUID
    let substanceID: UUID
    let substanceName: String
    let category: SubstanceCategory
    let consumedAt: Date
    let dose: Dose
    let route: RouteOfAdministration
    let phases: [PhaseWindow]
    let onsetStart: Date
    let peakStart: Date
    let peakEnd: Date
    let comedownEnd: Date
    let residualEnd: Date
    let neurotransmitterProfile: NeurotransmitterActivityProfile
    let doseIntensity: Double
    let durationMultiplier: Double

    func phaseAt(time: Date) -> PhaseWindow? {
        phases.first { time >= $0.start && time < $0.end }
    }

    func intensityAt(time: Date) -> Double {
        phaseAt(time: time)?.intensity ?? 0
    }
}

struct PhaseWindow: Identifiable {
    let id = UUID()
    let phase: EffectPhase
    let start: Date
    let end: Date
    let intensity: Double // 0-1 scale

    var duration: TimeInterval {
        end.timeIntervalSince(start)
    }

    var durationMinutes: Double {
        duration / 60
    }
}

struct NeurotransmitterActivityProfile {
    let baseActivities: [NeurotransmitterSystem: Double]
    let serotonergicLoad: Double
    let dopaminergicLoad: Double
    let gabaergicLoad: Double
    let noradrenergicLoad: Double
}

struct OverlapWindow {
    let start: Date
    let end: Date
    let activeSubstances: [(SubstanceTimeline, PhaseWindow)]

    var duration: TimeInterval {
        end.timeIntervalSince(start)
    }
}

struct InteractionZone: Identifiable {
    let id = UUID()
    let start: Date
    let end: Date
    let involvedSubstances: [String]
    let interactionType: CombinedInteractionType
    let severity: InteractionSeverity
    let combinedIntensity: Double
    let warnings: [InteractionWarning]
    let description: String

    var duration: TimeInterval {
        end.timeIntervalSince(start)
    }
}

enum CombinedInteractionType: String {
    case synergisticCNSDepression = "Synergistic CNS Depression"
    case serotonergicSynergy = "Serotonergic Synergy"
    case cardiovascularSynergy = "Cardiovascular Synergy"
    case psychedelicAmplification = "Psychedelic Amplification"
    case antagonistic = "Antagonistic"
    case additive = "Additive"
    case sequential = "Sequential"
}

enum InteractionSeverity: String, Comparable {
    case low = "Low"
    case moderate = "Moderate"
    case high = "High"
    case dangerous = "Dangerous"
    case lifeThreatening = "Life-Threatening"

    var order: Int {
        switch self {
        case .low: return 0
        case .moderate: return 1
        case .high: return 2
        case .dangerous: return 3
        case .lifeThreatening: return 4
        }
    }

    static func < (lhs: InteractionSeverity, rhs: InteractionSeverity) -> Bool {
        lhs.order < rhs.order
    }

    var color: String {
        switch self {
        case .low: return "blue"
        case .moderate: return "yellow"
        case .high: return "orange"
        case .dangerous: return "red"
        case .lifeThreatening: return "darkRed"
        }
    }
}

struct InteractionWarning: Identifiable {
    let id = UUID()
    let severity: WarningSeverityLevel
    let title: String
    let message: String
    let recommendation: String
    let activeWindow: ClosedRange<Date>

    enum WarningSeverityLevel: String {
        case lethal = "LETHAL"
        case critical = "CRITICAL"
        case high = "HIGH"
        case moderate = "MODERATE"
        case low = "LOW"
    }
}

struct BodyLoadCurve {
    let points: [BodyLoadPoint]
    let peakLoadTime: Date
    let peakLoadValue: Double
    let hardestRecoveryWindow: ClosedRange<Date>
}

struct BodyLoadPoint {
    let time: Date
    let totalLoad: Double
    let cardiovascularLoad: Double
    let neurologicalLoad: Double
    let thermalLoad: Double
}

struct SerotonergicLoadProfile {
    let points: [SerotonergicLoadPoint]
    let baselineLoad: Double
    let peakLoad: Double
    let peakTime: Date
    let dangerThresholdCrossed: Bool
    let dangerWindow: ClosedRange<Date>?
}

struct SerotonergicLoadPoint {
    let time: Date
    let load: Double
    let inDangerZone: Bool
}

struct CombinedSleepImpact {
    let worstQualityReductionPercent: Int
    let worstREMSuppressionPercent: Int
    let dominantSubstance: String
    let stimulantResidualOverlapsSleep: Bool
    let totalRecoveryNights: Int
    let compoundingNote: String?
}

struct CombinedBrainImpact {
    let totalNeurotransmitterLoad: [NeurotransmitterSystem: Double]
    let serotonergicLoadPeak: Double
    let serotonergicDangerWindow: ClosedRange<Date>?
    let depletionRisks: [String]
    let lastSubstanceClearTime: Date
    let crashNote: String?
}

struct CombinedBodyImpact {
    let peakCardiovascularStress: Double
    let peakCardiovascularTime: Date?
    let peakThermalLoad: Double
    let dehydratingSubstances: [String]
    let compoundedDehydrationRisk: Bool
    let compoundedTemperatureRisk: Bool
    let hardestRecoveryWindow: ClosedRange<Date>
}

struct CombinedLongTermImpact {
    let neurotoxicityRisks: [String]
    let longestRecoveryWeeks: Int
    let recoveryExtensionReason: String?
}
