Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798884772;
	b=MJjstcUpJ7Mt5E51YlRz7roiDlDigAKbqKFqx28O8QT3mwuMEwhyz6bFDQkvSLYZRzhv
	 PPKECEqKCDcpqJHGoLQIs9r1kfruxuZLxSIt0TNLvfV7Tog/7G3cqRYNHgpCEzmt+DXaI
	 axYo1IUrc0tdM13l4thEyPwMjzaxwQSLu8n2lLT+HIcxX5rj+qdSpgOyp6KZPfDFOpnlg
	 PFAWdhRDwukFWNYkCru8sF2G0Taf87gfBvdhMopwyWFQNAwRUCo1YSFe92DaQm/9v/SEl
	 HZj3n6pcl6FeIDTtCpQUcnNadz0zJ0rjspadWab56Jl5oRML+EcFyXeXn1Rp0mdz1+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798884772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BZFgb18aiUXDP15H8c3maoPOoOW1an5ykJPkojPX8Os=;
	b=Mg44VBG0hCvpQU6yD76F5ILm62pIm6GF3OL/FGADFnVbpPw2vddVTJ4RL9/iPkMjByfv
	 gZ8EYwWSKp3Oni6da4Dq8KyyRe4v5hnuktQgBOyf04O6y6wbf90LeTq2XwY86uHSywtDb
	 9D6GeWJBF/acIaZQO4Cubz1TQmeEZVs+ndSp8b861KHJlUiAoXHMg2mIbYvRPjpjgWk3X
	 ZxJvQSAYo/T0ej1Gdl+eR83CjXEx+quq5SDikQqBTsr4tj7pl5GLReg07sSfTWaUCjqaT
	 41AlqDKi9wJEd5EYbQcxGbTcp5Wws07unqcLGsANkNQ9lYjKYv+I+81gMvszs2TKbOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rkz43vzY;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FDF4606A31F
	for <linux-xfs@vger.kernel.org>; Sat,  2 Jan 2027 10:12:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FDF4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rkz43vzY
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bf4c07bef1so8235675e9.3
        for <linux-xfs@vger.kernel.org>; Sat, 02 Jan 2027 02:12:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798884768; x=1799489568; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BZFgb18aiUXDP15H8c3maoPOoOW1an5ykJPkojPX8Os=;
        b=rkz43vzYb4aTgCWaWuLLnHDA0ibk/eYwBsAOl2qfuygd5G5eGQpgn1fnCoLdNDncZb
         ki1Z32H4wDckyX/t+fCvD2s5DXZaf79SOXMaihJ4dsU0EDN8XhmZKIgVHw94yQ2A88d0
         INr94SGr9pAQp9jEwbgFunt6TQ4U4v33RIXdV8ej6VH3cmb0zHe8GO9P88NTpHO+LjjE
         OC+0OyEOWrt4yXpKcAxjMAvxQziZSxZzDg1rJ9+UT8DGz5SCAkSQQelzMObHNR86iDun
         er5c9yfSTZ8xtQPrCP62al57Qs8pQ4Q7R+1rjuM/r/UX8DTc0K1ZkTiLF+GLYYC0MJk1
         QuNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798884768; x=1799489568;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BZFgb18aiUXDP15H8c3maoPOoOW1an5ykJPkojPX8Os=;
        b=SHSPBF0frreZW2dRQ/3Y+PBGfiZ0cBB9kI1GmxtBj8TKVOrNJUnVWeAI/LHBhmLyhm
         nTy+u1YwjBqcFk5+z6tnpoy1e5nsAz3pXb8O2Cj7C9yq05afDm2SPTOsooLaKN0rjSw7
         7lZ6TIZ9jRnYVowdBAuZm61Ptv0VK/74o9wB3QN0gg9Pv1ciawnR+OkeOurgtvhNeEAx
         k6VaULBZoUOfdORoXonnR9LEt6ZSga3ke4C18GM4NiLgyg3Q++i50ouSFIFlwfZxvGpk
         LdjFXQxYVk+g/fBrz7lnwHMgf/MiN3jcc3XljvFtD8TPA+Vm04Dd6+QHMaf7yBhiU7P1
         5+Cw==
X-Forwarded-Encrypted: i=1; AL+hErGP3A/eLh9KL6x9uitWIZYEkWVUac0u9MDIu1d6qVRxgPyG6+Unj3PsMYuIiwPwOaIXB2+v0nfapds=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbNcgqtAnwMPI8GHKqXe+YmNd7TTXCddg2twy00qiWWWbPFGs7
	YxYBnJj4ZW86r/BAgkhmW+ioQDsTvqYVA+Xs3O8aCpuANwVXIZKb0mVpOxdyGzbfcu0=
X-Gm-Gg: AZFdTZdQUqIlVnMg2dVbVIDKshICR5icoW690r4vR9Dtb8MuhsfMGccshMBD6QXISC2
	70NonSI4IwemHdHdzHf9WtKp3Uy94UHEuVx/vIFlBuWpj6bXyEm/5oYfM57m973FzrCA++AUIka
	XnxXDPGuzgUxKfSkgJZYjIwgnPSt0Tpq58ILwK43VZZVf+mq19JCxcUgwqLaCHNtEQTlEjKPgg5
	Ff5d46NXBWcCQNqcjz6+BPO0XHfX/89GGPfI3UegUIISRfQCwjez4yZdVeGIARsaIgGMmnMVyW0
	tEhHoW3uQxKh1sJOAFFcKVCfulOVLGoPMujmhDeclVdpXG0O1rd/fB0zVsMZZtCLuoT6j4z9Qjh
	zIZnAcOtXza4Fu3Wws93MgzNqTp8PMck3X4BrQrCrDLBKwGGJYOpZehthXYx1c45JbYp2cppQqJ
	p61QN/Az4KlQ0C1K69l/cHe+9Lhb3oud9FNUbik5qubB0GlK4dafMHXIKbM43wUUJKJF3jqbuez
	xQ50eccBfO0XWBr+kVM0n6YCL2WhhdM5aRksDBQF61dSY2Sf2nEaWtESZIqI4nMdtHt5rZZWszC
	njUkQQMXeBu6wlj6tkXL2ftz6CTYZjl/eg==
X-Received: by 2002:a05:600c:e547:10b0:4bd:d033:5ba5 with SMTP id 5b1f17b1804b1-4bdd0335e38mr331621045e9.29.1798884768137;
        Sat, 02 Jan 2027 02:12:48 -0800 (PST)
Received: from LENOVO.zte.com.cn ([178.135.20.28])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm831458615e9.10.2027.01.02.02.12.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 02:12:47 -0800 (PST)
From: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>
To: Carlos Maiolino <cem@kernel.org>
Cc: Brian Foster <bfoster@redhat.com>,
	Christoph Hellwig <hch@lst.de>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Jan Kara <jack@suse.cz>,
	linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH v2] xfs: fix stale data and lost mmap writes after a direct write beyond EOF
Date: Sat,  2 Jan 2027 12:12:44 +0200
Message-ID: <20270102101244.533969-1-karimjobeily@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

With blocksize < PAGE_SIZE, the folio that straddles EOF can hold data
in blocks beyond EOF that are holes: a store through a shared mapping
can go anywhere up to the end of the page, while ->page_mkwrite only
reserves blocks up to EOF.

When a write moves EOF beyond such blocks, what was stored there has to
be zeroed, and the folio has to be write-protected so that the next
store calls ->page_mkwrite again. For a buffered write iomap does that
with pagecache_isize_extended(), and truncate does it from
truncate_setsize(). A direct write that starts beyond EOF does neither,
and it writes back and invalidates the page cache over its own range
only.

Until commit c770f997a422 ("xfs: only flush when COW fork blocks overlap
data fork holes") most of this was covered by the zero range in
xfs_file_write_zero_eof(): it flushed dirty page cache over a hole, and
writeback zeroes the folio beyond EOF and write-protects it. Since that
commit the folio stays as it is:

	pwrite(fd, buf, 1000, 0);		/* 1k blocksize */
	p = mmap(NULL, 4096, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
	p[0] = 1;
	memset(p + 3600, 0xee, 400);
	pwrite(dfd, abuf, 4096, 8192);		/* O_DIRECT */
	pread(fd, buf, 4096, 0);		/* 1) */
	memset(p + 1500, 0x44, 2000);
	msync(p, 4096, MS_SYNC);		/* 2) */

1) Bytes 3600..3999 read back as 0xee instead of zeroes. They are
   written to disk if a later write allocates that block.

2) The stores to 1500..3499 do not fault, as the folio is still mapped
   writable, so no blocks are reserved for them. Writeback skips them,
   msync() returns 0, and they read back as zeroes once the folio is
   evicted.

The flush never covered a store made while the write is in flight: it
faults, ->page_mkwrite sees the old i_size, and the folio is writable
again with blocks reserved up to the old EOF only. So 2) also happens
before that commit if p[0] is stored between io_submit() and
io_getevents() of an AIO write.

Handle the folio where the write updates i_size, in ->end_io, with page
faults locked out: take the MMAPLOCK, write-protect the folio, zero it
from the old EOF to the start of the write or to the end of the folio,
update i_size, and drop the lock. A store made before that is zeroed as
data beyond EOF; a store made after it faults and sees the new i_size.

The zeroing cannot be left for after the update, which is where
pagecache_isize_extended() does it, and only for a dirty folio. If the
folio is written back in between, it is clean by then and the stale
data stays. And a task that sees the new i_size may store to these
blocks at once; zeroing after that destroys its data.

For the MMAPLOCK to be taken in ->end_io, the write has to complete in
the context of the task that submitted it, with i_size stable. A write
that starts beyond EOF already takes the IOLOCK exclusively and waits
for in-flight direct I/O in xfs_file_write_checks(). If the block size
is smaller than the page size, keep the lock instead of demoting it and
wait for the write (IOMAP_DIO_FORCE_WAIT). An unaligned extending write
is exclusive and synchronous for other reasons already. Everything that
waits for direct I/O to drain while it holds the MMAPLOCK takes the
IOLOCK first, so it cannot wait for a write that is about to take the
MMAPLOCK in its completion.

Nothing changes if the block size is the page size, or for a write that
does not start beyond EOF.

Found with a randomized file operation tester that compares every read
with an in-memory model and stores data beyond EOF through mmap, run
on User Mode Linux; the sequence above was reduced from its failures.
An AI coding assistant (Claude) was used to write the tester, to
analyse the failures and to prepare this patch.

Fixes: c770f997a422 ("xfs: only flush when COW fork blocks overlap data fork holes")
Cc: stable@vger.kernel.org # v7.1+
Signed-off-by: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>
---
v1: https://lore.kernel.org/r/20270101163252.471705-1-karimjobeily@gmail.com

Changes since v1, all of them from the review that Sashiko made of the
two v1 patches:

 - One patch instead of two. v1 wrote the EOF folio back before the
   write (patch 1) and called pagecache_isize_extended() once
   iomap_dio_rw() had returned (patch 2). Now the folio is handled in
   ->end_io, before i_size is updated, with the MMAPLOCK held.

 - v1 left a window between the i_size update and that call, and a
   store made in it to the blocks just exposed was zeroed. With a test
   that stores as soon as fstat() shows the new size, v1 loses the data
   in 7 of 2000 rounds on 1k blocks, and in 2000 of 2000 rounds if the
   write is O_SYNC. With this patch: 0 of 2000 in all cases listed
   below. Writeback in that window cannot leave stale data in the folio
   any more either, as the folio is zeroed before i_size moves.
   (Buffered writes, truncate and fallocate have this window on base
   too, through pagecache_isize_extended(): 1021, 762 and 1310 of 2000
   rounds in the same test on 1k blocks. That is not touched here.)

 - v1 made the call only if iomap_dio_rw() returned more than 0, so not
   if an error came back after i_size had been updated. The return
   value plays no role now.

 - v1 wrote the folio back for every write beyond EOF with blocksize <
   PAGE_SIZE. There is no writeback now, and the MMAPLOCK is only taken
   if the page with EOF has a block behind the EOF block and the write
   starts behind that block, which is the test that
   pagecache_isize_extended() makes.

 - iolock and dio_flags are set again at the retry label of
   xfs_file_dio_write_atomic().

 - Not taken over: to keep the exclusive IOLOCK only if that test says
   so when the write is submitted. Once the lock is dropped, an append
   can move EOF into another page while the write is in flight, a task
   can store beyond the new EOF in that page, and the completion, which
   cannot take the MMAPLOCK then, moves EOF past it: the same bug in a
   smaller window. So the write stays exclusive whenever it starts
   beyond EOF with blocksize < PAGE_SIZE, and the test is made at
   completion, where it is exact. If you prefer the narrower condition
   and accept that window, it is a small change in
   xfs_dio_write_extends_eof_folio().

What this costs: a write that starts beyond EOF takes the IOLOCK
exclusively and drains direct I/O before it is submitted as it is, so
these writes are serialised against each other today. What changes for
blocksize < PAGE_SIZE is that other I/O on the file waits until the
write is done, and that an AIO write of this kind completes before
io_submit() returns.

Measured with 600 AIO direct writes of 1024 bytes at offsets i * 8192,
so that each starts beyond EOF, on a dm-delay device that holds writes
for 2 ms, 1k blocks, 2-CPU guest, six runs each:

                                  base             this patch
  1 per io_submit()               1.73 - 1.82 s    1.74 - 1.80 s
  8 per io_submit()               1.63 - 1.81 s    1.75 - 1.80 s
  8 per io_submit(), and a        1.65 - 1.73 s    1.93 - 2.05 s
  thread doing O_DIRECT reads     1149 - 1394      600 reads

With 8 per io_submit(), base spends 1.43 to 1.59 s of the time inside
io_submit() already; with the patch all of it is. With the patch the
reader gets one read in per write. With 4k blocks these writes are not
block aligned and take the unaligned path, where nothing changes (600
to 602 reads with and without the patch).

The loss of stores made while the write is in flight is older than the
commit in the Fixes tag; it is there since pagecache_isize_extended()
exists (90a8020278c1). I did not add a second tag, as I do not think
this part alone is worth a backport further than v7.1. Say if you want
one.

Testing, all on f69035c81d74 with and without this patch, in a 4-CPU
KVM guest (x86-64, 4k pages, CONFIG_XFS_DEBUG=y,
CONFIG_TRANSPARENT_HUGEPAGE=y, xfsprogs 6.6), with -b size=1024, 2048
and 4096:

 - dio-eof-mmap.c from the v1 cover letter, 1k blocks. "stale" of 400
   bytes stored beyond EOF before the write, "lost" of 2000 bytes
   stored after it:

                  base          this patch
     direct       400 / 2000    0 / 0
     aio          400 / 2000    0 / 0
     aio-store    400 / 2000    0 / 0
     unaligned    400 / 2000    0 / 0
     atomic       400 / 0       0 / 0
     buffered     0 / 0         0 / 0

   2k blocks: 400 / 1452 on base, 0 / 0 with the patch. 4k blocks:
   0 / 0 on both. New in v2: direct, aio and unaligned also with O_SYNC
   and with O_DSYNC, three runs each: same numbers.

 - The test for the window that v1 left (a thread stores 1000 bytes
   beyond the old EOF as soon as fstat() shows the new size; they must
   be in the page cache and, after msync(), on disk), 2000 rounds each
   without a flag, with O_SYNC and with O_DSYNC: 0 rounds fail on 1k,
   2k and 4k blocks. v1: 7, 2000 and 1999 of 2000 on 1k blocks.

 - The stress program of v1 (four AIO direct writes beyond EOF
   submitted at once while a thread stores into the mapped EOF page):
   300 rounds each on 1k, 2k and 4k blocks without a failure. On base
   five of the first five rounds fail on 1k and five of the first nine
   on 2k (the program stops after five).

 - fsx from fstests, 30000 operations per run:
   fsx -q -S 0 -e 1 -Z with -r/-w/-t 4096, 1024 and 512, two runs each,
   and fsx -q -S 0 -e 1 (buffered), two runs, on 1k, 2k and 4k blocks:
   24 of 24 runs pass. On base with 1k blocks, 6 of 6 runs with -Z fail
   ("READ BAD DATA") within 20000 operations.

 - The tester that found this (buffered, direct and mmap I/O against an
   in-memory model, data stored beyond EOF up to the end of the page),
   2500 operations per run, seeds 1 to 7: 21 of 21 runs pass on 1k, 2k
   and 4k blocks. On base with 1k blocks 3 of 7 fail.

 - With PROVE_LOCKING, DEBUG_ATOMIC_SLEEP and DEBUG_VM in addition: all
   of the above in shorter form on 1k and 2k blocks, and fsstress -n
   1500 -p 6 with more weight on dwrite, mwrite, truncate, fallocate,
   punch and zero. Also a direct write beyond EOF whose source buffer
   is a shared mapping of the EOF page of the same file, so that the
   write faults the page in when it is submitted and handles it when it
   completes, sync and AIO. No hang, right data, no lockdep report,
   nothing else in the kernel log, xfs_repair -n clean.
   fstests -g quick with -b size=1024 on that kernel: 1034 tests, 211
   not run, generic/453 and 454 fail as below.

 - fstests (51346b3cce8c), with the patch:

     -g quick, -b size=1024:          1034 tests, 210 not run, 2 fail
     -g quick, default mkfs (4k):     1034 tests, 208 not run, 3 fail
     -g auto -x quick, -b size=1024:   271 tests,  91 not run, 3 fail

   generic/453 and 454 fail in both quick runs, generic/794 with 4k
   blocks, and generic/753 and 754 in the long run. These are the
   failures of v1, and they fail in the same way without the patch,
   see the v1 cover letter. generic/224 was excluded from the long run
   this time, for the reason given there.

   New in the long run is xfs/155: "Repair failed to clear NEEDSREPAIR
   on the 196 writes test". The test kills xfs_repair (6.6 here) after
   a given number of writes. This time that was while it wrote a new
   log, and the xfs_repair run after it could not find the log head.
   The file system is not mounted while that happens. In the v1 run
   xfs_repair got to the end of that step and the test passed, and run
   alone it passes 5 of 5 times with and 5 of 5 times without the
   patch.

Not tested: real hardware, page sizes other than 4k, zoned and realtime
devices, hardware atomic writes (the atomic line above is the COW
fallback). xfs_zoned_dio_write_end_io() gets the same call as
xfs_dio_write_end_io(); I have no zoned setup, so that is by reading
only.

xfs_dio_write_zero_eof_folio() is pagecache_isize_extended() with the
order changed: write-protect and zero first, then update i_size, with
faults locked out over both. exfat has exfat_pagecache_isize_extended()
for the same order. The ext4 series adds the same helper with ext4
locking; if you would rather have one function next to
pagecache_isize_extended() in mm/truncate.c that both call, I can do
that.

The test for the window and dio-eof-mmap.c with the sync flags are in
one program at the end of the cover letter of the ext4 series, which
has the same two problems in its own direct write path ("[PATCH v2 0/2]
ext4: stale data and lost mmap writes when a file grows past a mapped
EOF folio" on linux-ext4 and linux-fsdevel). I also have it as an
fstests test; it fails on base with 1k blocks and passes with this
patch.

 fs/xfs/xfs_file.c | 123 +++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 117 insertions(+), 6 deletions(-)

diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
index f55a2de84..0cad5e384 100644
--- a/fs/xfs/xfs_file.c
+++ b/fs/xfs/xfs_file.c
@@ -35,6 +35,7 @@
 #include <linux/backing-dev.h>
 #include <linux/mman.h>
 #include <linux/mount.h>
+#include <linux/rmap.h>
 #include <linux/filelock.h>
 #include <linux/bio-integrity.h>
 
@@ -562,6 +563,78 @@ xfs_zoned_write_space_reserve(
 			flags, ac);
 }
 
+/*
+ * A store through a shared mapping can put data anywhere in the page that
+ * straddles EOF, while ->page_mkwrite only reserves blocks up to EOF.  If the
+ * block size is smaller than the page size, the blocks behind the EOF block in
+ * that page can be holes: data stored there is beyond EOF, and nothing is
+ * reserved to write it back.  A direct write that starts beyond EOF moves
+ * these blocks inside i_size without touching the folio.
+ *
+ * So before such a write updates i_size, write-protect the folio and zero it
+ * from EOF to the start of the write or to the end of the folio.  No stale data
+ * is exposed then, and the next store calls ->page_mkwrite again, which
+ * reserves blocks up to the new EOF.  Page faults are locked out from here
+ * until the caller has updated i_size and drops the MMAPLOCK.
+ *
+ * This is what pagecache_isize_extended() does after an i_size update, with
+ * the same test for when there is nothing to do.  Here it is done before the
+ * update and atomically with it: after the update, the folio could be written
+ * back and a task could store to these blocks before the folio is handled.
+ *
+ * Such a write holds the IOLOCK exclusively until it has completed, see
+ * xfs_dio_write_extends_eof_folio().  So i_size is stable here, this runs in
+ * the context of the task that submitted the write, and no task that holds the
+ * MMAPLOCK can be waiting for direct I/O to drain.
+ *
+ * Returns true if the MMAPLOCK was taken.
+ */
+static bool
+xfs_dio_write_zero_eof_folio(
+	struct xfs_inode	*ip,
+	loff_t			pos)
+{
+	struct inode		*inode = VFS_I(ip);
+	unsigned int		bsize = i_blocksize(inode);
+	loff_t			isize = i_size_read(inode);
+	loff_t			rounded_isize;
+	struct folio		*folio;
+
+	if (bsize >= PAGE_SIZE)
+		return false;
+	/* Is there a block behind the EOF block in the page with EOF? */
+	rounded_isize = round_up(isize, bsize);
+	if (pos <= rounded_isize || !(rounded_isize & (PAGE_SIZE - 1)))
+		return false;
+
+	xfs_assert_ilocked(ip, XFS_IOLOCK_EXCL);
+	xfs_ilock(ip, XFS_MMAPLOCK_EXCL);
+
+	folio = filemap_lock_folio(inode->i_mapping, isize >> PAGE_SHIFT);
+	if (IS_ERR(folio))
+		return true;
+
+	/*
+	 * See folio_clear_dirty_for_io() for details why folio_mark_dirty()
+	 * is needed.
+	 */
+	if (folio_mkclean(folio))
+		folio_mark_dirty(folio);
+
+	/* Writeback has zeroed a clean folio beyond EOF already. */
+	if (folio_test_dirty(folio)) {
+		size_t		offset = isize - folio_pos(folio);
+		size_t		end = min_t(loff_t, pos - folio_pos(folio),
+					    folio_size(folio));
+
+		folio_zero_segment(folio, offset, end);
+	}
+
+	folio_unlock(folio);
+	folio_put(folio);
+	return true;
+}
+
 /*
  * We need to lock the test/set EOF update as we can be racing with
  * other IO completions here to update the EOF. Failing to serialise
@@ -608,6 +681,7 @@ xfs_zoned_dio_write_end_io(
 	struct inode		*inode = file_inode(iocb->ki_filp);
 	struct xfs_inode	*ip = XFS_I(inode);
 	unsigned int		nofs_flag;
+	bool			mmap_locked;
 
 	ASSERT(!(flags & (IOMAP_DIO_UNWRITTEN | IOMAP_DIO_COW)));
 
@@ -622,7 +696,10 @@ xfs_zoned_dio_write_end_io(
 	XFS_STATS_ADD(ip->i_mount, xs_write_bytes, size);
 
 	nofs_flag = memalloc_nofs_save();
+	mmap_locked = xfs_dio_write_zero_eof_folio(ip, iocb->ki_pos);
 	error = xfs_dio_endio_set_isize(inode, iocb->ki_pos, size);
+	if (mmap_locked)
+		xfs_iunlock(ip, XFS_MMAPLOCK_EXCL);
 	memalloc_nofs_restore(nofs_flag);
 
 	return error;
@@ -639,6 +716,7 @@ xfs_dio_write_end_io(
 	struct xfs_inode	*ip = XFS_I(inode);
 	loff_t			offset = iocb->ki_pos;
 	unsigned int		nofs_flag;
+	bool			mmap_locked;
 
 	ASSERT(!xfs_is_zoned_inode(ip));
 
@@ -664,6 +742,7 @@ xfs_dio_write_end_io(
 	 * task-wide nofs context for the following operations.
 	 */
 	nofs_flag = memalloc_nofs_save();
+	mmap_locked = xfs_dio_write_zero_eof_folio(ip, offset);
 
 	if (flags & IOMAP_DIO_COW) {
 		if (iocb->ki_flags & IOCB_ATOMIC)
@@ -694,6 +773,8 @@ xfs_dio_write_end_io(
 	error = xfs_dio_endio_set_isize(inode, offset, size);
 
 out:
+	if (mmap_locked)
+		xfs_iunlock(ip, XFS_MMAPLOCK_EXCL);
 	memalloc_nofs_restore(nofs_flag);
 	return error;
 }
@@ -734,6 +815,29 @@ static const struct iomap_dio_ops xfs_dio_zoned_write_ops = {
 	.submit_flags	= IOMAP_SUBMIT_F_IOEND,
 };
 
+/*
+ * A direct write that starts beyond EOF has to handle the folio that straddles
+ * the old EOF when it updates i_size, see xfs_dio_write_zero_eof_folio().  For
+ * that, nothing else may move i_size while the write is in flight, and its
+ * completion must be able to take the MMAPLOCK.  So such a write keeps the
+ * exclusive IOLOCK that xfs_file_write_checks() took for it, and waits for its
+ * completion.
+ *
+ * Whether the folio needs anything depends on where EOF is once the write
+ * completes, and a write at EOF that runs at the same time could move it.  So
+ * the test here does not look at where in its page EOF is now.
+ */
+static inline bool
+xfs_dio_write_extends_eof_folio(
+	struct xfs_inode	*ip,
+	struct kiocb		*iocb,
+	unsigned int		iolock)
+{
+	return iolock == XFS_IOLOCK_EXCL &&
+	       i_blocksize(VFS_I(ip)) < PAGE_SIZE &&
+	       iocb->ki_pos > i_size_read(VFS_I(ip));
+}
+
 /*
  * Handle block aligned direct I/O writes.
  */
@@ -771,9 +875,12 @@ xfs_file_dio_write_aligned(
 	/*
 	 * We don't need to hold the IOLOCK exclusively across the IO, so demote
 	 * the iolock back to shared if we had to take the exclusive lock in
-	 * xfs_file_write_checks() for other reasons.
+	 * xfs_file_write_checks() for other reasons.  The exception is a write
+	 * that has to handle the folio with the old EOF when it completes.
 	 */
-	if (iolock == XFS_IOLOCK_EXCL) {
+	if (xfs_dio_write_extends_eof_folio(ip, iocb, iolock)) {
+		dio_flags |= IOMAP_DIO_FORCE_WAIT;
+	} else if (iolock == XFS_IOLOCK_EXCL) {
 		xfs_ilock_demote(ip, XFS_IOLOCK_EXCL);
 		iolock = XFS_IOLOCK_SHARED;
 	}
@@ -834,9 +941,9 @@ xfs_file_dio_write_atomic(
 	struct kiocb		*iocb,
 	struct iov_iter		*from)
 {
-	unsigned int		iolock = XFS_IOLOCK_SHARED;
+	unsigned int		iolock;
 	ssize_t			ret, ocount = iov_iter_count(from);
-	unsigned int		dio_flags = 0;
+	unsigned int		dio_flags;
 	iomap_iter_next_fn	next;
 
 	/*
@@ -849,6 +956,8 @@ xfs_file_dio_write_atomic(
 		next = xfs_direct_write_iomap_next;
 
 retry:
+	iolock = XFS_IOLOCK_SHARED;
+	dio_flags = 0;
 	ret = xfs_ilock_iocb_for_write(iocb, &iolock);
 	if (ret)
 		return ret;
@@ -857,8 +966,10 @@ xfs_file_dio_write_atomic(
 	if (ret)
 		goto out_unlock;
 
-	/* Demote similar to xfs_file_dio_write_aligned() */
-	if (iolock == XFS_IOLOCK_EXCL) {
+	/* Demote or not as in xfs_file_dio_write_aligned() */
+	if (xfs_dio_write_extends_eof_folio(ip, iocb, iolock)) {
+		dio_flags |= IOMAP_DIO_FORCE_WAIT;
+	} else if (iolock == XFS_IOLOCK_EXCL) {
 		xfs_ilock_demote(ip, XFS_IOLOCK_EXCL);
 		iolock = XFS_IOLOCK_SHARED;
 	}

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.43.0

