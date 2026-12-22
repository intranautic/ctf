#include <stdio.h>
#include <string.h>
#include <stdint.h>


void read_stack() {
    char buffer[10];
    puts("Please enter the content you want to read:");
    scanf("%9s", buffer); 
    printf(buffer);
    puts("");
}

void write_stack(int size) {
    if (size <= 0 || size >= 100) {
        puts("Invalid size, please try again!");
        return;
    }

    char buffer[size];
    puts("Please enter the content you want to write: ");
    scanf("%s", buffer);
}

void show_banner() {
    puts("============================================");
    puts("=>       Welcome to Stack Explorer!       <=\n");
    puts("1. This binary allows you to visualize the stack.");
    puts("2. Do not run it in production, it may contains some security issues.");
    puts("============================================");
}

void show_menu() {
    puts("=> Select the feature:");
    puts("1. Read stack");
    puts("2. Write on stack");
}

int main() {
    setbuf(stdout, 0);
    setbuf(stderr, 0);
    setbuf(stdin, 0);

    int choice;
    int size;

    show_banner();

    while (1) {
        show_menu();

        puts("Please enter your choice:");
        scanf("%d", &choice);

        if (choice == 1) {
            read_stack();
        } else if (choice == 2) {
            puts("Please enter the size of the content you want to write:");
            scanf("%d", &size);
            write_stack(size);
        } else {
            puts("Invalid choice, please try again!");
        }
    }
}