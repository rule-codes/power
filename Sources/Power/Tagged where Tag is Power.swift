public import Quantity

extension Tagged::Tagged where Tag == Power, Underlying: Numeric {
    @inlinable
    public static func * (lhs: Self, rhs: Time.Duration.Value<Underlying>) -> Energy.Value<Underlying> {
        Energy.joules(lhs.underlying * rhs.underlying)
    }
}
