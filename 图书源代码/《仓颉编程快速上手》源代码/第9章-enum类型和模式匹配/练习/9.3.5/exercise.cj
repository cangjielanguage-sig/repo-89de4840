/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

func matchStudent(student: (String, Int8, String)) {
    match (student) {
        case ("张三", 21, "C") | ("张三", 21, "D") => println("等级：C或D")
        case (name, _, grade) => 
            println("${name} 等级：${grade}")
    }
}

main() {
    matchStudent(("张三", 21, "B"))    
}
