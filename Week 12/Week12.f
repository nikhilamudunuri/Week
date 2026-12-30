#include <stdio.h>
#include <string.h>

int main()
{
    char str[100];
    int i,j;

    printf("Enter a string: ");
    scanf("%99s",str);

    i=0;
    j=strlen(str)-1;

    while(i<j)
    {
        char temp=str[i];
        str[i]=str[j];
        str[j]=temp;
        i++;
        j--;
    }

    printf("Reverse string = %s",str);

    return 0;
}
