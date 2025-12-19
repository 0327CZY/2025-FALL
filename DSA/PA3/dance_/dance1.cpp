#include <cstdio>

//数模约定
const int MAXM = 500005;
const int MAXN = 500005;

struct SplayTreeNode{
    int lc,rc;//左右孩子
    int p;//父节点
    int size;//子树大小
    int key;//节点值然后呢，这个是就是关于就像那个场上已经完全是一个假的
    int rev_tag;//翻转标签
};

using STN = SplayTreeNode;

STN tree[MAXN];
int root;//根节点索引
int current_node_cnt;//目前节点总数

int output_list[MAXN];
int list_length;

inline void update_size(int u){
    if(u == 0){
        return;
    }
    tree[u].size = 1;
    if(tree[u].lc) tree[u].size += tree[tree[u].lc].size;
    if(tree[u].rc) tree[u].size += tree[tree[u].rc].size;
}

int create_new_node(int key){
    int x = ++current_node_cnt;
    tree[x].lc = tree[x].rc = 0;
    tree[x].p = 0;
    tree[x].size = 1;
    tree[x].key = key;
    return x;
}

void pushdown_rev_tag(int x){
    if(x && tree[x].rev_tag){
        tree[x].rev_tag = 0;

        int tmp = tree[x].lc;
        tree[x].lc = tree[x].rc;
        tree[x].rc = tmp;
        if(tree[x].lc){
            tree[tree[x].lc].rev_tag = (tree[tree[x].lc].rev_tag == 0) ? 1 : 0;
        }
        if(tree[x].rc){
            tree[tree[x].rc].rev_tag = (tree[tree[x].rc].rev_tag == 0) ? 1 : 0;
        }
    }
}
inline void rotate(int x){
    int pa = tree[x].p;
    int gpa = tree[pa].p;
    if(gpa){
        if(pa == tree[gpa].lc){
            tree[gpa].lc = x;
        }
        else{
            tree[gpa].rc = x;
        }
    }
    tree[x].p = gpa;

    bool x_is_lc = (x == tree[pa].lc);
    if(x_is_lc){
        tree[pa].lc = tree[x].rc;
        if(tree[x].rc){
            tree[tree[x].rc].p = pa;
        }
        tree[x].rc = pa;
    }
    else{
        tree[pa].rc = tree[x].lc;
        if(tree[x].lc){
            tree[tree[x].lc].p = pa;
        }
        tree[x].lc = pa;
    }
    tree[pa].p = x;

    update_size(pa);
    update_size(x);
}

void splay(int x,int target_pos){
    while(tree[x].p != target_pos){
        int pa = tree[x].p;
        int gpa = tree[pa].p;

        if(gpa != target_pos){
            bool pa_is_lc = (pa == tree[gpa].lc);
            bool x_is_lc  = (x  == tree[pa].lc);

            if(pa_is_lc == x_is_lc){
                rotate(pa);
            }
            else{
                rotate(x);
            }
        }
        rotate(x);
    }
    if(target_pos == 0){
        root = x;
    }
}

void creatre_tree(){
    current_node_cnt = 0;
    root = create_new_node(-1);
    int right_guard = create_new_node(-1);
    tree[root].rc = right_guard;
    tree[right_guard].p = root;

    update_size(right_guard);
    update_size(root);
}

int find_k_node(int k){
    int x = root;
    while(1){
        pushdown_rev_tag(x);
        int lc_size = (tree[x].lc) ? tree[tree[x].lc].size : 0;
        if(k <= lc_size){
            x = tree[x].lc;
        }
        else if( k == lc_size+1){
            return x;
        }
        else{
            k -= lc_size;
            k--;
            x = tree[x].rc;
        }
    }
}
/*
以下是题目要求操作：
I_op,R_op,S_op,F_op
*/

void I_op(int key,int pos){
    int u = find_k_node(pos + 1);
    splay(u,0);
    int v = find_k_node(pos + 2);
    splay(v,u);
    int x = create_new_node(key);
    tree[v].lc = x;
    tree[x].p  = v;

    update_size(x);
    update_size(v);
    update_size(u);
}

/**
 * 执行节点交换操作，并调整树的结构
 * @param i 第一个节点的索引
 * @param j 第二个节点的索引
 */
void S_op(int i,int j){
    // 找到第i+2个节点并存储在u中
    int u = find_k_node(i + 2);
    // 找到第j+2个节点并存储在v中
    int v = find_k_node(j + 2);

    // 交换u和v节点的键值
    int tmp = tree[u].key;
    tree[u].key = tree[v].key;
    tree[v].key = tmp;

    splay(u,0);
}

//定义辅助函数完成F_op和R_op
void MFTTH(int m){//move from tail to head,m elements
    if(m == 0) return;

    int total_node_cnt = current_node_cnt - 2;//减去哨兵节点
    int u = find_k_node(total_node_cnt - m + 1);
    splay(u,0);
    int v = find_k_node(total_node_cnt + 2);
    splay(v,u);

    int v_lc = tree[v].lc;
    tree[v].lc = 0;
    update_size(v);
    update_size(u);

    u = find_k_node(1);
    splay(u,0);
    v = find_k_node(2);
    splay(v,u);

    tree[v].lc = v_lc;
    tree[v_lc].p = v;

    update_size(v);
    update_size(u);
}

void MFHTT(int m){//move from head to tail,m elements
    if(m == 0) return;
    int u = find_k_node(1);
    splay(u,0);
    int v = find_k_node(m + 2);
    splay(v,u);

    int v_lc = tree[v].lc;
    tree[v].lc =  0;
    update_size(v);
    update_size(u);

    v = find_k_node(tree[root].size);//右哨兵
    splay(v,0);
    u = find_k_node(tree[root].size - 1);
    splay(u,v);

    tree[u].rc  = v_lc;
    tree[v_lc].p = u;

    update_size(u);
    update_size(v);
}

void R_in_range(int l,int r){
    if(l == r) return;

    int u = find_k_node(l + 1);
    splay(u,0);
    int v = find_k_node(r + 3);
    splay(v,u);

    tree[tree[v].lc].rev_tag = (tree[tree[v].lc].rev_tag == 0) ? 1 : 0;

    update_size(v);
    update_size(u);
}

void R_op(int r){
    int current_dancer_cnt = tree[root].size - 2;
    r = r % current_dancer_cnt;

    if(r < 0) r += current_dancer_cnt;

    MFTTH(r);
}

void F_op(int i, int j){
    if(i <= j){
        R_in_range(i,j);
    }
    
    else{
        int current_dancer_cnt = tree[root].size - 2;
        // 1. 旋转：将起点 a 旋转到逻辑 0 的位置
        int shift_amt = current_dancer_cnt - i; 
        MFTTH(shift_amt);
                
        // 2. 翻转：此时区间变为连续的 [0, b + shift_amt]
        int new_b = j + shift_amt;
        R_in_range(0, new_b);
                
        // 3. 逆向旋转：复原
        MFHTT(shift_amt);
    }
}

void inorder_transverse(int x){
    if(x == 0) return;

    pushdown_rev_tag(x);

    if(tree[x].lc != 0) inorder_transverse(tree[x].lc);

    if(tree[x].key != -1){
        output_list[list_length++] = tree[x].key;
    }

    if(tree[x].rc != 0) inorder_transverse(tree[x].rc);
}

int main()
{
    int N,M;
    scanf("%d %d", &N,&M);

    creatre_tree();

    for(int i = 1;i <= M; i++ ){
        char op;
        scanf(" %c",&op);
        if(op == 'I'){
            int pos,key;
            scanf("%d %d", &key, &pos);
            I_op(key,pos);
        }
        else if(op == 'S'){
            int i,j;
            scanf("%d %d", &i, &j);
            S_op(i,j);
        }
        else if(op == 'R'){
            int r;
            scanf("%d",&r);
            R_op(r);
        }
        else{
            int i,j;
            scanf("%d %d", &i, &j);
            F_op(i,j);
        }
    }

    inorder_transverse(root);
    for(int i = 0;i < list_length;i++){
        printf("%d",output_list[i]);
        printf(" ");
    }
    return 0;
}