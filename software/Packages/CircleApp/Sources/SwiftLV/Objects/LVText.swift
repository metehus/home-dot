import CLVGL

public class LVText: LVObj {
  public override init(parent: LVObj? = nil) {
    super.init(lv_label_create(parent?.lvObject))
  }

  @discardableResult
  public func text(_ text: String) -> Self {
    lv_label_set_text(lvObject, text)
    return self
  }

  @discardableResult
  public func color(_ color: lv_color_t) -> Self {
    lv_obj_set_style_text_color(lvObject, color, 0)
    return self
  }
}