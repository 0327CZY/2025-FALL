#include <iostream>

int main(){
    int n;
    std::cin >> n;
    std::cout << n << std::endl;
    std::cout << n*(n-1)/2 << std::endl;
    for(int i=1;i<=n;i++){
        std::cout << i << " ";
    }
    std::cout << std::endl;
    for(int i=1;i<=n-1;i++){
        for(int j=i+1;j<=n;j++){
            std::cout << i << " " << j << std::endl;
        }
    }
    return 0;
}