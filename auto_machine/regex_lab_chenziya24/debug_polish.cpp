#include "homework/expression-parser/to_polish.h"
#include "homework/expression-parser/parser.h"
#include <iostream>
#include <vector>
#include <functional>

int main() {
    // 使用触发错误的表达式
    std::string expr = "(2+1+221+1+(1+2)*)1*1";
    std::vector<char> regex(expr.begin(), expr.end());

    auto polish = to_polish(regex);
    std::cout << "Polish expression: ";
    for (char c : polish) std::cout << c;
    std::cout << "\n";

    auto pt = polish_parser(polish);
    if (!pt.root) {
        std::cout << "Empty parse tree" << std::endl;
        return 0;
    }

    using Node = ParseTree<char>::node;
    auto Variable = Node::Variable;
    auto Terminal = Node::Terminal;
    auto Epsilon  = Node::Epsilon;

    std::function<void(std::shared_ptr<Node>, int)> dfs =
        [&](std::shared_ptr<Node> n, int depth) {
            if (!n) return;
            for (int i = 0; i < depth; ++i) std::cout << "  ";
            char kind = (n->label_type == Variable) ? 'V'
                       : (n->label_type == Terminal) ? 'T'
                       : 'E';
            char val = n->label_value ? n->label_value : '#';
            std::cout << kind << ": " << val << "\n";
            for (auto &ch : n->children) dfs(ch, depth + 1);
        };

    dfs(pt.root, 0);
    return 0;
}
