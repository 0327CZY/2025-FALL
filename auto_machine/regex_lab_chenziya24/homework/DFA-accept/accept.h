#ifndef REGEX_LAB_ACCEPT_H
#define REGEX_LAB_ACCEPT_H

#include "DFA.h"
#include <string>
#include <vector>

template <typename T>
bool DFA_accept(const DFA<T>& dfa, const std::vector<T> s) {
    for (auto&& c : s) {
        if (!dfa.Sigma.count(c)) {
            return false;
        }
    }
    // TODO: ~5 lines
    auto current_state = dfa.q0;
    if (!current_state) return false; // 先检查初始状态是否为空

    for (const auto& c : s) {
        // 手动查找，代替调用 delta
        auto it = current_state->transition.find(c);
        if (it == current_state->transition.end()) {
            return false; // 没边就拒绝，不要崩
        }
        current_state = it->second;
        if (!current_state) return false;
    }

    return dfa.F.count(current_state) != 0;
}

template <typename T>
bool DFA_accept(const DFA<T>& dfa, const std::basic_string<T>& s) {
    std::vector<T> v(s.begin(), s.end());
    return DFA_accept(dfa, v);
}

#endif // REGEX_LAB_ACCEPT_H
