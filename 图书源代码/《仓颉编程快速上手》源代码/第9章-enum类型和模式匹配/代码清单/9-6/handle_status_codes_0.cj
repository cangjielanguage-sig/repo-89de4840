/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

func handleStatus(statusCode: Int64) {
    match (statusCode) {
        case 404 => "服务器找不到请求的网页"
        case 403 => "服务器拒绝请求"
        case 505 => "HTTP版本不受支持"
        case _ => "其他状态"
    }
}

main() {
    var statusInfo = handleStatus(404)
    println(statusInfo)

    statusInfo = handleStatus(501)
    println(statusInfo)
}
