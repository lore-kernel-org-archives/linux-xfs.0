Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940959;
	b=sih6mZ338JzJFA/j/dg1hrqn3ODiQNQSC6EWdNQofq6FhpAUYuB4dgfIle5OEzTNhfgW
	 4BQXobYeFUb2whuHyT1RT0o54obSvnASpACTlWiFmSHOlGDNKalHXzlkXgNjUmY7hEUWH
	 c3ep7yjIUtKbtDnce/FDSiSt5AD0BXsgBOi63+DSUi7Mitp32tdEGUt1CugRYqhb46wef
	 c4jI/EojWH6FZkowmxLyuxPMVScR0//1RICiLCI7XcQ2gjJuO2iz3CDhak58jTeyAgo8T
	 TTG6m1j9D3g1KBqJiJQDnx5qhU0VWC3FqVtzELQe2NAgdiS5eTTmarDTWcwGmpsgspw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940959;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:Date:Mime-Version:From:To:Cc:
	 Subject:Content-Type:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=Sq4bfh0caIQVM/07whjnLIkeUbwYJ1c61yrCDF8GK54=;
	b=24a0BA8plztoKSXdpX5Z3fncpBoBXtnBy8I8JzRHnw3k+xMFA8to4QDlzRGsUIJrNnlZ
	 pWY3mVx0Jy+6W/y/0iMmvL5DjxirdIwvd0DRXrP11gxqCIbQsGhqxiYaOpZ7gjo6qcOdb
	 eZ6EahAjgxr6qa7pO1doVHmEWj37ikHPsycwM089aJPY+BL/vBzKOih5HzXeurq0iVdHu
	 bjQU4cglmP9D/aTTUVgRsIoSjaISukTXc2uUfvOlXF/paKipngjVmt8GwL3vXh1Ox+YLG
	 dFmLkpEgXAcdxIlkQZrKVWbqN4fU+XoFOo6kdMUteKwQwCu1YRQr7NFarTjMGbVf4sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=EBoCscIv;
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A13C606A31A;
	Tue, 22 Dec 2026 12:02:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A13C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=EBoCscIv
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jttzV21Jyz5B100;
	Tue, 22 Dec 2026 20:02:30 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1797940950;
	bh=oi6PrWmclyrBXq2/7tPtu4EboYlV+9dDLTfrZAjVINI=;
	h=Date:From:To:Cc:Subject;
	b=EBoCscIvpzXIm65lvtc5MU8TgaLs7S8wPPdKuBFcL69XG+NJR+kaRnJhrz51JufAo
	 F9kH7z85rOyweZel6hGj8EbElrSW/nUgAh1LdQzFayK5/7VmV4PIJqiLaE+1vI1Tp4
	 XBMj2jIWuT9yePVWX3YMMFXRvHtcKVtkvVptOC5h/70JYv9s8coD92PoZ5SYmRVidA
	 306gwyP/zXPOS98zMxjLt3KMXdhnq0sX1VlwdWPnNaddW+J6rae6qhGSsnPfMXFF+n
	 JDu+bdlSXzi+X4xtVAiZYPMb9EX6tzW7/OQUsTxdfQ0Tp80g5xsU1/3ajrDA3cNlou
	 Qk7tSjhYlZAgQ==
Received: from xaxapp01.zte.com.cn ([10.88.99.176])
	by mse-fl1.zte.com.cn with SMTP id 6BMC2L0K065649;
	Tue, 22 Dec 2026 20:02:21 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp01[null])
	by mapi (Zmail) with MAPI id mid32;
	Tue, 22 Dec 2026 20:02:23 +0800 (CST)
X-Zmail-TransId: 2af96b2a66cfc0f-a42dd
X-Mailer: Zmail v1.0
Message-ID: <20261222200223643d0wSft9x0T5aOZbZIaRgd@zte.com.cn>
Date: Tue, 22 Dec 2026 20:02:23 +0800 (CST)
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
Subject: =?UTF-8?B?W1BBVENIXSB4ZnM6IHRlc3QgWEZTX0lPQ19GU0NPVU5UUyBmcmVlZGF0YSB1bmRlcmZsb3c=?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6BMC2L0K065649
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Tue, 22 Dec 2026 20:02:30 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2A66D6.000/4jttzV21Jyz5B100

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
I ran ./check xfs/843 with a 2 GiB scratch device on x86_64 QEMU/KVM.
On an unfixed 7.4.0-rc5-next-20261204 kernel the test fails with:

  freedata 18446744073709551578 exceeds filesystem blocks 521728

With the XFS_IOC_FSCOUNTS clamp applied it passes.

 tests/xfs/843     | 76 +++++++++++++++++++++++++++++++++++++++++++++++
 tests/xfs/843.out |  2 ++
 2 files changed, 78 insertions(+)
 create mode 100755 tests/xfs/843
 create mode 100644 tests/xfs/843.out

diff --git a/tests/xfs/843 b/tests/xfs/843
new file mode 100755
index 0000000..db49991
--- /dev/null
+++ b/tests/xfs/843
@@ -0,0 +1,76 @@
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
+# decreasing the free block counter.
+for i in $(seq 0 2 $((nr_files - 1))); do
+	rm -f $SCRATCH_MNT/s$i
+done
+sync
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
