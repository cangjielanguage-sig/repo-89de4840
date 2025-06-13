/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

// 表示家用电器的类
open class Appliances {}

// 表示吸尘器的类，是Appliances的子类
class VacuumCleaner <: Appliances {}

main() {
    let appliances = Appliances()
    let vacuumCleaner = VacuumCleaner()

    /*
     * vacuumCleaner的运行时类型VacuumCleaner是VacuumCleaner类型的子类型，转换成功
     * 因为任何类型都可以看作其自身的子类型
     * result1: Option<VacuumCleaner>.Some(vacuumCleaner)
     */
    let result1 = vacuumCleaner as VacuumCleaner

    /*
     * vacuumCleaner的运行时类型VacuumCleaner是Appliances类型的子类型，转换成功
     * result2: Option<Appliances>.Some(vacuumCleaner)
     */
    let result2 = vacuumCleaner as Appliances

    /*
     * appliances的运行时类型Appliances是Appliances类型的子类型，转换成功
     * result3: Option<Appliances>.Some(appliances)
     */
    let result3 = appliances as Appliances

    /*
     * appliances的运行时类型Appliances不是VacuumCleaner类型的子类型，转换失败
     * result4: Option<Appliances>.None
     */
    let result4 = appliances as VacuumCleaner
}
