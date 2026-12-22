Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797904660;
	b=02jJ88R+VeIzBC4JCeuckgdPkH9Z93VBEtCmf1vUOOOFb1Jqfvxa2iIKSXXW8FzD5YTH
	 2xJnSVBwmfzjghaCgseWye9+DFR1p1fsTbORwY8r+pooLmbGbWNKWOHQyzrJaWv/N+A2z
	 W4eZebzeq/UOXY70gkbLCBysWm+5FcNFz4cmvr5r/UvVcAM437HFrghAFju6uiIulkgOD
	 pUuMsq2oojtTNECPVN2Xaz95k7RK+HdPrFc+fXaZbAZuLex2r17c0Pihxbhu0iCDmmZOI
	 HEZpApHsq83ekJngByuZXOD+dQ/bjWVczUGR60HM8eOQ/phITPWeLGgLAc2JLc/SNcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904660;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dRbdE8Etv5zz+AsM9uTTFkOAf6Y3drwnhvFwd2ewtWk=;
	b=2fbh2SIHLoE0TXZL0llcUS0Pnfqv4nd8PvlzwxGCXVhMDfF+jmKXdhINil4Qc54Om9ei
	 OWRWG+CG28pjqN3/qKP2sN3PSSNVdNflN/poFxHy4ccuhV7ne5w9Yr+PMAnMgih9sRtb1
	 LGQfzEODJufODfFl5QfawLL0IK+LuJVLMnM4b7OqBekJNg1FmMSyTCVB4Ci/r0OZcwCzd
	 KrCo/OCPqOl+eb66tep20iF2VZhfuL2OHng0/PhOoTV8y7XsoSo/qWExsQj2EP2KUxBNC
	 kf71Ub/VnfHbrtLiUSprbZe6jgK3Is4db5bGrihaytp1SJb6Ig2/OUHOx/BLFiozYPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kyytEHUy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA97606A333;
	Tue, 22 Dec 2026 01:57:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kyytEHUy
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797904660;
	b=TtUzeiNvndrMm5MPDr6MietDjhN0dqDBEnyEncbAPj2gTJeX+XXTnr+Joy6GZnn8uD9+
	 9hsC6/yMuLnUzycqOxST6tzNJyGU6Ldn4eRfRt3HfO/qHEPSEU+ZjMHfWWGRh6JhwW1Io
	 AFmPUvaL7LQKsPeO84IF/00tMgrOinznTcatm9NH3mpX+CdB2X3DoloWPYi65h1RKe3ny
	 8mTDPNcJsZHm6r+cehcFztbw9f3xPtSmLTIhmPsJON6FIeULaoMcIktPvZ+rQbNEqic5d
	 /tqrlTz2+6WzocQQk+gieJH2SpGV8XFoQjY6HPOegGbflE3prTaNSUY9R/XFtj9gB/A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797904660;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dRbdE8Etv5zz+AsM9uTTFkOAf6Y3drwnhvFwd2ewtWk=;
	b=gMLEO/U3KrlSpAHMvgJ4piHHQBXa9NQ/CEgk3PH/966rYeBHLEWHuYtcxMUIMo3f0920
	 bAurxyAZLqdVPnCepKk7+igDl2CBDfd24c7tW13rMsoUVCQbv9l9UFuhu5S2jOo0sdCSM
	 wQJwitUJKXQuU07VS7iAmAjK2VuMmIR84MnwdxDmO3J4veMAiGVMuaNPtSf29WHXp2PDU
	 kgI0Y7Rk5D010KFoVbm9bKl9iIIdL3aCcB/GK0K9d/sC1kPgvyYnxw+/hI/sUJ6LwDZGf
	 exK2UPdMhFyUfCr1MrbS1WtYoUmK4rAAnQnjn+OHcbX006Uq9nFr10QObu+y7pQwfrg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F175E1F000D9;
	Tue, 22 Dec 2026 01:57:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797904660;
	bh=dRbdE8Etv5zz+AsM9uTTFkOAf6Y3drwnhvFwd2ewtWk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=kyytEHUyctkLG7Iz6w2fh9HscnhProsh/xinAeCsgT1vQ5i1FL7pXLRdtH2GS7Wou
	 E6AiU4RSWeUnbm6P+336SzgIK0+g4Wfmqp0w8uBVJJKtz4aIeLAM0KNAliOaQoRM0y
	 rLn1ePo8PxSG0xIu8gcMDby7DqRA+ZC20rzMwUAUZI81kX1TPND/ulRPg8K+nJG5JQ
	 slH8JP73l0/lB+3bBDE3Uf/pLz+IifE+21AuhMdLkV3fw0XlNVAe/NubuD+dpv5c6a
	 S0NGuNfLyMu4dMDBsd6/l4fW6qcPBvsHWZwl37xQ2VC13QOm8X/Ctlve7ouvDNSMzx
	 WHoebIT+LoTug==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7DD8A565B4;
	Tue, 22 Dec 2026 01:57:39 +0000 (UTC)
From: Christopher Lusk via B4 Relay <devnull+clusk.northecho.dev@kernel.org>
Date: Mon, 21 Dec 2026 20:57:39 -0500
Subject: [PATCH v3] generic: kill a truncate just before it zeroes the EOF
 block
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-generic-kill-zeroing-v3-1-b916184ef4cd@northecho.dev>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/3XNQQ6CMBBA0as0s6amLVpaVt7DuKhlgImkNYU0K
 uHuBuLCGN3+xfszjJgIR6jZDAkzjRQD1KwsGPjehQ45NVAzUEJpqYTlHQZM5PmVhoE/MUUKHdf
 GGLu3FUqjoWBwS9jSfWNP54JBT+MU02O7ZLnWNyjVbzBLLrlphBOqUdpd3DHENPXo+7hrMMOKZ
 vUJVX8gtUJYaucrY217+IaWZXkBX8aClAUBAAA=
X-Change-ID: 20261209-generic-kill-zeroing-68889497e186
To: Zorro Lang <zlang@kernel.org>, fstests@vger.kernel.org
Cc: linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, 
 Christoph Hellwig <hch@infradead.org>, Zhang Yi <yi.zhang@huawei.com>, 
 Christopher Lusk <clusk@northecho.dev>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797904659; l=7513;
 i=clusk@northecho.dev; s=20261128; h=from:subject:message-id;
 bh=38FbV8ZdiSLH0lQ3dQ8oizHIinG/Xu1sECfp0JDEEQk=;
 b=0LMt4T2+6bCFQraxEQOr3mwLp+Iy/JsUsJaIY8y+p/WNuLm4lftdPLH1TsWLtdEAqZ2MqOc55
 A2tA4Ogo4CTAEuqUZZW87tWlCeiUow+z5Sj/FpGKSBlrjypTZukT9Os
X-Developer-Key: i=clusk@northecho.dev; a=ed25519;
 pk=ZM3GLuxrIQN40dt+s1cLwHjpuFeiMfiEYnQ/qyYhVGo=
X-Endpoint-Received: by B4 Relay for clusk@northecho.dev/20261128 with
 auth_id=1681
X-Original-From: Christopher Lusk <clusk@northecho.dev>
Reply-To: clusk@northecho.dev
Content-Transfer-Encoding: 7bit

From: Christopher Lusk <clusk@northecho.dev>

With -o buffered_iomap, ext4 zeroes the tail of the EOF block through
iomap_zero_range(), which fails with -EINTR when a fatal signal is
pending, and ext4_setattr() reports that as a filesystem error.

Suspend the dm-delay device so the EOF block's writeback stays in
flight, start a truncate into that block, and SIGKILL it while ext4
waits for the writeback in truncate_pagecache(), just before it zeroes.
The filesystem must stay writable, the data below the new size must be
intact, and fsck must pass.

Without the fix, ext4 with buffered_iomap fails every run ("EXT4-fs
error ... in ext4_setattr: error 4"); with it, it passes. ext4 without
buffered_iomap and xfs pass either way.

Signed-off-by: Christopher Lusk <clusk@northecho.dev>
---
Reproducer for "iomap: don't stop zeroing for a fatal signal unless
requested" (v6):
https://lore.kernel.org/r/20261217-b4-ext4-eintr-v6-0-f54730d2cbb5@northecho.dev

The test and this message were drafted with LLM assistance; I reviewed,
tested and edited them.
---
Changes in v3:
- Run sync_range in the background with a timeout, so that it can't
  hang the run if it blocks on the suspended device (Sashiko).
- Exclude the sync mount option (Sashiko).
- _cleanup() kills before it resumes the device (Sashiko).
- Wait for two polls in D state, and check that the truncate died from
  SIGKILL (Sashiko).
- Link to v2: https://lore.kernel.org/r/20261217-generic-kill-zeroing-v2-1-8e36ac7899f5@northecho.dev

Changes in v2:
- Exclude data=journal, where sync_range starts no writeback (Sashiko).
- Size the file at two blocks or two pages, so it isn't stored inline
  (Sashiko).
- Check the length as well as the contents after the remount (Sashiko).
- Stop polling when the truncate exits, and reap it before failing
  (Sashiko).
- _fixed_by_kernel_commit: the fix's subject gains "unless requested".
- Link to v1: https://lore.kernel.org/r/20261212-generic-kill-zeroing-v1-1-8d0a02d26aba@northecho.dev
---
 tests/generic/816     | 146 ++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/generic/816.out |   2 +
 2 files changed, 148 insertions(+)

diff --git a/tests/generic/816 b/tests/generic/816
new file mode 100755
index 0000000..bf413ec
--- /dev/null
+++ b/tests/generic/816
@@ -0,0 +1,146 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Christopher Lusk.  All Rights Reserved.
+#
+# FS QA Test 816
+#
+# Kill a shrinking truncate while it waits for the writeback of the EOF
+# block. ext4 waits there (in truncate_pagecache()) before it zeroes the
+# tail of that block, so the fatal signal is pending when it zeroes. The
+# truncate may fail or complete, but the filesystem must stay writable, the
+# data below the new size must be intact, and fsck must pass.
+#
+# ext4 mounted with -o buffered_iomap reported the -EINTR that
+# iomap_zero_range() returned for a pending fatal signal as a filesystem
+# error; other configurations are controls.
+#
+. ./common/preamble
+_begin_fstest auto quick rw
+
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"iomap: don't stop zeroing for a fatal signal unless requested"
+
+_cleanup()
+{
+	# Kill before resuming, while the processes are still blocked. Only wait
+	# for them if their writeback can complete.
+	[ -n "$syncpid$pid" ] && kill -KILL $syncpid $pid > /dev/null 2>&1
+	$DMSETUP_PROG resume $DELAY_NAME > /dev/null 2>&1 && \
+		wait > /dev/null 2>&1
+	cd /
+	rm -f $tmp.*
+	_cleanup_delay > /dev/null 2>&1
+}
+
+. ./common/dmdelay
+
+_require_scratch
+_require_dm_target delay
+_require_xfs_io_command "sync_range"
+# With data=journal, sync_range starts no writeback for journalled data.
+_exclude_scratch_mount_option "data=journal"
+# With sync, the write below is written back before the device is suspended.
+_exclude_scratch_mount_option "sync"
+
+# Print the state of process $1, or nothing once it has been reaped.
+proc_state()
+{
+	$AWK_PROG '{ print $3 }' /proc/$1/stat 2> /dev/null
+}
+
+echo "Silence is golden"
+
+_scratch_mkfs >> $seqres.full 2>&1
+_init_delay
+_mount_delay
+
+# Two blocks or two pages, whichever is larger, so that the file isn't
+# stored inline and its writeback goes to the device.
+len=$(_get_file_block_size $SCRATCH_MNT)
+[ $len -lt $(_get_page_size) ] && len=$(_get_page_size)
+len=$((2 * len))
+
+file=$SCRATCH_MNT/file
+$XFS_IO_PROG -f -c "pwrite -S 0x58 0 $len" -c fsync $file >> $seqres.full
+
+# Dirty the file again and start its writeback with the device suspended, so
+# that the writeback stays in flight until the device is resumed.
+$XFS_IO_PROG -c "pwrite -S 0x59 0 $len" $file >> $seqres.full
+$DMSETUP_PROG suspend --nolockfs $DELAY_NAME || _fail "suspend failed"
+# Run sync_range in the background: if the filesystem needed other I/O to
+# start the writeback, a foreground sync_range would never return.
+$XFS_IO_PROG -c "sync_range -w 0 $len" $file &
+syncpid=$!
+for ((i = 0; i < 100; i++)); do
+	case "$(proc_state $syncpid)" in
+	Z|"") break ;;
+	esac
+	sleep 0.1
+done
+[ $i -lt 100 ] || _fail "sync_range blocked on the suspended device"
+wait $syncpid
+synced=$?
+syncpid=
+[ $synced = 0 ] || _fail "sync_range failed"
+
+# Shrink the file to a size inside the first block. The truncate waits for
+# that block's writeback; kill it while it waits. Look for two polls in a
+# row in D state, so that a short uninterruptible sleep elsewhere isn't taken
+# for that wait.
+$XFS_IO_PROG -c "truncate 100" $file &
+pid=$!
+dpolls=0
+for ((i = 0; i < 100 && dpolls < 2; i++)); do
+	sleep 0.1
+	state=$(proc_state $pid)
+	case "$state" in
+	D) dpolls=$((dpolls + 1)) ;;
+	Z|"") break ;;
+	*) dpolls=0 ;;
+	esac
+done
+echo "truncate state after $i polls: $state" >> $seqres.full
+if [ $dpolls -lt 2 ]; then
+	# If the truncate has exited, reap it so _cleanup() doesn't kill its pid.
+	case "$state" in
+	Z|"") wait $pid; pid= ;;
+	esac
+	_fail "the truncate did not block on the writeback"
+fi
+# bash reports the killed job when it reaps it, so keep that in $seqres.full.
+{
+	kill -KILL $pid
+	killed=$?
+	$DMSETUP_PROG resume $DELAY_NAME
+	resumed=$?
+	[ $resumed = 0 ] && wait $pid
+	waited=$?
+} >> $seqres.full 2>&1
+[ $resumed = 0 ] || _fail "resume failed"
+pid=
+[ $killed = 0 ] || _fail "kill failed"
+# 137 is death by SIGKILL; anything else means the truncate had returned.
+[ $waited = 137 ] || _fail "the truncate wasn't killed (status $waited)"
+
+size=$(stat -c %s $file)
+echo "size after the killed truncate: $size" >> $seqres.full
+case $size in
+100|$len) ;;
+*) echo "unexpected size $size" ;;
+esac
+
+# The filesystem must still take writes.
+$XFS_IO_PROG -f -c "pwrite -S 0x5a 0 4096" -c fsync $SCRATCH_MNT/after \
+	>> $seqres.full || echo "write after the killed truncate failed"
+
+# The data below the new size must be intact.
+_unmount_delay
+_mount_delay
+[ "$(head -c 100 $file | tr -cd Y | wc -c)" = 100 ] || \
+	echo "data below EOF changed"
+
+_unmount_delay
+_cleanup_delay
+
+status=0
+exit
diff --git a/tests/generic/816.out b/tests/generic/816.out
new file mode 100644
index 0000000..a9d8f94
--- /dev/null
+++ b/tests/generic/816.out
@@ -0,0 +1,2 @@
+QA output created by 816
+Silence is golden

---
base-commit: 51346b3cce8c5a8b60b1ad890fa8773b558d0369
change-id: 20261209-generic-kill-zeroing-68889497e186

Best regards,
-- 
Christopher Lusk <clusk@northecho.dev>


