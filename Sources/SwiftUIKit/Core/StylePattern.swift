import SwiftUI

// MARK: - Design System Style Pattern
// Every component follows this contract:
// 1) Configuration struct
// 2) Style protocol inheriting DynamicProperty
// 3) Resolved<Style> wrapper to open existential
// 4) EnvironmentValues entry for default style
// 5) Component body builds configuration and resolves style
// 6) Concrete styles + dot-syntax extension
//
// Components MUST read only semantic theme accessors.
