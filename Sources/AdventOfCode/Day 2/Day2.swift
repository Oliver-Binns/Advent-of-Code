import Algorithms
import Foundation

struct Day2: Solution {
    static let day = 2

    typealias State = (waypoint: Waypoint, distanceTravelled: Int)

    let initialState: State = (.red, 0)
    let route: [Waypoint]

    init(input: String) {
        route = input.compactMap(Waypoint.init)
    }

    func calculatePartOne() -> Int {
        return route.reduce(initialState) { state, nextWaypoint in
            let distance = state.waypoint.distance(to: nextWaypoint)
            return (nextWaypoint, state.distanceTravelled + distance)
        }.distanceTravelled
    }

    func calculatePartTwo() -> Int {
        let remainingWaypoints = route.reduce(into: NSCountedSet()) {
            $0.add($1)
        }

        return route.reduce(initialState) { state, _ in
            guard let nextWaypoint = Waypoint.allCases
                .rotated(toStartAt: state.waypoint.next.value)
                .reversed()
                .first(where: { remainingWaypoints.contains($0) }) else {
                fatalError("Unexpectedly ran out of waypoints")
            }

            remainingWaypoints.remove(nextWaypoint)

            let distance = state.waypoint.distance(to: nextWaypoint)

            return (
                nextWaypoint,
                state.distanceTravelled + distance
            )
        }.distanceTravelled
    }
}

enum Waypoint: Character, CaseIterable {
    case red = "r"
    case orange = "o"
    case yellow = "y"
    case green = "g"
    case blue = "b"
    case violet = "v"

    fileprivate var value: Int {
        switch self {
        case .red: 0
        case .orange: 1
        case .yellow: 2
        case .green: 3
        case .blue: 4
        case .violet: 5
        }
    }

    var next: Self {
        switch self {
        case .red: .orange
        case .orange: .yellow
        case .yellow: .green
        case .green: .blue
        case .blue: .violet
        case .violet: .red
        }
    }

    func distance(to waypoint: Waypoint) -> Int {
        let distance = waypoint.value - self.value
        return distance > 0 ? distance : distance + 6
    }
}

extension MutableCollection where Self: BidirectionalCollection {
    public func rotated(toStartAt newStart: Index) -> Self {
        var copy = self
        copy.rotate(toStartAt: newStart)
        return copy
    }
}
