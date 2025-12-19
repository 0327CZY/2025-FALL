#include <cstdio>
#include <ctime>
#include <cstdlib>
#include <vector>
#include <utility>
#include <string>
#include <iostream>
#include <fstream> // 需要引入 fstream 来使用文件流

// 定义一个结构体来存储 poj.txt 中的一行数据
struct StudentData {
    int rank;
    std::string name;
    int score;
    int id;
};

int main(){
    int insert_num;
    int query_num;

    // 1. 读取插入和查询数量
    // 假设这两个数由键盘输入
    if (scanf("%d %d", &insert_num, &query_num) != 2) {
        // 错误处理
        return 1;
    }

    // 2. 使用 std::ifstream 独立打开输入文件
    // 避免 freopen 污染 stdin，使得后续读取用户输入更方便
    std::ifstream infile("poj.txt"); 
    if (!infile.is_open()) {
        std::cerr << "Error opening poj.txt" << std::endl;
        return 1;
    }

    // 3. 将所有行（或所有需要的数据结构）一次性读取到内存向量中
    std::vector<StudentData> all_data;
    StudentData temp_data;
    
    // 按顺序读取所有列：排名(int) 姓名(string) 分数(int) ID(int)
    while(infile >> temp_data.rank >> temp_data.name >> temp_data.score >> temp_data.id) {
        all_data.push_back(temp_data);
    }
    
    // 关闭输入文件
    infile.close();

    // 5. 随机抽取 insert_num 条数据并输出
    std::vector<std::pair<std::string,int>> inp_vec;
    srand(time(NULL));

    // 确保要插入的数量不超过文件总行数
    int actual_insert_num = std::min(insert_num, (int)all_data.size());

    // 使用一个集合来跟踪已经被抽取的数据的索引，避免重复抽取 (可选优化)
    // 这里我们先采用简单的随机抽取，可能会有重复，但通常用于生成随机测试数据是可接受的
    
    for(int i = 0; i < actual_insert_num; i++){
        if (all_data.empty()) break; 

        // 随机选择一个索引
        int rand_index = rand() % all_data.size();
        
        // 获取选中的数据
        const auto& selected_data = all_data[rand_index];

        // 按照 1.in 的格式输出：0 姓名 分数
        std::cout << 0 << ' ' << selected_data.name << ' ' << selected_data.score << std::endl;
        
        // 存储用于后续查询的数据
        inp_vec.push_back(std::make_pair(selected_data.name, selected_data.score));
        
        // 注意：如果你希望不重复抽取，可以在这里将 all_data[rand_index] 与 all_data.back() 交换，然后 pop_back() 
        // 但对于随机数据生成，允许重复通常更简单。
    }

    // 6. 后面的查询输出部分保持不变
    for(int i = 0;i < query_num;i++){
        if(inp_vec.size() > 0) {
            int rand_num = rand() % inp_vec.size();
            std::cout << 1 << ' ' << inp_vec[rand_num].first << std::endl;
        }
    }
    std::cout << 2 << std::endl;

    return 0;
}