import XCTest
@testable import DisplayAlignCore
final class MiniTests: XCTestCase {
    func testConnectedPairReadOnly() throws {
        let screens = DisplayManager().fetchPhysicalDisplays()
        guard screens.count == 2, screens.allSatisfy({ !$0.isBuiltIn }) else { throw XCTSkip("Requires dual external displays") }
        let a = try XCTUnwrap(screens.first { $0.isMain })
        let b = try XCTUnwrap(screens.first { !$0.isMain })
        print("Mini screens:", a.name, a.bounds, b.name, b.bounds)
        for edge in [RelativeEdge.left, .right, .top, .bottom] {
            let spec = AlignmentSpec(edge: edge, referenceAnchor: 0.5, targetAnchor: 0.5)
            XCTAssertTrue(EdgeCalibration.canApply(spec, reference: a, target: b))
            XCTAssertFalse(EdgeCalibration.canApply(spec, reference: b, target: a))
            XCTAssertEqual(VisualAlignment(reference: a, target: b, spec: spec).positions.reference, .zero)
        }
    }
}
