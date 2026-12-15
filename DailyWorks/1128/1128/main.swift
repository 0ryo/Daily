//
//  main.swift
//  1128
//
//  Created by 伊藤瞭汰 on 2026/11/28.
//
// MARK: - Part1-1
// (String, Int) -> String
// String と Int を受け取って、String を返す処理

// ((Int) -> Void)?
// Intを受け取って何も返さない処理。ただし、処理そのものがないかもしれない処理

// (Int) -> () -> Int
// Int を受け取って、何も受け取らない関数を返す。その関数が Int を返す処理。

// MARK: - Part1-2
let isEven: (Int) -> Bool = { (num: Int) -> Bool in
    return num.isMultiple(of: 2)
}
print(isEven(4))
print(isEven(7))

let isEvenShort: (Int) -> Bool = { num in
    num.isMultiple(of: 2)
}
print(isEvenShort(4))
print(isEvenShort(7))

let isEvenShortest: (Int) -> Bool = { $0.isMultiple(of: 2) }
print(isEvenShortest(4))
print(isEvenShortest(7))

// MARK: - Part1-3
func repeatTwice(_ action: () -> Void) {
    action()
    action()
}

func applyToTen(_ transform: (Int) -> Int) -> Int {
    transform(10)
}

repeatTwice { print("こんにちは") }

let a = applyToTen({ (x: Int) -> Int in
    x + 3
})
print(a)

let array1 = [1, 2, 3]
let newArray1 = array1.map{ $0 * 10 }
print(newArray1)

let array2 = ["いぬ", "ねこ", "うさぎ"]
let newArray2 = array2.filter{ $0.count < 3 }
print(newArray2)

// MARK: - Part2-1
final class Alarm {
    var onRing: ((String) -> Void)?
    
    func ring() {
        onRing?("起きる時間です")
    }
}

let alarm = Alarm()
print(alarm.ring()) // 予想: 何も出力されない 結果: ()

alarm.onRing = { text in
    print("⏰\(text)")
}
alarm.ring()

alarm.onRing = {
    print($0)
    print($0)
}
alarm.ring()

// MARK: - Part2-2
func makeCounter() -> () -> Int {
    var count = 0
    return {
        count += 1
        return count
    }
}
let counterA = makeCounter()
print(counterA())
print(counterA())
print(counterA()) // 予想: 1が3回でる 結果: 1, 2, 3が1回ずつでた！　counterAの中のcountを呼ぶたびに＋1してるんだから、そりゃそうか。

let counterB = makeCounter()
print(counterB()) // 予想: 1 結果: 正解
print(counterA()) // 予想: 4 結果: 正解

// MARK: - Part2-3
func makeMultiplier(by factor: Int) -> (Int) -> Int {
    var multiplier: (Int) -> Int = { num in
        num * factor
    }
    return multiplier
}

let multiplier = makeMultiplier(by: 3)
print(multiplier(5))
// MARK: - Part2-4
final class Player {
    let name: String
    var onScore: (() -> Void)?
    
    init(name: String) {
        self.name = name
    }
    
    deinit {
        print("\(name)を解放しました")
    }
    
    func setUp() {
        onScore = { [weak self] in
            print("\(self?.name ?? "だれか")が得点しました")
        }
    }
}

var player: Player? = Player(name: "ケン")
player?.setUp()
let score = player?.onScore
player = nil
score?() // 予想: 誰かが得点しました(deinitは呼ばれない) 結果: 1行上でケンを解放しましたと出て、この行で誰かが得点しましたと出た。
