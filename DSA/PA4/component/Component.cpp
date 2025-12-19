#include <cstdio>
#include <cstdlib>
#include <utility>//用于std::swap
#include <cstring>

typedef long long ll;
const int MAX = 2000005;
int n,m,q,k;
int query_times = 0;
int node_val[MAX];
int ans[MAX];
struct TreapNode{
    int value;
    int lc,rc;
    int size;
    int rnd;
};   
using TN = TreapNode;
TN node[MAX*2];

// 手写随机数生成器，比 rand() 更快且质量更好
unsigned int seed = 19260817;
inline int my_rand(){
    seed ^= seed << 13;
    seed ^= seed >> 17;
    seed ^= seed << 5;
    return (int)seed;
}

class BalanceTree{
private:
    int node_cnt;  // 节点计数器，用于记录当前树中节点的总数
public:
    BalanceTree(){
        node_cnt = 0;  // 构造函数中初始化节点计数器为0
    }
/**
 * 更新节点的大小信息
 * 节点的大小定义为以该节点为根的子树中节点的总数
 * @param p 要更新的节点编号
 */
    void update_size(int p){
    // 更新节点p的大小，为其左子树大小+右子树大小+1（自身）
    node[p].size = node[node[p].lc].size + node[node[p].rc].size + 1;
    }
    // 合并两棵树，基于随机优先级
    // 参数x和y分别是两棵树的根节点
    // 返回合并后的树的根节点
    int merge(int x,int y){
        // 如果x为空，直接返回y
        if(!x) return y;
        // 如果y为空，直接返回x
        if(!y) return x;
        // 比较两个根节点的随机优先级
        if(node[x].rnd < node[y].rnd){
            // 将y合并到x的右子树
            node[x].rc = merge(node[x].rc,y);
            update_size(x);  // 更新x的大小
            return x;  // 返回合并后的树的根节点x
        }
        else{
            // 将x合并到y的左子树
            node[y].lc = merge(x,node[y].lc);
            update_size(y);  // 更新y的大小
            return y;  // 返回合并后的树的根节点y
        }
    }
    // 将树p分裂为两棵树，一棵树的值都小于等于value，另一棵都大于value
    // 参数p是待分裂的树的根节点，value是分裂的值
    // x和y是分裂后的两棵树的根节点（通过引用传递）
    void split(int p,int value,int &x,int &y){
        if(!p){
            x = y = 0;  // 如果p为空，则两棵分裂后的树都为空
            return;
        }
        // 如果当前节点的值小于等于value，则分裂右子树
        if(node[p].value <= value){
            x = p;  // 当前节点属于左半部分
            split(node[p].rc,value,node[p].rc,y);  // 递归分裂右子树
        }
        else{
            y = p;  // 当前节点属于右半部分
            split(node[p].lc,value,x,node[p].lc);  // 递归分裂左子树
        }
        update_size(p);  // 更新当前节点的大小
    }
    // 创建一个新节点
    // 参数value是新节点的值
    // 返回新节点的编号
    int create_tree(int value){
        node_cnt++;  // 节点计数器增加
        // 初始化新节点的各个属性
        node[node_cnt].value = value;
        node[node_cnt].lc = node[node_cnt].rc = 0;  // 左右子树初始为空
        node[node_cnt].size = 1;  // 大小为1（只有自己）
        node[node_cnt].rnd = my_rand();  // 返回新节点的编号
        return node_cnt;
    }
    // 向树中插入一个节点
    // 参数root是树的根节点（通过引用传递），p是要插入的节点编号
    void insert_node(int &root,int p){
        int x,y;
        node[p].lc = node[p].rc = 0;
        node[p].size = 1;
        split(root,node[p].value,x,y);
        root = merge(merge(x,p),y);
    }
/**
 * 遍历并插入节点函数
 * @param root 二叉树的根节点引用
 * @param p 当前要处理的节点
 */
    void traverse_and_insert_node(int &root,int p){
    // 如果节点p为空，直接返回
        if(!p) return;
    // 获取节点p的左子节点和右子节点
        int lc = node[p].lc;
        int rc = node[p].rc;
    // 将当前节点p插入到树中
        insert_node(root,p);
    // 递归处理左子树
        traverse_and_insert_node(root,lc);
    // 递归处理右子树
        traverse_and_insert_node(root,rc);
    }
    void merge_tree(int &target_r,int &source_r){
        traverse_and_insert_node(target_r,source_r);
    }
    int get_k_node(int p, int k){
        while(1){
            if(node[node[p].lc].size +1 == k){
                return node[p].value;
            }
            else if(node[node[p].lc].size >= k){
                p = node[p].lc;
            }
            else{
                k -= (node[node[p].lc].size + 1);
                p = node[p].rc;
            }
        }
    }

};
int parent[MAX];
int component_size[MAX];
int related_heap_root[MAX];
/**
 * DSU (Disjoint Set Union) 类，实现并查集数据结构
 * 包含路径压缩和按秩合并的优化
 * 同时集成了平衡树（BalanceTree）来支持查询第k大的操作
 */
class DSU{
public:
    BalanceTree BT;  // 平衡树对象，用于维护每个集合中的元素
    /**
     * 构造函数，初始化并查集
     * 将每个节点的父节点初始化为自己，大小初始化为0
     */
    DSU(){
        for(int i=0;i<MAX;i++){
            parent[i] = i;        // 每个节点初始时都是自己的父节点
            component_size[i] = 0; // 初始时每个集合的大小为0
            related_heap_root[i] = 0; // 初始时每个集合的平衡树根节点为0
        }
    }

    /**
     * 创建新节点，初始化并查集中的元素
     * @param id 节点ID
     * @param val 节点值
     */
    void create_node(int id,int val){
        parent[id] = id; // 将节点的父节点设置为自己
        component_size[id] = 1; // 集合大小初始化为1
        related_heap_root[id] = BT.create_tree(val); // 创建平衡树并保存根节点
    }

    /**
     * 查找操作，带路径压缩优化
     * @param id 要查找的节点ID
     * @return 节点所在集合的根节点
     */
    int Find(int id){
        int root = id;
        // 找到根节点
        while (parent[root] != root) {
            root = parent[root];
        }
        //路径压缩：将路径上的所有节点直接指向根节点
        int current = id;
        while (parent[current] != root) {
            int next = parent[current];
            parent[current] = root;
            current = next;
        }
        return root;
    }
    /**
     * 合并操作，按秩合并
     * @param u 第一个节点
     * @param v 第二个节点
     */
    void Union(int u,int v){
        int root_u = Find(u);
        int root_v = Find(v);
        if(root_u == root_v) return; // 如果已经在同一集合中，直接返回
        // 按秩合并：将较小的树合并到较大的树中
        if(component_size[root_u] < component_size[root_v]) {
            std::swap(root_u,root_v);
        }
        parent[root_v] = root_u; // 将root_v的父节点设置为root_u
        component_size[root_u] += component_size[root_v]; // 更新集合大小
        BT.merge_tree(related_heap_root[root_u],related_heap_root[root_v]); // 合并平衡树
        related_heap_root[root_v] = 0; //merge之后，原来的根节点已经没有用了
    }

    void FindKthNode(int u){
        int root = Find(u);
        if(component_size[root] < k){
            ans[query_times++] = -1;
            return;
        }
        else{
            int rank = component_size[root] - k + 1;
            ans[query_times++] = BT.get_k_node(related_heap_root[root], rank);
        }
    }
};

DSU dsu;

/*
 * 主函数，处理输入并执行并查集操作
 * 包括：初始化节点、合并操作、查询操作
 */
int main(){
    // 读取四个整数 n, m, k, q
    scanf("%d%d%d%d",&n,&m,&k,&q);
    // 循环创建 n 个节点，每个节点有一个初始值
    for(int i=1;i<=n;i++){
        int val;
        scanf("%d",&val);
        // 调用并查集的 create_node 方法创建节点
        dsu.create_node(i,val);
    }
    // 执行 m 次初始合并操作
    for(int i=1;i<=m;i++){
        int u,v;
        scanf("%d%d",&u,&v);
        // 合并节点 u 和 v
        dsu.Union(u,v);
    }
    // 处理 q 个查询操作
    for(int i=1;i<=q;i++){
        int op,u,v;
        scanf("%d",&op);
        // 如果操作类型为 1，执行合并操作
        if(op == 1){
            scanf("%d%d",&u,&v);
            dsu.Union(u,v);
        }
        // 如果操作类型为 2，查找第 k 大节点
        else if(op == 2){
            scanf("%d",&u);
            dsu.FindKthNode(u);
        }
    }
    // 输出所有查询结果
    for(int i=0;i<query_times;i++){
        printf("%d\n",ans[i]);
    }
    return 0;
}