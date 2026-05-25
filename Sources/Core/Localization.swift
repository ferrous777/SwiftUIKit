import Foundation
import SwiftUI

public func DSLocalizedString(_ key: String, comment: String = "") -> String {
    NSLocalizedString(key, bundle: .module, comment: comment)
}

public func DSLocalizedString(_ key: String, arguments: [CVarArg], comment: String = "") -> String {
    String(format: DSLocalizedString(key, comment: comment), locale: .current, arguments: arguments)
}

public extension Text {
    init(ds key: String) {
        self.init(DSLocalizedString(key))
    }
}
