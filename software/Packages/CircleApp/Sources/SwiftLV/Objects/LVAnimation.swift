import CLVGL

public typealias LVAnimation = lv_anim_t

extension LVAnimation {
  public static let easeInOut = lv_anim_path_ease_in_out

  public static func create() -> Self {
    var anim = Self()
    lv_anim_init(&anim)
    return anim
  }

  @discardableResult
  public func duration(_ ms: UInt32) -> Self {
    var copy = self
    lv_anim_set_duration(&copy, ms)
    return copy
  }

  @discardableResult
  public func values(from: Int32, to: Int32) -> Self {
    var copy = self
    lv_anim_set_values(&copy, from, to)
    return copy
  }

  @discardableResult
  public func easing(_ easing: LVEasing) -> Self {
    var copy = self
    lv_anim_set_path_cb(&copy, easing.cFunction)
    return copy
  }

  /// using lv_obj pointer as target
  @discardableResult
  public func target(_ targetPointer: UnsafeMutableRawPointer?) -> Self {
    var copy = self
    lv_anim_set_var(&copy, targetPointer)
    return copy
  }

  @discardableResult
  public func target(_ lvObj: LVObj?) -> Self {
    var copy = self
    lv_anim_set_var(&copy, UnsafeMutableRawPointer(lvObj?.lvObject))
    return copy
  }

  @discardableResult
  public func onExec(_ callback: @convention(c) @escaping (UnsafeMutableRawPointer?, Int32) -> Void)
    -> Self
  {
    var copy = self
    lv_anim_set_exec_cb(&copy, callback)
    return copy
  }

  private mutating func getContext() -> LVAnimationContext {
    if let existingUserData = lv_anim_get_user_data(&self) {
      return Unmanaged<LVAnimationContext>.fromOpaque(existingUserData).takeUnretainedValue()
    } else {
      let context = LVAnimationContext()
      let contextPointer = Unmanaged.passRetained(context).toOpaque()
      lv_anim_set_user_data(&self, contextPointer)

      lv_anim_set_deleted_cb(
        &self,
        { rawPointer in
          guard let ptr = rawPointer else { return }
          guard let contextPointer = lv_anim_get_user_data(ptr) else { return }
          Unmanaged<LVAnimationContext>.fromOpaque(contextPointer).release()
        })

      return context
    }
  }

  @discardableResult
  public func onComplete(
    _ callback: @escaping () -> Void
  ) -> Self {
    var copy = self
    let context = copy.getContext()
    context.onComplete = callback

    lv_anim_set_completed_cb(&copy, { rawPointer in
      guard let pointer = rawPointer else { return }
      if let userData = lv_anim_get_user_data(pointer) {
        let ctx = Unmanaged<LVAnimationContext>.fromOpaque(userData).takeUnretainedValue()
        ctx.onComplete?()
      }
    })
    return copy
  }

  @discardableResult
  public func start() -> UnsafeMutablePointer<Self> {
    var copy = self
    return lv_anim_start(&copy)
  }
}

// context saved on the animation user_data. Used to hold the callbacks to be called later
// this is done to enable callbacks to use values outside its scope
private class LVAnimationContext {
  public var onComplete: (() -> Void)?
}
