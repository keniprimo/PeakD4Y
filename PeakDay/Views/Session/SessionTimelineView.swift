import SwiftUI

// MARK: - Session Timeline View
/// Multi-layer visual timeline showing all substances as separate bars with shared time axis.
/// Each substance gets its own row, never merged. Interactions shown as a separate bar below.

struct SessionTimelineView: View {
    let timeline: SessionTimeline
    let onPointTapped: ((Date, SubstanceTimeline?) -> Void)?

    @State private var selectedPoint: TimelinePoint?
    @State private var selectedZone: InteractionZone?
    @State private var zoomScale: CGFloat = 1.0
    @State private var scrollOffset: CGFloat = 0

    // Layout constants
    private let timeAxisHeight: CGFloat = 40
    private let substanceRowHeight: CGFloat = 60
    private let interactionBarHeight: CGFloat = 50
    private let bodyLoadHeight: CGFloat = 80
    private let leftLabelWidth: CGFloat = 120
    private let rightPadding: CGFloat = 20
    private let minZoom: CGFloat = 0.5
    private let maxZoom: CGFloat = 3.0

    init(timeline: SessionTimeline, onPointTapped: ((Date, SubstanceTimeline?) -> Void)? = nil) {
        self.timeline = timeline
        self.onPointTapped = onPointTapped
    }

    var body: some View {
        VStack(spacing: 0) {
            // Zoom controls
            ZoomControlBar(
                zoomScale: $zoomScale,
                minZoom: minZoom,
                maxZoom: maxZoom
            )

            GeometryReader { geometry in
                let availableWidth = geometry.size.width - leftLabelWidth - rightPadding
                let totalHours = max(timeline.totalDurationHours, 1)
                let basePixelsPerHour = availableWidth / totalHours
                let pixelsPerHour = basePixelsPerHour * zoomScale
                let totalContentWidth = totalHours * pixelsPerHour

                ScrollView(.vertical, showsIndicators: true) {
                    VStack(spacing: 0) {
                        // Shared time axis at top
                        SharedTimeAxisView(
                            sessionStart: timeline.sessionStart,
                            totalHours: totalHours,
                            pixelsPerHour: pixelsPerHour,
                            leftLabelWidth: leftLabelWidth
                        )
                        .frame(height: timeAxisHeight)

                        // Scrollable timeline content
                        ScrollView(.horizontal, showsIndicators: true) {
                            ZStack(alignment: .topLeading) {
                                // Overlap highlight zones (drawn first, behind everything)
                                OverlapHighlightZones(
                                    overlaps: timeline.overlapWindows,
                                    sessionStart: timeline.sessionStart,
                                    pixelsPerHour: pixelsPerHour,
                                    leftLabelWidth: leftLabelWidth,
                                    totalHeight: calculateTotalTimelineHeight()
                                )

                                // Main timeline content
                                VStack(spacing: 0) {
                                    // Individual substance rows
                                    ForEach(timeline.substanceTimelines) { substanceTimeline in
                                        TimelineSubstanceRow(
                                            timeline: substanceTimeline,
                                            sessionStart: timeline.sessionStart,
                                            pixelsPerHour: pixelsPerHour,
                                            leftLabelWidth: leftLabelWidth,
                                            rowHeight: substanceRowHeight,
                                            selectedPoint: $selectedPoint
                                        )
                                    }

                                    // Interaction zones bar
                                    if !timeline.interactionZones.isEmpty {
                                        InteractionBar(
                                            zones: timeline.interactionZones,
                                            sessionStart: timeline.sessionStart,
                                            pixelsPerHour: pixelsPerHour,
                                            leftLabelWidth: leftLabelWidth,
                                            barHeight: interactionBarHeight,
                                            selectedZone: $selectedZone
                                        )
                                    }

                                    // Body load curve
                                    BodyLoadRow(
                                        curve: timeline.bodyLoadCurve,
                                        sessionStart: timeline.sessionStart,
                                        pixelsPerHour: pixelsPerHour,
                                        leftLabelWidth: leftLabelWidth,
                                        rowHeight: bodyLoadHeight
                                    )

                                    // Serotonergic load (if relevant)
                                    if timeline.serotonergicProfile.peakLoad > 0.3 {
                                        SerotonergicRow(
                                            profile: timeline.serotonergicProfile,
                                            sessionStart: timeline.sessionStart,
                                            pixelsPerHour: pixelsPerHour,
                                            leftLabelWidth: leftLabelWidth,
                                            rowHeight: 60
                                        )
                                    }
                                }
                            }
                            .frame(width: leftLabelWidth + totalContentWidth + rightPadding)
                        }

                        // Selected point detail
                        if let point = selectedPoint {
                            PhaseDetailCard(point: point)
                                .padding(.horizontal)
                                .padding(.top, 12)
                                .transition(.move(edge: .bottom).combined(with: .opacity))
                        }

                        // Selected zone detail
                        if let zone = selectedZone {
                            TimelineInteractionDetailCard(zone: zone)
                                .padding(.horizontal)
                                .padding(.top, 12)
                                .transition(.move(edge: .bottom).combined(with: .opacity))
                        }
                    }
                }
            }
        }
        .background(Color.black)
        .animation(.easeInOut(duration: 0.2), value: selectedPoint?.id)
        .animation(.easeInOut(duration: 0.2), value: selectedZone?.id)
    }

    private func calculateTotalTimelineHeight() -> CGFloat {
        let substanceRowsHeight = CGFloat(timeline.substanceTimelines.count) * substanceRowHeight
        let interactionHeight = timeline.interactionZones.isEmpty ? 0 : interactionBarHeight
        return substanceRowsHeight + interactionHeight
    }
}

// MARK: - Zoom Control Bar

struct ZoomControlBar: View {
    @Binding var zoomScale: CGFloat
    let minZoom: CGFloat
    let maxZoom: CGFloat

    var body: some View {
        HStack {
            Text("Timeline")
                .font(.caption)
                .fontWeight(.medium)
                .foregroundColor(.white)

            Spacer()

            HStack(spacing: 12) {
                Button {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        zoomScale = max(minZoom, zoomScale - 0.25)
                    }
                } label: {
                    Image(systemName: "minus.magnifyingglass")
                        .foregroundColor(zoomScale <= minZoom ? .gray : .blue)
                }
                .disabled(zoomScale <= minZoom)

                Text("\(Int(zoomScale * 100))%")
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .frame(width: 45)

                Button {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        zoomScale = min(maxZoom, zoomScale + 0.25)
                    }
                } label: {
                    Image(systemName: "plus.magnifyingglass")
                        .foregroundColor(zoomScale >= maxZoom ? .gray : .blue)
                }
                .disabled(zoomScale >= maxZoom)

                Button {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        zoomScale = 1.0
                    }
                } label: {
                    Text("Reset")
                        .font(.caption)
                        .foregroundColor(.blue)
                }
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 8)
        .background(Color(white: 0.1))
    }
}

// MARK: - Shared Time Axis

struct SharedTimeAxisView: View {
    let sessionStart: Date
    let totalHours: Double
    let pixelsPerHour: Double
    let leftLabelWidth: CGFloat

    var body: some View {
        HStack(spacing: 0) {
            // Left label area
            Text("T+")
                .font(.caption)
                .foregroundColor(.secondary)
                .frame(width: leftLabelWidth, alignment: .trailing)
                .padding(.trailing, 8)

            // Time markers
            ScrollView(.horizontal, showsIndicators: false) {
                ZStack(alignment: .topLeading) {
                    // Hour markers
                    ForEach(hourMarkers, id: \.self) { hour in
                        VStack(spacing: 2) {
                            Rectangle()
                                .fill(Color.gray.opacity(0.6))
                                .frame(width: 1, height: 12)

                            Text(formatHour(hour))
                                .font(.system(size: 10, weight: .medium))
                                .foregroundColor(.secondary)
                        }
                        .offset(x: CGFloat(hour) * pixelsPerHour - 15)
                    }
                }
                .frame(width: totalHours * pixelsPerHour, height: 40, alignment: .topLeading)
            }
        }
        .background(Color(white: 0.08))
    }

    private var hourMarkers: [Int] {
        let step = hourStep
        return Array(stride(from: 0, through: Int(ceil(totalHours)), by: step))
    }

    private var hourStep: Int {
        if totalHours <= 6 { return 1 }
        if totalHours <= 12 { return 2 }
        if totalHours <= 24 { return 4 }
        return 6
    }

    private func formatHour(_ hour: Int) -> String {
        if hour == 0 { return "0h" }
        return "+\(hour)h"
    }
}

// MARK: - Overlap Highlight Zones

struct OverlapHighlightZones: View {
    let overlaps: [OverlapWindow]
    let sessionStart: Date
    let pixelsPerHour: Double
    let leftLabelWidth: CGFloat
    let totalHeight: CGFloat

    var body: some View {
        ForEach(Array(overlaps.enumerated()), id: \.offset) { _, overlap in
            let startX = overlap.start.timeIntervalSince(sessionStart) / 3600 * pixelsPerHour
            let width = max(overlap.duration / 3600 * pixelsPerHour, 4)

            Rectangle()
                .fill(Color.orange.opacity(0.08))
                .frame(width: width, height: totalHeight)
                .offset(x: leftLabelWidth + startX)
        }
    }
}

// MARK: - Timeline Substance Row

struct TimelineSubstanceRow: View {
    let timeline: SubstanceTimeline
    let sessionStart: Date
    let pixelsPerHour: Double
    let leftLabelWidth: CGFloat
    let rowHeight: CGFloat
    @Binding var selectedPoint: TimelinePoint?

    var body: some View {
        HStack(spacing: 0) {
            // Left label with emoji and name
            HStack(spacing: 6) {
                Text(substanceEmoji)
                    .font(.title3)

                VStack(alignment: .leading, spacing: 2) {
                    Text(timeline.substanceName)
                        .font(.caption)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .lineLimit(1)

                    Text(timeline.dose.displayString)
                        .font(.system(size: 10))
                        .foregroundColor(.secondary)
                        .lineLimit(1)
                }
            }
            .frame(width: leftLabelWidth - 8, alignment: .leading)
            .padding(.leading, 8)

            // Timeline bar area
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    // Background track
                    Rectangle()
                        .fill(Color(white: 0.12))
                        .frame(height: rowHeight - 16)
                        .cornerRadius(6)

                    // Phase segments
                    ForEach(timeline.phases) { phase in
                        PhaseBar(
                            phase: phase,
                            substanceTimeline: timeline,
                            sessionStart: sessionStart,
                            pixelsPerHour: pixelsPerHour,
                            barHeight: rowHeight - 16,
                            onTap: { tappedPhase in
                                let midpoint = tappedPhase.start.addingTimeInterval(tappedPhase.duration / 2)
                                if selectedPoint?.id == tappedPhase.id {
                                    selectedPoint = nil
                                } else {
                                    selectedPoint = TimelinePoint(
                                        time: midpoint,
                                        substanceTimeline: timeline,
                                        phase: tappedPhase
                                    )
                                }
                            }
                        )
                    }
                }
                .frame(height: rowHeight - 16)
            }
            .padding(.vertical, 8)
        }
        .frame(height: rowHeight)
        .background(Color.black)
    }

    private var substanceEmoji: String {
        switch timeline.category {
        case .alcohol: return "🍺"
        case .cannabinoid: return "🌿"
        case .stimulant: return "⚡"
        case .opioid: return "💊"
        case .benzodiazepine: return "💤"
        case .psychedelic: return "🍄"
        case .dissociative: return "🌀"
        case .empathogen: return "💜"
        case .inhalant: return "💨"
        case .depressant: return "🫠"
        default: return "💊"
        }
    }
}

// MARK: - Phase Bar

struct PhaseBar: View {
    let phase: PhaseWindow
    let substanceTimeline: SubstanceTimeline
    let sessionStart: Date
    let pixelsPerHour: Double
    let barHeight: CGFloat
    let onTap: (PhaseWindow) -> Void

    var body: some View {
        let startOffset = phase.start.timeIntervalSince(sessionStart) / 3600 * pixelsPerHour
        let width = max(phase.duration / 3600 * pixelsPerHour, 4)

        Button {
            onTap(phase)
        } label: {
            ZStack {
                // Phase fill
                RoundedRectangle(cornerRadius: 4)
                    .fill(phaseGradient)
                    .frame(width: width, height: barHeight)

                // Phase label (if wide enough)
                if width > 50 {
                    Text(phase.phase.rawValue)
                        .font(.system(size: 9, weight: .medium))
                        .foregroundColor(.white.opacity(0.9))
                        .lineLimit(1)
                }
            }
        }
        .buttonStyle(PlainButtonStyle())
        .offset(x: startOffset)
    }

    private var phaseGradient: LinearGradient {
        let baseColor = categoryColor
        let (startOpacity, endOpacity) = phaseOpacity

        return LinearGradient(
            colors: [baseColor.opacity(startOpacity), baseColor.opacity(endOpacity)],
            startPoint: .top,
            endPoint: .bottom
        )
    }

    private var phaseOpacity: (Double, Double) {
        switch phase.phase {
        case .onset:
            return (0.25, 0.35)
        case .comeUp:
            return (0.5, 0.7)
        case .peak:
            return (0.9, 1.0)
        case .plateau:
            return (0.8, 0.9)
        case .comeDown:
            return (0.5, 0.6)
        case .afterEffects:
            return (0.15, 0.25)
        case .baseline:
            return (0.05, 0.1)
        }
    }

    private var categoryColor: Color {
        switch substanceTimeline.category {
        case .alcohol: return Color.amber
        case .cannabinoid: return Color.green
        case .stimulant: return Color.orange
        case .depressant: return Color.purple
        case .opioid: return Color.red
        case .benzodiazepine: return Color.indigo
        case .psychedelic: return Color.pink
        case .dissociative: return Color.cyan
        case .empathogen: return Color(red: 0.9, green: 0.2, blue: 0.6)
        default: return Color.gray
        }
    }
}

// MARK: - Interaction Bar

struct InteractionBar: View {
    let zones: [InteractionZone]
    let sessionStart: Date
    let pixelsPerHour: Double
    let leftLabelWidth: CGFloat
    let barHeight: CGFloat
    @Binding var selectedZone: InteractionZone?

    var body: some View {
        HStack(spacing: 0) {
            // Left label
            HStack(spacing: 6) {
                Text("⚡")
                    .font(.title3)

                VStack(alignment: .leading, spacing: 2) {
                    Text("INTERACTIONS")
                        .font(.system(size: 10, weight: .bold))
                        .foregroundColor(.white)

                    Text("Overlaps")
                        .font(.system(size: 9))
                        .foregroundColor(.secondary)
                }
            }
            .frame(width: leftLabelWidth - 8, alignment: .leading)
            .padding(.leading, 8)

            // Interaction zone segments
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    // Background track
                    Rectangle()
                        .fill(Color(white: 0.08))
                        .frame(height: barHeight - 16)
                        .cornerRadius(6)

                    // Zone segments
                    ForEach(zones) { zone in
                        InteractionZoneSegmentView(
                            zone: zone,
                            sessionStart: sessionStart,
                            pixelsPerHour: pixelsPerHour,
                            barHeight: barHeight - 20,
                            isSelected: selectedZone?.id == zone.id,
                            onTap: {
                                if selectedZone?.id == zone.id {
                                    selectedZone = nil
                                } else {
                                    selectedZone = zone
                                }
                            }
                        )
                    }
                }
                .frame(height: barHeight - 16)
            }
            .padding(.vertical, 8)
        }
        .frame(height: barHeight)
        .background(Color(white: 0.05))
    }
}

// MARK: - Interaction Zone Segment

struct InteractionZoneSegmentView: View {
    let zone: InteractionZone
    let sessionStart: Date
    let pixelsPerHour: Double
    let barHeight: CGFloat
    let isSelected: Bool
    let onTap: () -> Void

    var body: some View {
        let startOffset = zone.start.timeIntervalSince(sessionStart) / 3600 * pixelsPerHour
        let width = max(zone.duration / 3600 * pixelsPerHour, 20)

        Button {
            onTap()
        } label: {
            VStack(spacing: 2) {
                // Main zone bar
                RoundedRectangle(cornerRadius: 4)
                    .fill(severityColor.opacity(isSelected ? 1.0 : 0.8))
                    .frame(width: width, height: barHeight * 0.6)
                    .overlay(
                        RoundedRectangle(cornerRadius: 4)
                            .stroke(isSelected ? Color.white : Color.clear, lineWidth: 2)
                    )

                // Label badge
                if width > 40 {
                    Text(shortLabel)
                        .font(.system(size: 8, weight: .semibold))
                        .foregroundColor(.white)
                        .padding(.horizontal, 4)
                        .padding(.vertical, 2)
                        .background(severityColor.opacity(0.9))
                        .cornerRadius(3)
                        .lineLimit(1)
                }
            }
        }
        .buttonStyle(PlainButtonStyle())
        .offset(x: startOffset)
    }

    private var shortLabel: String {
        let names = zone.involvedSubstances.prefix(2).joined(separator: "+")
        return names
    }

    private var severityColor: Color {
        switch zone.severity {
        case .low:
            return Color.blue
        case .moderate:
            return Color.yellow
        case .high:
            return Color.orange
        case .dangerous:
            return Color.red
        case .lifeThreatening:
            return Color(red: 0.6, green: 0, blue: 0)
        }
    }
}

// MARK: - Body Load Row

struct BodyLoadRow: View {
    let curve: BodyLoadCurve
    let sessionStart: Date
    let pixelsPerHour: Double
    let leftLabelWidth: CGFloat
    let rowHeight: CGFloat

    var body: some View {
        HStack(spacing: 0) {
            // Left label
            HStack(spacing: 6) {
                Text("📊")
                    .font(.title3)

                VStack(alignment: .leading, spacing: 2) {
                    Text("BODY LOAD")
                        .font(.system(size: 10, weight: .bold))
                        .foregroundColor(.white)

                    Text("Total")
                        .font(.system(size: 9))
                        .foregroundColor(.secondary)
                }
            }
            .frame(width: leftLabelWidth - 8, alignment: .leading)
            .padding(.leading, 8)

            // Curve visualization
            GeometryReader { geometry in
                ZStack(alignment: .bottomLeading) {
                    // Background
                    Rectangle()
                        .fill(Color(white: 0.08))
                        .cornerRadius(6)

                    // Grid lines
                    ForEach([0.5, 1.0, 1.5, 2.0], id: \.self) { level in
                        let y = (1 - level / 2.5) * (rowHeight - 20)
                        Path { path in
                            path.move(to: CGPoint(x: 0, y: y))
                            path.addLine(to: CGPoint(x: geometry.size.width, y: y))
                        }
                        .stroke(Color.gray.opacity(0.15), lineWidth: 0.5)
                    }

                    // Fill under curve
                    Path { path in
                        guard !curve.points.isEmpty else { return }

                        let firstPoint = curve.points[0]
                        let x0 = firstPoint.time.timeIntervalSince(sessionStart) / 3600 * pixelsPerHour
                        let y0 = (1 - firstPoint.totalLoad / 2.5) * (rowHeight - 20) + 5

                        path.move(to: CGPoint(x: x0, y: rowHeight - 10))
                        path.addLine(to: CGPoint(x: x0, y: y0))

                        for point in curve.points.dropFirst() {
                            let x = point.time.timeIntervalSince(sessionStart) / 3600 * pixelsPerHour
                            let y = (1 - point.totalLoad / 2.5) * (rowHeight - 20) + 5
                            path.addLine(to: CGPoint(x: x, y: y))
                        }

                        if let lastPoint = curve.points.last {
                            let xLast = lastPoint.time.timeIntervalSince(sessionStart) / 3600 * pixelsPerHour
                            path.addLine(to: CGPoint(x: xLast, y: rowHeight - 10))
                        }

                        path.closeSubpath()
                    }
                    .fill(
                        LinearGradient(
                            colors: [Color.green.opacity(0.2), Color.orange.opacity(0.3), Color.red.opacity(0.3)],
                            startPoint: .bottom,
                            endPoint: .top
                        )
                    )

                    // Curve line
                    Path { path in
                        guard !curve.points.isEmpty else { return }

                        let firstPoint = curve.points[0]
                        let x0 = firstPoint.time.timeIntervalSince(sessionStart) / 3600 * pixelsPerHour
                        let y0 = (1 - firstPoint.totalLoad / 2.5) * (rowHeight - 20) + 5

                        path.move(to: CGPoint(x: x0, y: y0))

                        for point in curve.points.dropFirst() {
                            let x = point.time.timeIntervalSince(sessionStart) / 3600 * pixelsPerHour
                            let y = (1 - point.totalLoad / 2.5) * (rowHeight - 20) + 5
                            path.addLine(to: CGPoint(x: x, y: y))
                        }
                    }
                    .stroke(
                        LinearGradient(
                            colors: [.green, .yellow, .orange, .red],
                            startPoint: .leading,
                            endPoint: .trailing
                        ),
                        lineWidth: 2
                    )

                    // Peak marker
                    if !curve.points.isEmpty {
                        let peakX = curve.peakLoadTime.timeIntervalSince(sessionStart) / 3600 * pixelsPerHour
                        let peakY = (1 - curve.peakLoadValue / 2.5) * (rowHeight - 20) + 5

                        Circle()
                            .fill(Color.red)
                            .frame(width: 8, height: 8)
                            .position(x: peakX, y: peakY)

                        Text("Peak")
                            .font(.system(size: 8, weight: .semibold))
                            .foregroundColor(.red)
                            .position(x: peakX, y: peakY - 10)
                    }
                }
            }
            .padding(.vertical, 8)
        }
        .frame(height: rowHeight)
        .background(Color.black)
    }
}

// MARK: - Serotonergic Row

struct SerotonergicRow: View {
    let profile: SerotonergicLoadProfile
    let sessionStart: Date
    let pixelsPerHour: Double
    let leftLabelWidth: CGFloat
    let rowHeight: CGFloat

    var body: some View {
        HStack(spacing: 0) {
            // Left label
            HStack(spacing: 6) {
                Text("🧠")
                    .font(.title3)

                VStack(alignment: .leading, spacing: 2) {
                    Text("SEROTONIN")
                        .font(.system(size: 10, weight: .bold))
                        .foregroundColor(profile.dangerThresholdCrossed ? .red : .white)

                    Text("Load")
                        .font(.system(size: 9))
                        .foregroundColor(.secondary)
                }
            }
            .frame(width: leftLabelWidth - 8, alignment: .leading)
            .padding(.leading, 8)

            // Curve visualization
            GeometryReader { geometry in
                ZStack(alignment: .bottomLeading) {
                    // Background
                    Rectangle()
                        .fill(Color(white: 0.08))
                        .cornerRadius(6)

                    // Danger threshold line
                    let dangerY = (1 - 1.2 / 2.0) * (rowHeight - 16) + 4
                    Path { path in
                        path.move(to: CGPoint(x: 0, y: dangerY))
                        path.addLine(to: CGPoint(x: geometry.size.width, y: dangerY))
                    }
                    .stroke(Color.red, style: StrokeStyle(lineWidth: 1, dash: [4, 2]))

                    Text("DANGER")
                        .font(.system(size: 7, weight: .bold))
                        .foregroundColor(.red)
                        .position(x: 28, y: dangerY - 6)

                    // Danger zone highlight
                    if let dangerWindow = profile.dangerWindow {
                        let startX = dangerWindow.lowerBound.timeIntervalSince(sessionStart) / 3600 * pixelsPerHour
                        let endX = dangerWindow.upperBound.timeIntervalSince(sessionStart) / 3600 * pixelsPerHour
                        let width = endX - startX

                        Rectangle()
                            .fill(Color.red.opacity(0.25))
                            .frame(width: width, height: rowHeight - 16)
                            .offset(x: startX, y: 4)
                    }

                    // Load curve
                    Path { path in
                        guard !profile.points.isEmpty else { return }

                        let firstPoint = profile.points[0]
                        let x0 = firstPoint.time.timeIntervalSince(sessionStart) / 3600 * pixelsPerHour
                        let y0 = (1 - firstPoint.load / 2.0) * (rowHeight - 16) + 4

                        path.move(to: CGPoint(x: x0, y: y0))

                        for point in profile.points.dropFirst() {
                            let x = point.time.timeIntervalSince(sessionStart) / 3600 * pixelsPerHour
                            let y = (1 - point.load / 2.0) * (rowHeight - 16) + 4
                            path.addLine(to: CGPoint(x: x, y: y))
                        }
                    }
                    .stroke(Color.purple, lineWidth: 2)
                }
            }
            .padding(.vertical, 8)
        }
        .frame(height: rowHeight)
        .background(Color.black)
    }
}

// MARK: - Phase Detail Card

struct PhaseDetailCard: View {
    let point: TimelinePoint

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Header
            HStack {
                Text(point.substanceTimeline.substanceName)
                    .font(.headline)
                    .foregroundColor(.white)

                Spacer()

                Text(formatTime(point.time))
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            // Phase info
            HStack(spacing: 8) {
                Image(systemName: point.phase.phase.icon)
                    .foregroundColor(phaseColor)

                VStack(alignment: .leading, spacing: 2) {
                    Text(point.phase.phase.rawValue)
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .foregroundColor(phaseColor)

                    Text(point.phase.phase.description)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }

            // Phase-specific guidance
            if !phaseGuidance.isEmpty {
                HStack(alignment: .top, spacing: 8) {
                    Image(systemName: "info.circle.fill")
                        .foregroundColor(.orange)
                        .font(.caption)

                    Text(phaseGuidance)
                        .font(.caption)
                        .foregroundColor(.orange)
                }
                .padding(.top, 4)
            }

            // Duration
            HStack {
                Text("Duration:")
                    .font(.caption)
                    .foregroundColor(.secondary)

                Text("\(Int(point.phase.durationMinutes)) minutes")
                    .font(.caption)
                    .fontWeight(.medium)
                    .foregroundColor(.white)
            }
        }
        .padding()
        .background(Color(white: 0.12))
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(phaseColor.opacity(0.5), lineWidth: 1)
        )
    }

    private var phaseColor: Color {
        switch point.phase.phase {
        case .onset: return .blue
        case .comeUp: return .cyan
        case .peak: return .green
        case .plateau: return .yellow
        case .comeDown: return .orange
        case .afterEffects: return .purple
        case .baseline: return .gray
        }
    }

    private var phaseGuidance: String {
        let category = point.substanceTimeline.category
        let phase = point.phase.phase

        switch (category, phase) {
        case (.alcohol, .comeDown):
            return "Acetaldehyde processing — anxiety may increase"
        case (.alcohol, .afterEffects):
            return "Hangover period — cognitive impairment persists"
        case (.stimulant, .comeDown):
            return "Dopamine depletion — fatigue and low mood common"
        case (.stimulant, .afterEffects):
            return "Crash period — rest and nutrition important"
        case (.empathogen, .peak):
            return "Peak serotonin release — stay hydrated but don't overhydrate"
        case (.empathogen, .comeDown):
            return "Serotonin depletion beginning — mood may drop"
        case (.empathogen, .afterEffects):
            return "\"Tuesday blues\" — serotonin recovery in progress"
        case (.psychedelic, .peak):
            return "Maximum intensity — set and setting are crucial"
        case (.psychedelic, .comeDown):
            return "Integration phase — insights may still emerge"
        case (.opioid, .peak):
            return "Maximum respiratory depression risk"
        case (.benzodiazepine, .peak):
            return "Maximum CNS depression — avoid combining with other depressants"
        case (.cannabinoid, .peak):
            return "Maximum impairment — avoid driving or complex tasks"
        default:
            return ""
        }
    }

    private func formatTime(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }
}

// MARK: - Timeline Interaction Detail Card

struct TimelineInteractionDetailCard: View {
    let zone: InteractionZone

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Header
            HStack {
                Image(systemName: severityIcon)
                    .foregroundColor(severityColor)
                    .font(.title3)

                VStack(alignment: .leading, spacing: 2) {
                    Text(zone.interactionType.rawValue)
                        .font(.headline)
                        .foregroundColor(.white)

                    Text(zone.involvedSubstances.joined(separator: " + "))
                        .font(.caption)
                        .foregroundColor(.secondary)
                }

                Spacer()

                Text(zone.severity.rawValue)
                    .font(.caption)
                    .fontWeight(.bold)
                    .foregroundColor(severityColor)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(severityColor.opacity(0.2))
                    .cornerRadius(4)
            }

            // Time window
            HStack {
                Image(systemName: "clock")
                    .foregroundColor(.secondary)
                    .font(.caption)

                Text(formatTimeWindow())
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            // Description
            Text(zone.description)
                .font(.subheadline)
                .foregroundColor(.white)

            // Warnings
            if !zone.warnings.isEmpty {
                Divider().background(Color.gray.opacity(0.3))

                ForEach(zone.warnings) { warning in
                    HStack(alignment: .top, spacing: 8) {
                        Image(systemName: "exclamationmark.triangle.fill")
                            .foregroundColor(warningColor(warning.severity))
                            .font(.caption)

                        VStack(alignment: .leading, spacing: 4) {
                            Text(warning.title)
                                .font(.caption)
                                .fontWeight(.semibold)
                                .foregroundColor(warningColor(warning.severity))

                            Text(warning.message)
                                .font(.caption2)
                                .foregroundColor(.secondary)

                            Text(warning.recommendation)
                                .font(.caption2)
                                .foregroundColor(.blue)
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
                .stroke(severityColor.opacity(0.5), lineWidth: 1)
        )
    }

    private var severityIcon: String {
        switch zone.severity {
        case .lifeThreatening: return "xmark.octagon.fill"
        case .dangerous: return "exclamationmark.octagon.fill"
        case .high: return "exclamationmark.triangle.fill"
        case .moderate: return "exclamationmark.circle.fill"
        case .low: return "info.circle.fill"
        }
    }

    private var severityColor: Color {
        switch zone.severity {
        case .low: return .blue
        case .moderate: return .yellow
        case .high: return .orange
        case .dangerous: return .red
        case .lifeThreatening: return Color(red: 0.6, green: 0, blue: 0)
        }
    }

    private func warningColor(_ severity: InteractionWarning.WarningSeverityLevel) -> Color {
        switch severity {
        case .lethal: return Color(red: 0.6, green: 0, blue: 0)
        case .critical: return .red
        case .high: return .orange
        case .moderate: return .yellow
        case .low: return .blue
        }
    }

    private func formatTimeWindow() -> String {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return "\(formatter.string(from: zone.start)) - \(formatter.string(from: zone.end))"
    }
}

// MARK: - Timeline Point

struct TimelinePoint: Identifiable {
    let id = UUID()
    let time: Date
    let substanceTimeline: SubstanceTimeline
    let phase: PhaseWindow
}

// MARK: - Color Extension

extension Color {
    static let amber = Color(red: 1, green: 0.75, blue: 0)
}

// MARK: - Preview

#Preview {
    SessionTimelineView(timeline: .empty)
        .preferredColorScheme(.dark)
}
