/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

func checkColor(color: String) {
    match (color) {
        case "red" | "blue" | "green" => "RGB颜色"
        case "cyan" | "magenta" | "yellow" | "black" => "CMYK颜色"
        case _ => "其他颜色"
    }
}
      
main() {
    var result = checkColor("blue")
    println(result)

    result = checkColor("yellow")
    println(result)

    result = checkColor("white")
    println(result)
}
