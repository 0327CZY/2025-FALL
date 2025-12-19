#include <iostream>
#include <cstdio>
#include <chrono>

long long matrix[2005][2005];
long long presum[2005][2005];
int main()
{

    int n,m,q;
    scanf("%d%d",&n,&m);
    for(int i=1;i<=n;i++){
        for(int j=1;j<=m;j++){
            scanf("%lld",&matrix[i][j]);
        }
    }
    //presum[0][0] = 0;//presum[i][j]表示从(1,1)到(i,j)的矩阵和
    auto start = std::chrono::high_resolution_clock::now();
    for(int i=1;i<=n;i++){
        presum[i][0] = 0;
        presum[0][i] = 0;
        for(int j=1;j<=m;j++){
            presum[i][j] = presum[i-1][j] + presum[i][j-1] - presum[i-1][j-1] + matrix[i][j];
        }
    }
    scanf("%d",&q);
    long long sum = 0;//此处使用AIGC工具进行调试
    for(int i=0;i<q;i++){
        int x,y,a,b;
        scanf("%d%d%d%d",&x,&y,&a,&b);
        sum = presum[a+x-1][b+y-1] - presum[a+x-1][y-1] - presum[x-1][b+y-1] + presum[x-1][y-1];
        printf("%lld\n",sum);
        sum = 0;//清零
    }
    auto end = std::chrono::high_resolution_clock::now();
    std::chrono::duration<double> elapsed = end - start;
    printf("Elapsed time: %f seconds\n", elapsed.count());
    return 0;
}