/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

// 表示水果的类
open class Fruit {
    protected open func printTypeName() {
        println("Fruit")
    }
}

// 表示苹果的类，是Fruit类的子类
class Apple <: Fruit {
    protected override func printTypeName() {
        println("Apple")
    }
}

// 表示香蕉的类，是Fruit类的子类
class Banana <: Fruit {
    protected override func printTypeName() {
        println("Banana")
    }
}

open class Container<T> {
    var content: T

    init(content: T) {
        this.content = content
    }
}

class FruitBowl<X> <: Container<X> where X <: Fruit {
    init(content: X) {
        super(content)
    }

    func printContent() {
        content.printTypeName()
    }
}

main() {
    let coffeeMug = Container<String>("咖啡")
    println(coffeeMug.content)

    let coinBox = Container<UInt32>(100)
    println(coinBox.content)

    let fruitBowl = Container<Array<String>>(["香蕉", "苹果", "橙子"])
    println(fruitBowl.content)
}
