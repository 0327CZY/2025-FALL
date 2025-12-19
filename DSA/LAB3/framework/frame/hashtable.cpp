#include "hashtable.h"
int naive_hashing::operator()(char* str, int N){
    if(str == NULL) return 0;
    else return (str[0]+N)%N;
}
int sum_hashing::operator()(char* str, int N){//“坏”的哈希函数
    if(str == NULL) return 0;
    int sum = 0;
    //将字符串的每个字符的ASCII码相加
    for(int i = 0; str[i] != '\0'; i++){
        sum += str[i];
    }
    return sum % N;//返回哈希值
}

int djb2_hashing::operator()(char* str, int N){//“好”哈希函数：djb2
    const int DJB2_SEED = 5381;//常数种子，一个质数
    if(str == NULL) return 0;
    unsigned int hash = DJB2_SEED;
    //hash*33 + (int)str[i]
    for(int i = 0; str[i] != '\0'; i++){
        hash = ((hash << 5) + hash) + int(str[i]);
    }
    return hash % N;//返回哈希值
}
int linear_probe::operator()(hash_entry* Table, int table_size, int last_choice){
    return (last_choice + 1) % table_size;
}
void linear_probe::init(){
    return;// do nothing
}

void square_probe::init(){//双向平方试探策略
    //初始化相关数据
    i_positive = 0;
    i_negative = 0;
    is_positive = true;
    start_index = -1;
}
int square_probe::operator()(hash_entry* Table, int table_size, int last_choice){
    long long offset;//偏移量
    if(start_index == -1) start_index = last_choice;//记录起始位置
    if(is_positive) {//正方向试探
        i_positive++;
        offset = (long long)i_positive * i_positive;
    }
    else {//负方向试探
        i_negative++;
        offset = (long long)i_negative * i_negative;
    }
    long long next_choice =  is_positive == true ? ((long long)start_index +  offset) : ((long long)start_index - offset);
    while(next_choice < 0) next_choice += table_size;//防止负数
    is_positive = !is_positive;//改变试探方向
    return (int)((next_choice + table_size) % table_size);//防止溢出
}

void public_overflow_probe::init(){
    return;
}

int public_overflow_probe::operator()(hash_entry* Table, int table_size, int last_choice){
    int overflow_start_index = table_size/2;

    if(last_choice < overflow_start_index) return overflow_start_index;//如果上一次选择的位置小于溢出区起始位置，则返回溢出区起始位置
    //否则，返回上一次选择的位置加1
    else{
        int next_choice = last_choice + 1;
        if(next_choice >= table_size) return overflow_start_index;
        return next_choice;
    }
}