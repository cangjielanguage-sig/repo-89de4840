/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

// 表示家用电器的类
open class Appliances {
    func testOverload(t: VacuumCleaner) {
        println("Appliances的函数testOverload")
    }
}

// 表示吸尘器的类，是Appliances的子类
class VacuumCleaner <: Appliances {
    func testOverload(t: Appliances) {
        println("VacuumCleaner的函数testOverload")
    }
}

main() {
    let appliances = Appliances()
    let vacuumCleaner = VacuumCleaner()

    appliances.testOverload(VacuumCleaner())
    vacuumCleaner.testOverload(VacuumCleaner())
}
