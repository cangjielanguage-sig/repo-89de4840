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
    println("physicalEducation1的考试得分：${physicalEducation1.examScore}")

    physicalEducation1.examScore = 70 // 修改physicalEducation1的成员变量examScore
    println("修改后physicalEducation1的考试得分：${physicalEducation1.examScore}")

    // 将physicalEducation1赋给physicalEducation2
    let physicalEducation2 = physicalEducation1
    println("physicalEducation2的考试得分：${physicalEducation2.examScore}")

    physicalEducation2.examScore = 80 // 修改physicalEducation2的成员变量examScore
    println("修改后physicalEducation1的考试得分：${physicalEducation1.examScore}")
    println("修改后physicalEducation2的考试得分：${physicalEducation2.examScore}")
}
