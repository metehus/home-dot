import SwiftLV

public class Router {
  // this ui is singlethreaded, so singleton is fine as theres no concurrecy
  nonisolated(unsafe) public static let instance = Router()

  var rootObj: LVObj?
  var rootPage: Page?
  var isTransitioning: Bool = false

  var stack = [Page]()

  let animationDuration: UInt32 = 190

  private init() {
    stack.reserveCapacity(10)
  }

  public func create(parent: LVObj) {
    self.rootObj = LVObj(parent: parent)
      .removeStyleAll()
      .fill()

    print("created router")
  }

  public func navigateTo(pageBuilder: () -> Page) {
    guard !isTransitioning else {
      print("avoiding navigation while transitioning")
      return
    }
    isTransitioning = true
    let page = pageBuilder()
    page.hide()

    // rootPage?.hide()

    if let last = stack.last {
      // last.hide()
    }

    page.show()
    animatePageIn(currentPage: rootPage!, newPage: page)

    // stack.last?.container.hide()

    // animatePageIn(page: Page)

    print("append")

    stack.append(page)
  }

  private func animatePageIn(currentPage: Page, newPage: Page) {
    let outAnimation = LVAnimation.create()
      .duration(animationDuration)
      .easing(.easeIn)
      .target(currentPage.container)

    outAnimation
      .values(from: 0, to: -120)
      .onExec { ptr, val in
        LVObj.fromPointer(ptr)?.position(x: val, y: 0)
      }
      .start()

    outAnimation
      .values(from: 255, to: 110)
      .onExec { ptr, val in
        LVObj.fromPointer(ptr)?.opacity(UInt8(val))
      }
      .onComplete {
        currentPage.hide()
        self.isTransitioning = false
      }
      .start()

    LVAnimation.create()
      .duration(animationDuration)
      .easing(.easeOut)
      .target(newPage.container)
      .values(from: 366, to: 0)
      .onExec({ ptr, val in
        LVObj.fromPointer(ptr)?.position(x: val, y: 0)
      })
      .start()
  }

  private func animatePageOut(currentPage: Page, lastPage: Page) {
    lastPage.show()

    let inAnimation = LVAnimation.create()
      .duration(animationDuration)
      .easing(.easeOut)
      .target(lastPage.container)

    inAnimation
      .values(from: -120, to: 0)
      .onExec { ptr, val in
        LVObj.fromPointer(ptr)?.position(x: val, y: 0)
      }
      .start()

    inAnimation
      .values(from: 110, to: 255)
      .onExec { ptr, val in
        LVObj.fromPointer(ptr)?.opacity(UInt8(val))
      }
      .start()

    LVAnimation.create()
      .duration(animationDuration)
      .easing(.easeOut)
      .target(currentPage.container)
      .values(from: 0, to: 366)
      .onExec({ ptr, val in
        LVObj.fromPointer(ptr)?.position(x: val, y: 0)
      })
      .onComplete {
        currentPage.delete()
        self.isTransitioning = false
        print("hidden")
      }
      .start()
  }

  public func back() {
    guard !isTransitioning else {
      print("avoiding navigation while transitioning")
      return
    }
    isTransitioning = true
    print("stack size: \(stack.count)")

    guard let currentPage = stack.popLast() else { return }    
    
    guard let backPage = stack.last ?? rootPage else {
      print("not backpage found")
      return
    }

    print("current: \(currentPage.name)")
    print("back: \(backPage.name)")

    animatePageOut(currentPage: currentPage, lastPage: backPage)
  }
}
