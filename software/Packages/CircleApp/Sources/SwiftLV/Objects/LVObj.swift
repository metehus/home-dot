import CLVGL

public class LVObj {
  public let lvObject: OpaquePointer?
  private var onClickAction: ((LVObj) -> Void)?

  public init(_ lvObject: OpaquePointer?) {
    self.lvObject = lvObject
    setupBaseEventHandling()
  }

  public init(parent: LVObj? = nil) {
    self.lvObject = lv_obj_create(parent?.lvObject)
    setupBaseEventHandling()
  }

  /// get the LVObj instance from a lv_obj pointer
  public static func fromPointer(_ sourcePointer: UnsafeMutableRawPointer?) -> LVObj? {
    guard let pointer = sourcePointer else {
      return nil
    }
    guard let userData = lv_obj_get_user_data(OpaquePointer(pointer)) else {
      return nil
    }

    return Unmanaged<LVObj>.fromOpaque(userData).takeUnretainedValue()
  }


  public func delete() {
    if let obj = lvObject {
      lv_obj_delete(obj)
    }
  }
  // create handler to release the swift object when object is deleted
  private func setupBaseEventHandling() {
    guard let obj = lvObject else {
      print("obj is undefined at setupBaseEventHandling")
      return
    }

    if lv_obj_get_user_data(obj) == nil {
      let ptr: UnsafeMutableRawPointer = Unmanaged.passRetained(self).toOpaque()
      lv_obj_set_user_data(obj, ptr)

      lv_obj_add_event_cb(
        obj,
        { event in
          guard let event = event else {
            print("Could not parse event at setupBaseEventHandling")
            return
          }

          if lv_event_get_code(event) == LV_EVENT_DELETE {
            if let target = lv_event_get_target(event) {
              if let userData = lv_obj_get_user_data(OpaquePointer(target)) {
                Unmanaged<LVObj>.fromOpaque(userData).release()
              }
            }
          }
        }, LV_EVENT_DELETE, nil)
    }
  }

  @discardableResult
  public func onClick(_ callback: @escaping (LVObj) -> Void) -> Self {

    if self.onClickAction == nil {
      lv_obj_add_event_cb(
        lvObject,
        { event in
          print("LV_EVENT_CLICKED triggered!")
          guard let event = event else { return }
          if let target = lv_event_get_target(event) {
            print("Target found: \(target)")
            if let instance = LVObj.fromPointer(target) {
              instance.onClickAction?(instance)
            } else {
              print("No UserData found for target.")
            }
          }
        }, LV_EVENT_CLICKED, nil)
    }

    self.onClickAction = callback
    return self
  }
}

// view DSL
extension LVObj {
  @discardableResult
  public func size(width: Int32, height: Int32) -> Self {
    lv_obj_set_size(lvObject, width, height)
    return self
  }

  @discardableResult
  public func removeStyleAll() -> Self {
    lv_obj_remove_style_all(lvObject)
    return self
  }

  @discardableResult
  public func fill() -> Self {
    size(width: lv_pct(100), height: lv_pct(100))
    return self
  }

  @discardableResult
  public func position(x: Int32, y: Int32) -> Self {
    lv_obj_set_pos(lvObject, x, y)
    return self
  }

  @discardableResult
  public func backgroundColor(_ color: lv_color_t) -> Self {
    lv_obj_set_style_bg_color(lvObject, color, 0)
    return self
  }

  @discardableResult
  public func backgroundColor(_ hex: UInt32) -> Self {
    lv_obj_set_style_bg_color(lvObject, LVColor.hex(hex), 0)
    return self
  }

  @discardableResult
  public func backgroundOpacity(_ opacity: UInt8) -> Self {
    lv_obj_set_style_bg_opa(lvObject, opacity, 0)
    return self
  }

  @discardableResult
  public func opacity(_ opacity: UInt8) -> Self {
    lv_obj_set_style_opa(lvObject, opacity, 0)
    return self
  }

  @discardableResult
  public func center() -> Self {
    lv_obj_center(lvObject)
    return self
  }

  @discardableResult
  public func radius(_ value: Int32) -> Self {
    lv_obj_set_style_radius(lvObject, value, 0)
    return self
  }

  @discardableResult
  public func clipCorner(_ value: Bool) -> Self {
    lv_obj_set_style_clip_corner(lvObject, value, 0)
    return self
  }

  @discardableResult
  public func flexFlow(_ flow: LVFlexFlow) -> Self {
    lv_obj_set_flex_flow(lvObject, flow.lvglEnum)
    return self
  }

  @discardableResult
  public func flexAlign(main: LVFlexAlign, cross: LVFlexAlign, track: LVFlexAlign)
    -> Self
  {
    lv_obj_set_flex_align(lvObject, main.lvglEnum, cross.lvglEnum, track.lvglEnum)
    return self
  }

  @discardableResult
  public func gap(_ amount: Int32) -> Self {
    lv_obj_set_style_pad_column(lvObject, amount, 0)
    lv_obj_set_style_pad_row(lvObject, amount, 0)
    return self
  }

  @discardableResult
  public func flag(flag: lv_obj_flag_t, value: Bool) -> Self {
    lv_obj_set_flag(lvObject, flag, value)
    return self
  }

  @discardableResult
  public func hide() -> Self {
    flag(flag: LV_OBJ_FLAG_HIDDEN, value: true)
    return self
  }

  @discardableResult
  public func show() -> Self {
    flag(flag: LV_OBJ_FLAG_HIDDEN, value: false)
    return self
  }

  @discardableResult
  public func parent(parent: LVObj) -> Self {
    lv_obj_set_parent(lvObject, parent.lvObject)
    return self
  }

  @discardableResult
  public func parent(parent: OpaquePointer) -> Self {
    lv_obj_set_parent(lvObject, parent)
    return self
  }
}
