extension Sendability {

    @frozen
    public struct Unchecked<Value: ~Copyable>: ~Copyable {

        public let value: Value

        @inlinable
        public init(__unchecked value: consuming Value) {
            self.value = value
        }
    }
}

// SAFETY: `Value` is not constrained to `Sendable`, so plain `Sendable` does not compile; the conformance is the caller's assertion, made at each `init(__unchecked:)` call site, and `Sendability.Laws` state that it adds no synchronisation.
extension Sendability.Unchecked: @unchecked Swift::Sendable where Value: ~Copyable {}

extension Sendability.Unchecked: Swift::Equatable where Value: Swift::Equatable & ~Copyable {

    @inlinable
    public static func == (lhs: borrowing Self, rhs: borrowing Self) -> Bool {
        lhs.value == rhs.value
    }
}

extension Sendability.Unchecked: Swift::Hashable where Value: Swift::Hashable & ~Copyable {

    @inlinable
    public borrowing func hash(into hasher: inout Hasher) {
        value.hash(into: &hasher)
    }
}
