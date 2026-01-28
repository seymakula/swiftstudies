import SwiftUI

extension Font {

    // MARK: - Heading Styles
    
    /// Heading 1: 28pt size
    static var heading1: Font {
        return .custom("Poppins-SemiBold", size: 28) // Varsayılan olarak SemiBold kullandım, ihtiyaca göre güncelleyin.
    }
    
    /// Heading 2: 24pt size
    static var heading2: Font {
        return .custom("Poppins-Medium", size: 24)
    }
    
    /// Heading 3: 22pt size
    static var heading3: Font {
        return .custom("Poppins-Medium", size: 22)
    }

    // MARK: - Body Medium Styles
    
    /// Body Medium 20pt size
    static var bodyMedium20: Font {
        return .custom("Poppins-Medium", size: 20)
    }
    
    /// Body Medium 16pt size
    static var bodyMedium16: Font {
        return .custom("Poppins-Medium", size: 16)
    }
    
    /// Body Medium 14pt size
    static var bodyMedium14: Font {
        return .custom("Poppins-Medium", size: 14)
    }
    
    /// Body Medium 12pt size
    static var bodyMedium12: Font {
        return .custom("Poppins-Medium", size: 12)
    }
    
    /// Body Medium 10pt size
    static var bodyMedium10: Font {
        return .custom("Poppins-Medium", size: 10)
    }
    
    // MARK: - Body Regular Styles
    
    /// Body Regular 16pt size
    static var bodyRegular16: Font {
        return .custom("Poppins-Regular", size: 16)
    }
    
    /// Body Regular 14pt size
    static var bodyRegular14: Font {
        return .custom("Poppins-Regular", size: 14)
    }
    
    /// Body Regular 12pt size
    static var bodyRegular12: Font {
        return .custom("Poppins-Regular", size: 12)
    }
}
