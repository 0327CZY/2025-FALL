#include <cstdio>

//数模约定
const int MAXM = 500005;
const int MAXN = 500005;

struct SplayTreeNode{
    int lc,rc;//children
    int p;//parent
    int size;
    int key;//index of dancers
    int rev_tag;//翻转标签
};

using STN = SplayTreeNode;

STN tree[MAXN];
int root;//根节点索引
int current_node_cnt;//目前节点总数

int output_list[MAXN];
int list_length;

inline void update_size(int u){ //更行节点的子树大小
    if(u == 0){
        return;
    }
    tree[u].size = 1;//本身也要计
    if(tree[u].lc) tree[u].size += tree[tree[u].lc].size;//左子树大小
    if(tree[u].rc) tree[u].size += tree[tree[u].rc].size;//右子树大小
}

int create_new_node(int key){//创建新节点
    int x = ++current_node_cnt;//总数加一
    //更新新节点相关信息
    tree[x].lc = tree[x].rc = 0;
    tree[x].p = 0;
    tree[x].size = 1;
    tree[x].key = key;
    //返回节点在节点池中的索引
    return x;
}

void pushdown_rev_tag(int x){//下推翻转标记
    if(x && tree[x].rev_tag){
        tree[x].rev_tag = 0;//先清零翻转标记
        //交换左右子树，完成翻转
        int tmp = tree[x].lc;
        tree[x].lc = tree[x].rc;
        tree[x].rc = tmp;

        //下推标记下传，与子树的翻转标记异或
        if(tree[x].lc){
            tree[tree[x].lc].rev_tag = (tree[tree[x].lc].rev_tag == 0) ? 1 : 0;
        }
        if(tree[x].rc){
            tree[tree[x].rc].rev_tag = (tree[tree[x].rc].rev_tag == 0) ? 1 : 0;
        }
    }
}
inline void rotate(int x){//旋转操作
    int pa = tree[x].p;//父节点
    int gpa = tree[pa].p;//祖父节点(或者学分绩)
    
    if(gpa){//不是根节点
        if(pa == tree[gpa].lc){//父节点是祖父节点的左子树
            tree[gpa].lc = x;//
        }
        else{//父节点是祖父节点的右子树
            tree[gpa].rc = x;
        }
    }
    tree[x].p = gpa;//更新x

    bool x_is_lc = (x == tree[pa].lc);//x是否是左孩子

    //更新x与pa的相关信息，完成旋转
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

    //自下而上更新子树大小
    update_size(pa);
    update_size(x);
    update_size(gpa);
}

/*此处新添加了target_pos参考了gemini的建议*/
void splay(int x,int target_pos){//伸展操作，将x伸展到target_pos的位置
    while(tree[x].p != target_pos){//直到目标位置才停止
        int pa = tree[x].p;
        int gpa = tree[pa].p;

        if(gpa != target_pos){
            bool pa_is_lc = (pa == tree[gpa].lc);
            bool x_is_lc  = (x  == tree[pa].lc);

            if(pa_is_lc == x_is_lc){
                rotate(pa);//zig-zig or zag-zag
            }
            else{
                rotate(x);//zig-zag or zag-zig
            }
        }
        rotate(x);
    }

    //如果目标位置是0，则更新根节点
    if(target_pos == 0){
        root = x;
    }
}

void creatre_tree(){//创建树
    current_node_cnt = 0;//节点总数初始化
    root = create_new_node(-1);//创建根节点，左哨兵 
    int right_guard = create_new_node(-1);//创建右哨兵
    tree[root].rc = right_guard;//右哨兵作为根的右节点
    tree[right_guard].p = root;

    //更新相关信息
    update_size(right_guard);
    update_size(root);
}

int find_k_node(int k){//寻找树中第k个节点，中序遍历
    int x = root;//寻找起点
    while(1){
        pushdown_rev_tag(x);//再寻找前，要下推反转标记，因为如果存在反转的情况，树的节点顺序会改变
        int lc_size = (tree[x].lc) ? tree[tree[x].lc].size : 0;//左子树大小
        if(k <= lc_size){
            x = tree[x].lc;//递归寻找左子树 
        }
        else if( k == lc_size+1){
            return x;//命中
        }
        else{
            k -= lc_size;
            k--;
            x = tree[x].rc;//递归寻找右子树
        }
    }
}
/*
以下是题目要求操作：
I_op,R_op,S_op,F_op
*/

void I_op(int key,int pos){//i操作
    int u = find_k_node(pos + 1);//找到插入位置前一个节点
    splay(u,0);//将u伸展到根节点
    int v = find_k_node(pos + 2);//找到插入位置后一个节点
    splay(v,u);//将v伸展到u的右子树

    //创建并更新新节点
    int x = create_new_node(key);
    tree[v].lc = x;
    tree[x].p  = v;

    //自下而上更新子树大小
    update_size(x);
    update_size(v);
    update_size(u);
}

/**
 * 执行节点交换操作，并调整树的结构
 * @param i 第一个节点的索引
 * @param j 第二个节点的索引
 */
void S_op(int i,int j){//S操作
    // 找到第i+2个节点并存储在u中
    int u = find_k_node(i + 2);
    splay(u,0); // 将u伸展到根节点
    // 找到第j+2个节点并存储在v中
    int v = find_k_node(j + 2);
    splay(v,0); // 将v伸展到根节点

    // 交换u和v节点的键值
    int tmp = tree[u].key;
    tree[u].key = tree[v].key;
    tree[v].key = tmp;

    // 将u和v伸展到根节点
    
}

//定义辅助函数完成F_op和R_op
/**
 * 将链表末尾的m个元素移动到链表头部
 * @param m 需要移动的元素个数
 */
/*以下代码由gemini提供思路*/
void MFTTH(int m){//move from tail to head,m elements
    if(m == 0) return;  // 如果m为0，直接返回，无需移动

    int total_node_cnt = current_node_cnt - 2;//减去哨兵节点
    int u = find_k_node(total_node_cnt - m + 1);//找到倒数第m个节点的前一个节点
    splay(u,0);  // 将该节点伸展到根
    int v = find_k_node(total_node_cnt + 2);//找到尾哨兵节点
    splay(v,u); //将尾哨兵节点伸展到u的右孩子

    int v_lc = tree[v].lc;//保存尾哨兵节点的左孩子（即需要移动的部分）
    tree[v].lc = 0;//断开尾哨兵节点与需要移动部分的连接
    update_size(v);//更新v节点的大小
    update_size(u);//更新u节点的大小

    u = find_k_node(1);//找到头哨兵节点
    splay(u,0);//将头哨兵节点伸展到根
    v = find_k_node(2);//找到原始链表的第一个节点
    splay(v,u);//将该节点伸展到u的右孩子

    tree[v].lc = v_lc;//将需要移动的部分连接到原始链表的第一个节点
    tree[v_lc].p = v;//更新移动部分的父节点

    update_size(v);
    update_size(u);//更新u节点的大小
}

/**
 * 将链表前m个节点移动到链表尾部
 * @param m 需要移动的节点数量
 */
/**
 * 将链表头部的m个节点移动到尾部
 * @param m 要移动的节点数量
 */
void MFHTT(int m){//move from head to tail,m elements
    if(m == 0) return;//如果要移动的节点数为0，直接返回
    //找到第1个节点并将其旋转到根位置
    int u = find_k_node(1);
    splay(u,0);
    //找到第m+2个节点（右哨兵）并将其旋转到u的右子节点
    int v = find_k_node(m + 2);
    splay(v,u);

    //保存v的左子节点（即要移动的m个节点）
    int v_lc = tree[v].lc;
    tree[v].lc =  0;//断开v的左子节点
    update_size(v);
    update_size(u);

    v = find_k_node(tree[root].size);//右哨兵
    splay(v,0);
    u = find_k_node(tree[root].size - 1);
    splay(u,v);

    tree[u].rc  = v_lc;//将要移动的节点连接到新的位置
    tree[v_lc].p = u;

    update_size(u);
    update_size(v);
}
/*以上代码由gemini提供思路*/
/**
 * 在指定范围内进行不跨越头尾的交换操作
 * @param l 范围左端点
 * @param r 范围右端点
 */
void R_in_range(int l,int r){//不跨越头尾的交换
    // 如果范围左端点和右端点相同，直接返回，无需操作
    if(l == r) return;

    // 找到第l+1个节点并进行伸展操作
    int u = find_k_node(l + 1);
    splay(u,0);
    // 找到第r+3个节点并将其伸展到u的右子树
    int v = find_k_node(r + 3);
    splay(v,u);

    // 翻转v的左子树的标记，实现区间反转
    tree[tree[v].lc].rev_tag = (tree[tree[v].lc].rev_tag == 0) ? 1 : 0;

    // 更新v和u的子树大小信息
    update_size(v);
    update_size(u);
}
/*以上代码由gemini提供思路*/

/**
 * 执行R操作，即旋转舞者队列
 * @param r 旋转的步数，正数表示顺时针旋转，负数表示逆时针旋转
 */
void R_op(int r){
    // 计算当前舞者数量（根节点的大小减去2，减去哨兵节点）
    int current_dancer_cnt = tree[root].size - 2;
    // 对旋转步数取模，确保在有效范围内
    r = r % current_dancer_cnt;

    // 处理负数旋转步数，将其转换为等效的正数旋转
    if(r < 0) r += current_dancer_cnt;

    // 执行实际旋转操作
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

/**
 * 中序遍历函数，对树进行中序遍历并将有效节点的键值存储到输出列表中
 * @param x 当前遍历的节点索引
 */
void inorder_transverse(int x){
    // 如果节点为空，直接返回
    if(x == 0) return;

    // 下传反转标记，确保当前节点的子树状态正确
    pushdown_rev_tag(x);

    // 递归遍历左子树
    if(tree[x].lc != 0) inorder_transverse(tree[x].lc);

    // 如果当前节点的键值有效（不为-1），则将其添加到输出列表中
    if(tree[x].key != -1){
        output_list[list_length++] = tree[x].key;
    }

    // 递归遍历右子树
    if(tree[x].rc != 0) inorder_transverse(tree[x].rc);
}

/* 主函数 */
int main()
{
    int N,M;  // 定义整型变量N和M
    scanf("%d %d", &N,&M);  // 读取输入的N和M值

    creatre_tree();  // 调用创建树的函数

    // 循环执行M次操作
    for(int i = 1;i <= M; i++ ){
        char op;  // 定义字符变量op用于存储操作类型
        scanf(" %c",&op);  // 读取操作类型

        // 根据不同的操作类型执行相应的函数
        if(op == 'I'){  // 插入操作
            int pos,key;  // 定义位置和键值变量
            scanf("%d %d", &key, &pos);  // 读取键值和位置
            I_op(key,pos);  // 调用插入操作的函数
        }
        else if(op == 'S'){  // 求和操作
            int i,j;  // 定义范围变量
            scanf("%d %d", &i, &j);  // 读取范围
            S_op(i,j);  // 调用求和操作的函数
        }
        else if(op == 'R'){  // 替换操作
            int r;  // 定义替换值变量
            scanf("%d",&r);  // 读取替换值
            R_op(r);  // 调用替换操作的函数
        }
        else{  // 查询操作
            int i,j;  // 定义范围变量
            scanf("%d %d", &i, &j);  // 读取范围
            F_op(i,j);  // 调用查询操作的函数
        }
    }

    // 中序遍历树并将结果输出
    inorder_transverse(root);
    // 遍历输出列表并打印结果
    for(int i = 0;i < list_length;i++){
        printf("%d",output_list[i]);
        printf(" ");
    }
    return 0;
}