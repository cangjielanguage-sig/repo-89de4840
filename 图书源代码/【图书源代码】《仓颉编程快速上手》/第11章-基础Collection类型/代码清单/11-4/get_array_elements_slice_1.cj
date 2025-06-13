/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

main() {
    let fiveMountains = ["泰山", "华山", "衡山", "恒山", "嵩山"]

    var arr = fiveMountains.slice(1, 2)  // 相当于fiveMountains[1..=2]
    println(arr)

    arr = fiveMountains.slice(0, 3)  // 相当于fiveMountains[..3]
    println(arr)
    
    arr = fiveMountains.slice(3, 2)  // 相当于fiveMountains[3..]
    println(arr)

    arr = fiveMountains.slice(0, 5)  // 相当于fiveMountains[..]
    println(arr)
}
