/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

func checkCarSpeed(speed: UInt8) {
    match {
        case speed <= 60 => "当前车速在0至60之间，请注意礼让行人。"
        case speed <= 80 => "当前车速在60至80之间，请注意安全驾驶。"
        case speed <= 100 => "当前车速在80至100之间，请注意行车安全。"
        case speed <= 120 => "当前车速在100至120之间，请不要疲劳驾驶。"
        case _ => "您已超速！道路千万条，安全第一条。行车不规范，亲人两行泪。"
    }
}

main() {
    var result = checkCarSpeed(50)
    println(result)

    result = checkCarSpeed(105)
    println(result)

    result = checkCarSpeed(130)
    println(result)
}
