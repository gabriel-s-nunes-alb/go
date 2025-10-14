// Copyright 2024 The Go Authors. All rights reserved.
// Use of this source code is governed by a BSD-style
// license that can be found in the LICENSE file.

//go:build linux && ppc

package runtime

import (
	"unsafe"
)

type sigctxt struct {
	info *siginfo
	ctxt unsafe.Pointer
}

//go:nosplit
//go:nowritebarrierrec
func (c *sigctxt) regs() *sigcontext { return &(*ucontext)(c.ctxt).uc_mcontext }

func (c *sigctxt) r0() uint32  { return c.regs().sc_gregs[_REG_R0] }
func (c *sigctxt) r1() uint32  { return c.regs().sc_gregs[_REG_R1] }
func (c *sigctxt) r2() uint32  { return c.regs().sc_gregs[_REG_R2] }
func (c *sigctxt) r3() uint32  { return c.regs().sc_gregs[_REG_R3] }
func (c *sigctxt) r4() uint32  { return c.regs().sc_gregs[4] }
func (c *sigctxt) r5() uint32  { return c.regs().sc_gregs[5] }
func (c *sigctxt) r6() uint32  { return c.regs().sc_gregs[6] }
func (c *sigctxt) r7() uint32  { return c.regs().sc_gregs[7] }
func (c *sigctxt) r8() uint32  { return c.regs().sc_gregs[8] }
func (c *sigctxt) r9() uint32  { return c.regs().sc_gregs[9] }
func (c *sigctxt) r10() uint32 { return c.regs().sc_gregs[10] }
func (c *sigctxt) r11() uint32 { return c.regs().sc_gregs[11] }
func (c *sigctxt) r12() uint32 { return c.regs().sc_gregs[12] }
func (c *sigctxt) r13() uint32 { return c.regs().sc_gregs[13] }
func (c *sigctxt) r14() uint32 { return c.regs().sc_gregs[14] }
func (c *sigctxt) r15() uint32 { return c.regs().sc_gregs[15] }
func (c *sigctxt) r16() uint32 { return c.regs().sc_gregs[16] }
func (c *sigctxt) r17() uint32 { return c.regs().sc_gregs[17] }
func (c *sigctxt) r18() uint32 { return c.regs().sc_gregs[18] }
func (c *sigctxt) r19() uint32 { return c.regs().sc_gregs[19] }
func (c *sigctxt) r20() uint32 { return c.regs().sc_gregs[20] }
func (c *sigctxt) r21() uint32 { return c.regs().sc_gregs[21] }
func (c *sigctxt) r22() uint32 { return c.regs().sc_gregs[22] }
func (c *sigctxt) r23() uint32 { return c.regs().sc_gregs[23] }
func (c *sigctxt) r24() uint32 { return c.regs().sc_gregs[24] }
func (c *sigctxt) r25() uint32 { return c.regs().sc_gregs[25] }
func (c *sigctxt) r26() uint32 { return c.regs().sc_gregs[26] }
func (c *sigctxt) r27() uint32 { return c.regs().sc_gregs[27] }
func (c *sigctxt) r28() uint32 { return c.regs().sc_gregs[28] }
func (c *sigctxt) r29() uint32 { return c.regs().sc_gregs[29] }
func (c *sigctxt) r30() uint32 { return c.regs().sc_gregs[30] }
func (c *sigctxt) r31() uint32 { return c.regs().sc_gregs[_REG_R31] }

func (c *sigctxt) pc() uint32  { return c.regs().sc_gregs[_REG_NIP] }
func (c *sigctxt) msr() uint32 { return c.regs().sc_gregs[_REG_MSR] }
func (c *sigctxt) ctr() uint32 { return c.regs().sc_gregs[_REG_CTR] }
func (c *sigctxt) lr() uint32  { return c.regs().sc_gregs[_REG_LR] }
func (c *sigctxt) xer() uint32 { return c.regs().sc_gregs[_REG_XER] }
func (c *sigctxt) ccr() uint32 { return c.regs().sc_gregs[_REG_CCR] }

func (c *sigctxt) fault() uintptr { return uintptr(c.info.si_addr) }
func (c *sigctxt) trap() uint32   { return 0 }
func (c *sigctxt) error() uint32  { return 0 }
func (c *sigctxt) oldmask() uint32 { return 0 }
func (c *sigctxt) sigcode() uint32 { return uint32(c.info.si_code) }

func (c *sigctxt) set_pc(x uint32)  { c.regs().sc_gregs[_REG_NIP] = x }
func (c *sigctxt) set_lr(x uint32)  { c.regs().sc_gregs[_REG_LR] = x }
func (c *sigctxt) set_r0(x uint32)  { c.regs().sc_gregs[_REG_R0] = x }
func (c *sigctxt) set_r1(x uint32)  { c.regs().sc_gregs[_REG_R1] = x }
func (c *sigctxt) set_r2(x uint32)  { c.regs().sc_gregs[_REG_R2] = x }
func (c *sigctxt) set_r3(x uint32)  { c.regs().sc_gregs[_REG_R3] = x }
func (c *sigctxt) set_r31(x uint32) { c.regs().sc_gregs[_REG_R31] = x }
func (c *sigctxt) set_sigcode(x uint32) { c.info.si_code = int32(x) }