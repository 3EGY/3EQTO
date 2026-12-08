import Foundation

/// Shared taxonomy for future catalog entries. Existing electrical data remains unchanged.
enum EngineeringDiscipline: String, Codable, CaseIterable {
    case architecture, electrical, plumbing, finishes, carpentry, furniture, hvac
}

/// Pure geometry in metres, independent of ARKit, RoomPlan and UI frameworks.
enum EngineeringPlacementMath {
    static let edgeMargin: Float = 0.04

    static func clampLocal(_ value: Float, span: Float, margin: Float = edgeMargin) -> Float {
        guard value.isFinite, span.isFinite, span > 0 else { return 0 }
        let safeMargin = margin.isFinite ? max(0, margin) : 0
        let limit = max(0, span / 2 - safeMargin)
        return min(max(value, -limit), limit)
    }

    static func localY(heightFromFloor: Float, wallHeight: Float) -> Float {
        clampLocal(heightFromFloor - wallHeight / 2, span: wallHeight)
    }

    /// The distance is from the door edge to the centre of the device.
    /// Return nil if neither side fits; do not fabricate the requested clearance.
    static func positionNearDoor(preferredX: Float, doorCenter: Float, doorWidth: Float,
                                 wallWidth: Float, offset: Float) -> Float? {
        guard preferredX.isFinite, doorCenter.isFinite, doorWidth.isFinite, doorWidth > 0,
              wallWidth.isFinite, wallWidth >= 2 * edgeMargin,
              offset.isFinite, offset >= 0 else { return nil }
        let left = doorCenter - doorWidth / 2 - offset
        let right = doorCenter + doorWidth / 2 + offset
        let candidates = preferredX >= doorCenter ? [right, left] : [left, right]
        let limit = wallWidth / 2 - edgeMargin
        return candidates.first { $0.isFinite && abs($0) <= limit }
    }

    /// Same-height grouping must never group a socket below another socket.
    static func withinGroupingDistance(x1: Float, y1: Float, x2: Float, y2: Float,
                                       distance: Float) -> Bool {
        guard distance.isFinite, distance > 0,
              x1.isFinite, y1.isFinite, x2.isFinite, y2.isFinite else { return false }
        return hypot(x1 - x2, y1 - y2) <= distance
    }
}
