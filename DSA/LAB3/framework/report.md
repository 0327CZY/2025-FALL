# LAB3-Hashfun Report

## 实现的哈希函数和冲突处理策略描述
### 哈希函数
- “坏”的哈希函数：`sum_hashing`,即将字符串的每个字符的ASCII码值相加。
```cpp
for(int i = 0; str[i] != '\0'; i++){
        sum += str[i];
}
```
相同字符的不同排列得到的哈希值相同，且哈希值分布不均匀，容易产生冲突。
- “好”的哈希函数：`djb2_hashing`,使用DJB2算法。
(参考：https://blog.csdn.net/u012739527/article/details/124011744)
```cpp
const int DJB2_SEED = 5381;//常数种子，一个质数
if(str == NULL) return 0;
unsigned int hash = DJB2_SEED;
//hash*33 + (int)str[i]
for(int i = 0; str[i] != '\0'; i++){
    hash = ((hash << 5) + hash) + int(str[i]);
}
return hash % N;//返回哈希值
```
### 冲突处理策略
- 双向平方试探策略：`square_probing`
    - 我们在这个策略的结构体内，维护以下几个变量：
    ```cpp
    int i_positive,i_negative;
    bool is_positive;
    int start_index = -1;
    ```
    其中，两个i分别代表正向、负向的试探次数，步长即为$i^2$;`is_positive`代表要试探的方向；`start_index`代表起始位置。
    - 探测函数：
    ```cpp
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
        long long next_choice =  is_positive == true ? 
        ((long long)start_index +  offset) : 
        ((long long)start_index - offset);

        while(next_choice < 0) next_choice += table_size;//防止负数
        is_positive = !is_positive;//改变试探方向
        return (int)((next_choice + table_size) % table_size);//防止溢出
    ```
    上述是operater()函数的实现，每次探测时，依照`is_positive`的值，选择正方向或负方向进行探测，并将对应的i自增1，同时更新偏移量`offset`，然后计算下一个探测位置`next_choice`，并计算对应的哈希值。
- 公共溢出区策略：`public_overflow_probe`
    - 为实现这个策略，我们在父结构体`collision_strategy`内维护一个函数`get_hash_size`,并直接实现为`return table_size;`;在`public_overflow_probe`
    中，我们重写这个函数：
    ```cpp
    //此处重写get_hash_size函数，返回table_size/2
    int get_hash_size(int table_size) override{
        return table_size/2;
    }
    ```
    即将table_size的一半作为公共溢出区的大小。
    - 探测函数：
    ```cpp
    int overflow_start_index = table_size/2;

    if(last_choice < overflow_start_index) return overflow_start_index;//如果上一次选择的位置小于溢出区起始位置，则返回溢出区起始位置
    //否则，返回上一次选择的位置加1
    else{
        int next_choice = last_choice + 1;
        if(next_choice >= table_size) return overflow_start_index;
        return next_choice;
    }
    ```
    在这里，我们记录公共溢出区的起始位置`overflow_start_index`，每次探测时，如果上一次选择的位置小于溢出区起始位置，则返回溢出区起始位置；否则，返回上一次选择的位置加1。

## 实验测试结果
经过实验测试，6种组合，每种组合进行三组测试的结果如下：(单位：s)
- sum_hashing and linear_probe 
    - 1 0.000033
    - 2 0.007027
    - 3 0.085897
- sum_hashing and square_probe
    - 1 0.000031
    - 2 0.000871
    - 3 0.004670
- sum_hashing and public_overflow_probe
    - 1 0.000032
    - 2 0.003175
    - 3 0.044494
- djb2_hashing and linear_probe
    - 1 0.000033
    - 2 0.000485
    - 3 0.001666
- djb2_hashing and square_probe
    - 1 0.000031
    - 2 0.000424
    - 3 0.001641
- dib2_hashing and public_overflow_probe
    - 1 0.000031
    - 2 0.000834
    - 3 0.011800
其中，三个测试数据的生成参数如下：
- 1 100次插入，100次查询
- 2 2000次插入，1000次查询
- 3 5000次插入，4500次查询
数据的构造是由`generate.cpp`随机生成，因此除了**数据规模量的差异**，不同的数据文件没有其他明显的差异特征。

## 实验结果分析
### 性能比较
- 当数据量较大时，“好”的哈希函数（djb2_hashing）的性能优于“坏”的哈希函数（sum_hashing）。因为“坏”的哈希函数的哈希值分布不均匀，容易产生冲突，导致探测次数增加，从而影响性能。
- “双向平方试探策略”（`square_probe`）的性能优于“线性试探策略”（`linear_probe`）。因为“双向平方试探策略”的探测是跳跃性的，可以防止堆积现象。
### 实验测试结果
如上。
### 字符串不均匀分布后果分析
- 对于坏的哈希函数`sum_hashing`来说，字符串分布不均匀可能导致产生大量哈希冲突，因而要重复地进行试探，甚至可能导致严重的堆积问题(`clustering`),导致性能严重下降。
- 但对于好的哈希函数`djb2_hashing`来说，一个字符的变动都可能导致哈希值的剧烈变化，字符串不均匀后果可能不是很明显。
### 扩容和缩容思路
- 可以在哈希表结构体`hash_table`中维护装填因子$\lambda$，当$\lambda$过低(如<0.25)或过高(如>=1)时，对应的进行缩容或扩容操作，可以使用课上讲的“重散列”(rehashing)方法。

## 对原有实验框架的改动
- 1.在`collision_strategy`中，新增虚函数`get_hash_size`，用于获取哈希表的大小。主要是为公共溢出区策略`public_overflow_probe`服务。
- 2.在`main.cpp`中，维护输入变量`choice`，支持对哈希策略`hashing_strategy`和冲突处理策略`collision_strategy`不同组合的选择。对不同输入文件的选择在执行程序脚本`run.sh`中实现。

## 关于本题的感受和建议
- 本题的难度适中，做题时间(不包括写实验报告)大致3h左右。同时，通过本次实验，我对于哈希函数和冲突处理策略有了更深入的理解，学习到了新的哈希策略`djb2`。
- 并且，这道题锻炼了我写脚本文件`.sh`的能力，我在实验过程中遇到了段错误的问题，也尝试使用gdb调试工具，并成功解决问题。这对于还不熟悉linux系统的我来说，是一次很好的锻炼。