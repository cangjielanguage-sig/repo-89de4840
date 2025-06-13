/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

package course_management

main() {
    let physicalEducation = PhysicalEducation("0011", 0)
    // println("考试得分：${physicalEducation.examScore}") // 错误，不可以直接访问examScore
    // 通过成员函数getExamScore读取private成员变量examScore
    println("考试得分：${physicalEducation.getExamScore()}")

    // 通过成员函数setExamScore修改private成员变量examScore
    physicalEducation.setExamScore(-20)  // 参数错误，无法修改
    physicalEducation.setExamScore(90)   // 修改成功
    println("考试得分：${physicalEducation.getExamScore()}")
}
