/*
 * 作者：刘玥 张荣超
 * 抖音/微信视频号/微信公众号：九丘教育
 */
 
macro package my_macros

import std.ast.*
import std.collection.ArrayList
import std.unicode.UnicodeExtension  // 为了调用toUpperCase函数将字符转换为大写

// 为类中所有显式声明了类型的成员变量生成相应的成员属性
public macro GenerateProps(input: Tokens) {
    let classDecl = ClassDecl(input)
    let decls = classDecl.body.decls
    let propDecls = ArrayList<Decl>()  // 存储生成的成员属性

    for (decl in decls) {
        // 只处理变量声明
        if (!(decl is VarDecl)) {
            continue
        }
        let varDecl = (decl as VarDecl).getOrThrow()

        // 只处理显式声明了类型的变量声明
        if (varDecl.colon.value == ":") {
            var propDecl: Decl
            if (varDecl.keyword.value == "let") {
                propDecl = generateNotMutProp(varDecl)
            } else {
                propDecl = generateMutProp(varDecl)
            }
            println(propDecl.toTokens())
            propDecls.append(propDecl)
        }
    }

    decls.appendAll(propDecls)  // 将生成的成员属性添加到类的定义体
    classDecl.toTokens()
}

// 为varDecl创建mut成员属性
func generateMutProp(varDecl: VarDecl): Decl {
    let propName = generatePropName(varDecl)
    
    let tokens = quote(
        mut prop $propName: $(varDecl.declType) {
            get() {
                $(varDecl.identifier)
            }
            set(value) {
                $(varDecl.identifier) = value
            }
        }
    )
    PropDecl(tokens)
}

// 为varDecl创建非mut成员属性
func generateNotMutProp(varDecl: VarDecl): Decl {
    let propName = generatePropName(varDecl)

    let tokens = quote(
        prop $propName: $(varDecl.declType) {
            get() {
                $(varDecl.identifier)
            }
        }
    )
    PropDecl(tokens)
}

// 生成属性名，若变量名形如variable，则对应的属性名为propVariable
func generatePropName(varDecl: VarDecl): Token {
    let varName = varDecl.identifier.value
    let runeArr = varName.toRuneArray()
    let propName = "prop${runeArr[0].toUpperCase()}${runeArr[1..runeArr.size]}"
    Token(IDENTIFIER, propName)
}
