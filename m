Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798198382;
	b=K1jt5Em/vZThPjcTga5sE006xzt1dpy7iNA+X65ciVExRc+jXjOQ6F6lKqa81g/xqry5
	 toE836wr6mQ2czyjCBeajWdlpxW9FNFbHrrC7DJBA1u9PLjnGp6KrhzZzOjkmrOnqGNOd
	 epemPs9AhGpqYwYuFgB9t31r0hErPUIX0S5noGqH1GvQ1dWRCUKPo70mtdXHjFAIubFl1
	 3woUcs7uP7gRw/p9ca2Ovmk1mVloLTLh7AeJDqWAcjQmBj/AdH3aMld5m5rXONAd7nhDc
	 ktHR1Almyhh7KRyBz1n/J+hELEHGinf3XpEmFtInPdJURU6kOtG+jpxTCIEf8PdFafg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798198382;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:Date:Mime-Version:From:To:Cc:
	 Subject:Content-Type:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=mqvHTzdYgg61PxKgvQvHBnB35aJ6Y72CTgE1UX9g3yE=;
	b=iuCH+4HNgK6g7B7KrKTGzrx7xMA9HZ36rquIocLfZZa0nBQ4zgeRYfW/4KU5YNEeWqun
	 miGAoIFg4Xy9kQdPyAWKHWivIuYr4JEmkDRVBFsICJ8kY2CcN8jLXEMp9rKBcqJgY3Yyv
	 wGiiURTyCYee8FZnZAQc1qjlKCiKjeULNIWNuIRSLhlUe7rfTsGnKYrcCdIhNpiXaX1QS
	 hZOxHRdoqB8F1Fxiqf+/Myg5gOYtwQ6NTLsYKvSo3SuHlin1s/EOj+EXnYT8P8MgcRMF8
	 LIIDUB+/+G7cs5M8D8sjcak02jGqyjrdX0IFEd038xD1LhrJopEuqnS0oXW97W/4fGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=rEXgrWAi;
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFFBA606A31A;
	Fri, 25 Dec 2026 11:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFFBA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=rEXgrWAi
Received: from mxct.zte.com.cn (unknown [192.168.251.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jwkB30Hp9z5BNRf;
	Fri, 25 Dec 2026 19:32:59 +0800 (CST)
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jwk9r3BcSz5B7RM;
	Fri, 25 Dec 2026 19:32:48 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1798198368;
	bh=F9Dmlm54w2JBnKMX+FRpYQDwxEcnENZpdM+EECTAO9s=;
	h=Date:From:To:Cc:Subject;
	b=rEXgrWAiUKppzaqUMUTMWrHpN/E3RFxt/WWFk61mNod3GnnlWPOKg0UP0UBntPPBk
	 R6ms8A3gjJOfljDWDe8M3LXCRxLQRjiXM5OffhaV0+2nqk4apFYmkxUyUciUZk7HX8
	 vvLaGCnM1qFA9a1nN3iritZy5hp4uvYuRow1/faNL0jVwpIvjOUbhvFZPZ/NDCvdj4
	 JOgLa8ijpsZVvwPn3fFGUzG+RJfUmkeh3bF//QU3G1/BFgJ3DNHqf3T9Ixrw4vfGDz
	 K/N9lNj/Ucchit9vv2RCnXkLPRjMo8v3ajZ7a/+3D5VaE0mv4d/vOf4/DfHVY0EUvP
	 O1wdb++ZBO3UA==
Received: from xaxapp05.zte.com.cn ([10.99.98.109])
	by mse-fl1.zte.com.cn with SMTP id 6BPBWi2o093071;
	Fri, 25 Dec 2026 19:32:44 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp01[null])
	by mapi (Zmail) with MAPI id mid32;
	Fri, 25 Dec 2026 19:32:47 +0800 (CST)
X-Zmail-TransId: 2af96b2e545f591-d7442
X-Mailer: Zmail v1.0
Message-ID: <20261225193247602ZB3D905hxfP4pNsivJgwQ@zte.com.cn>
Date: Fri, 25 Dec 2026 19:32:47 +0800 (CST)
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
Subject: =?UTF-8?B?W1BBVENIIHY0XSB4ZnM6IHRlc3QgWEZTX0lPQ19GU0NPVU5UUyBmcmVlZGF0YSB1bmRlcmZsb3c=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6BPBWi2o093071
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 192.168.251.13 unknown Fri, 25 Dec 2026 19:32:59 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2E546B.000/4jwkB30Hp9z5BNRf

From: Shao Mingyin <shao.mingyin@zte.com.cn>

xfs_ioc_fs_counts() computes freedata as the estimated free block count
minus the number of blocks unavailable for allocation.  The subtraction
is performed in unsigned arithmetic and wraps when the free block
counter drops below the unavailable count, so the ioctl reports a value
close to 2^64 instead of zero.

Add a regression test that creates many small files on a 2 GiB
filesystem, fills the remaining space, remounts the filesystem to reset
the per-CPU free block counters, reserves all free space with
XFS_IOC_SET_RESBLKS, deletes every other small file, and verifies that
freedata returned by XFS_IOC_FSCOUNTS never exceeds the total number of
filesystem blocks.

Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Changes in v4:
- Cycle the mount after filling the filesystem and before reserving free
  space so that per-CPU free block counter drift cannot mask the
  underflow on SMP systems.

v3: https://lore.kernel.org/all/20261224220436747C_h2XuUG52yHlZtXRwQEz@zte.com.cn/
v2: https://lore.kernel.org/all/20261223165852519--obfDowMzvaIg-tK_-7F@zte.com.cn/
v1: https://lore.kernel.org/all/20261222200223643d0wSft9x0T5aOZbZIaRgd@zte.com.cn/

I ran ./check xfs/843 with a 2 GiB scratch device on x86_64 QEMU (TCG)
with v4 of the test.  On an unfixed 7.4.0-rc5-next-20261204 kernel the
test fails with:

  freedata 18446744073709551578 exceeds filesystem blocks 521728

With the XFS_IOC_FSCOUNTS clamp applied it passes.
---
 tests/xfs/843     | 90 +++++++++++++++++++++++++++++++++++++++++++++++
 tests/xfs/843.out |  2 ++
 2 files changed, 92 insertions(+)
 create mode 100755 tests/xfs/843
 create mode 100644 tests/xfs/843.out

diff --git a/tests/xfs/843 b/tests/xfs/843
new file mode 100755
index 0000000..062dbf9
--- /dev/null
+++ b/tests/xfs/843
@@ -0,0 +1,90 @@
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
+# The test fills a filesystem with many small files, remounts it, reserves
+# all free space, deletes every other small file, and checks that freedata
+# never exceeds the total number of filesystem blocks.
+#
+. ./common/preamble
+_begin_fstest auto enospc
+
+. ./common/filter
+
+_require_no_realtime
+_require_scratch_size $((2 * 1024 * 1024)) # 2 GiB in KiB
+_require_non_zoned_device $SCRATCH_DEV
+# resblks is an expert-mode command; _require_xfs_io_command probes "help"
+# without -x, so probe it directly.
+if $XFS_IO_PROG -x -c "help resblks" 2>&1 | grep -q "not found"; then
+	_notrun "xfs_io resblks support is missing"
+fi
+_require_xfs_io_command "statfs"
+_require_xfs_spaceman_command "prealloc"
+
+# Use a 2 GiB filesystem with 4 AGs and 4 KiB blocks.  The requirements
+# above ensure that all allocations come from the data section.
+_scratch_mkfs_xfs -d size=2g,agcount=4 -b size=4096 >> $seqres.full 2>&1
+_scratch_mount
+_require_xfs_scratch_non_zoned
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
+# Filling the filesystem on multiple CPUs leaves negative deltas in the
+# per-CPU free block counters.  Cycle the mount so that the counters are
+# reinitialized from the on-disk superblock and cannot mask the underflow.
+_scratch_cycle_mount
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
