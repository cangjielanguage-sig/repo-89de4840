/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

main() {
    let appliances = ["电视", "电脑", "冰箱", "空调", "洗衣机", "微波炉"]
    println(appliances)

    // 使用下标语法修改Array的单个元素
    appliances[appliances.size - 1] = "烤箱"
    println(appliances)

    // 使用切片修改Array的多个连续的元素
    appliances[3..] = ["电扇", "热水器", "吸尘器"]
    println(appliances)

    // 使用切片将Array的多个连续的元素修改为同一个值
    appliances[1..4] = "台灯"
    println(appliances)
}
