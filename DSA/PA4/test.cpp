#include <stdio.h>
#include <malloc.h>

struct zsd
{
	int num;
	int hight;//零点路长
	struct zsd *left;
	struct zsd *right;

};
typedef struct zsd ZSD;

ZSD *Insert(int data,ZSD *p);
ZSD *Merge1(ZSD *p1,ZSD *p2);
ZSD *Merge2(ZSD *p3,ZSD *p4);
ZSD *Delete(ZSD *p,int *ptemp);
ZSD *Insert(int data,ZSD *p) //插入一个数据
{
	ZSD *temp=0;
	ZSD *Htemp=0;
	temp=(ZSD*)malloc(sizeof(ZSD));
	if(temp==0){
		printf("malloc error\n");
		return p;
	}else{
		temp->num=data;
		temp->hight=0;
		temp->left=0;
		temp->right=0;
		Htemp=Merge2(p,temp);
	}
	return Htemp;

}


ZSD *Merge1(ZSD *p1,ZSD *p2) //对数据进行合并
{
	ZSD *p3=0;
	if(p1->left==0){//如果左节点没有数据，那直接差到做节点即可,此时零点路长是0
	   p1->left=p2;  
	}else{ //如果左节点有数据，那就插到右节点上面来,因为右节点比左边矮，所以要插到右边，这样才平衡

		 p1->right=Merge2(p1->right,p2); //进行插入操作
		 if(p1->left->hight<p1->right->hight){//判断左右树的高度，如果左边比较低，那就交换数据
				p3=p1->left;
				p1->left=p1->right;
				p1->right=p3;
		 }
		 p1->hight==p1->right->hight+1; //更新零点路径

	}

	return p1;

}

ZSD *Merge2(ZSD *p3,ZSD *p4) 
{
	ZSD *ptemp=0;
	if(p3==0){     //收敛的条件
		return p4;
	}else if(p4==0){
		return p3;
	}
	if(p3->num<p4->num){ //看谁的数据比较小
		ptemp=Merge1(p3,p4);
	}else{
		ptemp=Merge1(p4,p3);
	}
	return ptemp;

}

ZSD *Delete(ZSD *p,int *ptemp)
{

	ZSD *pleft=0,*pright=0,*H=0;
	if(p!=0){
		*ptemp=p->num;
		pleft=p->left;
		pright=p->right;
		free(p);
		H=Merge2(pleft,pright);
	}
	return H;
}



int main(void)
{
	int i=0,numtemp=0;
	ZSD *H1=0,*H2=0,*H3=0;
	H1=Insert(26,H1);
	H1=Insert(14,H1);
	H1=Insert(21,H1);
	H1=Insert(17,H1);
	H1=Insert(8,H1);
	H1=Insert(10,H1);
	H1=Insert(3,H1);
	H1=Insert(23,H1);

	H2=Insert(12,H2);
	H2=Insert(24,H2);
	H2=Insert(18,H2);
	H2=Insert(37,H2);
	H2=Insert(18,H2);
	H2=Insert(7,H2);
	H2=Insert(6,H2);
	H2=Insert(33,H2);

	H3=Merge2(H1,H2);//进行合并

	for(i=0;i<16;i++){
		H3=Delete(H3,&numtemp); 
		if(H3!=0){
			
		}
	}
	printf("\n");
	return 0;
}
