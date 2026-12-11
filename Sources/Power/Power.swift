public enum Power {}

extension Power: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(length: 2, mass: 1, time: -3) }
}

extension Power {
    public typealias Value<Scalar> = Tagged<Power, Scalar>

    @inlinable
    public static func watts<Scalar>(_ scalar: Scalar) -> Value<Scalar> {
        amount(scalar)
    }
}
