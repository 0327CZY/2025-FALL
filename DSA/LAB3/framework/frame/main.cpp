#include <cstdio>
#include <ctime>
#include <cstdlib>
#include "hashtable.h"

int main(){
    int type;
    char buffer[1000];int data;
    int choice;
    hashtable *table = nullptr;
    hashing_strategy *hashing = nullptr;
    collision_strategy *collision = nullptr;
    scanf("%d", &choice);
    switch (choice) {
    case 0: // sum_hashing, linear_probe
        hashing = new sum_hashing();
        collision = new linear_probe();
        break;
    case 1: // sum_hashing, square_probe
        hashing = new sum_hashing();
        collision = new square_probe();
        break;
    case 2: // sum_hashing, public_overflow_probe
        hashing = new sum_hashing();
        collision = new public_overflow_probe();
        break;
    case 3: // djb2_hashing, linear_probe
        hashing = new djb2_hashing();
        collision = new linear_probe();
        break;
    case 4: // djb2_hashing, square_probe
        hashing = new djb2_hashing();
        collision = new square_probe();
        break;
    case 5: // djb2_hashing, public_overflow_probe
        hashing = new djb2_hashing();
        collision = new public_overflow_probe();
        break;
    default:
        exit(0);
    }
    if(hashing && collision){
        table = new hashtable(10000,hashing, collision);
    }
    // int file_type;
    // scanf("%d", &file_type);
    // switch (file_type)
    // {
    // case 1:
    //     freopen("1.in", "r", stdin);
    //     freopen("1.out", "w", stdout);
    //     break;
    // case 2:
    //     freopen("2.in", "r", stdin);
    //     freopen("2.out", "w", stdout);
    //     break;
    // case 3:
    //     freopen("3.in", "r", stdin);
    //     freopen("3.out", "w", stdout);
    //     break;
    // default:
    //     break;
    // }
    double start_time = clock();
    while(true){
        scanf("%d", &type);
        if(type == 0){
            scanf("%s", buffer);
            scanf("%d",&data);
            // 使用箭头运算符 (->) 访问指针指向的对象
            table->insert(hash_entry(buffer, data));
        }else if(type == 1){
            scanf("%s",buffer);
            // 使用箭头运算符 (->) 访问指针指向的对象
            printf("%d\n", table->query(buffer));
        }else break;
    }
    // 5. 【重要】在程序退出前释放内存以防止内存泄漏
    delete table;
    delete hashing;
    delete collision;
    double end_time = clock();
    double run_time = (end_time - start_time) / CLOCKS_PER_SEC;
    printf("%f\n", run_time);
    return 0;
}