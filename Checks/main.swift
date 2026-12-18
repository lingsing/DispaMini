import AppKit
let screens = DisplayManager().fetchPhysicalDisplays()
precondition(screens.count == 2 && screens.allSatisfy { !$0.isBuiltIn && CGDisplayIsInMirrorSet($0.id) == 0 })
let a = screens.first { $0.isMain }!
let b = screens.first { !$0.isMain }!
print(a.name, a.bounds, b.name, b.bounds)
for edge in [RelativeEdge.left, .right, .top, .bottom] {
 let spec = AlignmentSpec(edge: edge, referenceAnchor: 0.5, targetAnchor: 0.5)
 precondition(EdgeCalibration.canApply(spec, reference: a, target: b))
 precondition(!EdgeCalibration.canApply(spec, reference: b, target: a))
 precondition(VisualAlignment(reference: a, target: b, spec: spec).positions.reference == .zero)
 print(edge,"OK")
}
