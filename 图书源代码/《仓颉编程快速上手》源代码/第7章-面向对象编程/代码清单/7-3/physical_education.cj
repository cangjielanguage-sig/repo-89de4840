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

    // 计算课程总评分
    func calcTotalScore() { 
        examScore
    }
}

main() {
    // 构造PhysicalEducation类的实例
    let physicalEducation: PhysicalEducation = PhysicalEducation("0011", 90)

    // 访问实例成员变量
    println("学号：${physicalEducation.studentID}")
    println("考试得分：${physicalEducation.examScore}")
    
    // 调用实例成员函数
    println("课程得分：${physicalEducation.calcTotalScore()}")
}
