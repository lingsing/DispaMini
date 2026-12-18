import AppKit
let image = NSImage(size: NSSize(width:1024,height:1024))
image.lockFocus()
func tile(_ rect:NSRect,_ radius:CGFloat,_ top:CGFloat,_ bottom:CGFloat){
 let path = NSBezierPath(roundedRect:rect,xRadius:radius,yRadius:radius)
 NSGradient(starting:NSColor(white:top,alpha:1),ending:NSColor(white:bottom,alpha:1))!.draw(in:path,angle:-90)
}
tile(NSMakeRect(100,100,824,824),187,1,0.89)
tile(NSMakeRect(214,288,184,448),32,0.34,0.09)
tile(NSMakeRect(432,373,378,278),32,0.34,0.09)
image.unlockFocus()
let bitmap = NSBitmapImageRep(data:image.tiffRepresentation!)!
try bitmap.representation(using:.png,properties:[:])!.write(to:URL(fileURLWithPath:"Icon.png"))
