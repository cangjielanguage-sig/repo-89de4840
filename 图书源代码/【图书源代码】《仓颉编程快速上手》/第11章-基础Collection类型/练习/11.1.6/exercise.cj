/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

main() {
    let appliances = ["电视", "电脑", "冰箱", "空调", "洗衣机", "微波炉"]
    let appliancesCopy = appliances.clone()
    println(appliances)
    println(appliancesCopy)

    // 修改appliances
    appliances[1..=2] = ["烤箱", "电磁炉"]
    println(appliances)
    println(appliancesCopy)

    // 修改appliancesCopy
    appliancesCopy[4..] = ["吸尘器", "电熨斗"]
    println(appliances)
    println(appliancesCopy)
}
