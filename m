Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797515009;
	b=DmdQgCjDLO9M//CLEo0RUvRXb3PoUGO8JhNCtgHlsipDBNP7LBEIxB5LoeeNO6jSq3gv
	 qxo2iqr+iyY6Dta8079v0QCVw3xQaC4OTY6L8V80p83YOTKEloNns3sNiezXKcjIHRN0g
	 i2wyro/EE+9YLOAVyXQezU4QVOM9e71gttZVmL53HagNZ0rwnBqtJyox3of/4RmpOSALc
	 mvsP2YWdDUiXHEts2K3694gDSVRUntavxmn36CCdO9maFS+wcLjl9ZVg8UW3cy1foWiXi
	 P153bmxI6uaDUqGvy66v1hkxsGvFt4+U/pD+3Cb7cH7ax8TmuSdQnTyfhxxgDr4FkPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515009;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=czpCV0bFFqEvIeVNNMfoQtYdejYbh5WKYjWiWcYs6S4=;
	b=ZNB3c4pkokD+BLzMsQNXAo4+BNJxcNe+iUgIj6+jpZlxsr8wN3IWt2v/T9UiVj+pfS1Q
	 YH4Y1znFbCd2qMGI+h2OL6I+pCidPrwNml7nT0IbL+fzXVfxLEOmWPlj6hVN0dEH/YhxZ
	 5UWb/J4FSVg+g8uMBsdk+eBgiAx02Q42wIXAFGIvjd+FEGn5OTZhSEbWwseHNH4MCSSzi
	 8rgh0Qg9KtJfYY+AdLQvNgE6b50NT/alFdUJQHGcaxcit9xuDFEKlqrep6aFuPbdrf0+a
	 qRisa9mtvqCxhQPJkJZ58yfkc3tzS/UR3hS56uyAee5I18Zlf4OkkGtiQjs4OfaAw8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gVJ7uyFv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE6E8606A68B;
	Thu, 17 Dec 2026 13:43:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gVJ7uyFv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797515009;
	b=LIAeAtEfNydCOkwtUpPnzbKeCqgP7yYUCnBqJEjfbDepTa/bU3G012k08Iasbj8Vm/Om
	 NbgWVlsBDm9rkWFHCnyPy7oNO4peON3sY7iwFnpUejIvr/U/PnKlsXGb3b3LLqTrwIJEZ
	 brmPOfeuHrvGrvW+c2gX874G/nSbgJdl/s+TracczhCDQDia3lq8TBqHO/couD1cH5mj2
	 9mIR/C94N5Pds5OkbwkUxQIo2g8CS71ZPobW8gAJL3Bb2eYS3QXd3qm18dCYq+Om15uNF
	 ZPIyUt3auV4uIZ7FnJOG10IZCmbbEhIzFy11/eYy/0G5g0zfNapJ0QzkQkOrAB0IEGQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797515009;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=czpCV0bFFqEvIeVNNMfoQtYdejYbh5WKYjWiWcYs6S4=;
	b=kHar6XzTkGEdGXV9lqFGxrw1jiBzXfi4nVfHvy2Tv1VPGvMeKnAOOTA0VmzA4LREXg65
	 ph72nFjp1qYATKrmYBP2ZbesPrCXfrb1tBTrXdfU5a4//qLLlzlvsdaxDCnRgI7rGGDkW
	 lBu3F/vDx8uNVbZpIQAu6Ful1/wev07VzMWsidFYK/UEh4XWI9L0oz89LzkRkCKTEegsR
	 ZCpUV5CmnMXMSeInl5YvAS2rB9aZtF+kAq0DCzHeivYnmTbr/DvKAFKHo18idkQGmN8q9
	 ybi7oDzutfUn9zE6EBqf3JoCth6eja0hST1w814x+y0C4jAqVvRI+IaslwyFq3Jjr0w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D2F4A1F00936;
	Thu, 17 Dec 2026 13:43:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797515009;
	bh=czpCV0bFFqEvIeVNNMfoQtYdejYbh5WKYjWiWcYs6S4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=gVJ7uyFvT94O9giFdFZjHJgRAetu6NPXHn4JjtOMuCpL99FcJ/EtOSSJgXJP5NVV7
	 Glj8AHAgTVNtY020pGNQtDYRkCY4UYWnRqsIH4CBrukKOKcV435jkaReAvLjjXwjct
	 o0Ee2WrsBliXIxlyGHs4tCo4xVSfoGWpfCuftQLEx3JuWwL3rE4IPqhOMlZcsDsZaJ
	 SFdUtHV/tIjiAYEb647fYUOMioQ/fQGH8Ia9SvH1ow2uk+9kbP+T1dzEaD5lSmtl9/
	 P8fxREyvVzGBpfYHOSXtsiazw5Z+5CJfjSw0VFR3HUB/yXLUuaoYM+0pOcTRoV+MVn
	 oubSppOVHh8Jg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6494954CB3;
	Thu, 17 Dec 2026 13:43:28 +0000 (UTC)
From: Christopher Lusk via B4 Relay <devnull+clusk.northecho.dev@kernel.org>
Date: Thu, 17 Dec 2026 08:43:27 -0500
Subject: [PATCH v2] generic: kill a truncate just before it zeroes the EOF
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
Message-Id: <20261217-generic-kill-zeroing-v2-1-8e36ac7899f5@northecho.dev>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/23NQQ7CIBBA0auQWRcDxCDtynuYLhDGMrEBMzREb
 Xp3Y+PS7V+8v0JFJqwwiBUYG1UqGQZhOgEh+TyhpAiDAKOM1Ub1csKMTEHeaZ7lG7lQnqR1zvX
 H/oTaWegEPBhv9NzZy9gJSFSXwq/90vS3/kBt/oNNSy1dVF6ZaKy/+nMuvCQMqRwiNhi3bfsAg
 fXedLwAAAA=
X-Change-ID: 20261209-generic-kill-zeroing-68889497e186
To: Zorro Lang <zlang@kernel.org>, fstests@vger.kernel.org
Cc: linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, 
 Christoph Hellwig <hch@infradead.org>, Zhang Yi <yi.zhang@huawei.com>, 
 Christopher Lusk <clusk@northecho.dev>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797515008; l=6005;
 i=clusk@northecho.dev; s=20261128; h=from:subject:message-id;
 bh=tH4GwzvM1LVzooVTuqMvs/s2fEZA07HmL659ym29GRM=;
 b=O4j5aRVVtLx+s4Hsk9hTyWaOV97XHGMbPrm7Nc0uJyCqCRmvNlEH2C9L33IKcG1GsHC8JBE48
 7XO9pSWZB2BDvRYbvpwLPqtoKbJVqdWLyOgTZjpW+rXOmNY1t75SIST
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
 tests/generic/816     | 117 ++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/generic/816.out |   2 +
 2 files changed, 119 insertions(+)

diff --git a/tests/generic/816 b/tests/generic/816
new file mode 100755
index 0000000..b26e2b0
--- /dev/null
+++ b/tests/generic/816
@@ -0,0 +1,117 @@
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
+# With data=journal, sync_range starts no writeback for journalled data.
+_exclude_scratch_mount_option "data=journal"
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
+$XFS_IO_PROG -c "sync_range -w 0 $len" $file || _fail "sync_range failed"
+
+# Shrink the file to a size inside the first block. The truncate waits for
+# that block's writeback; kill it while it waits.
+$XFS_IO_PROG -c "truncate 100" $file &
+pid=$!
+for ((i = 0; i < 100; i++)); do
+	state=$($AWK_PROG '{ print $3 }' /proc/$pid/stat 2> /dev/null)
+	case "$state" in
+	D|Z|"") break ;;
+	esac
+	sleep 0.1
+done
+echo "truncate state after $i polls: $state" >> $seqres.full
+if [ "$state" != D ]; then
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
+} >> $seqres.full 2>&1
+[ $resumed = 0 ] || _fail "resume failed"
+pid=
+[ $killed = 0 ] || _fail "kill failed"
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


