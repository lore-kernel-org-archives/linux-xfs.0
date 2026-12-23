Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016348;
	b=bXI5aCBq+YaCWvrPnqVUCEHxqFsE06EwXkdTdcHc9GFFGmSyO/w5hJZOPx5gAvEQeB9h
	 H7hTlM/DjLh1mhlVjxETlBz5YQfxdftQUOqbfq6JuMj9nkWo/2ydukGNb8SNQKcZBAtCM
	 hrOh/aXVjMXf0ENScpoE/W1CyeeMwOYZSx2J+DomaZY5nJa7+uBQAzlhi7pCPuadeLf3N
	 qT/KUQUY+1GdAjJrtjtv+UQeiEGzBl425oE4BoxQTA2Y1MyK742DJB3NRMR67APWEphRQ
	 0zG42nnucIWiXQkRwgbRv++yazk0x7G0hwHsjtNTHCADNQuMD1y2Nc5x2390D6zb3YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016348;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:Date:Mime-Version:From:To:Cc:
	 Subject:Content-Type:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=coh/WnBep730V330VmbueTSfkDz8e6LD6YPQhaUgmjs=;
	b=Tcz5Rc0TMjq4dObYJKei2qzjfr4xHy+7upj8Ek5593G+jzPDR8NZdXz3Ey4RtGC7upZN
	 OxJupkAx++oari6LrNqMG+hySq9rKl07y0tAZOby8Paa+RaLpEmErGmA+Oj4bz6NPuFVB
	 EeRK4h9uhGusgpWSsYPaWjm+STR9S21d7l9ODk+AUKGhZoxlwijCTsPx5FbhF2Ory6KwF
	 prIOM13x6bjgF3RdG1CtpRnX0/Uh950EJAQt6+uKY3EtzMJKa9o1es434b7FGfvHNk3Ve
	 kyHGfn3iYuyL3eL9nCnfD4xF0uQDGuQVTkGYd2taZr0E1LUBux+3fYJW07eOP5OfU4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=k3FOdtzz;
	arc=none smtp.remote-ip=160.30.148.35
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7758A606A333;
	Wed, 23 Dec 2026 08:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7758A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=k3FOdtzz
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jvQsQ0jTBz8XrrX;
	Wed, 23 Dec 2026 16:59:06 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1798016346;
	bh=gluGtswf26iCkoXSLOIVw4GiJdk7eI6MdWGxwSFGykE=;
	h=Date:From:To:Cc:Subject;
	b=k3FOdtzzaAIAr78+8dLkj5yYRCqWo7cLb6mJdU9Yx9zfdSIrilfBGIz5Nmnu/zxXq
	 pnAIivA2CPMSUPjuOW8cxcZFA7Im6W/BOcmrtAG3wrGCUYvIMeT/BexJp0Mzb/c2OL
	 EUywIaDPmEMUg97S8rR8VrMZOYXoxovfvMKUTG12zuErPth8P+zs9YCxDltQElzZYR
	 kvfKg4/GsxJF0WZ/x/XF/UUiqOI/GnxiH4o/MtVgmkCdvLAHzje06rHef66HFQKv+u
	 F24sv2dprstIDqqeQJ8P/i/Q9o7XRaTQM1FS5XXojoDJRG1pFo2XShnS44RRdf3esj
	 O6Wv2ebO2doWw==
Received: from xaxapp04.zte.com.cn ([10.99.98.157])
	by mse-fl2.zte.com.cn with SMTP id 6BN8womY098512;
	Wed, 23 Dec 2026 16:58:50 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp04[null])
	by mapi (Zmail) with MAPI id mid32;
	Wed, 23 Dec 2026 16:58:52 +0800 (CST)
X-Zmail-TransId: 2afb6b2b8d4c3f0-6c3fc
X-Mailer: Zmail v1.0
Message-ID: <20261223165852519--obfDowMzvaIg-tK_-7F@zte.com.cn>
Date: Wed, 23 Dec 2026 16:58:52 +0800 (CST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <fstests@vger.kernel.org>
Cc: <linux-xfs@vger.kernel.org>, <hch@infradead.org>
Subject: =?UTF-8?B?W1BBVENIIHYyXSB4ZnM6IHRlc3QgWEZTX0lPQ19GU0NPVU5UUyBmcmVlZGF0YSB1bmRlcmZsb3c=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6BN8womY098512
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Wed, 23 Dec 2026 16:59:06 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2B8D5A.000/4jvQsQ0jTBz8XrrX

From: Shao Mingyin <shao.mingyin@zte.com.cn>

xfs_ioc_fs_counts() computes freedata as the estimated free block count
minus the number of blocks unavailable for allocation.  The subtraction
is performed in unsigned arithmetic and wraps when the free block
counter drops below the unavailable count, so the ioctl reports a value
close to 2^64 instead of zero.

Add a regression test that creates many small files on a 2 GiB
filesystem, fills the remaining space, reserves all free space with
XFS_IOC_SET_RESBLKS, deletes every other small file, and verifies that
freedata returned by XFS_IOC_FSCOUNTS never exceeds the total number of
filesystem blocks.

Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Changes in v2:
- Flush pending inodegc work with xfs_spaceman before reading
  counts.freedata so the result does not depend on background inode
  inactivation timing.
- Reword the reserve refill comment to say the free block counter is not
  increased.

v1: https://lore.kernel.org/all/20261222200223643d0wSft9x0T5aOZbZIaRgd@zte.com.cn/

I ran ./check xfs/843 with a 2 GiB scratch device on x86_64 QEMU/KVM.
On an unfixed 7.4.0-rc5-next-20261204 kernel the test fails with:

  freedata 18446744073709551578 exceeds filesystem blocks 521728

With the XFS_IOC_FSCOUNTS clamp applied it passes.

 tests/xfs/843     | 82 +++++++++++++++++++++++++++++++++++++++++++++++
 tests/xfs/843.out |  2 ++
 2 files changed, 84 insertions(+)
 create mode 100755 tests/xfs/843
 create mode 100644 tests/xfs/843.out

diff --git a/tests/xfs/843 b/tests/xfs/843
new file mode 100755
index 0000000..e1e136c
--- /dev/null
+++ b/tests/xfs/843
@@ -0,0 +1,82 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Shao Mingyin <shao.mingyin@zte.com.cn>
+#
+# FS QA Test No. 843
+#
+# Test that XFS_IOC_FSCOUNTS does not report a wrapped freedata value.
+#
+# xfs_ioc_fs_counts() computes freedata as the estimated free block count
+# minus the number of blocks unavailable for allocation.  The subtraction is
+# performed in unsigned arithmetic and wraps when the free block counter drops
+# below the unavailable count.  A filesystem can enter that state by reserving
+# all free space with XFS_IOC_SET_RESBLKS and then freeing blocks: the freed
+# blocks refill the reserve pool while freespace btree growth increases the
+# unavailable count.
+#
+# The test fills a filesystem with many small files, reserves all free space,
+# deletes every other small file, and checks that freedata never exceeds the
+# total number of filesystem blocks.
+#
+. ./common/preamble
+_begin_fstest auto enospc
+
+. ./common/filter
+
+_require_scratch_size $((2 * 1024 * 1024)) # 2 GiB in KiB
+# resblks is an expert-mode command; _require_xfs_io_command probes "help"
+# without -x, so probe it directly.
+if $XFS_IO_PROG -x -c "help resblks" 2>&1 | grep -q "not found"; then
+	_notrun "xfs_io resblks support is missing"
+fi
+_require_xfs_io_command "statfs"
+_require_xfs_spaceman_command "prealloc"
+
+# Use a 2 GiB filesystem with 4 AGs and 4 KiB blocks and no realtime device.
+unset SCRATCH_RTDEV
+_scratch_mkfs_xfs -d size=2g,agcount=4 -b size=4096 >> $seqres.full 2>&1
+_scratch_mount
+
+nr_files=3000
+for i in $(seq 0 $((nr_files - 1))); do
+	$XFS_IO_PROG -f -c "pwrite 0 64k" $SCRATCH_MNT/s$i >> $seqres.full 2>&1 || \
+		_fail "failed to create small file $i"
+done
+
+# Fill the remaining space so that the reservation pins the free block
+# counter at the unavailable count.
+dd if=/dev/zero of=$SCRATCH_MNT/big bs=1M >> $seqres.full 2>&1
+[ -f $SCRATCH_MNT/big ] || _fail "failed to fill the filesystem"
+sync
+
+# Reserve far more blocks than are free.
+_scratch_resvblks 100000000 >> $seqres.full 2>&1 || _fail "resblks failed"
+
+# Free every other small file.  The freed blocks refill the reserve pool while
+# the freespace btrees grow, increasing the unavailable block count without
+# increasing the free block counter.
+for i in $(seq 0 2 $((nr_files - 1))); do
+	rm -f $SCRATCH_MNT/s$i
+done
+sync
+
+# Flush pending inodegc work so that all freed extents have updated the
+# freespace btrees before we read the block counters.
+$XFS_SPACEMAN_PROG -c "prealloc -s" $SCRATCH_MNT >> $seqres.full 2>&1 || \
+	_fail "failed to flush inodegc"
+
+freedata=$(_xfs_statfs_field $SCRATCH_MNT counts.freedata)
+f_blocks=$(_xfs_statfs_field $SCRATCH_MNT statfs.f_blocks)
+[ -n "$freedata" ] || _fail "could not read counts.freedata"
+[ -n "$f_blocks" ] || _fail "could not read statfs.f_blocks"
+echo "freedata=$freedata f_blocks=$f_blocks" >> $seqres.full
+
+# freedata can never exceed the total number of filesystem blocks.
+if [ "$($AWK_PROG -v f="$freedata" -v b="$f_blocks" \
+	'BEGIN { print (f > b) ? 1 : 0 }')" -eq 1 ]; then
+	echo "freedata $freedata exceeds filesystem blocks $f_blocks"
+fi
+
+echo "Silence is golden"
+status=0
+exit
diff --git a/tests/xfs/843.out b/tests/xfs/843.out
new file mode 100644
index 0000000..87c1350
--- /dev/null
+++ b/tests/xfs/843.out
@@ -0,0 +1,2 @@
+QA output created by 843
+Silence is golden
-- 
2.27.0
