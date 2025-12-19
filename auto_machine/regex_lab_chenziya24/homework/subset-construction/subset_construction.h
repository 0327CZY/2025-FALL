#ifndef REGEX_LAB_SUBSET_CONSTRUCTION_H
#define REGEX_LAB_SUBSET_CONSTRUCTION_H

#include "DFA.h"
#include "NFA.h"
#include <algorithm>
#include <vector>
#include <map>
#include <set>

template <typename T>
DFA<T> subset_construction(const NFA<T>& n) {
    // TODO: ~70 lines

    // 类型定义简化代码书写
    typedef typename NFA<T>::state NFAState;
    typedef typename DFA<T>::state DFAState;
    using NStatePtr = std::shared_ptr<NFAState>;
    using DStatePtr = std::shared_ptr<DFAState>;
    using NStateSet = std::set<NStatePtr>;
    using DStateSet = std::set<DStatePtr>;

    DFA<T> dfa;// 初始化一个空的 DFA

    dfa.Sigma = n.Sigma;// 设置 DFA 的输入符号集与 NFA 相同
    if(!n.q0) return dfa;   
    //定义epsilon闭包函数
    auto epsilon_closure = [&](const NStateSet& states){
        NStateSet closure = states;// 初始化闭包为输入状态集
        std::vector<NStatePtr>stack;// 使用栈进行深度优先搜索
        for(auto& q : states){
            stack.push_back(q);// 将初始状态压入栈
        }
        // 开始深度优先搜索
        while(!stack.empty()){
            //取出并弹出栈顶状态
            auto current_state = stack.back();
            stack.pop_back();
            // 遍历当前状态的 epsilon 转移
            for(auto& p: NFA<T>::delta(current_state)){
                if(!closure.count(p)){
                    closure.insert(p);
                    stack.push_back(p);
                }
            }
        }
        return closure;
    };

    std::map<NStateSet, DStatePtr> stateMap;// NFA 状态集到 DFA 状态的映射
    std::vector<NStateSet> stateSets;   // 待处理的 NFA 状态集
    NStateSet startSet;// NFA 的开始状态集
    startSet.insert(n.q0);// 将 NFA 的开始状态加入开始状态集
    NStateSet startClosure = epsilon_closure(startSet);// 计算开始状态集的 epsilon 闭包

    // 初始化 DFA 的开始状态
    auto startDState = std::make_shared<DFAState>();// 创建 DFA 开始状态
    startDState->name = "";
    dfa.q0 = startDState;// 设置 DFA 的开始状态
    dfa.Q.insert(startDState);// 将开始状态加入 DFA 的状态集
    stateMap[startClosure] = startDState;// 映射 NFA 开始状态集到 DFA 开始状态
    stateSets.push_back(startClosure);// 将开始状态集加入待处理状态集列表

    //遍历开始状态集的闭包，如果存在终态，则将开始状态设为终态
    for(auto &q:startClosure){
        if(n.F.count(q)){
            dfa.F.insert(startDState);
            break;
        }
    }

    while(!stateSets.empty()){
        // 取出并弹出一个待处理的 NFA 状态集
        NStateSet currentSet = stateSets.back();
        stateSets.pop_back();

        auto it_state = stateMap.find(currentSet);// 查找对应的 DFA 状态
        if(it_state == stateMap.end()) continue;//如果未找到则跳过

        DStatePtr currentDState = it_state->second;// 获取对应的 DFA 状态
        // 遍历输入符号集
        for(const auto& sigma : n.Sigma){
            NStateSet nextSet;// 下一个 NFA 状态集
            // 遍历当前 NFA 状态集中的每个状态
            for(auto &q : currentSet){
                auto transStates = NFA<T>::delta(q, sigma);// 通过输入符号 sigma 转移得到的状态集
                nextSet.insert(transStates.begin(), transStates.end());// 将转移得到的状态加入下一个状态集
            }
            // if(nextSet.empty()) continue;


            NStateSet nextClosure = epsilon_closure(nextSet);// 计算下一个状态集的 epsilon 闭包
            // if(nextClosure.empty()) continue;

            DStatePtr nextDState;// 对应的下一个 DFA 状态
            auto it_next = stateMap.find(nextClosure);// 查找是否已存在对应的 DFA 状态
            //如果不存在，则创建一个新的 DFA 状态
            if(it_next == stateMap.end()){
                nextDState = std::make_shared<DFAState>();
                nextDState->name = "";
                stateMap[nextClosure] = nextDState;
                dfa.Q.insert(nextDState);
                stateSets.push_back(nextClosure);

                for(auto &q:nextClosure){
                    if(n.F.count(q)){
                        dfa.F.insert(nextDState);
                        break;
                    }
                }
            }else{//如果存在，则直接使用该状态
                nextDState = it_next->second;
            }

            currentDState->transition[sigma] = nextDState;// 设置当前 DFA 状态通过输入符号 sigma 转移到下一个 DFA 状态
        }
    }

    return dfa;


    // return DFA<T>();
}

template DFA<char> subset_construction<char>(const NFA<char>& n);

#endif // REGEX_LAB_SUBSET_CONSTRUCTION_H
