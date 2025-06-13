/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
import class_decl_macros.GetPublicFuncSigs

@GetPublicFuncSigs
public class Poem {
    public var title: String
    public var author: String
    var year: Int64

    public init(title: String, author: String, year: Int64) {
        this.title = title
        this.author = author
        this.year = year
    }

    public func printPoemInfo() {
        println("作品名：${title} 作者：${author} 创作年份：${year}")
    }

    public func getUniqueId(): String {
        generateUniqueId()
    }

    func generateUniqueId(): String {
        "${author}-${year}-${title.size}"
    }
}

main() {}
