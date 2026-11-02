//////////
// section: .data
//////////
    .data
msg:
    .ascii "Hello, ARM64!\n"


//////////
// section: .text
//////////
    .text
    .global _start
_start:
    // We are calling the 'write' syscall
    // argument 1: stdout
    mov x0, #1
    // argument 2: pointer to the string to print
    ldr x1, =msg
    // argument 3: size of the string
    mov X2, #14
    // syscall number for 'write' is 64
    mov x8, #64
    // supervisor call
    svc #0

    // exiting cleanly
    // the return value of the program is 0, for success
    mov x0, #0
    // syscall for 'exit' is 93
    mov x8, #93
    svc #0
