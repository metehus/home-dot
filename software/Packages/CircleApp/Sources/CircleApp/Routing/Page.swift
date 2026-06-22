import SwiftLV

open class Page: AnyObject {
  public var container: LVObj!
  public var name: String = "Unnamed"

  public init() {
    container = LVObj(parent: Router.instance.rootObj)
      .removeStyleAll()
      .fill()
      .clipCorner(true)
      .radius(366)
      .backgroundOpacity(255)
      .backgroundColor(.black)
  }

  public func show() {
    container.show()
  }

  public func hide() {
    container.hide()
  }

  public func delete() {
    container.delete()
  }
}
