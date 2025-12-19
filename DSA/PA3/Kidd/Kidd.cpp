#include <stdio.h>
#include <stdlib.h>

typedef long long ll;

const int MAXM = 200005;//M的最大值，操作数
const int MAXK = 400005;//表示离散化后的最大端点数
//操作结构体
struct Operation{
    char op;
    int s,t;
};
Operation op_set[MAXM];//操作集

ll point_idx_after_distraction[MAXK];//离散化后的区间端点数组
//线段树节点结构体
struct SegmentTreeNode{
    long long sum;//翻牌次数
    long long lazy;//懒惰标记   
    int l_idx, r_idx;//对应的区间左端点和右端点索引
    SegmentTreeNode *lc, *rc;//左右子节点
    SegmentTreeNode():sum(0),lazy(0),l_idx(0),r_idx(0),lc(nullptr),rc(nullptr){}
};
using STN = SegmentTreeNode;
//获取区间长度
ll get_len(STN* node){
    return point_idx_after_distraction[node->r_idx + 1] - point_idx_after_distraction[node->l_idx];
}
//比较函数，用于qsort
int cmp(const void *a,const void *b){
    if(*(ll*)a < *(ll*)b) return -1;
    else if(*(ll*)a > *(ll*)b) return 1;
    else return 0;
}
//二分查找
int bin_search_idx(ll target, int cnt) {
    int l = 0, r = cnt - 1;
    while(l <= r) {
        int mid = (l + r) >> 1;
        if(point_idx_after_distraction[mid] == target) return mid;
        else if(point_idx_after_distraction[mid] < target) l = mid + 1;
        else r = mid - 1;
    }
    return -1;
}
//更新节点懒惰标记
void update_Node_lazy(STN *node){
    //如果懒惰标记为0，则不需要更新
    if(node->lazy == 0) return;
    
    if(node->l_idx != node->r_idx) {
        int mid = node->l_idx + (node->r_idx - node->l_idx) / 2;

        //创建左子节点
        if(node->lc == nullptr){
            node->lc = new STN(); 
            node->lc->l_idx = node->l_idx;
            node->lc->r_idx = mid;
        }

        //创建右子节点
        if(node->rc == nullptr){
            node->rc = new STN();
            node->rc->l_idx = mid + 1;
            node->rc->r_idx = node->r_idx;
        }
        //左子节点懒惰值和总和继承更新
        node->lc->lazy += node->lazy;
        node->lc->sum += node->lazy * get_len(node->lc);
        //右子节点懒惰值和总和继承更新
        node->rc->lazy += node->lazy;
        node->rc->sum += node->lazy * get_len(node->rc);
    }
    //更新子节点后，当前节点的懒惰标记清零
    node->lazy = 0;
}
//H操作
void H_op(STN *node, int l, int r){
    //当前区间与操作区间无交集
    if(l > point_idx_after_distraction[node->r_idx + 1] - 1 || r < point_idx_after_distraction[node->l_idx]) return;
    //当前区间被操作区间完全覆盖
    if(l <= point_idx_after_distraction[node->l_idx] && r >= point_idx_after_distraction[node->r_idx + 1] - 1){
        node->lazy++;
        node->sum += get_len(node);
        return;
    }
    //以上情况均不对

    //更新懒惰标记，若有必要创建子节点
    update_Node_lazy(node);
    
    int mid = node->l_idx + (node->r_idx - node->l_idx) / 2;
    
    //此处重复判断：若当前节点lazy值为0则在update_Node_lazy中不会创建子节点，此处再次判断防止RE
    if(node->lc == nullptr){
        node->lc = new STN(); 
        node->lc->l_idx = node->l_idx;
        node->lc->r_idx = mid;
    }
    if(node->rc == nullptr){
        node->rc = new STN();
        node->rc->l_idx = mid + 1;
        node->rc->r_idx = node->r_idx;
    }
    //递归更新子节点
    H_op(node->lc, l, r);
    H_op(node->rc, l, r);
    //回溯更新当前节点
    node->sum = node->lc->sum + node->rc->sum;
}
//Q操作
ll Q_op(STN *node, int l, int r){
    if(l > point_idx_after_distraction[node->r_idx + 1] - 1 || r < point_idx_after_distraction[node->l_idx]) return 0;//当前区间与操作区间无交集
    
    if(l <= point_idx_after_distraction[node->l_idx] && r >= point_idx_after_distraction[node->r_idx + 1] - 1){
        return node->sum;
    }//当前区间被操作区间完全覆盖
    
    update_Node_lazy(node);
    
    int mid = node->l_idx + (node->r_idx - node->l_idx) / 2;
    
    //同上
    if(node->lc == nullptr){
        node->lc = new STN(); 
        node->lc->l_idx = node->l_idx;
        node->lc->r_idx = mid;
    }
    if(node->rc == nullptr){
        node->rc = new STN();
        node->rc->l_idx = mid + 1;
        node->rc->r_idx = node->r_idx;
    }
    //递归查询子节点
    return Q_op(node->lc, l, r) + Q_op(node->rc, l, r);
}

//析构二叉树
void _delete(STN *node){
    if(!node) return;
    //递归删除子树
    _delete(node->lc);
    _delete(node->rc);
    delete node;
}

int main(){
    int n, m;  // 定义两个整型变量n和m，用于存储输入的参数
    scanf("%d %d", &n, &m);  // 读取输入的两个整数n和m
    
    // 循环读取m个操作
    for(int i = 1; i <= m; i++){
        scanf(" %c %d %d", &op_set[i].op, &op_set[i].s, &op_set[i].t);  // 读取操作类型和操作区间
    }
    
    int cnt = 0;  // 用于记录离散化后点的数量
    //下面离散化操作
    //取所有区间端点的坐标
    for(int i = 1; i <= m; i++){
        point_idx_after_distraction[cnt++] = op_set[i].s;
        point_idx_after_distraction[cnt++] = op_set[i].t + 1;
    }
    point_idx_after_distraction[cnt++] = 1;
    point_idx_after_distraction[cnt++] = n + 1;
    //排序
    qsort(point_idx_after_distraction, cnt, sizeof(ll), cmp);
    //去重
    int uniq = 0;
    if(cnt > 0){
        uniq = 1;
        for(int i = 1; i < cnt; i++){
            //如果当前坐标与前一个坐标相同，则跳过
            if(point_idx_after_distraction[i] != point_idx_after_distraction[i-1]) point_idx_after_distraction[uniq++] = point_idx_after_distraction[i];
        }
    }
    cnt = uniq - 1;//区间端点数量

    //创建根节点
    STN *root = new STN();
    root->l_idx = 0;
    root->r_idx = cnt - 1; 
    
    //H_op & Q_op操作
    for(int i = 1; i <= m; i++){
        if(op_set[i].op == 'H'){
            H_op(root, op_set[i].s, op_set[i].t);
        } else {
            printf("%lld\n", Q_op(root, op_set[i].s, op_set[i].t));
        }
    }

    //析构线段树
    _delete(root);
    return 0;
}