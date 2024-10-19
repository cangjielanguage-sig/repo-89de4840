/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

interface Callable {
    func makeCall(phoneNumber: String): Unit
}

interface Photographable {
    func takePhoto(): Unit
}

interface SmartPhone <: Callable & Photographable {
    static func getDeviceName(): String
}

class SmartPhoneX5 <: SmartPhone {
    public static func getDeviceName() {
        "X5"
    }

    public func makeCall(phoneNumber: String) {
        println("向${phoneNumber}拨打电话...")
    }

    public func takePhoto() {
        println("拍照...")
    }
}

main() {
    let smartPhoneX5 = SmartPhoneX5()
    println(SmartPhoneX5.getDeviceName())
    smartPhoneX5.makeCall("114")
    smartPhoneX5.takePhoto()
}
