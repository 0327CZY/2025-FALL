#include <cstdlib>
#include <iostream>
#include <random>
#include <ctime>
using namespace std;

int main(int argc, char *argv[]) {
    srand(time(NULL));
    int n,m;
    cin >> n >> m;
    cout << n <<' ' << m << endl;
    for (int i = 0; i < n; i++) {
        int tmp = i == 0 ? 0 : rand() % i;
        cout << 'I' << ' ' << i << ' ' << tmp << endl;
    }
    for (int i = 0;i < m-n;i++){
        if(rand()%2==0){
            cout << 'R' << ' ' << rand()%500000 <<endl; 
        }
        else if(rand()%2==1){
            cout << 'S' << ' ' << rand()%n << ' ' << rand()%n <<endl;
        }
        else{
            cout << 'F' << ' ' << rand()%n << ' ' << rand()%n <<endl;
        }
    }
    return 0;
}