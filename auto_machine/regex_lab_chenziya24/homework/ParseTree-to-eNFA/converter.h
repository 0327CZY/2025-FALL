#ifndef REGEX_LAB_CONVERTER_H
#define REGEX_LAB_CONVERTER_H

#include "NFA.h"
#include "consts.h"
#include "parse_tree.h"
#include <algorithm>
#include <cstdlib>
#include <string>
#include <map>
#include <set>
#include <memory>
#include <vector>
#include <functional>

template <typename T>
NFA<T> PT_to_eNFA(const ParseTree<T>& pt) {
    // TODO: ~80 lines
    typedef typename NFA<T>::state NState;
    typedef typename ParseTree<T>::node Node;
    typedef std::shared_ptr<NState> NStatePtr;
    typedef std::set<NStatePtr> NStateSet;
    
    NFA<T> enfa;
    if(!pt.root) return enfa;

    struct Frame{
        NStatePtr startState;
        NStatePtr acceptedState;
        NStateSet stateSet;
        std::set<T> Sigma;
    };

    std::size_t stateCounter = 0;

    auto create_state = [&]()->NStatePtr{
        auto state = std::make_shared<NState>();
        state->name = "";
        return state;
    };

    auto merge_sigma = [](std::set<T>& oldSigma,std::set<T>& sigmaToAdd){
        for(auto s : sigmaToAdd){
            oldSigma.insert(s);
        }
    };

    auto merge_states = [](NStateSet& oldStates,NStateSet& statesToAdd){
        for(auto s : statesToAdd){
            oldStates.insert(s);
        }
    };
    

    std::function<Frame(const std::shared_ptr<Node>&)> build_enfa = 
        [&](const std::shared_ptr<Node>& node) -> Frame {

            if(node->label_type == Node::Epsilon || !node){
                auto startState = create_state();
                auto finalState = create_state();
                startState->epsilon_transition.insert(finalState);
                return Frame{startState,finalState,{startState,finalState},{}};
            }
            if(node->label_type == Node::Terminal){
                auto startState = create_state();
                auto finalState = create_state();
                startState->transition[node->label_value].insert(finalState);
                return Frame{startState,finalState,{startState,finalState},{node->label_value}};
            }

            if(node->label_type == Node::Variable){
                if(node->children.size() == 0){
                    auto startState = create_state();
                    auto finalState = create_state();
                    startState->epsilon_transition.insert(finalState);
                    return Frame{startState,finalState,{startState,finalState},{}};
                }

                else if(node->children.size() == 1){
                    return build_enfa(node->children[0]);
                }

                auto operatorNode = node->children[0];
                if(!operatorNode || operatorNode->label_type != Node::Terminal){
                    Frame accumulater = build_enfa(node->children[0]);
                    for(int i=1;i<node->children.size();i++){
                        auto nextFragment = build_enfa(node->children[i]);
                        accumulater.acceptedState->epsilon_transition.insert(nextFragment.startState);
                        merge_states(accumulater.stateSet,nextFragment.stateSet);
                        merge_sigma(accumulater.Sigma,nextFragment.Sigma);
                        accumulater.acceptedState = nextFragment.acceptedState;
                    }
                    return accumulater;
                }
                T operation = operatorNode->label_value;
                if(operation == regex_union<T> && node->children.size()>=3){
                    auto leftFrame = build_enfa(node->children[1]);
                    auto rightFrame = build_enfa(node->children[2]);

                    auto startState = create_state();
                    auto finalState = create_state();

                    startState->epsilon_transition.insert(leftFrame.startState);
                    startState->epsilon_transition.insert(rightFrame.startState);

                    leftFrame.acceptedState->epsilon_transition.insert(finalState);
                    rightFrame.acceptedState->epsilon_transition.insert(finalState);

                    Frame resultFrame{startState,finalState,{startState,finalState},{}};


                    merge_states(resultFrame.stateSet,leftFrame.stateSet);
                    merge_states(resultFrame.stateSet,rightFrame.stateSet);
                    merge_sigma(resultFrame.Sigma,leftFrame.Sigma);
                    merge_sigma(resultFrame.Sigma,rightFrame.Sigma);
                    return resultFrame;

                }

                if(operation == regex_concatenation<T> && node->children.size()>=3){
                    auto leftFrame = build_enfa(node->children[1]);
                    auto rightFrame = build_enfa(node->children[2]);

                    leftFrame.acceptedState->epsilon_transition.insert(rightFrame.startState);

                    Frame resultFrame{leftFrame.startState,rightFrame.acceptedState,leftFrame.stateSet,leftFrame.Sigma};

                    merge_states(resultFrame.stateSet,rightFrame.stateSet);
                    merge_sigma(resultFrame.Sigma,rightFrame.Sigma);
                    return resultFrame;
                }

                if(operation == regex_closure<T> && node->children.size()>=2){
                    auto startState = create_state();
                    auto finalState = create_state();

                    Frame centerFrame = build_enfa(node->children[1]);

                    startState->epsilon_transition.insert(finalState);
                    startState->epsilon_transition.insert(centerFrame.startState);
                    centerFrame.acceptedState->epsilon_transition.insert(centerFrame.startState);
                    centerFrame.acceptedState->epsilon_transition.insert(finalState);

                    Frame resultFrame{startState,finalState,{startState,finalState},{}};


                    merge_states(resultFrame.stateSet,centerFrame.stateSet);
                    merge_sigma(resultFrame.Sigma,centerFrame.Sigma);


                    return resultFrame;
                }
            }

            // 兜底：如果遇到未知形状/未知操作符，返回一个 epsilon 片段，避免非 void 函数无返回值
            auto startState = create_state();
            auto finalState = create_state();
            startState->epsilon_transition.insert(finalState);
            return Frame{startState,finalState,{startState,finalState},{}};
        };

    Frame finalAnswerFrame = build_enfa(pt.root);

    enfa.q0 = finalAnswerFrame.startState;
    enfa.F.insert(finalAnswerFrame.acceptedState);
    enfa.Q = finalAnswerFrame.stateSet;
    enfa.Sigma = finalAnswerFrame.Sigma;

    return enfa;
    

    // return NFA<T>();
}

template NFA<char> PT_to_eNFA<char>(const ParseTree<char>& pt);

#endif // REGEX_LAB_CONVERTER_H
