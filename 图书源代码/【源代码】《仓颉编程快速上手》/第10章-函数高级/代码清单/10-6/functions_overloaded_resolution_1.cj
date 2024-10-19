/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

// 表示家用电器的类
open class Appliances {}

// 表示吸尘器的类，是Appliances的子类
class VacuumCleaner <: Appliances {}

func testOverload(t: VacuumCleaner) {
    println("吸尘器")
}

func testOverload(t: Appliances) {
    println("家用电器")
}

main() {
    let appliances = Appliances()
    let vacuumCleaner = VacuumCleaner()

    testOverload(appliances)
    testOverload(vacuumCleaner)
}
