    .data
buf:
    .skip 3

    .text
    .global _start
_start:
    // GOAL: compute 7 * 8 + 2 and print the result with a trailing newline
    // Loading the values:
    MOV X0, #7
    MOV X1, #8
    // X2 = 7 * 8
    MUL X2, X0, X1
    // X2 = 56 + 2
    ADD X2, X2, #2
    // Get the two digits of the result
    // First we do number / 10 to get the tens digit
    // X0 = 58
    // X1 = 10
    // X2 = 58 / 10
    MOV X0, X2
    MOV X1, #10
    UDIV X2, X0, X1
    // To get the ones digit, we do
    // original number - (tens digit * 10)
    // X3 = 5 * 10 = 50
    // X3 = 58 - 50 = 8
    MUL X3, X2, X1
    SUB X3, X0, X3

    // Now we have the two digits in X2 and X3
    // To get their printable ASCII versions, add 48
    // because ASCII '0' is 48
    ADD X2, X2, #48
    ADD X3, X3, #48
    // The newline character:
    MOV X4, #10

    // Copy these values to the reserved memory region
    LDR X5, =buf
    STRB W2, [X5]
    STRB W3, [X5, #1]
    STRB W4, [X5, #2]

    // Print the values in buf
    MOV X0, #1
    LDR X1, =buf
    MOV X2, #3
    MOV X8, #64
    SVC #0

    // Exit
    MOV X0, #0
    MOV X8, #93
    SVC #0
    
