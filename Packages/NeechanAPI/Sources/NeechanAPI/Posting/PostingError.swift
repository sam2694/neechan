import Foundation

/// A post the site refused.
public struct PostingError: Error, Sendable {
    public let code: DvachErrorCode
    /// The site's own wording, which usually carries the specifics.
    public let message: String
    /// Whether the captcha that went with the post is spent.
    ///
    /// True for a refusal the site itself sent: it saw the challenge and
    /// judged it, one way or the other, and it will not take it again.
    /// False when the post never reached the site at all — a browser check
    /// turned it away, or it could not be sent — because then the challenge
    /// was never presented, and throwing it away costs the reader the
    /// puzzle they just answered and another of the site's cooldowns.
    public let spentCaptcha: Bool

    public init(code: DvachErrorCode, message: String, spentCaptcha: Bool = true) {
        self.code = code
        self.message = message
        self.spentCaptcha = spentCaptcha
    }

    public init(_ apiError: DvachAPIError) {
        self.init(code: apiError.code, message: apiError.message)
    }

    /// True when the captcha must be reloaded before trying again.
    ///
    /// A captcha token is single use, so the form must fetch a new one rather
    /// than let the reader press send twice with the same one.
    public var requiresNewCaptcha: Bool {
        switch code {
        case .invalidCaptcha, .passcodeMissing, .rateLimited: true
        default: false
        }
    }

    /// True when waiting and retrying the same post is reasonable.
    public var isRetryable: Bool {
        switch code {
        case .postingTooFast, .rateLimited, .internalError: true
        default: false
        }
    }

    /// True when the thread can no longer accept posts, so the form should close.
    public var isTerminal: Bool {
        switch code {
        case .threadClosed, .boardClosed, .banned, .noThread, .noBoard, .noAccess: true
        default: false
        }
    }
}
