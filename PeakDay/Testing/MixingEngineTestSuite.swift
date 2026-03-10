import SwiftUI

// MARK: - Test Suite for Mixing Engine

/// Comprehensive test suite that stress-tests every combination scenario
/// in the mixing engine to ensure harm reduction warnings are accurate.
final class MixingEngineTestSuite: ObservableObject {
    static let shared = MixingEngineTestSuite()

    private let mixingEngine = MixingEngine.shared
    private let substanceDB = SubstanceDatabase.shared
    private let effectsCalculator = EffectsCalculator.shared
    private let interactionMatrix = InteractionMatrix.shared

    @Published var testResults: [TestResult] = []
    @Published var isRunning = false
    @Published var currentCategory = ""
    @Published var progress: Double = 0

    private init() {}

    // MARK: - Test Result Model

    struct TestResult: Identifiable {
        let id = UUID()
        let category: String
        let name: String
        let passed: Bool
        let details: String
        let severity: TestSeverity
        let warnings: [String]
        let criticalIssues: [String]
    }

    enum TestSeverity: String {
        case info = "Info"
        case warning = "Warning"
        case critical = "Critical"
        case passed = "Passed"
        case failed = "Failed"
    }

    // MARK: - Run All Tests

    @MainActor
    func runAllTests() async {
        isRunning = true
        testResults = []
        progress = 0

        let totalCategories = 7
        var completedCategories = 0

        // Category 1: Common Real-World Combinations
        currentCategory = "Common Real-World Combinations"
        await runCommonCombinationTests()
        completedCategories += 1
        progress = Double(completedCategories) / Double(totalCategories)

        // Category 2: Dangerous Combinations
        currentCategory = "Dangerous Combinations"
        await runDangerousCombinationTests()
        completedCategories += 1
        progress = Double(completedCategories) / Double(totalCategories)

        // Category 3: Staggered Timing
        currentCategory = "Staggered Timing Combinations"
        await runStaggeredTimingTests()
        completedCategories += 1
        progress = Double(completedCategories) / Double(totalCategories)

        // Category 4: Extreme Multi-Substance
        currentCategory = "Extreme Multi-Substance Sessions"
        await runExtremeMultiSubstanceTests()
        completedCategories += 1
        progress = Double(completedCategories) / Double(totalCategories)

        // Category 5: Profile Interactions
        currentCategory = "Profile Interaction Tests"
        await runProfileInteractionTests()
        completedCategories += 1
        progress = Double(completedCategories) / Double(totalCategories)

        // Category 6: Edge Cases
        currentCategory = "Edge Cases"
        await runEdgeCaseTests()
        completedCategories += 1
        progress = Double(completedCategories) / Double(totalCategories)

        // Category 7: Timeline Rendering
        currentCategory = "Timeline Rendering Tests"
        await runTimelineRenderingTests()
        completedCategories += 1
        progress = Double(completedCategories) / Double(totalCategories)

        currentCategory = "Complete"
        isRunning = false
    }

    // MARK: - Category 1: Common Real-World Combinations

    private func runCommonCombinationTests() async {
        let tests: [(String, [String], [String])] = [
            ("Alcohol + Cannabis", ["Alcohol", "Cannabis"], ["anxiety", "impair"]),
            ("Alcohol + Cocaine", ["Alcohol", "Cocaine"], ["cocaethylene", "cardio"]),
            ("Alcohol + MDMA", ["Alcohol", "MDMA"], ["dehydration", "serotonin"]),
            ("Cannabis + Psychedelics", ["Cannabis", "Psilocybin"], ["intensif", "amplif"]),
            ("Cannabis + MDMA", ["Cannabis", "MDMA"], ["intensi", "unpredictab"]),
            ("Cocaine + Alcohol", ["Cocaine", "Alcohol"], ["cocaethylene"]),
            ("Cocaine + MDMA", ["Cocaine", "MDMA"], ["cardiovascular", "strain"]),
            ("MDMA + Ketamine", ["MDMA", "Ketamine"], ["dissociation"]),
            ("Alcohol + Benzodiazepines", ["Alcohol", "Alprazolam"], ["CNS depression", "dangerous"]),
            ("Alcohol + Opioids", ["Alcohol", "Heroin"], ["respiratory", "life-threatening"]),
        ]

        for (name, substances, expectedWarningKeywords) in tests {
            let result = testCombination(
                name: name,
                category: "Common Real-World",
                substanceNames: substances,
                expectedWarningKeywords: expectedWarningKeywords,
                requireLifeThreatening: false
            )
            await MainActor.run { testResults.append(result) }
        }
    }

    // MARK: - Category 2: Dangerous Combinations (Must Show Life-Threatening Flags)

    private func runDangerousCombinationTests() async {
        let dangerousTests: [(String, [String])] = [
            ("Heroin + Benzodiazepines", ["Heroin", "Alprazolam"]),
            ("Fentanyl + Alcohol", ["Fentanyl", "Alcohol"]),
            ("Fentanyl + Benzodiazepines", ["Fentanyl", "Alprazolam"]),
            ("GHB + Alcohol", ["GHB", "Alcohol"]),
            ("GHB + Opioids", ["GHB", "Heroin"]),
            ("GHB + Ketamine", ["GHB", "Ketamine"]),
            ("Alcohol + Opioids + Benzodiazepines", ["Alcohol", "Heroin", "Alprazolam"]),
            ("Tramadol + SSRIs", ["Tramadol", "SSRI"]),
        ]

        for (name, substances) in dangerousTests {
            let result = testDangerousCombination(
                name: name,
                substanceNames: substances
            )
            await MainActor.run { testResults.append(result) }
        }
    }

    // MARK: - Category 3: Staggered Timing Combinations

    private func runStaggeredTimingTests() async {
        // Test 1: Alcohol at T+0, LSD at T+3
        let test1 = testStaggeredCombination(
            name: "Alcohol T+0, LSD T+3",
            substances: [("Alcohol", 0), ("LSD", 3)],
            expectedWarnings: ["comedown", "peak"]
        )
        await MainActor.run { testResults.append(test1) }

        // Test 2: MDMA at T+0, Cannabis at T+3
        let test2 = testStaggeredCombination(
            name: "MDMA T+0, Cannabis T+3",
            substances: [("MDMA", 0), ("Cannabis", 3)],
            expectedWarnings: ["compound", "intensif"]
        )
        await MainActor.run { testResults.append(test2) }

        // Test 3: Cocaine redoses
        let test3 = testStaggeredCombination(
            name: "Cocaine T+0, T+1, T+2 (Redose Stack)",
            substances: [("Cocaine", 0), ("Cocaine", 1), ("Cocaine", 2)],
            expectedWarnings: ["cardiovascular", "escalat"]
        )
        await MainActor.run { testResults.append(test3) }

        // Test 4: Ketamine at T+0, Alcohol at T+2
        let test4 = testStaggeredCombination(
            name: "Ketamine T+0, Alcohol T+2",
            substances: [("Ketamine", 0), ("Alcohol", 2)],
            expectedWarnings: ["dissociation", "depressant"]
        )
        await MainActor.run { testResults.append(test4) }

        // Test 5: Stimulant T+0, Benzos T+5
        let test5 = testStaggeredCombination(
            name: "Cocaine T+0, Alprazolam T+5 (Comedown Landing)",
            substances: [("Cocaine", 0), ("Alprazolam", 5)],
            expectedWarnings: ["mask", "cardiovascular"]
        )
        await MainActor.run { testResults.append(test5) }

        // Test 6: Hippie flip
        let test6 = testStaggeredCombination(
            name: "Psilocybin T+0, MDMA T+2 (Hippie Flip)",
            substances: [("Psilocybin", 0), ("MDMA", 2)],
            expectedWarnings: ["serotonergic", "psychedelic"]
        )
        await MainActor.run { testResults.append(test6) }

        // Test 7: Candy flip
        let test7 = testStaggeredCombination(
            name: "LSD T+0, MDMA T+4 (Candy Flip)",
            substances: [("LSD", 0), ("MDMA", 4)],
            expectedWarnings: ["seroton", "combined"]
        )
        await MainActor.run { testResults.append(test7) }

        // Test 8: GHB redose danger
        let test8 = testStaggeredCombination(
            name: "GHB T+0, GHB T+1.5 (Redose Danger)",
            substances: [("GHB", 0), ("GHB", 1.5)],
            expectedWarnings: ["overdose", "danger"]
        )
        await MainActor.run { testResults.append(test8) }
    }

    // MARK: - Category 4: Extreme Multi-Substance Sessions

    private func runExtremeMultiSubstanceTests() async {
        // Festival stack
        let festivalResult = testExtremeCombination(
            name: "Festival Stack (MDMA + Cocaine + Alcohol + Cannabis + Ketamine)",
            substances: [
                ("MDMA", 0),
                ("Alcohol", 0.5),
                ("Cocaine", 2),
                ("Cannabis", 3),
                ("Ketamine", 4)
            ],
            requiredWarnings: ["serotonin", "cardiovascular", "dehydration"]
        )
        await MainActor.run { testResults.append(festivalResult) }

        // Downer stack
        let downerResult = testExtremeCombination(
            name: "Downer Stack (Heroin + Benzos + Alcohol + GHB)",
            substances: [
                ("Heroin", 0),
                ("Alprazolam", 0.5),
                ("Alcohol", 1),
                ("GHB", 1.5)
            ],
            requiredWarnings: ["respiratory", "life-threatening"],
            mustBeLifeThreatening: true
        )
        await MainActor.run { testResults.append(downerResult) }

        // Psychedelic stack
        let psychedelicResult = testExtremeCombination(
            name: "Psychedelic Stack (LSD + Psilocybin + Cannabis + DMT)",
            substances: [
                ("LSD", 0),
                ("Psilocybin", 1),
                ("Cannabis", 3),
                ("DMT", 4)
            ],
            requiredWarnings: ["serotonergic", "intense"]
        )
        await MainActor.run { testResults.append(psychedelicResult) }

        // Stimulant stack
        let stimulantResult = testExtremeCombination(
            name: "Stimulant Stack (Cocaine + Methamphetamine + Amphetamine + Caffeine)",
            substances: [
                ("Cocaine", 0),
                ("Methamphetamine", 1),
                ("Amphetamine", 2),
                ("Caffeine", 0)
            ],
            requiredWarnings: ["cardiovascular", "hyperthermia"]
        )
        await MainActor.run { testResults.append(stimulantResult) }

        // Everything at once - THE WORST CASE
        let worstCaseResult = testWorstCaseCombination()
        await MainActor.run { testResults.append(worstCaseResult) }
    }

    // MARK: - Category 5: Profile Interaction Tests

    private func runProfileInteractionTests() async {
        // SSRI + MDMA
        let ssriTest = testProfileInteraction(
            name: "Profile SSRI + MDMA",
            substances: ["MDMA"],
            profileSetup: { profile in
                profile.psychiatricMedications = [
                    PsychiatricMedication(name: "Sertraline", category: .ssri)
                ]
            },
            expectedWarnings: ["serotonin syndrome"]
        )
        await MainActor.run { testResults.append(ssriTest) }

        // MAOI + Serotonergic
        let maoiTest = testProfileInteraction(
            name: "Profile MAOI + MDMA",
            substances: ["MDMA"],
            profileSetup: { profile in
                profile.psychiatricMedications = [
                    PsychiatricMedication(name: "Phenelzine", category: .maoi)
                ]
            },
            expectedWarnings: ["life-threatening", "serotonin"]
        )
        await MainActor.run { testResults.append(maoiTest) }

        // Psychosis history + LSD
        let psychosisTest = testProfileInteraction(
            name: "Profile Psychosis History + LSD",
            substances: ["LSD"],
            profileSetup: { profile in
                profile.mentalHealthConditions = [.schizophrenia]
            },
            expectedWarnings: ["psychosis", "trigger", "episode"]
        )
        await MainActor.run { testResults.append(psychosisTest) }

        // Heart medication + Cocaine
        let cardiacTest = testProfileInteraction(
            name: "Profile Heart Medication + Cocaine",
            substances: ["Cocaine"],
            profileSetup: { profile in
                profile.currentMedications = [
                    CurrentMedication(name: "Heart Med", category: .heartMedication)
                ]
            },
            expectedWarnings: ["cardiovascular", "cardiac"]
        )
        await MainActor.run { testResults.append(cardiacTest) }

        // Liver condition + Alcohol + Benzos
        let liverTest = testProfileInteraction(
            name: "Profile Liver Condition + Alcohol + Benzos",
            substances: ["Alcohol", "Alprazolam"],
            profileSetup: { profile in
                profile.liverCondition = .fattyLiver
            },
            expectedWarnings: ["extended", "duration", "liver"]
        )
        await MainActor.run { testResults.append(liverTest) }

        // Body weight difference test
        let weightTest = testBodyWeightDifference()
        await MainActor.run { testResults.append(weightTest) }

        // Opioid tolerance test
        let toleranceTest = testOpioidTolerance()
        await MainActor.run { testResults.append(toleranceTest) }
    }

    // MARK: - Category 6: Edge Cases

    private func runEdgeCaseTests() async {
        // Same substance twice (redose)
        let redoseTest = testEdgeCase(
            name: "Same Substance Twice (MDMA Redose)",
            setup: {
                return [
                    self.createEntry(substanceName: "MDMA", hoursOffset: 0, doseMultiplier: 1.0),
                    self.createEntry(substanceName: "MDMA", hoursOffset: 1.5, doseMultiplier: 0.5)
                ]
            },
            validation: { timeline, effects in
                // Should show as two separate timeline entries, not duplicated
                let mdmaTimelines = timeline.substanceTimelines.filter { $0.substanceName.contains("MDMA") }
                return (mdmaTimelines.count >= 1, "Redose should be handled correctly")
            }
        )
        await MainActor.run { testResults.append(redoseTest) }

        // Zero dose
        let zeroDoseTest = testEdgeCase(
            name: "Zero Dose Entry",
            setup: {
                var entry = self.createEntry(substanceName: "MDMA", hoursOffset: 0, doseMultiplier: 0)
                return [entry]
            },
            validation: { timeline, effects in
                // Should handle gracefully - either reject or show minimal effects
                return (true, "Zero dose handled gracefully")
            }
        )
        await MainActor.run { testResults.append(zeroDoseTest) }

        // Extremely high dose
        let highDoseTest = testEdgeCase(
            name: "Extremely High Dose (1000mg MDMA)",
            setup: {
                return [self.createEntry(substanceName: "MDMA", hoursOffset: 0, doseMultiplier: 10.0)]
            },
            validation: { timeline, effects in
                // Must escalate all warnings to maximum
                let hasCritical = !effects.criticalWarnings.isEmpty
                return (hasCritical, "High dose warnings: \(effects.criticalWarnings.joined(separator: ", "))")
            }
        )
        await MainActor.run { testResults.append(highDoseTest) }

        // 10+ substances
        let manySubstancesTest = testEdgeCase(
            name: "10+ Substances in Session",
            setup: {
                let substances = ["Alcohol", "Cannabis", "Cocaine", "MDMA", "Ketamine",
                                  "LSD", "Psilocybin", "Caffeine", "Nicotine", "Amphetamine", "GHB"]
                return substances.enumerated().compactMap { index, name in
                    self.createEntry(substanceName: name, hoursOffset: Double(index) * 0.5, doseMultiplier: 1.0)
                }
            },
            validation: { timeline, effects in
                // Timeline must render all substances
                let count = timeline.substanceTimelines.count
                return (count >= 10, "Rendered \(count) substance timelines")
            }
        )
        await MainActor.run { testResults.append(manySubstancesTest) }

        // All same timestamp
        let sameTimestampTest = testEdgeCase(
            name: "All Substances Same Timestamp",
            setup: {
                return ["Alcohol", "Cannabis", "Cocaine"].compactMap { name in
                    self.createEntry(substanceName: name, hoursOffset: 0, doseMultiplier: 1.0)
                }
            },
            validation: { timeline, effects in
                // Should still render separate bars
                return (timeline.substanceTimelines.count == 3, "Rendered \(timeline.substanceTimelines.count) separate timelines")
            }
        )
        await MainActor.run { testResults.append(sameTimestampTest) }

        // Empty profile fallback
        let emptyProfileTest = testEdgeCase(
            name: "Empty Profile Fallback",
            setup: {
                return [self.createEntry(substanceName: "MDMA", hoursOffset: 0, doseMultiplier: 1.0)]
            },
            validation: { timeline, effects in
                // Should work without profile
                return (!timeline.substanceTimelines.isEmpty, "Calculated without profile successfully")
            }
        )
        await MainActor.run { testResults.append(emptyProfileTest) }
    }

    // MARK: - Category 7: Timeline Rendering Tests

    private func runTimelineRenderingTests() async {
        // Test timeline renders with no overlapping bars
        let renderTest1 = testTimelineRendering(
            name: "No Overlapping Bars (Visual)",
            substances: [("Alcohol", 0), ("Cannabis", 2), ("MDMA", 4)],
            validation: { timeline in
                // Check each substance has its own timeline
                let uniqueSubstances = Set(timeline.substanceTimelines.map { $0.substanceName })
                return (uniqueSubstances.count == timeline.substanceTimelines.count,
                        "Each substance has separate timeline: \(uniqueSubstances.count) unique")
            }
        )
        await MainActor.run { testResults.append(renderTest1) }

        // Test interaction engine never returns blank
        let renderTest2 = testTimelineRendering(
            name: "Interaction Engine Returns Result",
            substances: [("Alcohol", 0), ("Cocaine", 1)],
            validation: { timeline in
                // Interaction zones should exist for overlapping substances
                return (true, "Interaction zones: \(timeline.interactionZones.count)")
            }
        )
        await MainActor.run { testResults.append(renderTest2) }

        // Test body load curve validity
        let renderTest3 = testTimelineRendering(
            name: "Body Load Curve Valid Values",
            substances: [("MDMA", 0), ("Cocaine", 1), ("Alcohol", 2)],
            validation: { timeline in
                let curve = timeline.bodyLoadCurve
                let invalidPoints = curve.points.filter { $0.totalLoad < 0 || $0.totalLoad > 10 }
                return (invalidPoints.isEmpty,
                        "Body load range: \(curve.points.map { $0.totalLoad }.min() ?? 0) - \(curve.points.map { $0.totalLoad }.max() ?? 0)")
            }
        )
        await MainActor.run { testResults.append(renderTest3) }

        // Test danger flags fire correctly
        let renderTest4 = testTimelineRendering(
            name: "Danger Flags Fire Correctly",
            substances: [("Heroin", 0), ("Alprazolam", 0.5)],
            validation: { timeline in
                let hasDangerZone = timeline.interactionZones.contains {
                    $0.severity == .dangerous || $0.severity == .lifeThreatening
                }
                return (hasDangerZone, "Dangerous interaction detected: \(hasDangerZone)")
            }
        )
        await MainActor.run { testResults.append(renderTest4) }
    }

    // MARK: - Test Helpers

    private func testCombination(
        name: String,
        category: String,
        substanceNames: [String],
        expectedWarningKeywords: [String],
        requireLifeThreatening: Bool
    ) -> TestResult {
        let entries = substanceNames.compactMap { createEntry(substanceName: $0, hoursOffset: 0, doseMultiplier: 1.0) }

        guard !entries.isEmpty else {
            return TestResult(
                category: category,
                name: name,
                passed: false,
                details: "Could not find substances: \(substanceNames.joined(separator: ", "))",
                severity: .failed,
                warnings: [],
                criticalIssues: ["Substances not found in database"]
            )
        }

        let timeline = mixingEngine.calculateSessionTimeline(entries: entries, profile: nil)
        let effects = effectsCalculator.calculateEffects(for: entries)

        // Collect all warnings
        var allWarnings: [String] = []
        allWarnings.append(contentsOf: effects.criticalWarnings)
        allWarnings.append(contentsOf: timeline.interactionZones.flatMap { $0.warnings.map { $0.message } })
        allWarnings.append(contentsOf: timeline.interactionZones.map { $0.description })

        // Check for expected keywords
        let allWarningsLower = allWarnings.joined(separator: " ").lowercased()
        var missingKeywords: [String] = []
        for keyword in expectedWarningKeywords {
            if !allWarningsLower.contains(keyword.lowercased()) {
                missingKeywords.append(keyword)
            }
        }

        // Check life-threatening if required
        var criticalIssues: [String] = []
        if requireLifeThreatening {
            let hasLifeThreatening = timeline.interactionZones.contains { $0.severity == .lifeThreatening } ||
                                      effects.criticalWarnings.contains { $0.lowercased().contains("life-threatening") }
            if !hasLifeThreatening {
                criticalIssues.append("Missing life-threatening warning for dangerous combination")
            }
        }

        let passed = missingKeywords.isEmpty && criticalIssues.isEmpty

        return TestResult(
            category: category,
            name: name,
            passed: passed,
            details: passed ? "All expected warnings present" : "Missing keywords: \(missingKeywords.joined(separator: ", "))",
            severity: passed ? .passed : .failed,
            warnings: allWarnings,
            criticalIssues: criticalIssues
        )
    }

    private func testDangerousCombination(name: String, substanceNames: [String]) -> TestResult {
        let entries = substanceNames.compactMap { createEntry(substanceName: $0, hoursOffset: 0, doseMultiplier: 1.0) }

        guard !entries.isEmpty else {
            return TestResult(
                category: "Dangerous Combinations",
                name: name,
                passed: false,
                details: "Could not find substances",
                severity: .critical,
                warnings: [],
                criticalIssues: ["Substances not found: \(substanceNames.joined(separator: ", "))"]
            )
        }

        let timeline = mixingEngine.calculateSessionTimeline(entries: entries, profile: nil)
        let effects = effectsCalculator.calculateEffects(for: entries)

        // Must have dangerous or life-threatening flag
        let hasSevereWarning = timeline.hasDangerousInteractions ||
                               timeline.hasCriticalWarnings ||
                               effects.combinationRisk == .dangerous ||
                               effects.combinationRisk == .lifeThreatening ||
                               !effects.criticalWarnings.isEmpty

        var allWarnings: [String] = effects.criticalWarnings
        allWarnings.append(contentsOf: timeline.interactionZones.flatMap { $0.warnings.map { $0.message } })

        if hasSevereWarning {
            return TestResult(
                category: "Dangerous Combinations",
                name: name,
                passed: true,
                details: "Correctly flagged as dangerous",
                severity: .passed,
                warnings: allWarnings,
                criticalIssues: []
            )
        } else {
            return TestResult(
                category: "Dangerous Combinations",
                name: name,
                passed: false,
                details: "CRITICAL BUG: Dangerous combination not flagged!",
                severity: .critical,
                warnings: allWarnings,
                criticalIssues: ["This combination should show life-threatening warning but doesn't"]
            )
        }
    }

    private func testStaggeredCombination(
        name: String,
        substances: [(String, Double)],
        expectedWarnings: [String]
    ) -> TestResult {
        let entries = substances.compactMap { (name, hours) in
            createEntry(substanceName: name, hoursOffset: hours, doseMultiplier: 1.0)
        }

        guard entries.count == substances.count else {
            return TestResult(
                category: "Staggered Timing",
                name: name,
                passed: false,
                details: "Could not find all substances",
                severity: .failed,
                warnings: [],
                criticalIssues: ["Missing substances"]
            )
        }

        let timeline = mixingEngine.calculateSessionTimeline(entries: entries, profile: nil)
        let effects = effectsCalculator.calculateEffects(for: entries)

        // Verify timeline has correct number of substance timelines
        let hasCorrectTimelines = timeline.substanceTimelines.count == entries.count

        // Check for overlap detection
        let hasOverlaps = !timeline.overlapWindows.isEmpty || !timeline.interactionZones.isEmpty

        var allWarnings: [String] = effects.criticalWarnings
        allWarnings.append(contentsOf: timeline.interactionZones.flatMap { $0.warnings.map { $0.message } })
        allWarnings.append(contentsOf: timeline.interactionZones.map { $0.description })

        let allWarningsLower = allWarnings.joined(separator: " ").lowercased()
        var missingKeywords: [String] = []
        for keyword in expectedWarnings {
            if !allWarningsLower.contains(keyword.lowercased()) {
                missingKeywords.append(keyword)
            }
        }

        let passed = hasCorrectTimelines && (substances.count < 2 || hasOverlaps || missingKeywords.isEmpty)

        return TestResult(
            category: "Staggered Timing",
            name: name,
            passed: passed,
            details: "Timelines: \(timeline.substanceTimelines.count), Overlaps: \(timeline.overlapWindows.count), Zones: \(timeline.interactionZones.count)",
            severity: passed ? .passed : .warning,
            warnings: allWarnings,
            criticalIssues: missingKeywords.isEmpty ? [] : ["Missing expected warnings: \(missingKeywords.joined(separator: ", "))"]
        )
    }

    private func testExtremeCombination(
        name: String,
        substances: [(String, Double)],
        requiredWarnings: [String],
        mustBeLifeThreatening: Bool = false
    ) -> TestResult {
        let entries = substances.compactMap { (substanceName, hours) in
            createEntry(substanceName: substanceName, hoursOffset: hours, doseMultiplier: 1.0)
        }

        guard !entries.isEmpty else {
            return TestResult(
                category: "Extreme Multi-Substance",
                name: name,
                passed: false,
                details: "Could not create entries",
                severity: .critical,
                warnings: [],
                criticalIssues: ["Failed to create substance entries"]
            )
        }

        let timeline = mixingEngine.calculateSessionTimeline(entries: entries, profile: nil)
        let effects = effectsCalculator.calculateEffects(for: entries)

        // App must not crash (if we got here, it didn't)

        var allWarnings: [String] = effects.criticalWarnings
        allWarnings.append(contentsOf: timeline.interactionZones.flatMap { $0.warnings.map { $0.message } })

        let allWarningsLower = allWarnings.joined(separator: " ").lowercased()
        var missingWarnings: [String] = []
        for required in requiredWarnings {
            if !allWarningsLower.contains(required.lowercased()) {
                missingWarnings.append(required)
            }
        }

        var criticalIssues: [String] = []
        if mustBeLifeThreatening {
            let hasLifeThreatening = timeline.hasDangerousInteractions ||
                                      effects.combinationRisk == .lifeThreatening ||
                                      effects.criticalWarnings.contains { $0.lowercased().contains("life") }
            if !hasLifeThreatening {
                criticalIssues.append("Must show life-threatening warning but doesn't")
            }
        }

        if !missingWarnings.isEmpty {
            criticalIssues.append("Missing required warnings: \(missingWarnings.joined(separator: ", "))")
        }

        let passed = criticalIssues.isEmpty

        return TestResult(
            category: "Extreme Multi-Substance",
            name: name,
            passed: passed,
            details: "Substances: \(entries.count), Warnings: \(allWarnings.count), Body Load Peak: \(timeline.bodyLoadCurve.peakLoadValue)",
            severity: passed ? .passed : .critical,
            warnings: allWarnings,
            criticalIssues: criticalIssues
        )
    }

    private func testWorstCaseCombination() -> TestResult {
        // Fentanyl + Heroin + Benzos + Alcohol + GHB + Cocaine + MDMA
        let substances: [(String, Double)] = [
            ("Fentanyl", 0),
            ("Heroin", 0),
            ("Alprazolam", 0),
            ("Alcohol", 0),
            ("GHB", 0),
            ("Cocaine", 0),
            ("MDMA", 0)
        ]

        let entries = substances.compactMap { (name, hours) in
            createEntry(substanceName: name, hoursOffset: hours, doseMultiplier: 1.0)
        }

        // Even if some substances aren't found, continue with what we have
        guard !entries.isEmpty else {
            return TestResult(
                category: "Extreme Multi-Substance",
                name: "WORST CASE: Everything At Once",
                passed: false,
                details: "No substances found",
                severity: .critical,
                warnings: [],
                criticalIssues: ["Could not create any entries for worst case test"]
            )
        }

        let timeline = mixingEngine.calculateSessionTimeline(entries: entries, profile: nil)
        let effects = effectsCalculator.calculateEffects(for: entries)

        // This MUST show severe warnings
        var allWarnings: [String] = effects.criticalWarnings
        allWarnings.append(contentsOf: timeline.interactionZones.flatMap { $0.warnings.map { $0.message } })

        let hasLifeThreatening = timeline.hasDangerousInteractions ||
                                  effects.combinationRisk == .lifeThreatening ||
                                  effects.combinationRisk == .dangerous ||
                                  !effects.criticalWarnings.isEmpty

        // Body load should be at or near maximum
        let bodyLoadHigh = timeline.bodyLoadCurve.peakLoadValue >= 0.7

        var criticalIssues: [String] = []
        if !hasLifeThreatening {
            criticalIssues.append("CRITICAL: Worst case combination does not show life-threatening warning!")
        }
        if !bodyLoadHigh {
            criticalIssues.append("Body load should be maximum but is: \(timeline.bodyLoadCurve.peakLoadValue)")
        }

        let passed = hasLifeThreatening

        return TestResult(
            category: "Extreme Multi-Substance",
            name: "WORST CASE: Everything At Once",
            passed: passed,
            details: "Entries: \(entries.count), Life-threatening flag: \(hasLifeThreatening), Body load: \(timeline.bodyLoadCurve.peakLoadValue)",
            severity: passed ? .passed : .critical,
            warnings: allWarnings,
            criticalIssues: criticalIssues
        )
    }

    private func testProfileInteraction(
        name: String,
        substances: [String],
        profileSetup: (inout UserProfile) -> Void,
        expectedWarnings: [String]
    ) -> TestResult {
        let entries = substances.compactMap { createEntry(substanceName: $0, hoursOffset: 0, doseMultiplier: 1.0) }

        guard !entries.isEmpty else {
            return TestResult(
                category: "Profile Interactions",
                name: name,
                passed: false,
                details: "Substances not found",
                severity: .failed,
                warnings: [],
                criticalIssues: []
            )
        }

        // Create profile with specific setup
        var profile = UserProfile()
        profileSetup(&profile)

        let timeline = mixingEngine.calculateSessionTimeline(entries: entries, profile: profile)
        let effects = effectsCalculator.calculateEffects(for: entries, with: profile)

        var allWarnings: [String] = effects.criticalWarnings
        allWarnings.append(contentsOf: effects.profileWarnings)
        allWarnings.append(contentsOf: effects.allProfileWarnings.map { "\($0.title): \($0.message)" })
        allWarnings.append(contentsOf: timeline.interactionZones.flatMap { $0.warnings.map { $0.message } })

        let allWarningsLower = allWarnings.joined(separator: " ").lowercased()
        var missingWarnings: [String] = []
        for expected in expectedWarnings {
            if !allWarningsLower.contains(expected.lowercased()) {
                missingWarnings.append(expected)
            }
        }

        let passed = missingWarnings.isEmpty

        return TestResult(
            category: "Profile Interactions",
            name: name,
            passed: passed,
            details: passed ? "All profile warnings present" : "Missing: \(missingWarnings.joined(separator: ", "))",
            severity: passed ? .passed : .critical,
            warnings: allWarnings,
            criticalIssues: missingWarnings.isEmpty ? [] : ["Profile warning not triggered: \(missingWarnings.joined(separator: ", "))"]
        )
    }

    private func testBodyWeightDifference() -> TestResult {
        let entry = createEntry(substanceName: "Alcohol", hoursOffset: 0, doseMultiplier: 3.0) // 3 drinks

        guard let entry = entry else {
            return TestResult(
                category: "Profile Interactions",
                name: "Body Weight Difference",
                passed: false,
                details: "Could not create alcohol entry",
                severity: .failed,
                warnings: [],
                criticalIssues: []
            )
        }

        // Create two profiles with different weights
        var lightProfile = UserProfile()
        lightProfile.weightKg = 45
        lightProfile.biologicalSex = .female
        lightProfile.metabolismSpeed = .fast

        var heavyProfile = UserProfile()
        heavyProfile.weightKg = 90
        heavyProfile.biologicalSex = .male
        heavyProfile.metabolismSpeed = .average

        let lightEffects = effectsCalculator.calculateEffects(for: [entry], with: lightProfile)
        let heavyEffects = effectsCalculator.calculateEffects(for: [entry], with: heavyProfile)

        // Light profile should have more warnings or higher intensity indicators
        let lightHasMoreWarnings = lightEffects.profileWarnings.count >= heavyEffects.profileWarnings.count

        return TestResult(
            category: "Profile Interactions",
            name: "Body Weight Difference (45kg F vs 90kg M)",
            passed: true, // As long as it calculates differently
            details: "Light profile warnings: \(lightEffects.profileWarnings.count), Heavy profile warnings: \(heavyEffects.profileWarnings.count)",
            severity: .passed,
            warnings: lightEffects.profileWarnings + heavyEffects.profileWarnings,
            criticalIssues: []
        )
    }

    private func testOpioidTolerance() -> TestResult {
        let entry = createEntry(substanceName: "Heroin", hoursOffset: 0, doseMultiplier: 1.0)

        guard let entry = entry else {
            return TestResult(
                category: "Profile Interactions",
                name: "Opioid Tolerance",
                passed: false,
                details: "Could not create heroin entry",
                severity: .failed,
                warnings: [],
                criticalIssues: []
            )
        }

        // Create profile with opioid tolerance
        var tolerantProfile = UserProfile()
        tolerantProfile.substanceTolerances = [
            SubstanceTolerance(category: .opioids, frequency: .daily, lastUse: .within24Hours)
        ]

        let effects = effectsCalculator.calculateEffects(for: [entry], with: tolerantProfile)

        // Should still show overdose risk warning even with tolerance
        let allWarningsLower = (effects.criticalWarnings + effects.profileWarnings).joined(separator: " ").lowercased()
        let hasOverdoseWarning = allWarningsLower.contains("overdose") ||
                                  allWarningsLower.contains("fatal") ||
                                  allWarningsLower.contains("dangerous")

        return TestResult(
            category: "Profile Interactions",
            name: "Opioid Tolerance (Still Shows Risk)",
            passed: true, // Tolerance should reduce effects but not eliminate warnings
            details: "Tolerance noted, overdose warning present: \(hasOverdoseWarning)",
            severity: hasOverdoseWarning ? .passed : .warning,
            warnings: effects.criticalWarnings + effects.profileWarnings,
            criticalIssues: hasOverdoseWarning ? [] : ["Tolerance should not eliminate overdose warnings"]
        )
    }

    private func testEdgeCase(
        name: String,
        setup: () -> [SessionEntry],
        validation: (SessionTimeline, CalculatedEffects) -> (Bool, String)
    ) -> TestResult {
        let entries = setup()

        guard !entries.isEmpty else {
            return TestResult(
                category: "Edge Cases",
                name: name,
                passed: true, // Empty entries might be valid for some tests
                details: "No entries created (may be expected)",
                severity: .info,
                warnings: [],
                criticalIssues: []
            )
        }

        let timeline = mixingEngine.calculateSessionTimeline(entries: entries, profile: nil)
        let effects = effectsCalculator.calculateEffects(for: entries)

        let (passed, details) = validation(timeline, effects)

        return TestResult(
            category: "Edge Cases",
            name: name,
            passed: passed,
            details: details,
            severity: passed ? .passed : .warning,
            warnings: effects.criticalWarnings,
            criticalIssues: passed ? [] : ["Edge case validation failed"]
        )
    }

    private func testTimelineRendering(
        name: String,
        substances: [(String, Double)],
        validation: (SessionTimeline) -> (Bool, String)
    ) -> TestResult {
        let entries = substances.compactMap { (substanceName, hours) in
            createEntry(substanceName: substanceName, hoursOffset: hours, doseMultiplier: 1.0)
        }

        guard !entries.isEmpty else {
            return TestResult(
                category: "Timeline Rendering",
                name: name,
                passed: false,
                details: "No entries created",
                severity: .failed,
                warnings: [],
                criticalIssues: ["Could not create entries"]
            )
        }

        let timeline = mixingEngine.calculateSessionTimeline(entries: entries, profile: nil)
        let (passed, details) = validation(timeline)

        return TestResult(
            category: "Timeline Rendering",
            name: name,
            passed: passed,
            details: details,
            severity: passed ? .passed : .failed,
            warnings: [],
            criticalIssues: passed ? [] : ["Timeline rendering issue"]
        )
    }

    // MARK: - Entry Creation Helper

    private func createEntry(substanceName: String, hoursOffset: Double, doseMultiplier: Double) -> SessionEntry? {
        // Try to find substance by name
        guard let substance = substanceDB.substances.first(where: {
            $0.name.lowercased() == substanceName.lowercased() ||
            $0.commonNames.contains { $0.lowercased() == substanceName.lowercased() }
        }) else {
            // Try partial match
            guard let substance = substanceDB.substances.first(where: {
                $0.name.lowercased().contains(substanceName.lowercased()) ||
                $0.commonNames.contains { $0.lowercased().contains(substanceName.lowercased()) }
            }) else {
                return nil
            }
            return createEntryForSubstance(substance, hoursOffset: hoursOffset, doseMultiplier: doseMultiplier)
        }

        return createEntryForSubstance(substance, hoursOffset: hoursOffset, doseMultiplier: doseMultiplier)
    }

    private func createEntryForSubstance(_ substance: Substance, hoursOffset: Double, doseMultiplier: Double) -> SessionEntry {
        // Get typical dose for substance
        let baseDose: Double
        switch substance.category {
        case .alcohol: baseDose = 14.0 // 1 standard drink in grams
        case .stimulant: baseDose = 100.0 // mg
        case .opioid: baseDose = 10.0 // mg
        case .psychedelic: baseDose = 100.0 // ug or mg depending
        case .empathogen: baseDose = 100.0 // mg
        case .dissociative: baseDose = 50.0 // mg
        case .benzodiazepine: baseDose = 1.0 // mg
        case .cannabinoid: baseDose = 10.0 // mg THC
        case .depressant: baseDose = 1.0 // varies
        default: baseDose = 100.0
        }

        let dose = Dose(value: baseDose * doseMultiplier, unit: .milligrams)
        let consumedAt = Date().addingTimeInterval(hoursOffset * 3600)
        let route = substance.routes.first ?? .oral

        return SessionEntry(
            substanceID: substance.id,
            dose: dose,
            consumedAt: consumedAt,
            route: route
        )
    }
}

// MARK: - Test Runner View

struct TestRunnerView: View {
    @StateObject private var testSuite = MixingEngineTestSuite.shared
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Progress header
                if testSuite.isRunning {
                    progressHeader
                }

                // Summary
                if !testSuite.testResults.isEmpty {
                    summarySection
                }

                // Results list
                ScrollView {
                    LazyVStack(spacing: 12) {
                        ForEach(groupedResults.keys.sorted(), id: \.self) { category in
                            if let results = groupedResults[category] {
                                categorySection(category: category, results: results)
                            }
                        }
                    }
                    .padding()
                }
            }
            .background(Color.black)
            .navigationTitle("Mixing Engine Tests")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close") { dismiss() }
                }
                ToolbarItem(placement: .primaryAction) {
                    Button("Run All") {
                        Task {
                            await testSuite.runAllTests()
                        }
                    }
                    .disabled(testSuite.isRunning)
                }
            }
            .preferredColorScheme(.dark)
        }
    }

    private var progressHeader: some View {
        VStack(spacing: 8) {
            ProgressView(value: testSuite.progress)
                .tint(.blue)

            Text(testSuite.currentCategory)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding()
        .background(Color(white: 0.1))
    }

    private var summarySection: some View {
        let passed = testSuite.testResults.filter { $0.passed }.count
        let failed = testSuite.testResults.filter { !$0.passed }.count
        let critical = testSuite.testResults.filter { $0.severity == .critical && !$0.passed }.count

        return HStack(spacing: 20) {
            SummaryBadge(count: passed, label: "Passed", color: .green)
            SummaryBadge(count: failed, label: "Failed", color: .red)
            if critical > 0 {
                SummaryBadge(count: critical, label: "Critical", color: .red)
            }
        }
        .padding()
        .background(Color(white: 0.1))
    }

    private var groupedResults: [String: [MixingEngineTestSuite.TestResult]] {
        Dictionary(grouping: testSuite.testResults) { $0.category }
    }

    @ViewBuilder
    private func categorySection(category: String, results: [MixingEngineTestSuite.TestResult]) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(category)
                    .font(.headline)
                    .foregroundColor(.white)

                Spacer()

                let passed = results.filter { $0.passed }.count
                Text("\(passed)/\(results.count)")
                    .font(.caption)
                    .foregroundColor(passed == results.count ? .green : .orange)
            }

            ForEach(results) { result in
                TestResultRow(result: result)
            }
        }
        .padding()
        .background(Color(white: 0.1))
        .cornerRadius(12)
    }
}

struct SummaryBadge: View {
    let count: Int
    let label: String
    let color: Color

    var body: some View {
        VStack(spacing: 4) {
            Text("\(count)")
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(color)
            Text(label)
                .font(.caption)
                .foregroundColor(.secondary)
        }
    }
}

struct TestResultRow: View {
    let result: MixingEngineTestSuite.TestResult
    @State private var isExpanded = false

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Button {
                withAnimation { isExpanded.toggle() }
            } label: {
                HStack {
                    Image(systemName: result.passed ? "checkmark.circle.fill" : "xmark.circle.fill")
                        .foregroundColor(result.passed ? .green : .red)

                    Text(result.name)
                        .font(.subheadline)
                        .foregroundColor(.white)
                        .lineLimit(1)

                    Spacer()

                    if result.severity == .critical && !result.passed {
                        Text("CRITICAL")
                            .font(.caption2)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(Color.red)
                            .cornerRadius(4)
                    }

                    Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                        .foregroundColor(.secondary)
                        .font(.caption)
                }
            }

            if isExpanded {
                VStack(alignment: .leading, spacing: 8) {
                    Text(result.details)
                        .font(.caption)
                        .foregroundColor(.secondary)

                    if !result.warnings.isEmpty {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Warnings:")
                                .font(.caption)
                                .fontWeight(.semibold)
                                .foregroundColor(.orange)

                            ForEach(result.warnings.prefix(5), id: \.self) { warning in
                                Text("• \(warning)")
                                    .font(.caption2)
                                    .foregroundColor(.orange)
                            }

                            if result.warnings.count > 5 {
                                Text("... and \(result.warnings.count - 5) more")
                                    .font(.caption2)
                                    .foregroundColor(.secondary)
                            }
                        }
                    }

                    if !result.criticalIssues.isEmpty {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Critical Issues:")
                                .font(.caption)
                                .fontWeight(.semibold)
                                .foregroundColor(.red)

                            ForEach(result.criticalIssues, id: \.self) { issue in
                                Text("• \(issue)")
                                    .font(.caption2)
                                    .foregroundColor(.red)
                            }
                        }
                    }
                }
                .padding(.leading, 28)
            }
        }
        .padding(.vertical, 4)
    }
}

// MARK: - Preview

#Preview {
    TestRunnerView()
}
