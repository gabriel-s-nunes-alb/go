//go:build ppc && !linux

// Copyright 2024 The Go Authors. All rights reserved.
// Use of this source code is governed by a BSD-style
// license that can be found in the LICENSE file.

package cpu

func osinit() {
	PPC32.IsPOWER = true // Assume basic POWER support for PPC32
}