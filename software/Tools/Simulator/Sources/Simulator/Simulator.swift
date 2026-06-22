import CLVGL
import SwiftLV
import CircleApp
import CSDL2

@_extern(c, "usleep")
func usleep(_ useconds: UInt32) -> Int32

@_extern(c, "setenv")
func setenv(_ name: UnsafePointer<CChar>, _ value: UnsafePointer<CChar>, _ overwrite: Int32) -> Int32

@main
struct Simulator {
    static func main() {
        // use display backend that works (at least on ubuntu via wsl)
        _ = setenv("DISPLAY", ":1", 1)

        lv_init()

        guard let window = lv_sdl_window_create(800, 480) else {
            print("Error: Could not create SDL window. Ensure libsdl2-dev is installed.")
            return
        }

        lv_sdl_window_set_title(window, "CircleApp Simulator")
        lv_sdl_window_set_resizeable(window, false)
        
        _ = lv_sdl_mouse_create()
        _ = lv_sdl_keyboard_create()

        let screen = LVScreen.active

        _ = screen
            .flexFlow(.row)
            .flexAlign(main: .start, cross: .center, track: .center)
        
        lv_obj_set_style_pad_all(screen.lvObject, 20, 0)
        lv_obj_set_style_pad_column(screen.lvObject, 40, 0)


        print("Creating CircleApp View...")
        let appView = CreateCircleAppView(parent: screen)
        appView?.radius(366).clipCorner(true)

       
        print("Simulator started")

        while true {
            _ = CircleAppLoop()
            CircleAppTick(ms: 10)
            _ = usleep(10000) // 10ms
        }
    }
}
