// Copyright 2024 The Go Authors. All rights reserved.
// Use of this source code is governed by a BSD-style
// license that can be found in the LICENSE file.

//go:build ppc

#include "textflag.h"

// uint32 ·Load(uint32 volatile* ptr)
TEXT ·Load(SB),NOSPLIT|NOFRAME,$0-8
	MOVW	ptr+0(FP), R3
	SYNC
	MOVWZ	0(R3), R3
	SYNC
	MOVW	R3, ret+4(FP)
	RET

// uint8 ·Load8(uint8 volatile* ptr)
TEXT ·Load8(SB),NOSPLIT|NOFRAME,$0-5
	MOVW	ptr+0(FP), R3
	SYNC
	MOVBZ	0(R3), R3
	SYNC
	MOVB	R3, ret+4(FP)
	RET

// uint64 ·Load64(uint64 volatile* ptr)
TEXT ·Load64(SB),NOSPLIT|NOFRAME,$0-12
	MOVW	ptr+0(FP), R3
	SYNC
	// Load 64-bit value as two 32-bit loads for PPC32
	MOVWZ	0(R3), R4  // Load high word
	MOVWZ	4(R3), R5  // Load low word
	MOVW	R4, ret+4(FP)   // Store high word
	MOVW	R5, ret+8(FP)   // Store low word
	SYNC
	RET

// void *·Loadp(void *volatile *ptr)
TEXT ·Loadp(SB),NOSPLIT|NOFRAME,$0-8
	MOVW	ptr+0(FP), R3
	SYNC
	MOVWZ	0(R3), R3
	SYNC
	MOVW	R3, ret+4(FP)
	RET

// uint32 ·LoadAcq(uint32 volatile* ptr)
TEXT ·LoadAcq(SB),NOSPLIT|NOFRAME,$0-8
	MOVW	ptr+0(FP), R3
	MOVWZ	0(R3), R3
	SYNC
	MOVW	R3, ret+4(FP)
	RET

// uint64 ·LoadAcq64(uint64 volatile* ptr)
TEXT ·LoadAcq64(SB),NOSPLIT|NOFRAME,$0-12
	MOVW	ptr+0(FP), R3
	// Load 64-bit value as two 32-bit loads for PPC32
	MOVWZ	0(R3), R4  // Load high word
	MOVWZ	4(R3), R5  // Load low word
	MOVW	R4, ret+4(FP)   // Store high word
	MOVW	R5, ret+8(FP)   // Store low word
	SYNC
	RET

// uintptr ·LoadAcquintptr(uintptr volatile* ptr)
TEXT ·LoadAcquintptr(SB),NOSPLIT|NOFRAME,$0-8
	MOVW	ptr+0(FP), R3
	MOVWZ	0(R3), R3
	SYNC
	MOVW	R3, ret+4(FP)
	RET

// void ·Store(uint32 volatile* ptr, uint32 val)
TEXT ·Store(SB),NOSPLIT|NOFRAME,$0-8
	MOVW	ptr+0(FP), R3
	MOVW	val+4(FP), R4
	SYNC
	MOVW	R4, 0(R3)
	SYNC
	RET

// void ·Store8(uint8 volatile* ptr, uint8 val)
TEXT ·Store8(SB),NOSPLIT|NOFRAME,$0-5
	MOVW	ptr+0(FP), R3
	MOVB	val+4(FP), R4
	SYNC
	MOVB	R4, 0(R3)
	SYNC
	RET

// void ·Store64(uint64 volatile* ptr, uint64 val)
TEXT ·Store64(SB),NOSPLIT|NOFRAME,$0-12
	MOVW	ptr+0(FP), R3
	MOVW	val+4(FP), R4  // High word
	MOVW	val+8(FP), R5  // Low word
	SYNC
	MOVW	R4, 0(R3)      // Store high word
	MOVW	R5, 4(R3)      // Store low word
	SYNC
	RET

// void ·StoreRel(uint32 volatile* ptr, uint32 val)
TEXT ·StoreRel(SB),NOSPLIT|NOFRAME,$0-8
	MOVW	ptr+0(FP), R3
	MOVW	val+4(FP), R4
	SYNC
	MOVW	R4, 0(R3)
	RET

// void ·StoreRel64(uint64 volatile* ptr, uint64 val)
TEXT ·StoreRel64(SB),NOSPLIT|NOFRAME,$0-12
	MOVW	ptr+0(FP), R3
	MOVW	val+4(FP), R4  // High word
	MOVW	val+8(FP), R5  // Low word
	SYNC
	MOVW	R4, 0(R3)      // Store high word
	MOVW	R5, 4(R3)      // Store low word
	RET

// void ·StoreReluintptr(uintptr volatile* ptr, uintptr val)
TEXT ·StoreReluintptr(SB),NOSPLIT|NOFRAME,$0-8
	MOVW	ptr+0(FP), R3
	MOVW	val+4(FP), R4
	SYNC
	MOVW	R4, 0(R3)
	RET

// void ·StorepNoWB(void *volatile *ptr, void *val)
TEXT ·StorepNoWB(SB),NOSPLIT|NOFRAME,$0-8
	MOVW	ptr+0(FP), R3
	MOVW	val+4(FP), R4
	SYNC
	MOVW	R4, 0(R3)
	SYNC
	RET

// Use simple implementations for atomic operations since advanced PPC32 instructions may not be available

// uint32 ·Xchg(uint32 volatile* ptr, uint32 new)
TEXT ·Xchg(SB),NOSPLIT|NOFRAME,$0-12
	MOVW	ptr+0(FP), R3
	MOVW	new+4(FP), R4
	SYNC
	MOVW	0(R3), R5      // Load old value
	MOVW	R4, 0(R3)      // Store new value
	MOVW	R5, ret+8(FP)  // Return old value
	SYNC
	RET

// uint64 ·Xchg64(uint64 volatile* ptr, uint64 new)
TEXT ·Xchg64(SB),NOSPLIT|NOFRAME,$0-20
	MOVW	ptr+0(FP), R3
	MOVW	new+4(FP), R4   // High word
	MOVW	new+8(FP), R5   // Low word
	SYNC
	MOVW	0(R3), R6       // Load old high word
	MOVW	4(R3), R7       // Load old low word
	MOVW	R4, 0(R3)       // Store new high word
	MOVW	R5, 4(R3)       // Store new low word
	MOVW	R6, ret+12(FP)  // Return old high word
	MOVW	R7, ret+16(FP)  // Return old low word
	SYNC
	RET

// uint8 ·Xchg8(uint8 volatile* ptr, uint8 new)
TEXT ·Xchg8(SB),NOSPLIT|NOFRAME,$0-6
	MOVW	ptr+0(FP), R3
	MOVB	new+4(FP), R4
	SYNC
	MOVB	0(R3), R5      // Load old value
	MOVB	R4, 0(R3)      // Store new value
	MOVB	R5, ret+5(FP)  // Return old value
	SYNC
	RET

// uintptr ·Xchguintptr(uintptr volatile* ptr, uintptr new)
TEXT ·Xchguintptr(SB),NOSPLIT|NOFRAME,$0-12
	MOVW	ptr+0(FP), R3
	MOVW	new+4(FP), R4
	SYNC
	MOVW	0(R3), R5      // Load old value
	MOVW	R4, 0(R3)      // Store new value
	MOVW	R5, ret+8(FP)  // Return old value
	SYNC
	RET

// uint32 ·Xadd(uint32 volatile* ptr, int32 delta)
TEXT ·Xadd(SB),NOSPLIT|NOFRAME,$0-12
	MOVW	ptr+0(FP), R3
	MOVW	delta+4(FP), R4
	SYNC
	MOVW	0(R3), R5      // Load current value
	ADD	R4, R5         // Add delta
	MOVW	R5, 0(R3)      // Store new value
	MOVW	R5, ret+8(FP)  // Return new value
	SYNC
	RET

// uint64 ·Xadd64(uint64 volatile* ptr, int64 delta)
TEXT ·Xadd64(SB),NOSPLIT|NOFRAME,$0-20
	MOVW	ptr+0(FP), R3
	MOVW	delta+4(FP), R4  // High word
	MOVW	delta+8(FP), R5  // Low word
	SYNC
	MOVW	0(R3), R6        // Load old high word
	MOVW	4(R3), R7        // Load old low word
	ADDC	R5, R7           // Add low words with carry
	ADDE	R4, R6           // Add high words with carry
	MOVW	R6, 0(R3)        // Store new high word
	MOVW	R7, 4(R3)        // Store new low word
	MOVW	R6, ret+12(FP)   // Return new high word
	MOVW	R7, ret+16(FP)   // Return new low word
	SYNC
	RET

// uintptr ·Xadduintptr(uintptr volatile* ptr, uintptr delta)
TEXT ·Xadduintptr(SB),NOSPLIT|NOFRAME,$0-12
	MOVW	ptr+0(FP), R3
	MOVW	delta+4(FP), R4
	SYNC
	MOVW	0(R3), R5      // Load current value
	ADD	R4, R5         // Add delta
	MOVW	R5, 0(R3)      // Store new value
	MOVW	R5, ret+8(FP)  // Return new value
	SYNC
	RET

// bool ·Cas64(uint64 volatile* ptr, uint64 old, uint64 new)
TEXT ·Cas64(SB),NOSPLIT|NOFRAME,$0-21
	MOVW	ptr+0(FP), R3
	MOVW	old+4(FP), R4    // Old high word
	MOVW	old+8(FP), R5    // Old low word
	MOVW	new+12(FP), R6   // New high word
	MOVW	new+16(FP), R7   // New low word
	SYNC
	MOVW	0(R3), R8        // Load current high word
	MOVW	4(R3), R9        // Load current low word
	CMPW	R4, R8           // Compare high words
	BNE	cas64_fail
	CMPW	R5, R9           // Compare low words
	BNE	cas64_fail
	MOVW	R6, 0(R3)        // Store new high word
	MOVW	R7, 4(R3)        // Store new low word
	MOVW	$1, R3
	MOVB	R3, ret+20(FP)
	SYNC
	RET
cas64_fail:
	MOVW	$0, R3
	MOVB	R3, ret+20(FP)
	SYNC
	RET

// bool ·CasRel(uint32 volatile* ptr, uint32 old, uint32 new)
TEXT ·CasRel(SB),NOSPLIT|NOFRAME,$0-13
	MOVW	ptr+0(FP), R3
	MOVW	old+4(FP), R4
	MOVW	new+8(FP), R5
	SYNC
	MOVW	0(R3), R6
	CMPW	R4, R6
	BNE	casrel_fail
	MOVW	R5, 0(R3)
	MOVW	$1, R3
	MOVB	R3, ret+12(FP)
	RET
casrel_fail:
	MOVW	$0, R3
	MOVB	R3, ret+12(FP)
	RET

// void ·And8(uint8 volatile* ptr, uint8 val)
TEXT ·And8(SB),NOSPLIT|NOFRAME,$0-5
	MOVW	ptr+0(FP), R3
	MOVB	val+4(FP), R4
	SYNC
	MOVB	0(R3), R5
	AND	R4, R5
	MOVB	R5, 0(R3)
	SYNC
	RET

// void ·Or8(uint8 volatile* ptr, uint8 val)
TEXT ·Or8(SB),NOSPLIT|NOFRAME,$0-5
	MOVW	ptr+0(FP), R3
	MOVB	val+4(FP), R4
	SYNC
	MOVB	0(R3), R5
	OR	R4, R5
	MOVB	R5, 0(R3)
	SYNC
	RET

// void ·And(uint32 volatile* ptr, uint32 val)
TEXT ·And(SB),NOSPLIT|NOFRAME,$0-8
	MOVW	ptr+0(FP), R3
	MOVW	val+4(FP), R4
	SYNC
	MOVW	0(R3), R5
	AND	R4, R5
	MOVW	R5, 0(R3)
	SYNC
	RET

// void ·Or(uint32 volatile* ptr, uint32 val)
TEXT ·Or(SB),NOSPLIT|NOFRAME,$0-8
	MOVW	ptr+0(FP), R3
	MOVW	val+4(FP), R4
	SYNC
	MOVW	0(R3), R5
	OR	R4, R5
	MOVW	R5, 0(R3)
	SYNC
	RET

// uint32 ·And32(uint32 volatile* ptr, uint32 val)
TEXT ·And32(SB),NOSPLIT|NOFRAME,$0-12
	MOVW	ptr+0(FP), R3
	MOVW	val+4(FP), R4
	SYNC
	MOVW	0(R3), R5
	AND	R4, R5
	MOVW	R5, 0(R3)
	MOVW	R5, ret+8(FP)
	SYNC
	RET

// uint32 ·Or32(uint32 volatile* ptr, uint32 val)
TEXT ·Or32(SB),NOSPLIT|NOFRAME,$0-12
	MOVW	ptr+0(FP), R3
	MOVW	val+4(FP), R4
	SYNC
	MOVW	0(R3), R5
	OR	R4, R5
	MOVW	R5, 0(R3)
	MOVW	R5, ret+8(FP)
	SYNC
	RET

// uint64 ·And64(uint64 volatile* ptr, uint64 val)
TEXT ·And64(SB),NOSPLIT|NOFRAME,$0-20
	MOVW	ptr+0(FP), R3
	MOVW	val+4(FP), R4    // High word
	MOVW	val+8(FP), R5    // Low word
	SYNC
	MOVW	0(R3), R6        // Load old high word
	MOVW	4(R3), R7        // Load old low word
	AND	R4, R6           // AND high words
	AND	R5, R7           // AND low words
	MOVW	R6, 0(R3)        // Store new high word
	MOVW	R7, 4(R3)        // Store new low word
	MOVW	R6, ret+12(FP)   // Return new high word
	MOVW	R7, ret+16(FP)   // Return new low word
	SYNC
	RET

// uint64 ·Or64(uint64 volatile* ptr, uint64 val)
TEXT ·Or64(SB),NOSPLIT|NOFRAME,$0-20
	MOVW	ptr+0(FP), R3
	MOVW	val+4(FP), R4    // High word
	MOVW	val+8(FP), R5    // Low word
	SYNC
	MOVW	0(R3), R6        // Load old high word
	MOVW	4(R3), R7        // Load old low word
	OR	R4, R6           // OR high words
	OR	R5, R7           // OR low words
	MOVW	R6, 0(R3)        // Store new high word
	MOVW	R7, 4(R3)        // Store new low word
	MOVW	R6, ret+12(FP)   // Return new high word
	MOVW	R7, ret+16(FP)   // Return new low word
	SYNC
	RET

// uintptr ·Anduintptr(uintptr volatile* ptr, uintptr val)
TEXT ·Anduintptr(SB),NOSPLIT|NOFRAME,$0-12
	MOVW	ptr+0(FP), R3
	MOVW	val+4(FP), R4
	SYNC
	MOVW	0(R3), R5
	AND	R4, R5
	MOVW	R5, 0(R3)
	MOVW	R5, ret+8(FP)
	SYNC
	RET

// uintptr ·Oruintptr(uintptr volatile* ptr, uintptr val)
TEXT ·Oruintptr(SB),NOSPLIT|NOFRAME,$0-12
	MOVW	ptr+0(FP), R3
	MOVW	val+4(FP), R4
	SYNC
	MOVW	0(R3), R5
	OR	R4, R5
	MOVW	R5, 0(R3)
	MOVW	R5, ret+8(FP)
	SYNC
	RET
