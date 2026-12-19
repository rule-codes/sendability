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

// SAFETY: `Value` is not constrained to `Sendable`, so plain `Sendable` does not compile; the conformance is the caller's assertion, made at each `init(__unchecked:)` call site, and `Sendability.Laws` state that it adds no synchronisation.// swift-linter:disable:next unconditional unchecked sendable
// swift-linter:disable:next unconditional unchecked sendable
// REASON: letting a non-`Sendable` `Value` cross threads is the purpose of this type; a `where Value: Sendable` condition would make it plain `Sendable` and remove the escape hatch. The rule has no accepted spelling for a type whose purpose is the assertion (reported on rule-codes/rule).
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
