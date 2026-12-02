import XCTest
@testable import AdventOfCode

final class Day1Tests: XCTestCase, SolutionTest {
    typealias SUT = Day1
    
    func testPartOne() throws {
        try XCTAssertEqual(sut.calculatePartOne(), 186276)
    }
    
    func testPartTwo() throws {
        try XCTAssertEqual(sut.calculatePartTwo(), 193050)
    }

    func testParsing() throws {
        XCTAssertEqual(try sut.idCounts[57], 6)
        XCTAssertEqual(try sut.idCounts[55], 1)
    }
}


