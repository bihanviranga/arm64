    .data
eq_msg:
    .ascii "EQ\n"
ne_msg:
    .ascii "NE\n"

    .text
    .global _start
_start:
    MOV X0, #15
    MOV X1, #15
    // Compare X0 and X1
    CMP X0, X1
    // If they are not equal, Z = 0 (i.e not zero)
    // so we jump to not_equal
    B.NE not_equal
    // Otherwise fall through to print "EQ"
    // Print "EQ\n" and exit
    LDR X1, =eq_msg // ptr to the string
    // jump to the common print code
    B print

not_equal:
    // Print "NE\n" and
    // fall through to the common print code
    LDR X1, =ne_msg // ptr to the string

    // printing - common code for both branches
print:  
    MOV X0, #1 // 1 = stdout
    MOV X2, #3 // size of the string
    MOV X8, #64 // write syscall
    SVC #0 // supervisor call

    // Exit
    // the return value of the program is 0, for success
    MOV X0, #0
    // syscall for 'exit' is 93
    MOV X8, #93
    SVC #0
