/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
import class_decl_macros.{GetPublicFuncSigs, GenerateCtor}

@GetPublicFuncSigs
@GenerateCtor
public class Poem {
    public var title: String
    public var author: String

    public init(title: String, author: String) {
        this.title = title
        this.author = author
    }

    public func printPoemInfo() {
        println("作品名：${title} 作者：${author}")
    }

    public func getUniqueId(): String {
        generateUniqueId()
    }

    func generateUniqueId(): String {
        "${author}-${title.size}"
    }
}

main() {
    let poem = Poem("金缕衣")
    poem.printPoemInfo()
}
