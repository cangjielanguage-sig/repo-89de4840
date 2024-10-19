/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

func handleStatus(statusCode: Int64) {
    match (statusCode / 100) {
        case 4 => "客户端错误"
        case 5 => "服务器错误"
        case _ => "其他状态码"
    }
}

main() {
    var statusInfo = handleStatus(404)
    println(statusInfo)

    statusInfo = handleStatus(501)
    println(statusInfo)

    statusInfo = handleStatus(301)
    println(statusInfo)
}
