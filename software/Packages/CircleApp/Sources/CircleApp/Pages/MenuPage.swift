import SwiftLV

public class MenuPage: Page {
  // private var text: LVText

  public override init() {
    super.init()
    self.name = "MenuPage"

    container
      .backgroundColor(0x8f004c)

    // text = LVText(parent: container)
    //   .text("Menu")
    //   .center()

    let btn = LVButton(parent: container)
      .center()
      .onClick { _ in
        Router.instance.back()
      }

    _ = LVText(parent: btn)
      .text("Go Back")
      .color(.white)
      .center()

  }
}
