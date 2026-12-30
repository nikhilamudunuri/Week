#include <stdio.h>
#include <string.h>

int main()
{
    char b[100];
    int i,carry=1;

    printf("Enter binary number: ");
    scanf("%s",b);

    for(i=0;b[i]!='\0';i++)
    {
        if(b[i]!='0' && b[i]!='1')
        {
            printf("Invalid binary number");
            return 0;
        }
    }

    for(i=0;b[i]!='\0';i++)
    {
        if(b[i]=='0')
            b[i]='1';
        else
            b[i]='0';
    }

    for(i=strlen(b)-1;i>=0;i--)
    {
        if(b[i]=='1' && carry==1)
            b[i]='0';
        else if(b[i]=='0' && carry==1)
        {
            b[i]='1';
            carry=0;
        }
    }

    printf("2's Complement = %s",b);

    return 0;
}
