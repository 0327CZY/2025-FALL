#include <iostream>
#include <cstdio>

// 求最大值
int Max(int a,int b){
    return a>b ? a : b;
}


// AVL树类定义(数组模拟)
class AVL{
public:
    // 树节点结构定义
    struct Node{
        int lc,rc; // 左孩子(lc)和右孩子(rc)在 nodes 数组中的下标，0表示空
        int key;   // 节点存储的关键字值
        int h;     // 节点的高度，用于平衡计算

        // 节点构造函数
        Node(int key = 0){
            this->key = key;
            lc = rc = 0;
            h = 1; // 新节点初始高度为1(叶子节点)
        }
    };
    Node* nodes; // 静态数组存储所有节点
    int size;    // 当前树中已使用的节点数量（也是数组当前的分配指针）
    int root;    // 根节点在数组中的下标，0表示空树

    // 构造函数：初始化AVL树
    AVL(int capcity){
        nodes = new Node[capcity + 10]; // 多分配一些空间防止溢出
        size = 0;
        root = 0;
    }

    // 析构函数：释放内存
    ~AVL(){
        delete[] nodes;
    }

    // 在树中插入一个值
    void insert(int key){
        root = insert(root,key);
    }

    // 在树中删除一个值
    void remove(int key){
        root = remove(root,key);
    }

    // 查找前驱（小于等于 key 的最大值）
    int findPredecessor(int key){
        int currentNode = root;
        int res = -1; // 记录当前找到的最佳答案
        while(currentNode != 0){
            // 如果当前节点值 <= key，它可能是前驱，记录下来并尝试往右找更大的
            if(nodes[currentNode].key <= key){
                res = nodes[currentNode].key;
                currentNode = nodes[currentNode].rc;
            }else{
                // 如果当前节点值 > key，不符合条件，往左找更小的
                currentNode = nodes[currentNode].lc;
            }
        }
        return res;
    }

private:
    // 创建一个新节点
    int createNode(int key){
        nodes[++size].key = key;
        nodes[size].lc = nodes[size].rc = 0;
        nodes[size].h = 1; // 新节点的高度为1
        return size;
    }

    // 获取节点高度
    int getHeight(int x){
        return x ? nodes[x].h : 0; // 如果节点为空，则返回0
    }

    // 计算节点的平衡因子 (左子树高度 - 右子树高度)
    int getBalanceFactor(int x){
        return getHeight(nodes[x].lc) - getHeight(nodes[x].rc);
    }

    // 更新节点的高度
    void updateHeight(int x){
        nodes[x].h = Max(getHeight(nodes[x].lc),getHeight(nodes[x].rc)) + 1;
    }


    // 右旋操作 (Zig)
    int zig(int x){
        int y = nodes[x].lc;   // y 是 x 的左孩子，将成为新根
        int z = nodes[y].rc;   // z 是 y 的右孩子
        
        nodes[y].rc = x;       // x 变成 y 的右孩子
        nodes[x].lc = z;       // z 变成 x 的左孩子
        
        // 必须先更新子节点(x)的高度，再更新父节点(y)的高度
        updateHeight(x);
        updateHeight(y);
        return y;
    }

    // 左旋操作 (Zag)
    int zag(int x){
        int y = nodes[x].rc;   // y 是 x 的右孩子，将成为新根
        int z = nodes[y].lc;   // z 是 y 的左孩子
        
        nodes[y].lc = x;       // x 变成 y 的左孩子
        nodes[x].rc = z;       // z 变成 x 的右孩子
        
        // 必须先更新子节点(x)的高度，再更新父节点(y)的高度
        updateHeight(x);
        updateHeight(y);
        return y;
    }


    // 重新平衡以 x 为根的子树
    int rebalance(int x){
        int bf = getBalanceFactor(x);
        // 左子树过高 (Left heavy)
        if(bf > 1){
            // 如果左孩子的右子树更高，则是 Left-Right (LR) 情况
            // 需要先对左孩子进行左旋，转化为 Left-Left (LL) 情况
            if(getBalanceFactor(nodes[x].lc) < 0){
                nodes[x].lc = zag(nodes[x].lc);
            }
            // 对当前节点进行右旋处理 LL 情况
            return zig(x);
        }
        // 右子树过高 (Right heavy)
        if(bf < -1){
            // 如果右孩子的左子树更高，则是 Right-Left (RL) 情况
            // 需要先对右孩子进行右旋，转化为 Right-Right (RR) 情况
            if(getBalanceFactor(nodes[x].rc) > 0){
                nodes[x].rc = zig(nodes[x].rc);
            }
            // 对当前节点进行左旋处理 RR 情况
            return zag(x);
        }
        return x;
    }

    // 递归插入函数
    int insert(int x,int key){
        // 递归基：如果到达空位置，创建新节点
        if(!x) return createNode(key);
        
        if(key < nodes[x].key){
            nodes[x].lc = insert(nodes[x].lc,key);
        }else{
            nodes[x].rc = insert(nodes[x].rc,key);
        }
        
        // 回溯过程中：更新当前节点高度
        updateHeight(x);
        // 检查并维护平衡性质
        return rebalance(x);
    }

    // 查找子树中的最小值节点（用于删除时寻找后继）
    int findMin(int x){
        // 一直向左走，直到没有左孩子
        return x ? (nodes[x].lc ? findMin(nodes[x].lc) : x) : 0;
    }

    // 递归删除函数
    int remove(int x,int key){
        if(!x) return 0; // 空树，直接返回0
        
        if(key < nodes[x].key){
            // 在左子树中删除
            nodes[x].lc = remove(nodes[x].lc,key);
        }
        else if(key > nodes[x].key){
            // 在右子树中删除
            nodes[x].rc = remove(nodes[x].rc,key);
        }
        else{
            // 找到目标节点，准备删除
            // 情况1: 只有一个子节点或没有子节点
            if(!nodes[x].lc || !nodes[x].rc){
                // 如果左为空，就用右孩子顶替；如果右为空，用左孩子顶替
                x = nodes[x].lc ? nodes[x].lc : nodes[x].rc;
            }else{
                // 情况2: 有两个子节点
                // 寻找右子树中的最小值（后继节点）
                int x_succ = findMin(nodes[x].rc);
                // 用后继节点的值覆盖当前节点
                nodes[x].key = nodes[x_succ].key;
                // 在右子树中递归删除那个后继节点
                nodes[x].rc = remove(nodes[x].rc,nodes[x_succ].key);
            }
        }
        
        if(!x) return 0; // 如果删除后变为空树，直接返回
        
        // 更新高度并平衡
        updateHeight(x);
        return rebalance(x);
    }
};

int main(){
    int n;
    if(scanf("%d",&n) != 1) return 0;

    // 初始化 AVL 树，预分配 n 个节点的空间
    AVL tree(n);

    for(int i = 0;i < n;++i){
        char op;
        int x;
        // 处理逻辑操作
        scanf(" %c %d",&op,&x);
        if(op == 'A'){
            tree.insert(x); // 插入操作
        }else if(op == 'B'){
            tree.remove(x); // 删除操作
        }else if(op == 'C'){
            // 查询前驱操作
            int res = tree.findPredecessor(x);
            printf("%d\n",res);
        }
    }
    return 0;
}