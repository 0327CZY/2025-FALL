#include <cstdio>
#include <cstdlib>
#include <utility>
#include <cstring>

typedef long long ll;
const int MAX = 2000005;
int n,m,q,k;
int query_times = 0;
int node_val[MAX];
int ans[MAX];

// 修改部分：将 LeftHeapNode 替换为 Treap 节点结构
struct TreapNode {
    int value;
    int lc,rc;
    int sz;  // 子树大小
    int rnd; // 随机优先级
};
using Node = TreapNode;
Node node[MAX*2];

// 修改部分：将 LeftHeap 类替换为 BalanceTree (FHQ Treap)
class BalanceTree{
private:
    int node_cnt;
    
    // 更新子树大小
    void push_up(int p){
        node[p].sz = node[node[p].lc].sz + node[node[p].rc].sz + 1;
    }

    // 分裂：按值分裂，val及其左边的值 <= val，右边 > val
    void split(int p, int val, int &x, int &y){
        if(!p){
            x = y = 0;
            return;
        }
        if(node[p].value <= val){
            x = p;
            split(node[p].rc, val, node[p].rc, y);
        } else {
            y = p;
            split(node[p].lc, val, x, node[p].lc);
        }
        push_up(p);
    }

    // 合并：要求x中所有值 <= y中所有值
    int merge_treap(int x, int y){
        if(!x || !y) return x + y;
        if(node[x].rnd < node[y].rnd){ // 随机堆性质
            node[x].rc = merge_treap(node[x].rc, y);
            push_up(x);
            return x;
        } else {
            node[y].lc = merge_treap(x, node[y].lc);
            push_up(y);
            return y;
        }
    }

    // 辅助函数：遍历子树并插入到目标根节点（启发式合并用）
    void traverse_and_insert(int &target_root, int p){
        if(!p) return;
        int lc = node[p].lc;
        int rc = node[p].rc;
        insert_node(target_root, p);
        traverse_and_insert(target_root, lc);
        traverse_and_insert(target_root, rc);
    }

public:
    BalanceTree():node_cnt(0) {
        memset(node,0,sizeof(node));
    }

    int create_BT(int val){
        node_cnt++;
        node[node_cnt].value = val;
        node[node_cnt].lc = node[node_cnt].rc = 0;
        node[node_cnt].sz = 1;
        node[node_cnt].rnd = rand();
        return node_cnt;
    }

    // 插入已有节点（复用节点）
    void insert_node(int &root, int p){
        int x, y;
        // 重置节点p的左右儿子和大小，保留value和rnd
        node[p].lc = node[p].rc = 0;
        node[p].sz = 1;
        
        split(root, node[p].value, x, y);
        root = merge_treap(merge_treap(x, p), y);
    }

    // 插入数值 (不再使用，保留是为了兼容性，或者如果以后需要插入新值)
    void insert(int &root, int val){
        int x, y, z;
        z = create_BT(val);
        split(root, val, x, y);
        root = merge_treap(merge_treap(x, z), y);
    }

    // 启发式合并：将source_root整棵树并入target_root
    void heuristic_merge(int &target_root, int source_root){
        traverse_and_insert(target_root, source_root);
    }

    // 查找第k小 (k-th smallest)
    int get_kth_smallest(int p, int k){
        while(true){
            if (k <= node[node[p].lc].sz) {
                p = node[p].lc;
            } else if (k == node[node[p].lc].sz + 1) {
                return node[p].value;
            } else {
                k -= (node[node[p].lc].sz + 1);
                p = node[p].rc;
            }
        }
    }
};


int parent[MAX];
int component_size[MAX];
int related_heap_root[MAX];
// int tmp_node[MAX]; // 这一行在BBST实现中不再需要临时数组来回倒腾数据，但为了不报错保留或注释均可

class DSU{
public:
    BalanceTree BT; // 替换原来的 LH
    DSU(){
        for(int i=0;i<MAX;i++){
            parent[i] = i;
            component_size[i] = 0;
            related_heap_root[i] = 0;
        }
    }

    void create_node(int id,int val){
        parent[id] = id;
        component_size[id] = 1;
        related_heap_root[id] = BT.create_BT(val);
    }

    int Find(int id){
        int root = id;
        while (parent[root] != root) {
            root = parent[root];
        }
        int current = id;
        while (parent[current] != root) {
            int next = parent[current];
            parent[current] = root;
            current = next;
        }
        return root;
    }

    void Union(int u,int v){
        int root_u = Find(u);
        int root_v = Find(v);
        if(root_u == root_v) return;
        // 启发式合并：保证把小的并入大的
        if(component_size[root_u] < component_size[root_v]) {
            std::swap(root_u,root_v);
        }
        parent[root_v] = root_u;
        component_size[root_u] += component_size[root_v];
        
        // 修改部分：调用BBST的启发式合并
        BT.heuristic_merge(related_heap_root[root_u], related_heap_root[root_v]);
        
        related_heap_root[root_v] = 0; 
    }

    void FindKthNode(int u){
        int root = Find(u);
        if(component_size[root] < k) {
            ans[query_times++] = -1;
            return;
        }
        // 修改部分：直接通过BBST查询
        // 原题目逻辑：找第k大。
        // 在大小为S的集合中，第k大等价于第 (S - k + 1) 小。
        int rank = component_size[root] - k + 1;
        ans[query_times++] = BT.get_kth_smallest(related_heap_root[root], rank);
    }
};

DSU dsu;

int main(){
    scanf("%d%d%d%d",&n,&m,&k,&q);
    // 初始化随机种子，FHQ Treap需要
    srand(19260817); 
    for(int i=1;i<=n;i++){
        int val;
        scanf("%d",&val);
        dsu.create_node(i,val);
    }
    for(int i=1;i<=m;i++){
        int u,v;
        scanf("%d%d",&u,&v);
        dsu.Union(u,v);
    }
    for(int i=1;i<=q;i++){
        int op,u,v;
        scanf("%d",&op);
        if(op == 1){
            scanf("%d%d",&u,&v);
            dsu.Union(u,v);
        }
        else if(op == 2){
            scanf("%d",&u);
            dsu.FindKthNode(u);
        }
    }
    for(int i=0;i<query_times;i++){
        printf("%d\n",ans[i]);
    }
    return 0;
}