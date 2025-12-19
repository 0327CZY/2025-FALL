#ifndef REGEX_LAB_MINIMIZATION_H
#define REGEX_LAB_MINIMIZATION_H

#include "DFA.h"
#include <map>
#include <set>
#include <vector>
#include <algorithm>
#include <queue>

template <typename T>
DFA<T> minimization(const DFA<T>& old_dfa) {
    // TODO: ~90 lines
    // 类型定义简化代码书写
    typedef typename DFA<T>::state DState; // DFA state

    std::set<std::shared_ptr<DState>> reachableStates;//可达状态集合
    std::queue<std::shared_ptr<DState>> stateQueue;// 状态队列，用于广度优先搜索

    //将开始状态加入队列
    if(old_dfa.q0 != nullptr){
        stateQueue.push(old_dfa.q0);
        reachableStates.insert(old_dfa.q0);
    }
    // 广度优先搜索遍历所有可达状态
    while(!stateQueue.empty()){
        auto currentState = stateQueue.front();
        stateQueue.pop();
        for(auto trans : currentState->transition){
            if(trans.second != nullptr && 
                reachableStates.find(trans.second) == reachableStates.end()){
                reachableStates.insert(trans.second);//将新状态加入可达状态集合
                stateQueue.push(trans.second);//新状态入队
            }
        }
    }

    std::vector<std::shared_ptr<DState>> acceptedStates;//终态集合
    std::vector<std::shared_ptr<DState>> nonAcceptedStates;//非终态集合
    std::map<std::shared_ptr<DState>,int> stateToGroup;//状态到分组的映射
    std::vector<std::vector<std::shared_ptr<DState>>> stateGroups;//状态分组，该向量里的每个元素是一个状态集合

    for(auto state : reachableStates){//在可达状态里寻找
        if(old_dfa.F.find(state) != old_dfa.F.end()){//如果是终态
            acceptedStates.push_back(state);//加入终态集合
        } else {
            nonAcceptedStates.push_back(state);//加入非终态集合
        }
    }
    //如果终态集合非空，将集合中的状态映射结果初始化
    // if(!acceptedStates.empty()){
    //     for(auto acceptedState : acceptedStates){
    //         stateToGroup[acceptedState] = stateGroups.size();
    //     }
    // }
    //如果非终态集合非空，将集合中的状态映射结果初始化
    if(!nonAcceptedStates.empty()){
        for(auto nonAcceptedState : nonAcceptedStates){
            stateToGroup[nonAcceptedState] = stateGroups.size();
        }
        stateGroups.push_back(nonAcceptedStates);// 将非终态集合作为一个分组加入状态分组
    }
    //如果终态集合非空，将集合中的状态映射结果初始化
    if(!acceptedStates.empty()){
        for(auto acceptedState : acceptedStates){
            stateToGroup[acceptedState] = stateGroups.size();
        }
        stateGroups.push_back(acceptedStates);// 将终态集合作为一个分组加入状态分组
    }


    bool changed = true;//维护改变变量，用于判断分组是否发生变化，若否，跳出循环
    while(changed){
        changed = false;//重置改变变量
        std::vector<std::vector<std::shared_ptr<DState>>> newGroups;//新的状态分组
        std::map<std::shared_ptr<DState>,int> newStateToGroup;//新的状态到分组的映射

        for(const auto& group : stateGroups){//遍历当前的每个分组
            if(group.size() <= 1){//如果分组中状态数小于等于1，则无需划分，直接加入新分组
                int newGroupIndex = newGroups.size();//新的分组索引
                for(auto state : group){//对于该分组中的每个状态
                    newStateToGroup[state] = newGroupIndex;//更新状态到新分组的映射
                }
                newGroups.push_back(group);//将该分组加入新分组集合
                continue;
            }

            //划分映射,实现划分细化
            std::map<std::vector<int>,std::vector<std::shared_ptr<DState>>> partitionMap;

            for(auto state : group){//遍历当前分组中的每个状态
                std::vector<int> partition;//划分向量
                for(const auto sigma : old_dfa.Sigma){//对每个输入符号
                    int targetGroup = -1;//-1表示无转移
                    if(state->transition.find(sigma) != state->transition.end()){//如果存在该输入符号的转移
                        auto nextState = state->transition[sigma];//获取下一个状态
                        if(nextState != nullptr && reachableStates.count(nextState) > 0){//确保下一个状态是可达状态
                            targetGroup = stateToGroup[nextState];//目标分组索引获取
                        }  
                    }
                    partition.push_back(targetGroup);//将目标分组索引加入划分向量
                }
                partitionMap[partition].push_back(state);//划分映射中，将状态加入对应的划分集合
            }

            if(partitionMap.size() > 1){//如果划分结果超过1个，说明分组被划分了，改变变量置为true
                changed = true;
            }

            //对于划分映射中的每个词条
            for(auto & entry : partitionMap){
                int newGroupIndex = newGroups.size();//新的分组索引

                for(auto state : entry.second){//对于词条中的每个状态
                    newStateToGroup[state] = newGroupIndex;//更新状态到新分组的映射
                }
                newGroups.push_back(entry.second);//将该划分集合作为一个新分组加入新分组集合
            }
        }
        stateGroups = std::move(newGroups);//更新状态分组
        stateToGroup = std::move(newStateToGroup);//更新状态到分组的映射
    }

    //构造新的最小化 DFA
    DFA<T> new_dfa;
    new_dfa.Sigma = old_dfa.Sigma;//输入符号集相同
    if(stateGroups.empty()) return new_dfa; // empty DFA
    std::vector<std::shared_ptr<DState>> newStates(stateGroups.size());//新的状态向量

    //
    for(int i = 0;i<stateGroups.size();i++){
        auto newState = std::make_shared<DState>();
        newState->name = "";
        newStates[i] = newState;
        new_dfa.Q.insert(newState);//新的dfa状态是旧DFA状态分组
    }

    for(int i=0;i<stateGroups.size();i++){
        if(stateGroups[i].empty()) continue;
        auto representative = stateGroups[i][0];//选择分组中的一个代表状态
        auto newState = newStates[i];//对应的新状态

        for(auto state : stateGroups[i]){//对该状态分组的每个状态
            if(state == old_dfa.q0){//如果该状态是旧DFA的开始状态
                new_dfa.q0 = newState;//设置新DFA的开始状态
                break;
            }
        }

        if(old_dfa.F.find(representative) != old_dfa.F.end()){
            new_dfa.F.insert(newState);//如果代表状态是终态，则将新状态设为终态
        }

        for(const auto &sigma : old_dfa.Sigma){//对于每个输入符号
            if(representative->transition.count(sigma) > 0){//如果代表状态有该输入符号的转移
                auto oldNextState = representative->transition[sigma];//获取旧DFA的下一个状态
                //如果下一个状态是可达状态，则更新新状态到新分组的映射
                if(oldNextState != nullptr && reachableStates.count(oldNextState) > 0){
                    int nextGroupIndex = stateToGroup[oldNextState];//获取下一个状态所属的分组索引
                    newState->transition[sigma] = newStates[nextGroupIndex];//设置新状态的转移
                }
            }
        }
    }

    return new_dfa;//返回最小化后的DFA

    return DFA<T>();
}

template DFA<char> minimization(const DFA<char>& old_dfa);

#endif // REGEX_LAB_MINIMIZATION_H
