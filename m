Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797084142;
	b=tD+ISApAHTu6fes72lxaj+TUMoH8y6nz2IUFLfHTDtjKzrxLEQCnydg7PaArF4FVkUNA
	 nN3JT1MX4L/NNsqN4w+HoVkI/EeZatOdjU3iM62y+SMONGHsfZOCSF7GzO6BQzXkLp7s7
	 i6L2Bo4ppaJ/KLQhxF7Rw5208Oku2eHi33TSpuAGj/A3EoYWR8jOJvdTPUWtGyLLAITlM
	 9i9cf6k/JIBOMA9mtilj1KcQexIExkZlx3M0QSYMwpLb4BEPps1Lew/iVG7kLiWareWiO
	 H9KGyiaoH48sH8NgI9NcQ1mkdhIE67YkkgCOzHcoSNAk4z/62xuJBhFcjMMOmLy9sIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084142;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1ro6adzMaNmOPuBf7QRhfj5+V/3ZPbPlY5/4CBy8I4c=;
	b=gRRmwjTNZthHSloGmbPUKhBhKl5YUd/7MROhsr/EvBPdCm8lqVdRD9IyHzQ9Rfhx0SX3
	 cMKKVosLRlYw/+L7y3qNdEVM82q/8zuBVUY0i9fUqGUX3FOfENnz99MvNV29fo9FeFrko
	 wRDZvk8PDEGphBm91p5ncWDnJwAJdpRJhZhPVZM0wUjMNKTYVXIvx630xzij8AQIwdZe+
	 LDjSJj9vuV4LiqxF2kraBfVW/WdaKpdZKw3tUSsv6c0sSbCDRmELXncmv3b4gajGZyXEl
	 xjk3tQLf0pKb23Vdd6DRXKu+5Vd6UxB5C0QYK0ZdRc3K/Ct5/uHe/FH9M519rUySU4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Te6X4U3e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF396606A31D;
	Sat, 12 Dec 2026 14:02:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Te6X4U3e
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797084142;
	b=alSXtKOM7k7kRrMhTcBwGFxRKQTuZIxKwgerlzQwZzhY1Beh4ez6BVKp02P/oayr34Ax
	 AYJXQKElPR8tJmZ6S0ZT82oRBX2x4Wyo45mAb4HNCsgeOE7HBPOfaXm3BzBgESZWxP+i9
	 rON2kFjiokve5VwtBoBSKvD/f/B01/f09ohQIBWiG3nbYQbm1wkASZ5KVDpMwpHqIhXMF
	 w1DuqsN/pYQhyzyjmpvIPjTI0Mku3EPxecyYO1vWYvll+cjv11Q8cK/26CO5tDfSXWhqs
	 NfKwhTbhLMTO7YW2IrlSDZVVbJUOZktgYJjHR2lKkO8dA5gF+L6K7K6ABQBejohC15Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797084142;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1ro6adzMaNmOPuBf7QRhfj5+V/3ZPbPlY5/4CBy8I4c=;
	b=iQpORK2+1BD6ZScisNA0Jos8F2ZkueZ//sF7eGKWyo1rgduh+GgJv/DAL4rkPvseUfq+
	 f/WXyQQ/2SAdBHSKbBAq94hXac6KHcuR+sYnuYAdUY4/2q+cmWon4vkUrYXbFMBaN9+Qz
	 YrMIeZroeGpD3TvHz/h0gu6Z5M7eU+hOXN8/C+8OW54BixQ2AZzP8l4fm3T+j/cjXlJDg
	 VOoyvsPLgy1c+AGUMkP+0AP8uTIAl9TBWwIleixXuYjsshWZlzXPHXy9qfYrcj5Ek396+
	 7qWcjXUsy9yuYdJmuB077PKSZWDSHWuvxTosq1m0WyO1n5I9i6fhozxhBxGdXe7tsjA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 87FA31F01569;
	Sat, 12 Dec 2026 14:02:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797084142;
	bh=1ro6adzMaNmOPuBf7QRhfj5+V/3ZPbPlY5/4CBy8I4c=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Te6X4U3e+cEuQWwhFJbwfvvLw1Yn7Nb0vRNloiSFxVAxWduN6NjdEL8RzB68xBKJC
	 RJPszrwDefR+gbrQixAOvVjM3F4U7nF/WnL+VBQR21ikvexChYeh2SCWJOA91Q24G7
	 8t7EdJLMaXhAQStTWhzGNdiKesG1BBqR1naOGLFglsJW9jovr4hBWQuR+C7EabOzdE
	 1nqDEU6/43gKQmVQTtvGLPnuVYmS33OyKT1DQFRtGXuWjwMsq/bcyCppBtWMQuzOCc
	 dk9KyL+DqMMjxNk0Z5g1Crcok0/EjZhPbySRXbwpgCygeung7j+We6LEI1L6jhSHx0
	 7F1l2eLmIzg8g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0192652E96;
	Sat, 12 Dec 2026 14:02:20 +0000 (UTC)
From: Christopher Lusk via B4 Relay <devnull+clusk.northecho.dev@kernel.org>
Date: Sat, 12 Dec 2026 09:02:19 -0500
Subject: [PATCH] generic: kill a truncate just before it zeroes the EOF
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
Message-Id: <20261212-generic-kill-zeroing-v1-1-8d0a02d26aba@northecho.dev>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MQQqDMBAF0KsMf+2ACZImuUrpQnQaByWWCRRRv
 Huh7wDvQhNTach0weSrTfeKTK4jTMtYi7DOyATf++B8n7hIFdOJV902PsV2rYVDjDEN6SEuBnS
 Ej8lbj3/7fN33Dx3EZeFmAAAA
X-Change-ID: 20261209-generic-kill-zeroing-68889497e186
To: Zorro Lang <zlang@kernel.org>, fstests@vger.kernel.org
Cc: linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, 
 Christoph Hellwig <hch@infradead.org>, Zhang Yi <yi.zhang@huawei.com>, 
 Christopher Lusk <clusk@northecho.dev>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797084140; l=4917;
 i=clusk@northecho.dev; s=20261128; h=from:subject:message-id;
 bh=tVWIOVA+q7Iejp/TDaATvW/+LBtwiyYL4PYnEexA8jg=;
 b=2yhD0iJbxC0Yx7QndahZcGEXbSzx6cLo+Wcaew1f18+VZWg/RH7Ec9iTpkIZxfskTm5MPoP6Z
 66eaTUYyWRDD9exLR29TJdSa4ivCw22zV1zR8cx8H+XwqnCfJbzN8w2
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
Reproducer for "iomap: don't stop zeroing for a fatal signal" (v4):
https://lore.kernel.org/r/20261212-b4-ext4-eintr-v4-0-08bf52277046@northecho.dev

The test and this message were drafted with LLM assistance; I reviewed,
tested and edited them.
---
 tests/generic/816     | 101 ++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/generic/816.out |   2 +
 2 files changed, 103 insertions(+)

diff --git a/tests/generic/816 b/tests/generic/816
new file mode 100755
index 0000000..4f8a1d1
--- /dev/null
+++ b/tests/generic/816
@@ -0,0 +1,101 @@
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
+	"iomap: don't stop zeroing for a fatal signal"
+
+_cleanup()
+{
+	# Only wait for the truncate if its writeback can complete.
+	if $DMSETUP_PROG resume $DELAY_NAME > /dev/null 2>&1 &&
+	   [ -n "$pid" ]; then
+		kill -KILL $pid > /dev/null 2>&1
+		wait > /dev/null 2>&1
+	fi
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
+
+echo "Silence is golden"
+
+_scratch_mkfs >> $seqres.full 2>&1
+_init_delay
+_mount_delay
+
+file=$SCRATCH_MNT/file
+$XFS_IO_PROG -f -c "pwrite -S 0x58 0 8192" -c fsync $file >> $seqres.full
+
+# Dirty the file again and start its writeback with the device suspended, so
+# that the writeback stays in flight until the device is resumed.
+$XFS_IO_PROG -c "pwrite -S 0x59 0 8192" $file >> $seqres.full
+$DMSETUP_PROG suspend --nolockfs $DELAY_NAME || _fail "suspend failed"
+$XFS_IO_PROG -c "sync_range -w 0 8192" $file || _fail "sync_range failed"
+
+# Shrink the file to a size inside the first block. The truncate waits for
+# that block's writeback; kill it while it waits.
+$XFS_IO_PROG -c "truncate 100" $file &
+pid=$!
+for ((i = 0; i < 100; i++)); do
+	state=$($AWK_PROG '{ print $3 }' /proc/$pid/stat 2> /dev/null)
+	[ "$state" = D ] && break
+	sleep 0.1
+done
+echo "truncate state after $i polls: $state" >> $seqres.full
+[ "$state" = D ] || _fail "the truncate did not block on the writeback"
+# bash reports the killed job when it reaps it, so keep that in $seqres.full.
+{
+	kill -KILL $pid
+	killed=$?
+	$DMSETUP_PROG resume $DELAY_NAME
+	resumed=$?
+	[ $resumed = 0 ] && wait $pid
+} >> $seqres.full 2>&1
+[ $resumed = 0 ] || _fail "resume failed"
+pid=
+[ $killed = 0 ] || _fail "kill failed"
+
+size=$(stat -c %s $file)
+echo "size after the killed truncate: $size" >> $seqres.full
+case $size in
+100|8192) ;;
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
+[ "$(head -c 100 $file | tr -d Y | wc -c)" = 0 ] || \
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


