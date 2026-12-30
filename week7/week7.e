#include <stdio.h>

void find(int a,int b,int c)
{
    int max,min;

    max=min=a;

    if(b>max) max=b;
    if(c>max) max=c;

    if(b<min) min=b;
    if(c<min) min=c;

    printf("Maximum = %d\n",max);
    printf("Minimum = %d",min);
}

int main()
{
    int a,b,c;

    printf("Enter three numbers: ");
    scanf("%d%d%d",&a,&b,&c);

    find(a,b,c);

    return 0;
}
