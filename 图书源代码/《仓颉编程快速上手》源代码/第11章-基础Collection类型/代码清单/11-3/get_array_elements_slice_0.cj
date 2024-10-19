/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

main() {
    let fiveMountains = ["泰山", "华山", "衡山", "恒山", "嵩山"]

    // 使用切片获取Array的部分连续的元素
    var arr = fiveMountains[1..=2]
    println(arr)

    // 省略了start，从索引为0的元素开始获取切片
    arr = fiveMountains[..3]
    println(arr)
    
    // 省略了end，切片延续到最后一个元素
    arr = fiveMountains[3..]
    println(arr)

    // 同时省略了start和end，切片为整个Array
    arr = fiveMountains[..]
    println(arr)
}
