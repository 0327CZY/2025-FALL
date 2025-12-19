#include <cstdlib>
#include <string.h>
#include <cstdio>

// 类型定义
typedef long long ll;

// 滚动哈希参数
const ll P1 = 131;      // 行哈希基数
const ll P2 = 13331;    // 列哈希基数
const ll M1 = 1e9+7;    // 滚动哈希模数

// 数组大小限制
const int MAXM = 2005;  // T的最大行数
const int MAXN = 1005;  // T的最大列数
const int MAX_P_DIM = 105; // P的最大尺寸

// 输入变量
char T[MAXM][MAXN];
int M, N, m, n, k;
ll row_n_hashing[MAXM][MAXN]; // 存储T中每行长度为n的子串哈希

// 幂次预处理数组
ll pow_P_col[MAX_P_DIM];
ll pow_P_row[MAX_P_DIM];

// --- 手写哈希表 (替代 STL map) ---
// 哈希表大小最好是质数，且要大于 M*N (大约 2e6)
const int HASH_TAB_MOD = 2000003; 
const int MAX_NODES = 2000005; // 最多可能的子矩形数量

int head[HASH_TAB_MOD]; // 头指针数组
int next_edge[MAX_NODES]; // 链表下一节点
ll key[MAX_NODES];      // 存储滚动哈希值 (Key)
int cnt[MAX_NODES];     // 存储该哈希值出现的次数 (Value)
int tot = 0;            // 节点总数

// 插入哈希值
void insert_hash(ll val) {
    int h = (int)(val % HASH_TAB_MOD);
    // 遍历链表查找是否已存在
    for(int e = head[h]; e; e = next_edge[e]) {
        if(key[e] == val) {
            cnt[e]++;
            return;
        }
    }
    // 不存在，新建节点
    tot++;
    key[tot] = val;
    cnt[tot] = 1;
    next_edge[tot] = head[h];
    head[h] = tot;
}

// 查询哈希值出现的次数
int query_hash(ll val) {
    int h = (int)(val % HASH_TAB_MOD);
    for(int e = head[h]; e; e = next_edge[e]) {
        if(key[e] == val) {
            return cnt[e];
        }
    }
    return 0;
}
// ------------------------------

void init_pow_P(){
    pow_P_col[0] = 1;
    pow_P_row[0] = 1;
    for(int i = 1; i < MAX_P_DIM; i++){
        pow_P_row[i] = pow_P_row[i-1] * P1 % M1;
        pow_P_col[i] = pow_P_col[i-1] * P2 % M1;
    }
}

// 计算T中每一行长度为n的子串的哈希值
// 这一步和原代码基本一致，计算水平方向的滚动哈希
void cal_T_row_hashing(){
    for(int i = 0; i < M; i++){
        ll row_hashing = 0;
        // 先计算前n个字符
        for(int j = 0; j < n; j++){
            row_hashing = (row_hashing * P2 + T[i][j]) % M1;
        }
        row_n_hashing[i][0] = row_hashing;
        
        // 滚动计算剩余列
        for(int j = 1; j <= N - n; j++){
            // 移除最左边: T[i][j-1] * P2^(n-1)
            row_hashing = (row_hashing - (T[i][j-1] * pow_P_col[n-1]) % M1 + M1) % M1;
            // 加上最右边: T[i][j+n-1]
            row_hashing = (row_hashing * P2 + T[i][j+n-1]) % M1;
            row_n_hashing[i][j] = row_hashing;
        }
    }
}

// 新增函数：预处理T中所有mxn子矩形的哈希值并存入哈希表
void precompute_T_subgrids() {
    // 遍历每一列的起始位置
    for(int j = 0; j <= N - n; j++) {
        ll col_window_hash = 0;
        
        // 1. 计算该列前m行的垂直哈希 (初始窗口)
        for(int i = 0; i < m; i++) {
            // 注意：这里按照原代码逻辑，高位在低索引行 (P[0] 权重最大)
            // 所以每新加一行，之前的 hash * P1
            // 或者是 sum(row[i] * P1^(m-1-i))
            // 滚动哈希标准写法：hash = hash * P1 + new_row
            col_window_hash = (col_window_hash * P1 + row_n_hashing[i][j]) % M1;
        }
        
        // 插入第一个窗口
        insert_hash(col_window_hash);
        
        // 2. 向下滚动
        for(int i = 1; i <= M - m; i++) {
            // 移除最上面一行 (i-1)
            ll top_val = (row_n_hashing[i-1][j] * pow_P_row[m-1]) % M1;
            col_window_hash = (col_window_hash - top_val + M1) % M1;
            
            // 加上新的一行 (i+m-1)
            col_window_hash = (col_window_hash * P1 + row_n_hashing[i+m-1][j]) % M1;
            
            // 插入哈希表
            insert_hash(col_window_hash);
        }
    }
}

/**
 * 计算模式串P的哈希值
 * 优化：这里只需要计算一次，不需要像原代码那样带权求和多次
 * 逻辑必须与 precompute_T_subgrids 中的滚动逻辑完全一致：
 * 每一行先算水平哈希，然后垂直方向上：hash = hash * P1 + next_row_hash
 */
ll cal_P_hashing(char P[MAX_P_DIM][MAX_P_DIM]){
    ll final_hash = 0;
    
    for(int i = 0; i < m; i++){
        ll row_val = 0;
        // 计算当前行的水平哈希
        for(int j = 0; j < n; j++){
            row_val = (row_val * P2 + P[i][j]) % M1;
        }
        // 垂直方向滚动累加
        final_hash = (final_hash * P1 + row_val) % M1;
    }
    return final_hash;
}

int main(){
    // 优化 I/O
    scanf("%d %d %d %d %d", &M, &N, &m, &n, &k);
    for(int i = 0; i < M; i++){
        scanf("%s", T[i]);
    }
    
    init_pow_P();
    
    // 1. 计算T的水平哈希
    cal_T_row_hashing();
    
    // 2. 预处理T的所有mxn子矩形哈希，存入哈希表 (优化核心)
    precompute_T_subgrids();
    
    // 3. 处理查询
    char P[MAX_P_DIM][MAX_P_DIM];
    for(int i = 0; i < k; i++){
        for(int j = 0; j < m; j++){
            scanf("%s", P[j]);
        }
        // 计算当前模式串的哈希
        ll p_hash = cal_P_hashing(P);
        // 直接查表输出
        printf("%d\n", query_hash(p_hash));
    }
    
    return 0;
}