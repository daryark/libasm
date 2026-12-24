This is a classic function prologue and epilogue — instructions that set up and clean up a function's stack frame.

**Prologue — entering the function**
```
main:
    push rbp        ; Save caller's frame pointer
    mov rbp, rsp    ; Establish our frame pointer
    sub rsp, 16     ; Reserve 16 bytes for local data
```
- rsp (Stack Pointer): Points to the current top of the stack.
- rbp (Base Pointer): Provides a stable reference point for accessing local variables and parameters.
- push rbp: Saves the previous function's rbp on the stack. It also decreases rsp by 8 bytes.
- mov rbp, rsp: Establishes the current function's stack frame.
- sub rsp, 16: Allocates 16 bytes of stack space. The stack grows toward lower memory addresses.

**Epilogue — leaving the function**
``` 
    add rsp, 16     ; Release 16 bytes
    leave           ; mov rsp, rbp + pop rbp
    ret             ; Return to caller
```

- add rsp, 16: Releases the reserved stack space.
- leave: Restores rsp to rbp, then restores the caller's rbp.
- ret: Pops the return address from the stack into the instruction pointer (rip), returning control to the caller.

Important: Here, add rsp, 16 is actually redundant because leave resets rsp to rbp anyway.

## Arguments

System V AMD64 ABI specifies where arguments go.

For integer and pointer arguments:

| Argument | Register |
| --- | --- |
| 1st |	rdi |
| 2nd |	rsi |
| 3rd |	rdx |
| 4th |	rcx |
| 5th |	r8 |
| 6th |	r9 |
| 7th+ | Stack |

- Floating-point arguments usually use xmm registers, following separate classification rules.