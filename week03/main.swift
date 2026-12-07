// week03 の演習を終えた main.swift を、このファイルに Upload files で上書きしてください。
// 教材コードは swift-grammar-code の week03/main.swift を Raw 表示から全選択コピーして Xcode に貼ります。
// week03: 関数
// このプログラムは、名簿（名前から点数を引く辞書）を使って、
// 点数を表示する関数や、合格かどうかを判定する関数を作ります。
//
// 使い方
//   1. week03 のプロジェクト Swift_week03 の main.swift を開く
//   2. 中身をすべて消し、このファイルの内容を貼り付ける
//   3. ⌘R で実行する。最初の行に「OK  Swift 6 の言語モード」が出れば準備完了
//   4. 授業で打つコードは、いつも一番下に足していく

// MARK: - チェック関数（毎週の教材コードの先頭に、これと同じものが入っています）

func check(_ name: String, _ condition: Bool) {
    print(condition ? "OK  \(name)" : "NG  \(name)")
}

// MARK: - 言語モードの確認（最初の行が NG なら、Build Settings の Swift Language Version を Swift 6 にしてください）

#if swift(>=6.0)
let isSwift6 = true
#else
let isSwift6 = false
#endif
check("Swift 6 の言語モード", isSwift6)

// MARK: - 名簿（week01・week02 と同じ5人です）

let scoreOf: [String: Int] = [
    "電子太郎": 82,
    "電子花子": 55,
    "山田一郎": 91,
    "佐藤みなみ": 60,
    "グエン・アン": 72,
]

// MARK: - ここから下に、授業で打つコードを足していきます

//STEP1:
func printTitle() {
    print("===成績===")
}
printTitle()
printTitle()

//STEP2
func printScore(name: String, score: Int) {
    print("\(name)は\(score) 点です")
}
printScore(name: "電子太郎", score: 82)
printScore(name: "電子花子", score: 55)

//STEP3:
func isPassed(score: Int) -> Bool {
    return score >= 60
}
print(isPassed(score: 82))
print(isPassed(score: 55))

//STEP4:
func judge(score:Int) -> String {
    if score>=60 {
return "合格"
}
return "再テスト"
}
print(judge(score: 82))
print(judge(score: 55))

//STEP5:
print(judge(score: scoreOf["山田一郎"] ?? 0))
print(judge(score: scoreOf["鈴木"] ?? 0))

// 練習1:
func isPerfect(score: Int) -> Bool {
    return score == 100
}
print(isPerfect(score: 100))

// 練習2:
func rank(score: Int) -> String {
    if score >= 80 {
        return "A"
    }
    return "B"
}
print(rank(score: 91))

// 練習3:
func group(score: Int) -> String {
    if score >= 70 {
        return "上位"
    }
    return "下位"
}
print(group(score: 72))

// STEP1:
func findScore(name: String) -> Int? {
    return scoreOf[name]
}

// STEP2:
let guest = "鈴木"
if let score = findScore(name: guest) {
    print("\(guest)は \(score) 点です")
} else {
    print("\(guest)は名簿にありません")
}

// STEP3:
let guestPoint = findScore(name: guest) ?? 0
print(guestPoint)

// 練習1:
let nameOf: [Int: String] = [
    1: "電子太郎",
    2: "電子花子",
    3: "山田一郎",
]
func findName(number: Int) -> String? {
    return nameOf[number]
}
print(findName(number: 2) ?? "いません")

// 練習2:
if let found = findName(number: 9) {
    print("9番は \(found) です")
} else {
    print("9番は、いません")
}

// STEP4:
func describe(name: String) -> String {
    guard let score = scoreOf[name] else {
        return "\(name)は名簿にありません"
    }
    return "\(name)は \(score) 点です"
}
print(describe(name: "山田一郎"))
print(describe(name: "鈴木"))

// 練習3:
func callName(number: Int) -> String {
    guard let found = nameOf[number] else {
        return "\(number)番は、いません"
    }
    return "\(number)番は \(found) です"
}
print(callName(number: 3))
print(callName(number: 9))

// 演習:
func judge(name: String) -> String {
    guard let score = scoreOf[name] else {
        return "名簿にありません"
    }
    if score >= 60 {
        return "合格"
    }
    return "再テスト"
}

check("演習 山田一郎は合格", judge(name: "山田一郎") == "合格")
check("演習 電子花子は再テスト", judge(name: "電子花子") == "再テスト")
check("演習 佐藤みなみは合格", judge(name: "佐藤みなみ") == "合格")
check("演習 鈴木は名簿にありません", judge(name: "鈴木") == "名簿にありません")
