#include <cstdio>

// Splay树类定义 (数组模拟)
class SplayTree {
private:
    int size;  // 当前树中已使用的节点数量
    int root;  // 根节点在数组中的下标，0表示空树
public:
    // 树节点结构定义
    struct Node{
        int lc,rc;  // 左右子节点在数组中的下标
        int pa;     // 父节点在数组中的下标
        int key;    // 节点存储的关键字

        Node():lc(0),rc(0),pa(0),key(0){}
    };

    Node* nodes;  // 静态数组存储所有节点

    // 创建一个新节点
    int createNode(int key,int parent){
        size++;
        nodes[size].key = key;      // 关键字
        nodes[size].pa = parent;    // 父节点
        nodes[size].lc = 0;         // 左子节点
        nodes[size].rc = 0;         // 右子节点
        return size;                // 返回节点编号
    }

    // 构造函数：初始化Splay树
    SplayTree(int n):size(0),root(0){
        nodes = new Node[n+10]; // 预分配空间
    }

    // 析构函数：释放内存
    ~SplayTree(){
        delete[] nodes;
    }

    // 旋转操作：将节点 x 向上旋转一层
    void rotate(int x){
        int pa = nodes[x].pa;
        int gpa = nodes[pa].pa;
        
        // 判断 x 是 pa 的左孩子还是右孩子
        bool isRC = (nodes[pa].rc == x);
        // 获取 x 的对应子节点（如果要右旋，取 x 的右孩子；如果要左旋，取 x 的左孩子）
        int b = isRC ? nodes[x].lc : nodes[x].rc;
        
        // 1. 处理爷爷节点 (gpa) 与 x 的关系
        if(gpa != 0){
            bool isRC2 = (nodes[gpa].rc == pa);
            if(isRC2){
                nodes[gpa].rc = x;
            }
            else{
                nodes[gpa].lc = x;
            }
        }
        
        // 2. 更新 x 和 pa 的父子关系
        nodes[x].pa = gpa;
        nodes[pa].pa = x;
        
        // 3. 处理 x 的子节点 b 过继给 pa
        if(b != 0){
            nodes[b].pa = pa;
        }
        
        // 4. 更新 pa 的子节点和 x 的子节点
        if(isRC){ // x 是右孩子，进行左旋
            nodes[x].lc = pa;
            nodes[pa].rc = b;
        }else{    // x 是左孩子，进行右旋
            nodes[x].rc = pa;
            nodes[pa].lc = b;
        }
    }

    // Splay操作：将节点 x 旋转到根位置
    void splay(int x){
        // 当节点x不是根节点时，继续循环
        while (nodes[x].pa != 0){
            int pa = nodes[x].pa;        // 父节点
            int gpa = nodes[pa].pa;      // 爷爷节点
            
            if(gpa != 0){
                // 判断是一字型 (Zig-Zig / Zag-Zag) 还是之字型 (Zig-Zag / Zag-Zig)
                // isSame 为 true 表示一字型 (LL 或 RR)
                bool isSame = (nodes[gpa].lc == pa) == (nodes[pa].lc == x);
                if(isSame){
                    // 一字型：先旋父节点，再旋自己
                    rotate(pa);
                }else{
                    // 之字型：旋两次自己
                    rotate(x);
                }
            }
            // 最后旋一次自己（如果只剩一层）或者配合上面完成双旋
            rotate(x);
        }
        // 更新根节点信息
        root = x;
    }

    // 在树中插入一个值
    void insert(int key){
        // 如果树为空，直接创建根节点
        if(root == 0){
            root = createNode(key,0);
            return;
        }
        int currentNode = root,parentNode = 0;
        
        // 遍历树找到插入位置
        while(currentNode != 0){
            parentNode = currentNode;
            // 如果键值已存在，将对应节点伸展到根并返回（不重复插入）
            if(key == nodes[currentNode].key){
                splay(currentNode);
                return;
            }
            if(key < nodes[currentNode].key){
                if(nodes[currentNode].lc == 0) break;
                currentNode = nodes[currentNode].lc;
            }else{
                if(nodes[currentNode].rc == 0) break;
                currentNode = nodes[currentNode].rc;
            }
        }
        
        // 创建新节点并连接到父节点
        int x = createNode(key,parentNode);
        if(key < nodes[parentNode].key){
            nodes[parentNode].lc = x;
        }else{
            nodes[parentNode].rc = x;
        }
        
        // 将新插入的节点 Splay 到树根，保持平衡性
        splay(x);
    }

    // 查找指定 key 的节点（仅内部辅助或用于 remove）
    int find(int key){
        int currentNode = root;
        while(currentNode != 0){
            if(key == nodes[currentNode].key){
                // 找到了，将其 Splay 到根，利用局部性原理优化后续访问
                splay(currentNode);
                return currentNode;
            }
            if(key < nodes[currentNode].key){
                currentNode = nodes[currentNode].lc;
            }else{
                currentNode = nodes[currentNode].rc;
            }
        }
        return 0; // 未找到
    }

    // 查找前驱（小于等于 key 的最大值）
    int findPre(int key){
        int currentNode = root;
        int res = 0; // 记录候选节点
        
        while(currentNode != 0){
            if(nodes[currentNode].key <= key){
                // 当前值 <= key，可能是前驱，记录并在右子树找更大的
                res = currentNode;
                currentNode = nodes[currentNode].rc;
            }else{
                // 当前值 > key，不符合，去左子树找
                currentNode = nodes[currentNode].lc;
            }
        }
        
        if(res){
            // 找到了，将其 Splay 到根
            splay(res);
            return nodes[res].key; 
        }
        return -1; // 没找到
    }

    // 从树中删除一个值
    void remove(int key){
        // 首先查找目标节点，find操作会将目标节点旋转到根
        int target = find(key);
        // 如果未找到目标节点（返回值为0，或者根节点不是 key），则直接返回
        if(target == 0) return;
        
        // 此时 target 已经在根位置
        // 获取左右子树
        int lc = nodes[target].lc;
        int rc = nodes[target].rc;
        
        // 情况 1: 如果没有左子树
        if(!lc){
            // 直接将右子树提升为根
            root = rc;
            if(rc != 0){
                nodes[rc].pa = 0;
            }
            return;
        }
        
        // 情况 2: 有左子树
        // 先切断左子树与 target 的联系
        nodes[lc].pa = 0;
        int pre = lc;
        
        // 在左子树中找到最大的节点（即 target 的直接前驱）
        // 也就是左子树的最右节点
        while(nodes[pre].rc != 0){
            pre = nodes[pre].rc;
        }
        
        // 将前驱节点 Splay 到左子树的根部（成为新的根）
        splay(pre);
        
        // 此时 pre 是新的根，且 pre 右孩子为空（因为它是最大的）
        // 将原 target 的右子树接在 pre 的右边
        nodes[pre].rc = rc;
        if(rc != 0){
            nodes[rc].pa = pre;
        }
        
        // 更新根节点
        root = pre;
    }
};

int main(){
    int n;
    if(scanf("%d",&n) != 1) return 0;
    
    // 初始化 Splay 树
    SplayTree ST(n);
    
    for(int i=0;i<n;i++){
        char op;
        int x;
        // 处理逻辑操作
        scanf(" %c %d",&op,&x);
        if(op == 'A'){
            ST.insert(x); // 插入操作
        }
        else if(op == 'B'){
            ST.remove(x); // 删除操作
        }
        else{
            // 查找前驱操作
            int res = ST.findPre(x);
            printf("%d\n",res);
        }
    }
    return 0;
}