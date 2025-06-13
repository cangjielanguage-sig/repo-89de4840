/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */

enum PaymentMethod {
    | Cash | CreditCard(String) | BankTransfer(String, String)
}

func matchEnumValue(enumValue: PaymentMethod) {
    match (enumValue) {
        case Cash => println("现金支付\n")

        // 如果信用卡号为"0001"，则暂停该卡号的支付功能
        case CreditCard(cardId) where cardId == "0001" =>
            println("对不起，请更换支付方式")
        case CreditCard(cardId) =>
            println("信用卡支付\n\t信用卡号：${cardId}\n")

        case BankTransfer(bankName, userId) =>
            println("银行转账\n\t银行名称：${bankName}\n\t银行账号：${userId}\n")
    }
}

main() {
    var paymentMethod = CreditCard("0099")
    matchEnumValue(paymentMethod)

    paymentMethod = CreditCard("0001")
    matchEnumValue(paymentMethod)
}
