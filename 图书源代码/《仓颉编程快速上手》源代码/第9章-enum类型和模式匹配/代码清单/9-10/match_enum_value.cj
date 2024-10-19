/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

enum TrafficLight {
    | RedLight(UInt8) | GreenLight(UInt8) | YellowLight(UInt8)
}

func matchTrafficLight(light: TrafficLight) {
    match (light) {
        // 包含常量模式的枚举模式
        case GreenLight(30) | GreenLight(20) => "绿灯 请尽快通过" 
        case GreenLight(60) => "绿灯 请通行 倒计时：60秒"

        // 包含绑定模式的枚举模式
        case GreenLight(countdown) => "绿灯 请通行 倒计时：${countdown}秒"
        case YellowLight(countdown) => "黄灯 请缓行 倒计时：${countdown}秒"

        // 包含通配符模式的枚举模式
        case RedLight(_) => "红灯 请停止 注意交通安全"
    }
}

main() {
    var trafficLight = RedLight(15)
    println(matchTrafficLight(trafficLight))

    trafficLight = GreenLight(20)
    println(matchTrafficLight(trafficLight))

    trafficLight = GreenLight(45)
    println(matchTrafficLight(trafficLight))

    trafficLight = YellowLight(3)
    println(matchTrafficLight(trafficLight))
}
