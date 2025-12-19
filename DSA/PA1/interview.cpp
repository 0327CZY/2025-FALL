#include <cstdio>

struct Seat
{
    int id;
    Seat* next;
    Seat* prev;
};

int main(){
    int n,m;
    scanf("%d%d",&n,&m);
    int* id = new int[n+1];
    for(int i=0;i<n;i++){
        scanf("%d",&id[i]);
    }
    int CurrentSum = 1;
    Seat* head = new Seat();
    head->id = id[0];
    head->next = head;
    head->prev = head;
    for(int i=1;i<n;i++){
        for(int j=0;j<m;j++){
            head = head->next;
        }
        head = head->prev;
        Seat* newSeat = new Seat();
        newSeat->id = id[i];
        newSeat->next = head->next;
        newSeat->prev = head;
        head->next->prev = newSeat;
        head->next = newSeat;
        CurrentSum++;
        head = newSeat;
    };
    for(int i=0;i<n;i++){
        printf("%d",head->id);
        printf("%c", ' ');
        head = head->prev;
    }
    delete[] id;
    return 0;
}