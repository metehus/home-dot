import CLVGL

public class LVScreen: LVObj {
    public static var active: LVScreen {
        LVScreen(lv_screen_active())
    }
}