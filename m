Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798276785;
	b=zim2lo/TQQHV45wGHASwH1axHV7AXpnafCkQeaFpOcYE9Mdh+bwAlJ/ExobIfKZ05i94
	 pYPqGfrNt2MlUIF02/qgYYBKSM7zpF8otpwuh990rJ2gKBU1AQnho13Uftx7YfCRt8xS8
	 4XEFwfC6WvvwOXYQUSv4Oua1qXJhc3Y27lVctsp8fx5ha2rXFxghJ2+yc0fBRxFoJScDs
	 I7HMQ4WIsKF52U6Kz1FxK+LRw3amzho/xOqGUWAld5aQlX3/7+7iLHZmGdlh/kRWaX+Ws
	 O6yVzazP66gyEUy+kglOjbGDnhX3BoLQSpO/xaPdOmJZXXaouY4BkA8cpsRdLsEvyzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798276785;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:Date:Mime-Version:From:To:Cc:
	 Subject:Content-Type:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=+qA5wVPF42zCzGzpN8/stMf6ySxGQudHV1PLIsZ77+Q=;
	b=eu1Pm93xWeTc1i4kCS1lbz7TttPm1712kKv7GQ8OFv8q4nGeT7LlRSxEdeBQ5LtLKJeq
	 /EMca5OfI689Ki3tm2xUT0AGj1bKu6o88CNLy7ZU2hdCB4JYt50NnsKCRhQE3c/p9PB6t
	 d/V9dgv47vdSOOdJPRsnGNFLKzRNX8ETfQ3Dh7zE3QNwOEDne6erDnc9N+8GposX3sXiJ
	 0ctj1Nr3IeQEjKFd3PrsiyCCdVwdpppq3RUicl6m0YgNo6KySJcrS8lKbGAur6hBgSW5s
	 qcQ/PosXNN5oja8wtcBbSbMJrNqga8HIjQkNTlnva4Rmg1ZKS9eH/OcGN4bvK0YdpYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=SKZoHKs1;
	arc=none smtp.remote-ip=160.30.148.35
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34EB0606A31A;
	Sat, 26 Dec 2026 09:19:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34EB0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=SKZoHKs1
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jxH9n6kJ8z8XrrJ;
	Sat, 26 Dec 2026 17:19:41 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1798276781;
	bh=Oha29BNwsxAZnz1Hs867i31UQ72/Wv+EG/XX1dMo/R8=;
	h=Date:From:To:Cc:Subject;
	b=SKZoHKs1l7WjgaCyPKXUamlA6943hCO/R8er/hnEasfaCS+rDTCyZfSHH1DMOnWX1
	 GHE1E75pUFB/HoP8Yl5Skq9+v5G2ExPqOYyA749r7JaYZLUlt80CORX/aiemJ6UTsu
	 vhxJ9gz5tRbQDnscp+7PCwwfqrmL5TbkZVQe5fUJBr48+BMDDEcpvL8y87rXJPoHyR
	 p0zRb8xteP1tdCOLSSpD61gFFAdpyBxGBqd0I54KVX1Xv0B7yLbt0aB4jwebuZreIH
	 KHkcZ9OW4WA11nFVNj4e0HGoEO4epqUy2yK8TEGdpXmvp+UrPnHSv4xey7klVNmFwm
	 sRU2OCtreZeqA==
Received: from xaxapp02.zte.com.cn ([10.88.97.241])
	by mse-fl1.zte.com.cn with SMTP id 6BQ9JbTv067727;
	Sat, 26 Dec 2026 17:19:37 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp02[null])
	by mapi (Zmail) with MAPI id mid32;
	Sat, 26 Dec 2026 17:19:38 +0800 (CST)
X-Zmail-TransId: 2afa6b2f86aa399-8ec98
X-Mailer: Zmail v1.0
Message-ID: <20261226171938435OtlWVh0ABIN64V_ApQiJt@zte.com.cn>
Date: Sat, 26 Dec 2026 17:19:38 +0800 (CST)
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
Subject: =?UTF-8?B?W1BBVENIIHY1XSB4ZnM6IHRlc3QgWEZTX0lPQ19GU0NPVU5UUyBmcmVlZGF0YSB1bmRlcmZsb3c=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6BQ9JbTv067727
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Sat, 26 Dec 2026 17:19:42 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2F86AD.000/4jxH9n6kJ8z8XrrJ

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
filesystem blocks.  Create the filesystem without reflink, finobt, or
rmapbt so that remounting it does not reserve per-AG metadata blocks and
leave per-CPU free block counter deltas stranded across CPUs.

Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Changes in v5:
- Create the test filesystem without reflink, finobt, or rmapbt so that
  remounting it does not make per-AG metadata reservations whose per-CPU
  fdblocks deltas can be stranded across CPUs.

v4: https://lore.kernel.org/all/20261225193247602ZB3D905hxfP4pNsivJgwQ@zte.com.cn/
v3: https://lore.kernel.org/all/20261224220436747C_h2XuUG52yHlZtXRwQEz@zte.com.cn/
v2: https://lore.kernel.org/all/20261223165852519--obfDowMzvaIg-tK_-7F@zte.com.cn/
v1: https://lore.kernel.org/all/20261222200223643d0wSft9x0T5aOZbZIaRgd@zte.com.cn/

I ran ./check xfs/843 with a 2 GiB scratch device on x86_64 QEMU (TCG)
with v5 of the test.  On an unfixed 7.4.0-rc5-next-20261204 kernel the
test fails with:

  freedata 18446744073709551578 exceeds filesystem blocks 521728

With the XFS_IOC_FSCOUNTS clamp applied it passes.

 tests/xfs/843     | 94 +++++++++++++++++++++++++++++++++++++++++++++++
 tests/xfs/843.out |  2 +
 2 files changed, 96 insertions(+)
 create mode 100755 tests/xfs/843
 create mode 100644 tests/xfs/843.out

diff --git a/tests/xfs/843 b/tests/xfs/843
new file mode 100755
index 0000000..56fd320
--- /dev/null
+++ b/tests/xfs/843
@@ -0,0 +1,94 @@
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
+# above ensure that all allocations come from the data section.  Disable
+# reflink, finobt, and rmapbt so that remounting the filesystem does not
+# reserve per-AG metadata blocks, which can leave negative per-CPU fdblocks
+# deltas stranded across CPUs.
+_scratch_mkfs_xfs -d size=2g,agcount=4 -b size=4096 \
+	-m reflink=0,finobt=0,rmapbt=0 >> $seqres.full 2>&1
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
