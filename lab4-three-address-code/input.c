int total;

int add(int a, int b) {
    return a + b;
}

void show(int x) {
    printf(x);
}

int main() {
    int a, b, c, i, n;
    int arr[5];
    float f;

    a = 10;
    b = 3;
    f = 2.5;

    c = (a + b) * 2 - a / b;
    c = a % b;
    c = -a;

    arr[0] = a;
    arr[1] = arr[0] + b;

    if (a > b && b != 0) {
        c = 1;
    }
    else {
        c = 2;
    }

    if (a <= b || !b) {
        c = 3;
    }

    for (i = 0; i < 5; i++) {
        arr[i] = i * 2;
    }

    n = 3;
    while (n >= 1) {
        n--;
    }

    c = add(a, b);
    show(c);

    if (a == 10) {
        total = c;
    }

    return 0;
}
