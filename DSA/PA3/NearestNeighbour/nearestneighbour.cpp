#include <cstdio>
#include <climits>
typedef long long ll;

//高维向量结构体
struct vec{
    int dim;//维度
    int val[6];//每个维度上的值
};
//kd树节点结构体
struct kdt_node{
    vec v;//存储向量
    int dev_dim;//分割维度
    kdt_node *lc,*rc;//左右子树
};

typedef struct kdt_node kdn;

vec vec_set[100005];//向量数组，且dim(v) <= 5
vec query[200005];//查询向量数组



//计算距离的函数
ll cal_dis(vec a,vec b){
    ll sum = 0;
    for(int i=1;i<=a.dim;i++){
        sum += (ll)(a.val[i]-b.val[i])*(ll)(a.val[i]-b.val[i]);
    }
    return sum;
}
//交换函数，用于分割
void swap_vec(vec &a,vec &b){
    vec tmp = a;
    a = b;
    b = tmp;
}
//分割函数，用于快速选择
int devide(vec *V,int l,int r,int dev_dim){//dev_dim为分割维度
    vec pivot = V[r];//选取右端点作为基准
    int i = l;
    for(int j=l;j<r;j++){
        if(V[j].val[dev_dim] <= pivot.val[dev_dim]){
            swap_vec(V[i],V[j]);
            i++;
        }
    }
    swap_vec(V[i],V[r]);
    return i;
}
//快速选择，寻找第k小的元素
void quick_select(vec *V,int l,int r,int k,int dev_dim){//dev_dim为分割维度
    if(l>=r) return;//递归基
    int pivot = devide(V,l,r,dev_dim);
    if(pivot == k) return;
    else if(pivot > k) quick_select(V,l,pivot-1,k,dev_dim);
    else quick_select(V,pivot+1,r,k,dev_dim);
}


//寻找中位数，切割需要的函数
void find_mid_vec(vec *V,int l,int r,int dev_dim){
    quick_select(V,l,r,(l+r)/2,dev_dim);//调用快速选择
}

//构建kd树
kdn* build_kd_tree(vec* V,int l,int r,int depth,int dim){//depth为当前深度，与切割的维度相关
    if(l>r) return nullptr;
    int mid = (l+r)/2;
    int dev_dim = depth%dim + 1;//分割维度
    find_mid_vec(V,l,r,dev_dim);//寻找中位数

    kdn *root = new kdn;//构造根节点

    //初始化root
    root->v = V[mid];
    root->dev_dim = dev_dim;

    root->lc = nullptr;
    root->rc = nullptr;

    //递归构造
    depth++;
    root->lc = build_kd_tree(V,l,mid - 1,depth,dim);//递归构建左子树
    root->rc = build_kd_tree(V,mid + 1,r,depth,dim);//递归构建右子树

    return root;
}

void find_nearest_neighbour(kdn* node,vec query,ll& min_dis){
    if(node == nullptr) return;
    //更新最小距离
    ll cur_dis = cal_dis(node->v,query);
    if(cur_dis < min_dis){
        min_dis = cur_dis;
    }

    int dev_dim = node->dev_dim;
    //剪枝
    kdn *near_child = (query.val[dev_dim] < node->v.val[dev_dim]) ? node->lc : node->rc;
    kdn *far_child = (query.val[dev_dim] < node->v.val[dev_dim]) ? node->rc : node->lc;
    find_nearest_neighbour(near_child,query,min_dis);//递归寻找左子树


    /*下述代码询问gemini*/
    ll dis_ = (ll)query.val[dev_dim] - (ll)node->v.val[dev_dim];//无所谓正负
    ll dis_sq = dis_*dis_;//当前节点到某个超平面的距离的平方
    if(dis_sq < min_dis){//如果当前节点到超平面的距离的平方小于最小距离，则递归寻找右子树
        find_nearest_neighbour(far_child,query,min_dis);
    }
    /*上述代码询问gemini*/
}

void delete_kd_tree(kdn* root){
    if(root == nullptr) return;
    //递归删除左右子树
    delete_kd_tree(root->lc);
    delete_kd_tree(root->rc);
    delete root;
}
int main()
{
    int dim;//维数，表示向量的维度
    int n;//向量总数，表示待查询的向量集合的大小
    scanf("%d %d",&dim,&n); // 输入维数和向量总数
    // 循环读取n个向量，每个向量有dim个维度
    for(int i=1;i<=n;i++){
        for(int j=1;j<=dim;j++){
            scanf("%d",&vec_set[i].val[j]); // 读取向量的每个维度值
            vec_set[i].dim = dim; // 设置向量的维度
        }
    }
    int q; // 查询向量数量
    scanf("%d",&q); // 输入查询向量数量
    // 循环读取q个查询向量，每个向量有dim个维度
    for(int i=1;i<=q;i++){
        for(int j=1;j<=dim;j++){
            scanf("%d",&query[i].val[j]); // 读取查询向量的每个维度值
        }
    }

    kdn* root = build_kd_tree(vec_set,1,n,0,dim);//构建kd树

    for(int i=1;i<=q;i++){
        ll min_dis = LLONG_MAX;
        find_nearest_neighbour(root,query[i],min_dis);//寻找最近邻
        printf("%lld",min_dis);
        if(i != q) printf("\n");
    }
    delete_kd_tree(root);//删除kd树
    return 0;
}