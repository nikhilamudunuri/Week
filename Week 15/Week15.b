#include <stdio.h>

int main()
{
    FILE *fp;
    char str[100];

    printf("Enter text: ");
    fgets(str,sizeof(str),stdin);

    fp=fopen("sample.dat","wb");

    if(fp==NULL)
        return 1;

    fwrite(str,sizeof(char),100,fp);
    fclose(fp);

    fp=fopen("sample.dat","rb");

    if(fp==NULL)
        return 1;

    fread(str,sizeof(char),100,fp);

    printf("File Contents:\n%s",str);

    fclose(fp);

    return 0;
}
