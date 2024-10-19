/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
enum Weekday {
    | Monday | Tuesday | Wednesday | Thursday | Friday | Saturday | Sunday
}

func matchEnumValue(enumValue: Weekday) {
    match (enumValue) {
        case Monday => "Constructor: Monday"
        case Tuesday => "Constructor: Tuesday"
        case Wednesday => "Constructor: Wednesday"
        case Thursday => "Constructor: Thursday"
        case Friday => "Constructor: Friday"
        case Saturday => "Constructor: Saturday"
        case Sunday => "Constructor: Sunday"
    }
}

main() {
    let weekday1 = Saturday
    let weekday2 = Monday
    println(matchEnumValue(weekday1))
    println(matchEnumValue(weekday2))
}
