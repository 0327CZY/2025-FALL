#include <cstring>
#include <cstdio>
const int TABLE_SIZE = 499883; // = 124970 * 4 + 3

/**
 * @brief 哈希表条目结构体
 * 用于存储键值对，其中键为字符串类型，值为整型
 */
struct hash_entry{
    char* my_string;  // 存储字符串类型的键
    int my_data;       // 存储整型的值
    /**
     * @brief 默认构造函数
     * 初始化成员变量：my_string为NULL，my_data为0
     */
    // 哈希表条目的默认构造函数
    hash_entry(){
        my_string = NULL;my_data = 0;
    }
    hash_entry(char* str, int data):my_data(data){
        my_string = new char[strlen(str)+1];
        strcpy(my_string,str);
    }
};
/**
 * @brief 哈希策略的抽象基类
 * 定义了哈希策略的接口，要求实现一个对字符串进行哈希运算的函数
 */

struct hashing_strategy{
    virtual int operator()(char* str, int N)=0;
};

struct naive_hashing: public hashing_strategy{
    int operator()(char* str, int N) override;
};
/**
 * @brief 碰撞策略的抽象基类
 * 定义了处理哈希冲突的接口
 */
struct sum_hashing: public hashing_strategy{
    int operator()(char* str, int N) override;
};

struct djb2_hashing: public hashing_strategy{
    int operator()(char* str, int N) override;
};
struct collision_strategy{
    virtual void init()=0;// pure virtual function
    virtual int operator()(hash_entry* Table, int table_size, int last_choice)=0;
    /*添加get_hash_size函数，用于获取哈希表的大小
    * @param 如果策略是public_overflow_probe，则返回table_size/2
    */
    virtual int get_hash_size(int table_size){
        return table_size;
    }
};
struct linear_probe: public collision_strategy{
    void init();
    int operator()(hash_entry* Table, int table_size, int last_choice) override;
};
//
struct square_probe: public collision_strategy{
    int i_positive,i_negative;
    bool is_positive;
    int start_index = -1;
    void init();
    int operator()(hash_entry* Table, int table_size, int last_choice) override;
};

struct public_overflow_probe: public collision_strategy{
    void init();
    int operator()(hash_entry* Table, int table_size, int last_choice) override;
    //此处重写get_hash_size函数，返回table_size/2
    int get_hash_size(int table_size) override{
        return table_size/2;
    }
};
/* 哈希表结构体定义 */
struct hashtable{
    hash_entry* Table;  // 指向哈希表数组的指针
    int table_size;     // 哈希表的大小
    hashing_strategy* my_hashing; // 如果改为hashing_strategy my_hashing, 即不是用指针作为hashtable的成员, 而是让hashing_strategy结构体直接作为hashtable的成员. 会发生什么bug?
    collision_strategy* my_collision;
    hashtable(int size, hashing_strategy* hashing, collision_strategy* collision)
        :table_size(size),my_hashing(hashing),my_collision(collision)
    {
        Table = new hash_entry[table_size];
    }
/**
 * 向哈希表中插入一个条目的函数
 * @param entry 要插入的哈希条目
 * @return 如果插入成功返回true，如果插入失败（例如表已满）返回false
 */
    bool insert(hash_entry entry){ 
    // 使用哈希函数计算初始位置
       int real_table_size = my_collision->get_hash_size(table_size);
       int last_choice = (*my_hashing)(entry.my_string,real_table_size);
    // 初始化冲突解决策略
       my_collision->init();
       while(Table[last_choice].my_string!=NULL){ // loop infinitely? return false when no more space?
           last_choice = (*my_collision)(Table, table_size, last_choice);
       }
       Table[last_choice] = entry;
       return true;
    }
/**
 * 查询函数：根据查询字符串在哈希表中查找对应的数据
 * @param query_string 要查询的字符串
 * @return 找到则返回对应的数据，未找到则返回-1
 */
    int query(char* query_string){
        int real_table_size = my_collision->get_hash_size(table_size);
        int last_choice = (*my_hashing)(query_string,real_table_size);  // 使用哈希函数计算初始位置
        my_collision->init();  // 初始化冲突处理方法
    // 当当前位置不为空且字符串不匹配时，继续查找
    // 注意：这种情况未处理哈希表已满的情况
        while(Table[last_choice].my_string!=NULL && 
            strcmp(Table[last_choice].my_string, query_string)!=0){ // 未处理的情况: 哈希表已满?
            last_choice = (*my_collision)(Table, table_size, last_choice);
        }
        if(Table[last_choice].my_string == NULL){
            return -1;
        }
        else {
            return Table[last_choice].my_data;
        }
    }
};
