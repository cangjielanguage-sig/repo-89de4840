/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

package course_management

main() {
    let physicalEducation = PhysicalEducation("0011", 0)

    // 通过成员属性propExamScore读取成员变量examScore
    println("考试得分：${physicalEducation.propExamScore}")

    // 通过成员属性propExamScore修改成员变量examScore
    physicalEducation.propExamScore = -20  // 参数错误，无法修改
    physicalEducation.propExamScore = 90   // 修改成功
    println("考试得分：${physicalEducation.propExamScore}")
}
