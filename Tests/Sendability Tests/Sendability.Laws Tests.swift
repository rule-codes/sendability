import Sendability_Test_Support
import Standard_Library_Extensions_Test_Support
import Testing

enum `Sendability.Laws Tests` {}

extension `Sendability.Laws Tests` {
    @Suite
    struct `Every unchecked assertion of sendability keeps the laws of Sendability` {}

    struct Token: ~Copyable {
        var id: Int
    }

    struct Key: ~Copyable {
        var id: Int
    }

    final class Box {
        var id: Int
        init(id: Int) { self.id = id }
    }
}

extension `Sendability.Laws Tests`.`Every unchecked assertion of sendability keeps the laws of Sendability` {
    typealias Token = `Sendability.Laws Tests`.Token
    typealias Box = `Sendability.Laws Tests`.Box
    typealias Key = `Sendability.Laws Tests`.Key

    @Test(arguments: [Int.min, -1, 0, 1, 42])
    func `the wrapped value reads back unchanged`(value: Int) {
        let integer = Sendability.Laws.identity({ value }, observe: { $0 })
        let token = Sendability.Laws.identity({ Token(id: value) }, observe: { $0.id })
        let box = Sendability.Laws.identity({ Box(id: value) }, observe: { $0.id })
        #expect(integer)
        #expect(token)
        #expect(box)
    }

    @Test(.hang, arguments: [Int.min, 0, 42])
    func `a value that is not Sendable crosses isolation unchanged`(value: Int) async {
        let integer = await Sendability.Laws.transfer({ value }, observe: { $0 })
        let token = await Sendability.Laws.transfer({ Token(id: value) }, observe: { $0.id })
        let box = await Sendability.Laws.transfer({ Box(id: value) }, observe: { $0.id })
        #expect(integer)
        #expect(token)
        #expect(box)
    }

    @Test(arguments: [(0, 0), (1, 2), (-1, -1), (42, 7)])
    func `two assertions are equal and hash alike exactly when their values are`(lhs: Int, rhs: Int) {
        let integer = Sendability.Laws.equality({ lhs }, to: { rhs })
        let key = Sendability.Laws.equality({ Key(id: lhs) }, to: { Key(id: rhs) })
        #expect(integer)
        #expect(key)
    }
}

extension `Sendability.Laws Tests`.Key: Swift::Hashable {
    static func == (lhs: borrowing Self, rhs: borrowing Self) -> Bool {
        lhs.id == rhs.id
    }

    borrowing func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}
