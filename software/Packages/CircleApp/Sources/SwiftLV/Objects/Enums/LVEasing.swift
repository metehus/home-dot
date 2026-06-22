import CLVGL

public enum LVEasing {
  case linear
  case easeIn
  case easeOut
  case easeInOut
  case overshoot
  case bounce

  case custom(@convention(c) (UnsafePointer<lv_anim_t>?) -> Int32)

  var cFunction: @convention(c) (UnsafePointer<lv_anim_t>?) -> Int32 {
    switch self {
    case .linear: return lv_anim_path_linear
    case .easeIn: return lv_anim_path_ease_in
    case .easeOut: return lv_anim_path_ease_out
    case .easeInOut: return lv_anim_path_ease_in_out
    case .overshoot: return lv_anim_path_overshoot
    case .bounce: return lv_anim_path_bounce

    case .custom(let cb): return cb
    }
  }
}
