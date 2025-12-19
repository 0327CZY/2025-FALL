#include <cstdio>
#include <stack>
#include <vector>
#include <algorithm>
#include <tuple>
using namespace std;

// 节点结构体
struct node{
    int x;
    int y;
    //维护初始索引
    int first_index;
    //维护在哪个链上
    bool in_up = false; //是否在上链

};

// 比较两个点的横坐标
bool cmp_x(const node &a, const node &b){
    return a.x < b.x;
}
//叉乘
long long cross(const node &a, const node &b, const node &c){
    if (b.in_up) return ((long long)a.x - (long long)b.x) * ((long long)c.y - (long long)b.y) - ((long long)a.y - (long long)b.y) * ((long long)c.x - (long long)b.x);
    else return -(((long long)a.x - (long long)b.x) * ((long long)c.y - (long long)b.y) - ((long long)a.y - (long long)b.y) * ((long long)c.x - (long long)b.x));
}
// 存储三角形
vector<tuple<node, node, node>> triangles;

// 判断两个节点是否在一条链上
bool is_in_the_same_chain(const node &a, const node &b,int n){
    if(a.in_up == b.in_up) return true;
    return false;
}

// 主算法
void solution(vector<node> node_list,int n){
    // 辅助栈，存储优链节点
    stack<int> S;
    // sort
    sort(node_list.begin(), node_list.end(), cmp_x);
    S.push(0);
    S.push(1);
    for(int i = 2; i <= n-1; i++){
        const node& current_node = node_list[i]; // v_i
        //栈顶元素
        int top_index = S.top();
        S.push(i);
        const node& top_node = node_list[top_index];
        //处理Case 2
        if(is_in_the_same_chain(current_node, top_node,n)){
            //当S非空时，继续循环
            while(S.size() > 2){
                // Case 2(a)
                // 重新获取栈顶和次栈顶节点
                //栈顶
                S.pop();//弹出新压入的节点
                int k = S.top();
                const node& v_k = node_list[k];
                //次栈顶
                S.pop();
                int j = S.top();
                const node& v_j = node_list[j];
                // Case 2(a)
                if(cross(v_j, v_k, current_node) < 0){// 优节点
                    //先将原栈顶再次压入
                    S.push(k);
                    //压入当前节点
                    S.push(i);
                    //跳出循环
                    break;
                }
                // Case 2(b)
                else{// 劣节点
                    //输入三角形
                    triangles.push_back(make_tuple(v_j, v_k, current_node));
                    S.push(i); //压入当前节点
                }
            }
        }
        // 处理Case 1
        else{
            S.pop(); //弹出当前节点
            while(S.size() > 1){
                //栈顶
                const node& v_k = node_list[S.top()];// k = i-1
                S.pop();
                //次栈顶
                int second_top_index = S.top();
                const node& v_j = node_list[second_top_index];
                S.pop();
                //输入三角形
                triangles.push_back(make_tuple(v_j, v_k, current_node));
                S.push(second_top_index);
            }
            S.pop();
            S.push(top_index);
            S.push(i);
        }
    }
}

int main(){
    int n;
    scanf("%d", &n);
    vector<node> node_list(n);
    // 读入节点
    for(int i = 0; i < n; i++){
        scanf("%d %d", &node_list[i].x, &node_list[i].y);
        node_list[i].first_index = i;
    }
    int leftmost_index = 0;//最左边节点索引
    int rightmost_index = 0;//最右边节点索引
    // 找到最左和最右节点
    for(int i = 1; i < n; i++){
        if(node_list[i].x < node_list[leftmost_index].x){
            leftmost_index = i;
        }
        if(node_list[i].x > node_list[rightmost_index].x){
            rightmost_index = i;
        }
    }
    // 标记上链节点
    for (int i = rightmost_index; i != leftmost_index; i = (i + 1) % n) {
        node_list[i].in_up = true;
    }
    solution(node_list, n);
    // 输出三角形
    for(const auto& triangle : triangles){
        const node& node_1 = get<0>(triangle);
        const node& node_2 = get<1>(triangle);
        const node& node_3 = get<2>(triangle);
        printf("%d %d %d %d %d %d\n", node_1.x, node_1.y, node_2.x, node_2.y, node_3.x, node_3.y);
    }
    return 0;
}