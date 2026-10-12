// Gera og.png (1200×630): a imagem do link colado no WhatsApp, Instagram etc.
// Uso: swift tools/GerarOG.swift   (na pasta do site)
import Foundation
import CoreGraphics
import CoreText
import ImageIO
import UniformTypeIdentifiers

let raiz = URL(fileURLWithPath: FileManager.default.currentDirectoryPath)
let fontes = URL(fileURLWithPath: "/Users/edu/workspace/killertime/ios/App/Fontes")
for f in ["BricolageGrotesque.ttf", "Figtree.ttf"] {
    CTFontManagerRegisterFontsForURL(fontes.appendingPathComponent(f) as CFURL, .process, nil)
}
let W = 1200, H = 630
let ctx = CGContext(data: nil, width: W, height: H, bitsPerComponent: 8, bytesPerRow: 0,
                    space: CGColorSpaceCreateDeviceRGB(), bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
func cor(_ hex: UInt32, _ a: CGFloat = 1) -> CGColor {
    CGColor(red: CGFloat((hex >> 16) & 0xFF) / 255, green: CGFloat((hex >> 8) & 0xFF) / 255, blue: CGFloat(hex & 0xFF) / 255, alpha: a)
}
ctx.setFillColor(cor(0x0B0A10)); ctx.fill(CGRect(x: 0, y: 0, width: W, height: H))
// brilho rosa atrás do Killer
let grad = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(),
                      colors: [cor(0xFF3D7F, 0.38), cor(0xFF3D7F, 0)] as CFArray, locations: [0, 1])!
ctx.drawRadialGradient(grad, startCenter: CGPoint(x: 900, y: 315), startRadius: 0, endCenter: CGPoint(x: 900, y: 315), endRadius: 380, options: [])

func desenhar(_ arquivo: String, _ r: CGRect, canto: CGFloat = 0) {
    guard let f = CGImageSourceCreateWithURL(raiz.appendingPathComponent(arquivo) as CFURL, nil),
          let i = CGImageSourceCreateImageAtIndex(f, 0, nil) else { print("sem \(arquivo)"); return }
    ctx.saveGState()
    if canto > 0 { ctx.addPath(CGPath(roundedRect: r, cornerWidth: canto, cornerHeight: canto, transform: nil)); ctx.clip() }
    ctx.draw(i, in: r); ctx.restoreGState()
}
desenhar("mascote/pose-acenando.png", CGRect(x: 650, y: 70, width: 500, height: 500 * 825 / 700))
desenhar("icone-512.png", CGRect(x: 90, y: 440, width: 110, height: 110), canto: 26)

func escrever(_ texto: String, fonte: String, tamanho: CGFloat, cor c: CGColor, y: CGFloat, largura: CGFloat = 640) {
    let f = CTFontCreateWithName(fonte as CFString, tamanho, nil)
    let atr = NSAttributedString(string: texto, attributes: [
        NSAttributedString.Key(kCTFontAttributeName as String): f,
        NSAttributedString.Key(kCTForegroundColorAttributeName as String): c])
    let q = CTFramesetterCreateFrame(CTFramesetterCreateWithAttributedString(atr), CFRange(location: 0, length: 0),
                                     CGPath(rect: CGRect(x: 90, y: y, width: largura, height: 400), transform: nil), nil)
    CTFrameDraw(q, ctx)
}
escrever("KillerTime", fonte: "BricolageGrotesque-96ptExtraBold", tamanho: 92, cor: cor(0xF4F1FA), y: -60)
escrever("Filmes, séries e jogos que\ncabem no que você tem.", fonte: "Figtree-ExtraBold", tamanho: 44, cor: cor(0xFF6F9E), y: -200)
escrever("Streamings · consoles · assinaturas · avisos de estreia", fonte: "Figtree-Medium", tamanho: 26, cor: cor(0xA9A3B8), y: -345)
let d = CGImageDestinationCreateWithURL(raiz.appendingPathComponent("og.png") as CFURL, UTType.png.identifier as CFString, 1, nil)!
CGImageDestinationAddImage(d, ctx.makeImage()!, nil)
print(CGImageDestinationFinalize(d) ? "og.png gerado" : "falhou")
