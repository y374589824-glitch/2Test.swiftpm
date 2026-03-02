import XCTest
@testable import _Test

final class ItemTests: XCTestCase {
    func test_init_defaultValues_setsIdAndDate() {
        let item = Item(name: "Test Item")

        XCTAssertFalse(item.name.isEmpty)
        XCTAssertEqual(item.name, "Test Item")
    }

    func test_init_customValues_setsAllProperties() {
        let id = UUID()
        let date = Date(timeIntervalSince1970: 0)
        let item = Item(id: id, name: "Custom", createdAt: date)

        XCTAssertEqual(item.id, id)
        XCTAssertEqual(item.name, "Custom")
        XCTAssertEqual(item.createdAt, date)
    }

    func test_codable_encodeDecode_roundTrips() throws {
        let original = Item(name: "Codable Test")
        let data = try JSONEncoder().encode(original)
        let decoded = try JSONDecoder().decode(Item.self, from: data)

        XCTAssertEqual(original.id, decoded.id)
        XCTAssertEqual(original.name, decoded.name)
    }
}
