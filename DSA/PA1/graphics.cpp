#include <cstdio>

void Merge(long long arr[], long long left, long long mid, long long right) {
    long long n1 = mid - left + 1;
    long long n2 = right - mid;
    long long* L = new long long[n1];
    long long* R = new long long[n2];
    for (long long i = 0; i < n1; i++)
        L[i] = arr[left + i];
    for (long long i = 0; i < n2; i++)
        R[i] = arr[mid + 1 + i];
    long long i = 0, j = 0, k = left;
    while (i < n1 && j < n2) {
        if (L[i] <= R[j])
            arr[k++] = L[i++];
        else
            arr[k++] = R[j++];
    }
    while (i < n1)
        arr[k++] = L[i++];
    while (j < n2)
        arr[k++] = R[j++];
    delete[] L;
    delete[] R;
}

void MergeSort(long long arr[], long long left, long long right) {
    if (left < right) {
        long long mid = (left + right) / 2;
        MergeSort(arr, left, mid);
        MergeSort(arr, mid + 1, right);
        Merge(arr, left, mid, right);
    }
}

long long cal(long long x_1, long long y_1,long long x_2,long long y_2){
    return x_1*y_2 + x_2*y_1 - x_1*y_1;
}

long long find_ans(long long arr1[],long long arr2[],long long left,long long right,long long x,long long y){
    long long left_value = cal(arr1[left],arr2[left],x,y);
    long long right_value = cal(arr1[right],arr2[right],x,y);
    if(left_value == 0){
        return left+1;
    }
    else if(right_value == 0){
        return right+1;
    }
    else if(right - left == 1 && left_value * right_value < 0){
        return left+1;
    }
    else if(left == right){
        return left+1;
    }
    else{
        long long mid = (left + right) / 2;
        long long mid_value = cal(arr1[mid],arr2[mid],x,y);
        if(mid_value == 0){
            return mid+1;
        }
        else if(left_value * mid_value < 0){
            return find_ans(arr1,arr2,left,mid,x,y);
        }
        else{
            return find_ans(arr1,arr2,mid,right,x,y);
        }
    }
}//检查给定的线段和题目的几条直线相交的个数

long long x_id[200001];
long long y_id[200001];
long long ans[200001];
int main(){
    long long n;
    scanf("%lld", &n);
    for(int i=0;i<n;i++){
        scanf("%lld", &x_id[i]);
    }
    for(int i=0;i<n;i++){
        scanf("%lld", &y_id[i]);
    }
    MergeSort(x_id, 0, n - 1);
    MergeSort(y_id, 0, n - 1);
    long long m;
    scanf("%lld", &m);
    for(int i=0;i<m;i++){
        long long x,y;
        scanf("%lld%lld", &x, &y);
        if((cal(x_id[0],y_id[0],x,y)<0) ){
            ans[i] = 0;
            continue;
        }
        else if((cal(x_id[n-1],y_id[n-1],x,y)>=0)){
            ans[i] = n;
            continue;
        }
        else{
            ans[i] = find_ans(x_id,y_id,0,n-1,x,y);
        }
    }
    for(int i=0;i<m;i++){
        printf("%lld\n", ans[i]);
    }
    return 0;
}