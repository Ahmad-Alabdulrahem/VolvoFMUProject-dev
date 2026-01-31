#include <stdio.h>
#include "addition.h"

int main()
{
    int a = 10, b = 10;

    printf("Addition is: %d\n", add(&a, &b));

    printf("Hello container!");
    return 0;
}