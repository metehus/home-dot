import SwiftLV

public class HomePage: Page {
  public override init() {
    super.init()
    self.name = "HomePage"

    container
      .backgroundColor(0x00378f)
      .flexFlow(.column)
      .flexAlign(main: .center, cross: .center, track: .center)
      .gap(20)

    _ = LVText(parent: container)
      .text("Hello world")
      .color(.white)
      .center()

    let btn = LVButton(parent: container)
      .center()
      .onClick { _ in
        print("clicked!!")
        Router.instance.navigateTo { MenuPage() }
      }

    _ = LVText(parent: btn)
      .text("Navigate")
      .color(.white)
      .center()
  }
}
