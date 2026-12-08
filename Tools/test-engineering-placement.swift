import Foundation

@main
struct EngineeringPlacementTests {
    static func main() {
        func near(_ actual: Float?, _ expected: Float, _ label: String) {
            guard let actual, abs(actual - expected) < 0.0001 else {
                fatalError("\(label): expected \(expected), got \(String(describing: actual))")
            }
        }
        near(EngineeringPlacementMath.localY(heightFromFloor: 1.2, wallHeight: 3), -0.3, "120 cm height")
        near(EngineeringPlacementMath.localY(heightFromFloor: 0.5, wallHeight: 3), -1, "50 cm height")
        near(EngineeringPlacementMath.clampLocal(9, span: 3), 1.46, "edge margin")
        near(EngineeringPlacementMath.clampLocal(1, span: 0.05), 0, "narrow wall")
        near(EngineeringPlacementMath.positionNearDoor(preferredX: 1, doorCenter: 0, doorWidth: 0.9, wallWidth: 4, offset: 0.2), 0.65, "right door edge")
        near(EngineeringPlacementMath.positionNearDoor(preferredX: -1, doorCenter: 0, doorWidth: 0.9, wallWidth: 4, offset: 0.2), -0.65, "left door edge")
        near(EngineeringPlacementMath.positionNearDoor(preferredX: 1.8, doorCenter: 1.4, doorWidth: 0.9, wallWidth: 4, offset: 0.2), 0.75, "alternate side")
        precondition(EngineeringPlacementMath.positionNearDoor(preferredX: 0, doorCenter: 0, doorWidth: 0.9, wallWidth: 1, offset: 0.2) == nil)
        precondition(EngineeringPlacementMath.positionNearDoor(preferredX: 0, doorCenter: 0, doorWidth: 0.9, wallWidth: 4, offset: -.infinity) == nil)
        precondition(EngineeringPlacementMath.withinGroupingDistance(x1: 0, y1: 0, x2: 0.03, y2: 0.02, distance: 0.05))
        precondition(!EngineeringPlacementMath.withinGroupingDistance(x1: 0, y1: 0, x2: 0, y2: 0.7, distance: 0.05))
        precondition(!EngineeringPlacementMath.withinGroupingDistance(x1: 0, y1: 0, x2: .nan, y2: 0, distance: 0.05))
        precondition(EngineeringDiscipline.allCases.count == 7)
        print("Engineering placement: 13 checks passed")
    }
}
