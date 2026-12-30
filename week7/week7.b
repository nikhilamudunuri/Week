#include <stdio.h>

long long factorial(int n)
{
    long long f=1;
    int i;

    for(i=1;i<=n;i++)
        f=f*i;

    return f;
}

int main()
{
    int n;

    printf("Enter a number: ");
    scanf("%d",&n);

    if(n<0)
        printf("Invalid input");
    else
        printf("Factorial = %lld",factorial(n));

    return 0;
}
