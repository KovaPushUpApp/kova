import XCTest
@testable import Kova

/// Le badge d'économie du paywall : jamais plus que la vraie économie.
final class EconomieTests: XCTestCase {
    func testLesPrixDeKova() {
        // 29,99 par an contre 4,99 x 52 = 259,48 : 88,4 % d'économie.
        XCTAssertEqual(Economie.pourcentage(annuel: Decimal(string: "29.99")!, hebdo: Decimal(string: "4.99")!), 88)
    }

    func testArrondiVersLeBas() {
        // 52 par an contre 52 x 2 = 104 : 50 % pile. 53 : 49,03 %, donc 49.
        XCTAssertEqual(Economie.pourcentage(annuel: 52, hebdo: 2), 50)
        XCTAssertEqual(Economie.pourcentage(annuel: 53, hebdo: 2), 49)
    }

    func testPasDeBadgeSansEconomie() {
        XCTAssertNil(Economie.pourcentage(annuel: 104, hebdo: 2))
        XCTAssertNil(Economie.pourcentage(annuel: 200, hebdo: 2))
        XCTAssertNil(Economie.pourcentage(annuel: 30, hebdo: 0))
        XCTAssertNil(Economie.pourcentage(annuel: 0, hebdo: 5))
    }
}
