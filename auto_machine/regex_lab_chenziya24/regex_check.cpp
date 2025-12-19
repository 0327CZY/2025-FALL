#include <regex>
#include <iostream>
int main() {
    std::string expr = "(2+1+221+1+(1+2)*)1*1";
    std::string std_expr;
    for (char j : expr) {
        if (j != '+') std_expr.push_back(j);
        else std_expr.push_back('|');
    }
    std::regex r(std_expr, std::regex::optimize);
    std::string s = "121112222111";
    std::cmatch m;
    bool ok = std::regex_match(s.c_str(), m, r);
    std::cout << std::boolalpha << ok << "\n";
}
