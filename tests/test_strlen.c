#include <stdio.h>
#include <string.h>
#include "../libasm.h"

int main(void)
{
    const char *str = "Hello, Assembly!";

    printf("ft_strlen: %zu\n", ft_strlen(str));
    printf("strlen:    %zu\n", strlen(str));

    return 0;
}
