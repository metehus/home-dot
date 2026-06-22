import CLVGL
import SwiftLV

// save variables globally
// nonisolated(unsafe) private var count = 0
// nonisolated(unsafe) private var label: LVText?

let SCREEN_SIZE = 366 as Int32

public func CreateCircleAppView(parent: LVObj?) -> LVObj? {
  let container = LVObj(parent: parent)
    .size(width: SCREEN_SIZE, height: SCREEN_SIZE)
    .backgroundColor(.black)
    lv_obj_set_style_pad_all(container.lvObject, 0, 0x000000);

  Router.instance.create(parent: container)
  let homePage = HomePage()
  Router.instance.rootPage = homePage

  print(lv_obj_get_child_count(container.lvObject))
  print(lv_obj_get_child_count(Router.instance.rootObj?.lvObject))

  // label = LVText(parent: container)
  //   .text("Count: 0")
  //   .color(.white)
  //   .center()

  // let btn = LVButton(parent: container)
  // _ = LVText(parent: btn)
  //   .text("Click Me!")
  //   .color(.white)
  //   .center()

  // btn.onClick { _ in
  //   count += 1
  //   label?.text("Count: \(count)")
  // }

  // _ = LVArc(parent: container)
  //   .size(width: 320, height: 320)
  //   .center()

  return container
}

public func CircleAppTick(ms: UInt32) {
  lv_tick_inc(ms)
}

public func CircleAppLoop() -> UInt32 {
  return lv_timer_handler()
}
