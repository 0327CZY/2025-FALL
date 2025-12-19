#include <stdio.h>
#include <algorithm>
#include <climits>

long long val_1[41];
long long val_2[41];
long long value_list_left[1050000];
long long value_list_right[1050000];
long long list_index_1 = 0;
long long list_index_2 = 0;

void QuickSort(long long arr[], long long left, long long right){
    if(left >= right) return;
    long long i = left, j = right;
    long long pivot = arr[left];
    while(i < j){
        while(i < j && arr[j] >= pivot) j--;
        if(i < j) arr[i++] = arr[j];
        while(i < j && arr[i] <= pivot) i++;
        if(i < j) arr[j--] = arr[i];
    }
    arr[i] = pivot;
    QuickSort(arr, left, i - 1);
    QuickSort(arr, i + 1, right);
}
void generate_list_1(int index_val, int end, long long current_val) {
    if (index_val == end) {
        value_list_left[list_index_1++] = current_val;
        return;
    }
    generate_list_1(index_val + 1, end, current_val + val_1[index_val]);
    generate_list_1(index_val + 1, end, current_val + val_2[index_val]);
}
void generate_list_2(int index_val, int end, long long current_val) {
    if (index_val == end) {
        value_list_right[list_index_2++] = current_val;
        return;
    }
    generate_list_2(index_val + 1, end, current_val + val_1[index_val]);
    generate_list_2(index_val + 1, end, current_val + val_2[index_val]);
}

int main() {
    int n;
    long long P;
    scanf("%d%lld", &n, &P);
    for (int i = 0; i < n; i++) {
        scanf("%lld%lld", &val_1[i], &val_2[i]);
    }
    int n_1 = n / 2;
    int n_2 = n - n_1;
    generate_list_1(0, n_1, 0);//生成前半部分的所有价值列表
    generate_list_2(n_1, n, 0);//生成后半部分的所有价值列表
    QuickSort(value_list_left, 0, list_index_1 - 1);
    QuickSort(value_list_right, 0, list_index_2 - 1);//注意index是最后一个元素下标再加一

    long long ans = 0;
    for (int i = 0; i < list_index_1; i++) {
        long long remain = P - value_list_left[i];//剩余的预算
        // 二分查找 value_list_right 中 <= remain 的最大下标
        int l = 0, r = list_index_2 - 1, pos = -1;
        while (l <= r) {
            int mid = (l + r) / 2;
            if (value_list_right[mid] <= remain) {
                pos = mid;
                l = mid + 1;
            } else {
                r = mid - 1;
            }
        }
        ans += (pos + 1);//pos是下标，pos+1代表对于这个i,remain能匹配j的个数。
    }
    printf("%lld\n", ans);
}