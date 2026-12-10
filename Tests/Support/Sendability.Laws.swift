public import Sendability

extension Sendability {

    @frozen
    public enum Laws {}
}

extension Sendability.Laws {

    @inlinable
    public static func identity<Value: ~Copyable, Observation: Equatable>(
        _ make: () -> Value,
        observe: (borrowing Value) -> Observation
    ) -> Bool {
        // swift-linter:disable:next unchecked call site
        // REASON: this law states what `Sendability.Unchecked.init(__unchecked:)` keeps, so it must call it.
        let wrapped = Sendability.Unchecked(__unchecked: make())
        return observe(wrapped.value) == observe(make())
    }

    @inlinable
    public static func transfer<Value: ~Copyable, Observation: Equatable & Swift::Sendable>(
        _ make: () -> Value,
        observe: @escaping @Sendable (borrowing Value) -> Observation
    ) async -> Bool {
        let expected = observe(make())
        // swift-linter:disable:next unchecked call site
        // REASON: this law states that the assertion carries a value across isolation, so it must make one.
        let wrapped = Sendability.Unchecked(__unchecked: make())
        let received = await Task.detached { observe(wrapped.value) }.value
        return received == expected
    }
}

extension Sendability.Laws {

    @inlinable
    public static func equality<Value: Hashable & ~Copyable>(_ lhs: () -> Value, to rhs: () -> Value) -> Bool {
        // swift-linter:disable:next unchecked call site
        // REASON: this law compares two assertions, so it must make them.
        let first = Sendability.Unchecked(__unchecked: lhs())
        // swift-linter:disable:next unchecked call site
        // REASON: this law compares two assertions, so it must make them.
        let second = Sendability.Unchecked(__unchecked: rhs())
        var firstHasher = Hasher()
        var secondHasher = Hasher()
        first.hash(into: &firstHasher)
        second.hash(into: &secondHasher)
        let equal = lhs() == rhs()
        return (first == second) == equal && (!equal || firstHasher.finalize() == secondHasher.finalize())
    }
}
