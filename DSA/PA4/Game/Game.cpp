#include <stdlib.h>
#include <stdio.h>
#include <climits>
// #include <algorithm>

const long long MOD = 1e9 + 7;
const int MAXM = 200005;
const int MAXN = 200005;


struct level_state{
    int level;
    long long time;//累计时间
};
level_state heap[MAXM];

void Swap(level_state &a, level_state &b){
    level_state temp = a;
    a = b;
    b = temp;
}
/*最小堆类的定义*/
/**
 * 最小堆类，用于实现优先队列功能
 * 主要支持插入、删除最小元素等操作
 */
class minHeap {
    private:
        int heap_size;  // 堆中当前元素的个数
    public:
        /**
         * 上浮操作，将指定位置的元素上浮到合适位置
         * @param i 需要上浮的元素在堆中的位置
         */
        void push_up(int i){
            while(i>1){
                int parent = i/2;  // 父节点位置
                // 如果当前节点值小于父节点值，则交换
                if(heap[i].time < heap[parent].time){
                    Swap(heap[i],heap[parent]);
                    i = parent;  // 继续向上比较
                }
                else{
                    break;  // 已经满足堆性质，退出循环
                }
            }
        }
        /**
         * 下沉操作，将指定位置的元素下沉到合适位置
         * @param i 需要下沉的元素在堆中的位置
         */
        void push_down(int i){
            while(true){
                int lc = 2*i;    // 左子节点位置
                int rc = 2*i+1;  // 右子节点位置
                int min_child = i;  // 记录最小子节点的位置
                // 找出子节点中的最小值
                if(lc <= heap_size && heap[lc].time < heap[min_child].time){
                    min_child = lc;
                }
                if(rc <= heap_size && heap[rc].time < heap[min_child].time){
                    min_child = rc;
                }
                // 如果当前节点不是最小值，则交换并继续下沉
                if(min_child != i){
                    Swap(heap[i],heap[min_child]);
                    i = min_child;
                }
                else{
                    break;  // 已经满足堆性质，退出循环
                }
            }
        }
        /**
         * 向堆中插入新元素
         * @param x 要插入的元素
         */
        void push(level_state x){
            heap[++heap_size] = x;  // 将新元素放在堆末尾
            push_up(heap_size);     // 上浮到合适位置
        }
        /**
         * 弹出堆顶元素（最小值）
         * @return 堆顶元素（最小值）
         */
        level_state pop(){
            level_state min = heap[1];  // 保存堆顶元素
            heap[1] = heap[heap_size--]; // 将最后一个元素移到堆顶
            push_down(1);  // 下沉到合适位置
            return min;
        }
        /**
         * 判断堆是否为空
         * @return 堆为空返回true，否则返回false
         */
        bool is_empty(){
            return (heap_size == 0);
        }
};
/*最小堆类的实现*/

//邻接表的实现
struct Edge {
    int to_node;
    int next_edge;
};//存储该边指向的节点和下一条边的索引
Edge edge[MAXM];
int head_node[MAXN];//存储每个节点的第一条边的索引
int edge_count = 0;//当前的边数

/**
 * 添加边的函数
 * @param from_node 起始节点的编号
 * @param to_node 目标节点的编号
 */
void add_edge(int from_node, int to_node) {
    edge_count++;//从1开始计数  // 边计数器自增，确保边的编号从1开始
    edge[edge_count].to_node = to_node; // 将当前边的目标节点设置为传入的to_node
    edge[edge_count].next_edge = head_node[from_node]; // 将当前边的下一条边指向起始节点原来的第一条边
    head_node[from_node] = edge_count; // 更新起始节点的头指针，使其指向当前新添加的边
};

int N,M;
long long T[MAXN];//存储每个节点的T值
long long MIN_T[MAXN];//存储到达每个节点的最小T值
long long count[MAXN];//存储到达每个节点的最小时间的方案数

/**
 * 使用Dijkstra算法计算从起点到各节点的最短时间和方案数
 * 采用优先队列（最小堆）优化算法效率
 */
void Dijkstra(){
    // 初始化每个节点的最小T值为无穷大，方案数为0
    for(int i=1;i<=N;i++){
        MIN_T[i] = LLONG_MAX;//初始化每个节点的最小T值为无穷大
        count[i] = 0;//初始化每个节点的方案数为0
    }
    // 设置起点节点的最小T值和方案数
    MIN_T[1] = T[1];//起点节点的最小T值为0
    count[1] = 1;//起点节点的方案数为1

    // 创建最小堆并加入起点状态
    minHeap heap;
    level_state start;
    start.level = 1;
    start.time = T[1];
    heap.push(start);
    // 使用优先队列进行Dijkstra算法
    while(!heap.is_empty()){
        // 取出当前时间最小的节点状态
        level_state current = heap.pop();
        int current_level = current.level;
        long long current_time = current.time;
        // 如果当前时间大于已知的最小时间，跳过
        if(current_time > MIN_T[current_level]){
            continue;
        }
        // 遍历当前节点的所有邻接节点
        for(int i=head_node[current_level];i!=0;i=edge[i].next_edge){
            int next_level = edge[i].to_node;
            long long next_level_time = current_time + T[next_level];
            // 发现更短路径
            if(next_level_time < MIN_T[next_level]){
                MIN_T[next_level] = next_level_time;
                count[next_level] = count[current_level];
                level_state next;
                next.level = next_level;
                next.time = next_level_time;
                heap.push(next);
            }
            // 发现相同长度的路径
            else if(next_level_time == MIN_T[next_level]){
                count[next_level] += count[current_level];
                count[next_level] %= MOD;
            }
            // 路径更长，跳过
            else{
                continue;
            }
        }
    }
}

int main(){
    // 读取节点数N和边数M
    scanf("%d%d",&N,&M);
    // 读取每个节点的权值T[i]
    for(int i=1;i<=N;i++){
        scanf("%lld",&T[i]);
    }
    // 读取M条边，构建无向图
    for(int i=1;i<=M;i++){
        int from_node,to_node;
        scanf("%d%d",&from_node,&to_node);
        add_edge(from_node,to_node);      // 添加正向边
        add_edge(to_node,from_node);//无向边要add两次
    }
    Dijkstra();
    printf("%lld\n",MIN_T[N]);
    printf("%lld\n",count[N]);
    return 0;
}