import CLVGL

public enum LVFlexFlow {
  case row
  case column
  case rowWrap
  case rowReverse
  case rowWrapReverse
  case columnWrap
  case columnReverse
  case columnWrapReverse

  var lvglEnum: lv_flex_flow_t {
    switch self {
    case .row: return LV_FLEX_FLOW_ROW
    case .column: return LV_FLEX_FLOW_COLUMN
    case .rowWrap: return LV_FLEX_FLOW_ROW_WRAP
    case .rowReverse: return LV_FLEX_FLOW_ROW_REVERSE
    case .rowWrapReverse: return LV_FLEX_FLOW_ROW_WRAP_REVERSE
    case .columnWrap: return LV_FLEX_FLOW_COLUMN_WRAP
    case .columnReverse: return LV_FLEX_FLOW_COLUMN_REVERSE
    case .columnWrapReverse: return LV_FLEX_FLOW_COLUMN_WRAP_REVERSE
    }
  }
}

public enum LVFlexAlign {
  case start
  case end
  case center
  case spaceEvenly
  case spaceAround
  case spaceBetween

  var lvglEnum: lv_flex_align_t {
    switch self {
    case .start: return LV_FLEX_ALIGN_START
    case .end: return LV_FLEX_ALIGN_END
    case .center: return LV_FLEX_ALIGN_CENTER
    case .spaceEvenly: return LV_FLEX_ALIGN_SPACE_EVENLY
    case .spaceAround: return LV_FLEX_ALIGN_SPACE_AROUND
    case .spaceBetween: return LV_FLEX_ALIGN_SPACE_BETWEEN
    }
  }
}
