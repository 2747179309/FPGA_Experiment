int fib(int n)
{
    int a = 0, b = 1, c = 0, i;
    for (i = 0; i < n; i++) {
        c = a + b;
        a = b;
        b = c;
    }
    return a;
}

int main(void)
{
    return fib(10);
}