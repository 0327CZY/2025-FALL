#include <cstring>
#include <iostream>
#include <vector>

/**
 * 构建 KMP 算法的 next 表
 * @param P 模式串 (Pattern)
 * @param next 存储 next 值的数组，调用前需分配好空间，大小至少为 strlen(P)
 */
void buildNext(const char* P, int* next) {
    int m = strlen(P);
    int j = 0;          // 主指针，遍历 P
    int t = next[0] = -1; // t 是 "影子" 指针，指向当前的最长公共前后缀长度

    while (j < m - 1) {
        if (t < 0 || P[j] == P[t]) {
            j++; 
            t++;
            // next[j] = t; // 未优化的版本：直接记录最长公共前后缀长度
            
            // 优化版本：
            // 如果 P[j] == P[t]，那么在 j 处失配必然也在 t 处失配，
            // 所以可以直接跳过 t，使用 next[t]
            if (P[j] != P[t]) {
                next[j] = t;
            } else {
                next[j] = next[t];
            }
        } else {
            // 失配，t 回退到上一层候选项
            t = next[t];
        }
    }
}

// 简单的测试主函数
int main() {
    const char* pattern = "ababaa";
    int m = strlen(pattern);
    int* next = new int[m];

    buildNext(pattern, next);

    std::cout << "Pattern: " << pattern << std::endl;
    std::cout << "Next table: ";
    for (int i = 0; i < m; i++) {
        std::cout << next[i] << " ";
    }
    std::cout << std::endl;

    delete[] next;
    return 0;
}
