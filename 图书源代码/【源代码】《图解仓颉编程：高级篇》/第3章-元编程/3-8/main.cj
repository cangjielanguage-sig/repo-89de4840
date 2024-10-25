/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
import class_decl_macros.GenerateCtor

@GenerateCtor
public class Poem {
    var title: String
    var author: String

    public init(title: String, author: String) {
        this.title = title
        this.author = author
    }
}

main() {
    let poem1 = Poem("梦游天姥吟留别", "李白")
    println("作品名：${poem1.title} 作者：${poem1.author}")

    let poem2 = Poem("金缕衣")
    println("作品名：${poem2.title} 作者：${poem2.author}")
}
