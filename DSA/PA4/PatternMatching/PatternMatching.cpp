#include <cstdlib>
#include <string.h>
#include <cstdio>

//哈希常数
typedef long long ll;
const ll P1 = 131;
const ll P2 = 13331;
const ll M1 = 1e9+7; //模数
//
const int MAXM = 2005;
const int MAXN = 1005;
char T[MAXM][MAXN];
int M,N,m,n,k;
ll row_n_hashing[MAXM][MAXN];
//
ll pow_P_col[105];
ll pow_P_row[105];


/*哈希表实现*/
const int HASH_TABLE_MOD = 2000003;
const int MAX_HASH_TABLE_SIZE = 2000005;
int head[MAX_HASH_TABLE_SIZE];
int next[MAX_HASH_TABLE_SIZE];
ll  key[MAX_HASH_TABLE_SIZE];//哈希值
int cnt[MAX_HASH_TABLE_SIZE];//记录答案
int node_cnt = 0;//记录节点个数
/*哈希表实现完毕*/

/*哈希表相关函数*/
void insert_hash(ll hashing){
    int pos = hashing % HASH_TABLE_MOD;
    for(int e = head[pos];e;e = next[e]){
        if(key[e] == hashing){
            cnt[e]++;
            return;
        }
    }
    key[++node_cnt] = hashing;
    cnt[node_cnt] = 1;
    next[node_cnt] = head[pos];
    head[pos] = node_cnt;
}
int query_hash(ll hashing){
    int pos = hashing % HASH_TABLE_MOD;
    for(int e = head[pos];e;e = next[e]){
        if(key[e] == hashing){
            return cnt[e];
        }
    }
    return 0;
}
/*函数实现完毕*/
int ans[505]; //记录答案

void init_pow_P(){
    pow_P_col[0] = 1;
    pow_P_row[0] = 1;
    for(int i = 1; i <= 105; i++){
        pow_P_row[i] = pow_P_row[i-1] * P1 % M1;
        pow_P_col[i] = pow_P_col[i-1] * P2 % M1;
    }
}

/**
 * 计算二维字符数组的哈希值
 * @param P 二维字符数组，大小为105x105
 * @return 返回计算得到的哈希值
 */
int cal_P_hashing(char P[105][105]){
    // 最终的哈希值
    ll final_hash = 0;
    // 当前行计算的哈希值
    // 遍历二维数组的每一行
    for(int i = 0;i<m;i++){
        ll cur_hash = 0;
        // 遍历当前行的每一列
        for(int j=0;j<n;j++){
            // 获取当前字符的ASCII值
            ll char_val = P[i][j];
            // 使用滚动哈希计算当前行的哈希值
            cur_hash = (cur_hash * P2 + char_val) % M1;
        }
        // 将当前行的哈希值与列哈希的幂次相乘
        // pow_P_col是预计算的列哈希的幂次
        // m-i-1是为了从底部开始计算，确保不同位置的行有不同的权重
        ll tmp = (cur_hash * pow_P_row[m-i-1])%M1;
        // 将当前行的哈希值累加到最终哈希值中
        final_hash = (final_hash + tmp) % M1;
    }
    return final_hash;
}

void cal_T_row_hashing(){
    for(int i=0;i<M;i++){
        ll row_hashing = 0;
        for(int j=0;j<n;j++){
            row_hashing = (row_hashing * P2 + T[i][j]) % M1;
        }
        row_n_hashing[i][0] = row_hashing;
    }
    //滚动哈希
    for(int i=0;i<M;i++){
        ll row_hashing = 0;
        for(int j=1;j<N-n+1;j++){
            row_hashing = row_n_hashing[i][j-1];
            row_hashing = (row_hashing - (T[i][j-1] * pow_P_col[n-1]) % M1 + M1) % M1;
            row_hashing = (row_hashing * P2 + T[i][j+n-1]) % M1;
            row_n_hashing[i][j] = row_hashing;
        }
    }
}
//预处理T
void pre_T(){
    for(int j=0;j<=N-n;j++){
        ll T_two_d_hashing = 0;
        for(int i=0;i<m;i++){
            T_two_d_hashing = (T_two_d_hashing * P1 + row_n_hashing[i][j]) % M1;
        }
        insert_hash(T_two_d_hashing);
        for(int i=1;i<=M-m;i++){
            ll remove_val = (row_n_hashing[i-1][j] * pow_P_row[m-1]) % M1; // 先取模
            T_two_d_hashing = (T_two_d_hashing - remove_val + M1) % M1;
            T_two_d_hashing = (T_two_d_hashing * P1 + row_n_hashing[i+m-1][j]) % M1;
            insert_hash(T_two_d_hashing);
        }
    }
}

int match_solve(char P[105][105]){
    ll P_hashing = cal_P_hashing(P);
    int count = 0;
    for(int j=0;j<=N-n;j++){
        ll T_two_d_hashing = 0;
        for(int i=0;i<m;i++){
            ll tmp = (row_n_hashing[i][j] * pow_P_row[m-i-1]) % M1;
            T_two_d_hashing = (T_two_d_hashing + tmp) % M1;
        }
        if(T_two_d_hashing == P_hashing){
            count++;
        }
        for(int i=1;i<=M-m;i++){
            ll tmp = (row_n_hashing[i-1][j] * pow_P_row[m-1]) % M1;
            T_two_d_hashing = (T_two_d_hashing - tmp + M1) % M1;
            T_two_d_hashing = (T_two_d_hashing * P1 + row_n_hashing[i+m-1][j]) % M1;
            if(T_two_d_hashing == P_hashing){
                count++;
            }
        }
    }
    return count;
}

int main(){
    scanf("%d %d %d %d %d",&M,&N,&m,&n,&k);
    for(int i=0;i<M;i++){
        scanf("%s",T[i]);
    }
    init_pow_P();
    cal_T_row_hashing();
    pre_T();
    for(int i=0;i<k;i++){
        char P[105][105];
        for(int j=0;j<m;j++){
            scanf("%s",P[j]);
        }
        ll key = cal_P_hashing(P);
        printf("%d\n",query_hash(key));
    }
    return 0;
}