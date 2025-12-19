#include <iostream>
#include <vector>
#include <iomanip>
#include <algorithm>

using namespace std;

// 辅助函数：可视化当前数组状态及 lo, hi 指针位置
void visualize(const vector<int>& arr, int lo, int hi) {
    // 打印数组元素
    for (int x : arr) {
        cout << setw(4) << x;
    }
    cout << endl;
    
    // 打印指针位置
    for (int i = 0; i < arr.size(); ++i) {
        string marker = "";
        if (i == lo) marker += "L";
        if (i == hi) marker += "H";
        
        if (marker.empty()) {
            cout << "    ";
        } else {
            // 居中显示标记
            if (marker.length() == 1) cout << "   " << marker;
            else cout << "  " << marker; // LH
        }
    }
    cout << endl << "--------------------------------" << endl;
}

// LUG Partition 算法实现
// 选取 arr[left] 作为 pivot
// 维护不变量：
// [left+1, lo-1] <= pivot (Lower)
// [lo, hi]       Unknown
// [hi+1, right]  > pivot (Greater)
int partition(vector<int>& arr, int left, int right) {
    if (left >= right) return left;

    int pivot = arr[left];
    int lo = left + 1;
    int hi = right;
    
    cout << "Start Partition. Pivot: " << pivot << endl;
    visualize(arr, lo, hi);

    while (lo <= hi) {
        if (arr[lo] <= pivot) {
            // 当前元素属于 Lower 区域，lo 指针右移
            lo++;
            cout << "arr[" << lo-1 << "] <= pivot, lo++" << endl;
            visualize(arr, lo, hi);
        } else {
            // 当前元素属于 Greater 区域，交换到 hi 处，hi 指针左移
            swap(arr[lo], arr[hi]);
            cout << "arr[" << lo << "] > pivot, swap(lo, hi)" << endl;
            visualize(arr, lo, hi);
            
            hi--;
            cout << "hi--" << endl;
            visualize(arr, lo, hi);
        }
    }
    
    // 最后将 pivot 放到正确的位置 (hi 所在位置是 Lower 区域的最后一个元素)
    swap(arr[left], arr[hi]);
    cout << "Swap pivot to final position (swap(left, hi))" << endl;
    visualize(arr, lo, hi);
    
    return hi;
}

int main() {
    // 示例数组
    vector<int> arr = {6, 3, 8, 1, 5, 9, 2, 7, 4};
    
    cout << "Original Array:" << endl;
    for(int x : arr) cout << x << " ";
    cout << endl << endl;

    int pivotIndex = partition(arr, 0, arr.size() - 1);
    
    cout << "Partitioned Array:" << endl;
    for(int x : arr) cout << x << " ";
    cout << endl;
    cout << "Pivot index: " << pivotIndex << endl;

    return 0;
}
