// Copyright 2024 The Go Authors. All rights reserved.
// Use of this source code is governed by a BSD-style
// license that can be found in the LICENSE file.

//go:build linux && ppc

#include "textflag.h"

// func Syscall6(num, a1, a2, a3, a4, a5, a6 uintptr) (r1, r2, errno uintptr)
TEXT ·Syscall6<ABIInternal>(SB),NOSPLIT,$0-40
	MOVW	R3, R10	// Move syscall number to R10. SYSCALL will move it R0, and restore R0.
	MOVW	R4, R3
	MOVW	R5, R4
	MOVW	R6, R5
	MOVW	R7, R6
	MOVW	R8, R7
	MOVW	R9, R8
	SYSCALL	R10
	MOVW	$-1, R6
	// Simple error check for PPC32 - if R3 is negative, it's an error
	CMPW	R3, R0
	BGE	syscall_ok
	NEG	R3, R5  // errno = -R3
	MOVW	R6, R3  // r1 = -1
	BR	syscall_done
syscall_ok:
	MOVW	R0, R5  // errno = 0
syscall_done:
	MOVW	$0, R4  // r2 is not used on linux/ppc32
	RET
