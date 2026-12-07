import SwiftUI

// PickerStyle is effectively closed. Dropdown maps to MenuPickerStyle for dot-syntax parity.
public extension PickerStyle where Self == MenuPickerStyle {
    static var dropdown: MenuPickerStyle { .menu }
}
