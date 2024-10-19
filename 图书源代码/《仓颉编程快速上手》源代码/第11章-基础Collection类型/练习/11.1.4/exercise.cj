/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

main() {
    let appliances = ["电视", "电脑", "冰箱", "空调", "洗衣机", "微波炉"]

    // 使用for-in表达式遍历Array
    println("使用for-in表达式遍历Array")
    for (machine in appliances) {
        println(machine)
    }

    // 使用切片获取Array的部分连续的元素
    println("\n使用切片获取Array的部分连续的元素")
    var arr = appliances[1..=2]  // 相当于appliances.slice(1, 2)
    println(arr)

    // 省略了start，从索引为0的元素开始获取切片
    arr = appliances[..3]  // 相当于appliances.slice(0, 3)
    println(arr)
    
    // 省略了end，切片延续到最后一个元素
    arr = appliances[3..]  // 相当于appliances.slice(3, 3)
    println(arr)

    // 同时省略了start和end，切片为整个Array
    arr = appliances[..]  // 相当于appliances.slice(0, 6)
    println(arr)

    // 使用下标语法访问Array的单个元素
    println("\n使用下标语法访问Array的单个元素")
    println(appliances[0])
    println(appliances[2])
    println(appliances[5])

    // 判断Array中是否包含特定元素
    println("\n判断Array中是否包含特定元素")
    println(appliances.contains("洗衣机"))
    println(appliances.contains("电风扇"))
}
