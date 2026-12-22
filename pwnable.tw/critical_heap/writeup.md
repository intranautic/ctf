---
title: "Critical Heap++"
ctf: "pwnable.tw"
date: 2026-12-22
category: pwn
difficulty: hard
points: 600
flag_format: "FLAG{...}"
author: "OpenCode"
---

# Critical Heap++

## Summary

The binary is a non-PIE amd64 heap-management service linked with glibc 2.23.
The intended exploit combines the `realpath(path, path)` heap overflow in a
System heap with controlled frees from `TZ`/`tzset()` and a fastbin attack
against `__malloc_hook`.

## Solution

### Step 1: Recover the heap primitives with IDA

IDA decompilation shows that System heaps store a pointer returned by
`get_current_dir_name()`.  System option 3 then executes:

```c
realpath(system->path, system->path);
```

The source and destination are the same small heap allocation.  With
`PWD=.` the allocation is only large enough for `"."`, while `realpath`
writes the absolute working directory (the challenge path is longer), so the
write runs into the following chunk's metadata and corrupts its size.

The Normal heap also has an arbitrary-read format string:

```c
__printf_chk(1, normal->content);
```

This can leak a fixed-address GOT entry and therefore recover the glibc base.

### Step 2: Turn the overlap into code execution

Changing `TZ` and updating a Clock heap causes glibc 2.23's timezone handling
to free a controlled-size chunk.  After arranging a `0x70` fastbin chunk,
the corrupted oversized chunk from `realpath` is used to obtain an overlap
with it.  A renamed heap then overwrites the fastbin forward pointer with
`__malloc_hook - 0x23`.  Two allocations return a fake chunk overlapping
`__malloc_hook`; its contents are replaced with a glibc 2.23 one-gadget.

Creating another heap invokes `malloc` through the overwritten hook and
provides a shell.  In the challenge directory, running `./get_flag` and
entering the passphrase `Crazy heap !!` prints the protected flag.

Relevant offsets for the supplied libc are:

```text
__malloc_hook = libc_base + 0x3c3b10
one_gadget    = libc_base + 0x45216   # suitable glibc-2.23 candidate
```

## Flag

```text
FLAG{Cr1t1c4l_h34p_is_very_cr4zyyyyyyyyyy}
```

## Verification notes

- The supplied binary is amd64, stripped, no PIE, Full RELRO, canary and NX.
- IDA confirmed the vulnerable `realpath` call and the Normal-heap
  `__printf_chk` format-string read.
- The remote service `chall.pwnable.tw:10500` was reachable and presented the
  expected Critical Heap++ menu.
- `FLAG{Oh_y0u_f1nd_th3_s3cr3t_1n_loc4ltim3}` is a decoy obtainable through
  timezone/localtime behavior; it is not the protected challenge flag.
