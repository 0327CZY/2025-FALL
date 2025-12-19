#ifndef REGEX_LAB_PARSER_H
#define REGEX_LAB_PARSER_H

#include "consts.h"
#include "parse_tree.h"
#include <vector>



template <typename T>
ParseTree<T> polish_parser(const std::vector<T>& regex) {
    // TODO: ~30 lines
    //变量定义，减少重复代码
    typedef typename ParseTree<T>::node Node;
    auto Variable = Node::Variable;
    auto Terminal = Node::Terminal;
    auto Epsilon = Node::Epsilon;
    T S  = T('S');

    ParseTree<T> pt;//初始化语法分析树
    std::size_t pos = 0;//正则表达式读取位置
    if(regex.size() == 0) return pt;
    std::vector<std::shared_ptr<Node>> NodeStack;//节点栈，存储变元节点
    pt.root = std::make_shared<Node>(Variable, S, nullptr);//初始化根节点
    NodeStack.push_back(pt.root);//根节点入栈


    //构造语法分析树
    while(pos < regex.size() && !NodeStack.empty()){
        // if(NodeStack.empty()) break;
        auto current_node = NodeStack.back();//取出栈顶节点
        NodeStack.pop_back();//弹出栈顶节点
        T c = regex[pos++];//读取正则表达式当前字符


        if(c == regex_union<T>){//处理"+"操作符
            auto op = std::make_shared<Node>(Terminal,c,current_node);//创建"+"节点，终结符
            current_node->children.push_back(op);//将"+"节点加入当前节点子节点
            auto left = std::make_shared<Node>(Variable,S,current_node);//创建S，变量
            auto right = std::make_shared<Node>(Variable,S,current_node);//创建S，变量
            current_node->children.push_back(left);
            current_node->children.push_back(right);
            NodeStack.push_back(right);//右子节点入栈
            NodeStack.push_back(left);//左子节点入栈
        }else if(c == regex_concatenation<T>){//处理"-"操作符"
            //下面同上
            auto op = std::make_shared<Node>(Terminal,c,current_node);
            current_node->children.push_back(op);
            auto left = std::make_shared<Node>(Variable,S,current_node);
            auto right = std::make_shared<Node>(Variable,S,current_node);
            current_node->children.push_back(left);
            current_node->children.push_back(right);
            NodeStack.push_back(right);
            NodeStack.push_back(left);
        }else if(c == regex_closure<T>){//处理"*"操作符
            //下面同上
            auto op = std::make_shared<Node>(Terminal,c,current_node);
            current_node->children.push_back(op);
            auto child = std::make_shared<Node>(Variable,S,current_node);
            current_node->children.push_back(child);
            NodeStack.push_back(child);
        }else if(c == epsilon<T>){//处理空串
            auto leaf = std::make_shared<Node>(Epsilon,c,current_node);
            current_node->children.push_back(leaf);
        }else{//处理普通终结符
            auto term = std::make_shared<Node>(Terminal,c,current_node);
            current_node->children.push_back(term);
        }
    }
    return pt;//返回构造好的语法分析树
    // return ParseTree<T>();
}

template ParseTree<char> polish_parser<char>(const std::vector<char>& regex);

#endif // REGEX_LAB_PARSER_H
