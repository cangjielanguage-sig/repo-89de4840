/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

class PhysicalEducation {
    static var counter = 0  // 用于统计PhysicalEducation类的实例个数的静态成员变量
    let studentID: String  // 学生学号
    var examScore: Int64   // 考试得分

    init(studentID: String, examScore: Int64) {
        this.studentID = studentID
        this.examScore = examScore
        counter++  // counter也可以写为PhysicalEducation.counter
    }

    // 静态成员函数
    static func printCounter() { 
        println("创建的对象个数为：${counter}")
    }

    // 计算课程总评分
    func calcTotalScore() { 
        examScore
    }
}

main() {
    let physicalEducation1 = PhysicalEducation("0011", 90)
    println("学号：${physicalEducation1.studentID}")

    // 访问静态成员变量
    // println("创建的对象个数为：${PhysicalEducation.counter}")
    PhysicalEducation.printCounter()  // 调用静态成员函数

    let physicalEducation2 = PhysicalEducation("0012", 88)
    println("学号：${physicalEducation2.studentID}")

    // 再次访问静态成员变量
    // println("创建的对象个数为：${PhysicalEducation.counter}")
    PhysicalEducation.printCounter()  // 再次调用静态成员函数
}
