/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
enum Weekday {
    | Monday | Tuesday | Wednesday | Thursday | Friday | Saturday | Sunday
}

func matchEnumValue(enumValue: Weekday) {
    match (enumValue) {
        case Saturday => "Constructor: Saturday"
        case Sunday => "Constructor: Sunday"
        case _ => "neither Saturday or Sunday"  // 在最后一个case分支中使用通配符
    }
}

main() {
    let weekday1 = Saturday
    let weekday2 = Monday
    println(matchEnumValue(weekday1))
    println(matchEnumValue(weekday2))
}
