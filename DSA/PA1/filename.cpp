#include <cstdio>
#include <cmath>

char A[501001];
char B[501001];
int dp[500101] = {0};
int pre_max[201] = {0};
int main()
{
    int m,n,k;
    scanf("%d%d%d",&m,&n,&k);
    for(int i=0;i<m;i++){
        scanf(" %c",&A[i]);
    }
    for(int i=0;i<n;i++){
        scanf(" %c",&B[i]);
    }

    for(int i=0;i<=m-1;i++){
        int sub = (i-k >= 0) ? (i-k) : 0;
        int top = (i+k < n) ? (i+k) : (n-1);
        for(int j = sub;j<=top;j++){
            if((B[j] == A[i])){
                dp[j] = pre_max[j-i+k] + 1;
            }
            else{
                dp[j] = (dp[j-1] > dp[j]) ? dp[j-1] : dp[j];
            }
            pre_max[j-i+k] = dp[j];
        }
    }
    int ans = m + n - 2 * dp[n-1];
    if(ans > k){
        printf("%d\n",-1);
    }
    else{
        printf("%d\n",ans);
    }
    return 0;
}
