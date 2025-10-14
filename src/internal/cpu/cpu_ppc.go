//go:build ppc

// Copyright 2024 The Go Authors. All rights reserved.
// Use of this source code is governed by a BSD-style
// license that can be found in the LICENSE file.

package cpu

const CacheLinePadSize = 32

func doinit() {
	options = []option{
		{Name: "power", Feature: &PPC32.IsPOWER},
	}

	osinit()
}

func isSet(hwc uint, value uint) bool {
	return hwc&value != 0
}

func Name() string {
	if PPC32.IsPOWER {
		return "POWER"
	}
	return ""
}