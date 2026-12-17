import SwiftUI

/// Local shim so the app builds with only the Command Line Tools installed.
///
/// Xcode's SwiftUI SDK declares `@State` as a macro implemented by the
/// `SwiftUIMacros` compiler plugin, which ships with full Xcode but not with
/// the Command Line Tools. App views therefore use `@LocalState`, a plain
/// property wrapper that delegates to `SwiftUI.State` exactly as the classic
/// `@State` wrapper did before it became a macro.
@propertyWrapper
public struct LocalState<Value>: DynamicProperty {
  private var storage: SwiftUI.State<Value>

  public init(wrappedValue value: Value) {
    storage = SwiftUI.State(wrappedValue: value)
  }

  public init(initialValue value: Value) {
    storage = SwiftUI.State(initialValue: value)
  }

  public var wrappedValue: Value {
    get { storage.wrappedValue }
    nonmutating set { storage.wrappedValue = newValue }
  }

  public var projectedValue: Binding<Value> {
    storage.projectedValue
  }
}
