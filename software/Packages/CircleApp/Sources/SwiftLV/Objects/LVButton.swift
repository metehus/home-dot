import CLVGL

public class LVButton: LVObj {
  public override init(parent: LVObj? = nil) {
    super.init(lv_button_create(parent?.lvObject))
  }
}
