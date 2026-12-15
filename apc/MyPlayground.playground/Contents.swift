import UIKit

public protocol IntegerHasRandom: BinaryInteger {
    init(_ value: UInt32)
    func toUInt32() -> UInt32
}

public protocol FloatingPointHasRandom: FloatingPoint {
    init(_ value: UInt32)
    func toUInt32() -> UInt32
}

extension Range where Bound: IntegerHasRandom {
    public func random() -> Bound {
        let delta = upperBound - lowerBound
        return lowerBound + Bound(arc4random_uniform(delta.toUInt32()))
    }
}

extension ClosedRange where Bound: IntegerHasRandom {
    
    public func random() -> Bound {
        let delta = upperBound - lowerBound + 1
        return lowerBound + Bound(arc4random_uniform(delta.toUInt32()))
    }
}

extension Range where Bound: FloatingPointHasRandom {
    
    public func random() -> Bound {
        let delta = upperBound - lowerBound, randomOne = Bound(arc4random_uniform(UInt32.max)) / Bound(UInt32.max)
        return lowerBound + randomOne * delta
    }
}

extension ClosedRange where Bound: FloatingPointHasRandom {
    
    public func random() -> Bound {
        let delta = upperBound - lowerBound, randomOne = Bound(arc4random_uniform(UInt32.max)) / Bound(UInt32.max - 1)
        return lowerBound + randomOne * delta
    }
}

// ------ IntegerHasRandom

extension Int: IntegerHasRandom {
    public func toUInt32() -> UInt32 {
        return UInt32(self)
    }
}

extension Int8: IntegerHasRandom {
    public func toUInt32() -> UInt32 {
        return UInt32(self)
    }
}

extension Int16: IntegerHasRandom {
    public func toUInt32() -> UInt32 {
        return UInt32(self)
    }
}

extension Int32: IntegerHasRandom {
    public func toUInt32() -> UInt32 {
        return UInt32(self)
    }
}

extension Int64: IntegerHasRandom {
    public func toUInt32() -> UInt32 {
        return UInt32(self)
    }
}

extension UInt: IntegerHasRandom {
    public func toUInt32() -> UInt32 {
        return UInt32(self)
    }
}

extension UInt8: IntegerHasRandom {
    public func toUInt32() -> UInt32 {
        return UInt32(self)
    }
}

extension UInt16: IntegerHasRandom {
    public func toUInt32() -> UInt32 {
        return UInt32(self)
    }
}

extension UInt32: IntegerHasRandom {
    public func toUInt32() -> UInt32 {
        return UInt32(self)
    }
}

extension UInt64: IntegerHasRandom {
    public func toUInt32() -> UInt32 {
        return UInt32(self)
    }
}

// ------ FloatingPointHasRandom

extension Float: FloatingPointHasRandom {
    public func toUInt32() -> UInt32 {
        return UInt32(self)
    }
}

//extension Float80: FloatingPointHasRandom {
//    public func toUInt32() -> UInt32 {
//        return UInt32(self)
//    }
//}

extension Double: FloatingPointHasRandom {
    public func toUInt32() -> UInt32 {
        return UInt32(self)
    }
}

extension CGFloat: FloatingPointHasRandom {
    public func toUInt32() -> UInt32 {
        return UInt32(self)
    }
}
//level
//1 maxN1 2 max 14
//2 maxN1 6 max 42
//3 maxN1 12 max 84
//4 maxN1 20 max 140
//5 maxN1 30 max 210
//6 maxN1 42 max 294
//7 maxN1 56 max 392

let x = 6
let n1 = x...(x * (x + 1))
let x1 = n1.random()

let coin = (1...7).random() * x1
