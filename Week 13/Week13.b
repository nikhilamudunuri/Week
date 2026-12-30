#include <stdio.h>
#include <stdlib.h>

struct student
{
    int roll;
    char name[30];
    float marks;
};

int main()
{
    struct student *s;
    int n,i;

    printf("Enter number of students: ");
    scanf("%d",&n);

    s=(struct student*)calloc(n,sizeof(struct student));

    if(s==NULL)
        return 1;

    for(i=0;i<n;i++)
    {
        printf("Enter roll number, name and marks: ");
        scanf("%d%29s%f",&s[i].roll,s[i].name,&s[i].marks);
    }

    printf("\nFailed Students:\n");

    for(i=0;i<n;i++)
    {
        if(s[i].marks<40)
        {
            printf("Roll No: %d\n",s[i].roll);
            printf("Name: %s\n",s[i].name);
            printf("Marks: %.2f\n",s[i].marks);
        }
    }

    free(s);

    return 0;
}
