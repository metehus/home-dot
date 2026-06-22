import CLVGL

public typealias LVColor = lv_color_t

public extension LVColor {
    static let white = hex(0xffffff)
    static let black = hex(0)

    static let red = paletteMain(LV_PALETTE_RED)
    static let blue = paletteMain(LV_PALETTE_BLUE)
    static let green = paletteMain(LV_PALETTE_GREEN)
    static let grey = paletteMain(LV_PALETTE_GREY)
    
    static func hex(_ hex: UInt32) -> LVColor {
        lv_color_hex(hex)
    }

    static func paletteMain(_ palette: lv_palette_t) -> LVColor {
        return lv_palette_main(palette)
    }
}

