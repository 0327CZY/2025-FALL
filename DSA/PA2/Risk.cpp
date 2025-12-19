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
//队列类
class Queue{//该类后期借助gemini ai完善
    private:
        long long* data;//队列数据
        long long front;//队首指针位置
        long long rear;//队尾指针位置
        long long capacity;//队列容量
    public:
        //构造函数
        Queue(long long _capacity){
            this->capacity = _capacity;
            data = new long long[_capacity];
            front = 0;
            rear = 0;
        }
        //入队操作
        void join(long long value){
            data[rear++] = value;
        }
        //从队头出队
        void leaveFromFront(){
            if(front < rear){
                front++;
            }
        }
        //从队尾出队
        void leaveFromRear(){
            if(front < rear){
                rear--;
            }
        }
        //判断队列是否为空
        bool isEmpty(){
            return front >= rear;
        }
        //获取队头元素
        long long getFront(){
            if(front < rear && !isEmpty()){
                return data[front];
            }
        }
        //获取队尾元素
        long long getRear(){
            if(front < rear && !isEmpty()){
                return data[rear-1];
            }
        }
    
        //析构函数
        ~Queue(){
            delete[] data;
        }
};


int main()
{
    long long n;
    scanf("%lld", &n);
    long long* infect = new long long[n+1];//感染的人数
    infect[0] = 0;
    for (int i = 1; i <= n; i++){
        scanf("%lld", &infect[i]);
    }
    long long* date_back = new long long[n+1];//每天向前回溯的天数
    for (int i = 1; i <= n; i++){
        scanf("%lld", &date_back[i]);
    }
    long long T;
    scanf("%lld", &T);
    long long *low = new long long[T+1];//低阈值
    long long *high = new long long[T+1];//高阈值
    for (int i = 1; i <= T; i++){
        scanf("%lld %lld", &low[i], &high[i]);
    }
    long long *max_sum = new long long[n+1];//每天回溯的最大感染人数
    Queue q(n+5);
    for(int i=1;i<=n;i++){
        long long m = date_back[i];
        long long left = i - m;//左边界
        while(q.getFront() < left && !q.isEmpty()){//左边界外的元素出队
            q.leaveFromFront();
        }
        while(infect[q.getRear()] <= infect[i-1] && !q.isEmpty()){//维持单调递减队列
            q.leaveFromRear();
        }
        q.join(i-1);
        if(i == 1){
            max_sum[i] = 0;//第一天没有回溯
        }
        else{
            max_sum[i] = infect[q.getFront()];//获取队头元素
        }
    }
    MergeSort(max_sum, 1, n);
    for(int i=1;i<=T;i++){
        long long low_risk = 0;
        long long mid_risk = 0;
        //二分查找低风险人数
        long long l = 1, r = n, pos = -1;
        while(l <= r){  
            long long mid = (l + r) / 2;
            if(max_sum[mid] < low[i]){
                pos = mid;
                l = mid + 1;
            }
            else{
                r = mid - 1;
            }
        }
        if(pos != -1){
            low_risk = pos;
        }
        //二分查找中风险人数
        l = 1, r = n, pos = -1;
        while(l <= r){
            int mid = (l + r) / 2;
            if(max_sum[mid] < high[i]){
                pos = mid;
                l = mid + 1;
            }
            else{
                r = mid - 1;
            }
        }
        if(pos != -1){
            mid_risk = pos - low_risk;
        }
        printf("%d %d\n", low_risk, mid_risk);
    }
    delete[] infect;
    delete[] date_back;
    delete[] low;
    delete[] high;
    delete[] max_sum;
    return 0;
}