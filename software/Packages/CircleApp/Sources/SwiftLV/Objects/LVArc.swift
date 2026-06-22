import CLVGL

public class LVArc: LVObj {
  public override init(parent: LVObj? = nil) {
    super.init(lv_arc_create(parent?.lvObject))
  }
}
