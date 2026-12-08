import XCTest
@testable import MultichainAddress

final class AddressValidatorTests: XCTestCase {
    func testValidEthereumAddress() {
        let res = MultichainAddressValidator.validate(network: "eth", address: "0xd8dA6BF26964aF9D7eEd9e03E53415D37aA96045")
        XCTAssertTrue(res.valid)
        XCTAssertFalse(res.memoRequired)
    }

    func testXrpRequiresMemo() {
        let res = MultichainAddressValidator.validate(network: "xrp", address: "rEb8TK3gBgk5auZkwc6sHnwrGVJH8DuaLh")
        XCTAssertTrue(res.valid)
        XCTAssertTrue(res.memoRequired)
    }
}
