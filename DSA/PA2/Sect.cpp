#include <cstdio>


const int MAXN = 1e6 + 5;
const int MAX_EDGES = 1e6 + 5;
int N;                          // 节点数
int power[MAXN];               // 内力值数组 a[i]
long long power_sum[MAXN];     // 子树内力值之和数组
int parent[MAXN];              // 父节点数组


int edges[MAX_EDGES + 1];         // 存储所有边（弟子节点编号），最多 N-1 条边
int start_edge[MAXN];          // 弟子节点 i 的边起始索引
int num_children[MAXN];        // 节点 i 的弟子数
int best_child[MAXN];        // 节点 i 的正统弟子编号
int total_edges = 0;            // 总边数计数

int path[MAXN];                   // path[i] 存储 i 的师承路径上的第一个前辈。0 表示路径为空。

// 临时用于路径树（仅含 path 边）的孩子信息
int path_num_children[MAXN];//  // path_num_children[i] 存储 path[i] 的孩子数
int path_start[MAXN];// 存储 path 树中每个节点的孩子起始索引
int path_edges[MAXN]; // 存储 path 树的边，每个节点在 path 树中的子节点，数量 <= N
int path_offset[MAXN]; //邻接表所需的偏移量

// 迭代 DFS 所需栈与单调栈（用于求最近更大前辈）
int stack_nodes[MAXN];// 存储当前 DFS 栈中的节点
int stack_idx[MAXN];// 存储当前 DFS 栈中节点的孩子索引
int anc_stack[MAXN];// 单调栈，存储当前路径上内力值递增的节点

int ans[MAXN];                    // 最终答案数组

// 计算每个节点子树内力值之和
// 在 dfs_power_sum 中同时计算正统弟子
void dfs_power_sum(int u) {
    power_sum[u] = power[u];
    
    if (num_children[u] > 0) {
        long long best_power = -1;
        int best_id = -1;
        
        for (int i = 0; i < num_children[u]; ++i) {
            int v = edges[start_edge[u] + i];
            dfs_power_sum(v);
            power_sum[u] += power_sum[v];
            
            // 同时更新正统弟子
            if (power_sum[v] > best_power || 
                (power_sum[v] == best_power && v < best_id)) {
                best_power = power_sum[v];
                best_id = v;
            }
        }
        best_child[u] = best_id;
    } else {
        best_child[u] = 0;
    }
}

//寻找师承路径
void dfs_path(int u) {
    if (u == 1) {
        path[u] = 0; // 开山祖师路径为空
    } else {
        int p = parent[u];
        if (u == best_child[p]) {
                path[u] = p; // 是正统弟子，师承路径为 [p] + L_p
            } else {
                path[u] = 0; // 非正统弟子，师承路径为空
        }
    }
    
    // 递归处理 u 的所有弟子
    for (int i = 0; i < num_children[u]; ++i) {
        int v = edges[start_edge[u] + i];
        dfs_path(v);
    }
}
// 使用基于 path 边的单调栈在 O(N) 内计算每个节点的第一个比它内力大的前辈
// 下面的逻辑将在 main() 中构造 path_edges 并使用迭代 DFS + 单调栈完成计算

int main() {
    // 读取 N
    scanf("%d", &N);

    // 读取树的结构并建图（邻接表）
    for (int i = 1; i <= N; ++i) {
        int d_i; // 弟子数
        scanf("%d", &d_i);
        
        num_children[i] = d_i;//i节点的弟子数
        start_edge[i] = total_edges;//i节点的第一个弟子在edges数组中的起始位置

        for (int j = 0; j < d_i; ++j) {
            int child_id;//弟子编号
            scanf("%d", &child_id);
            edges[total_edges++] = child_id;
            parent[child_id] = i; // 记录师父
        }
    }

    // 读取内力值 a[i]
    for (int i = 1; i <= N; ++i) {
        scanf("%d", &power[i]);
    }


    dfs_power_sum(1);//从根节点1开始计算子树内力和

    dfs_path(1);//从根节点1开始寻找师承路径

    // 构造基于 path 边的孩子列表（path_edges）
    // 初始化计数数组
    for (int i = 1; i <= N; ++i) {
        path_num_children[i] = 0;
        path_offset[i] = 0;
    }
    for (int i = 1; i <= N; ++i) {
        if (path[i] != 0) {//i有师承路径
            int p = path[i];
            path_num_children[p]++;//path[i]的孩子数加1
        }
    }
    int acc = 0;//累计偏移量
    for (int i = 1; i <= N; ++i) {
        path_start[i] = acc;//path[i]的孩子起始索引
        acc += path_num_children[i];
    }
    // 填充 path_edges
    for (int i = 1; i <= N; ++i) {
        if (path[i] != 0) {
            int p = path[i];//i的师承路径上的第一个前辈
            int pos = path_start[p] + path_offset[p];//计算i在path_edges中的位置
            path_edges[pos] = i;//将i填入path_edges
            path_offset[p]++;//path[p]的孩子填充偏移量加1
        }
    }

    // 初始化答案
    for (int i = 1; i <= N; ++i) ans[i] = -1;

    // 对每个 path 树的根（path[root]==0）做迭代 DFS，用单调栈求最近更大前辈
    for (int root = 1; root <= N; ++root) {
        if (path[root] != 0) {continue;}
        int stack_pointer = 0; // DFS 栈指针
        int anc_top = 0; // 单调栈指针
        // root 入栈
        stack_nodes[stack_pointer] = root;
        stack_idx[stack_pointer] = 0;
        stack_pointer++;
        while (stack_pointer > 0) {
            int u = stack_nodes[stack_pointer - 1];// 当前栈顶节点
            int &idx = stack_idx[stack_pointer - 1];// 当前节点的孩子索引引用
            if (idx == 0) {
                // u 进入栈
                while (anc_top > 0 && power[anc_stack[anc_top - 1]] <= power[u]) anc_top--;//弹出比 u 内力值小的前辈
                ans[u] = (anc_top > 0) ? anc_stack[anc_top - 1] : -1;//如果单调栈非空，栈顶即为最近更大前辈，否则为-1
                anc_stack[anc_top++] = u;// u 入单调栈
            }
            if (idx < path_num_children[u]) {//u还有孩子
                int child = path_edges[path_start[u] + idx];//u的孩子
                idx++;
                stack_nodes[stack_pointer] = child;//子节点入栈
                stack_idx[stack_pointer] = 0;//子节点的孩子索引初始化为0
                stack_pointer++;//子节点入栈后栈指针加1
                continue;
            } else {
                // u 退出栈
                if (anc_top > 0 && anc_stack[anc_top - 1] == u) anc_top--;//如果 u 是单调栈顶，则弹出
                stack_pointer--;
            }
        }
    }

    for (int i = 1; i <= N; ++i) {
        printf("%d\n", ans[i]);
    }

    return 0;
}