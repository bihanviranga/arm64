    .data
buf:
    // this reserves and initializes 3 bytes of data in memory
    .byte 72, 105, 10

    .text
    .global _start
_start:
    // Print buf
    MOV X0, #1
    LDR X1, =buf
    MOV X2, #3
    MOV X8, #64
    SVC #0

    // Exit
    MOV X0, #0
    MOV X8, #93
    SVC #0
