/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

import std.convert.Parsable

// 泛型函数convertStr<T>用于将参数value转换为T类型
func convertStr<T>(value: String) where T <: Parsable<T> & ToString {
    // 使用tryParse函数将value转换为Option<T>类型
    let optResult = T.tryParse(value)

    // 对得到的Option值进行解构
    if (let Some(result) <- optResult) {
        println(result)
    } else {
        println("转换失败")
    }
}

main() {
    convertStr<Bool>("True")
    convertStr<Int64>("12345")
}
