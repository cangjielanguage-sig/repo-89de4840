/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

// 表示动物的类
open class Animal {
    protected open func printName() {
        println("动物")
    }
}

// 表示大熊猫的类，是Animal的子类
class GiantPanda <: Animal {
    protected override func printName() {
        println("大熊猫")
    }

    func printFavorFood() {
        println("大熊猫最喜爱的食物是竹子")
    }
}

main() {
    let animal: Animal = GiantPanda()

    if (animal is GiantPanda) {
        (animal as GiantPanda).getOrThrow().printFavorFood()
    } else {
        println("转换失败")
    }
}
