public struct HapticBehaviour {
  public let detentCount: UInt8

  static let unbound = HapticBehaviour(detentCount: 0)
}

public protocol HapticBridge {
  var angleDeg: Float { get }
  var currentDetent: UInt8 { get }

  var behaviour: HapticBehaviour { get }
  func setBehaviour(behaviour: HapticBridge) -> Result<Void, Error>
}