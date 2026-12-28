Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469706;
	b=2yZEn5zJQxHEp9a4fjWQZSp2pke2pna/gM0HfBeAyOOpPJOM+JA8EN8AFDWv5AuKk4z4
	 AxFOgeSiGl6Iqy0yb5+tCCxmEGxR0Qx3xddU2obv8N4rw0fyCMRWMwp4Gs4xskQYYo60l
	 pmjYMQzBUceji0ggsnWkXpfcPCYBsgtPJ5I5ijX8Qix02gIAnUMrN8xjFQv9Mqqzf0OiS
	 szWsLn74gLdcrDFHSI5VkjpZJNoUxYW9efRF2zRN+LjSXDYM4xedXrr/mcImwsTOYTqEv
	 A35/g0l+Migb6mnM7QF+wwuNe2+S55aTaG2bS50qeKf8mY76uK6PW9lpZOp+Nt8R4mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469706;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=A3WrMqYRmkzThLvPuKqtRLsE1GlsmzrZKy52Q4GcCYU=;
	b=EJ9XMZlzS2FVFxc9GZzJG0+DLWMssJPRys3gIvLKowEDszJIlHymE3O23lNxqNuKVKa1
	 rJBi+H2Ged6Zn42pJGJEzti2Frf0D08Co8EH2TPO2CQ1XMpM3D2B8rXA5JYXFae89ZlTh
	 hK0r/r99ziorUrlyPpD0QT1D207btOyofjyApqMrFKP+HqZc39GUAw8hlxz9CvYrJAWn7
	 5/1VhZ/YsZBUxaiGtOaHYqmLDGdx/A4ns3up4Y7oyMSQLV5aF07hRPhZKJcvkua7vNOHR
	 ZipghE1FiTAUVBYkt4GgGIhHix/movRqHPtizOzK4NVgus7gDuZykTViB1ebngalZSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fWHvUV8k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F8A606A6B0;
	Mon, 28 Dec 2026 14:55:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fWHvUV8k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E15B1F000DA;
	Mon, 28 Dec 2026 14:55:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469705;
	bh=A3WrMqYRmkzThLvPuKqtRLsE1GlsmzrZKy52Q4GcCYU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=fWHvUV8keX8oaqdxy3gsvVjVwugS7N36OFYEiAD9iqv9CUIiIM+YKqpLk/EEmSjUU
	 3x5py6jv39wWJWgtqHVXKX0AZ5GEafHzaEetbSmtzGy5fqI2mZV2g0xsPXnDdC06qu
	 FxQacKs5Ov0PH+VV9fBGchWW1g4xTKWuuRuQyxez1/uNZFmi8r3K36vLy9guI8hU6H
	 bvXhTWJR6PIlFAnK8aXhv46caJWMBrfCzWqlgfVhJoxKwgseEWbgh552PHvJSgAwY1
	 aDpKlSI2jhNb627VKr77zE/mk38X9yg2xT5L/mEM7WrA6bNVFEmUjMhktSTv3QKOVW
	 0jtR5lw3mEn+A==
From: Anand Jain <asj@kernel.org>
Date: Mon, 28 Dec 2026 22:54:43 +0800
Subject: [PATCH v4 07/19] fstests: verify fanotify isolation on cloned
 filesystems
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-f_fsid-v4-7-91121a707594@kernel.org>
References: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
In-Reply-To: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
To: fstests@vger.kernel.org
Cc: zlang@kernel.org, linux-btrfs@vger.kernel.org, 
 linux-ext4@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net, 
 linux-xfs@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5204; i=asj@kernel.org;
 h=from:subject:message-id; bh=NPLiwUJ7/K0nK1F1GMcittcK6/LJc7UgZNWSCG/TNOE=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLKNKsxmftnCtt7f4MDj7Wv+zffKqF2+fM4B/0upH1qer
 3+9zi5AtaOUhUGMi0FWTJFl7kfj+Hc9Mxqtzk+8ATOHlQlkCAMXpwBMpIWJ4Q/3msqEC2W5Kj/z
 HXZOzLzEIOao95F9S4qosmKSy6neL9GMDC+XfL0synrcTlHJteCakjqv2e4+DvbwDvtZd4pu+kf
 r8AAA
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921

Verify that fanotify events are correctly routed to the appropriate
watcher when cloned filesystems are mounted.
Helps verify kernel's event notification distinguishes between devices
sharing the same FSID/UUID.

Signed-off-by: Anand Jain <asj@kernel.org>
---
 tests/generic/901     | 143 ++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/generic/901.out |   7 +++
 2 files changed, 150 insertions(+)

diff --git a/tests/generic/901 b/tests/generic/901
new file mode 100755
index 000000000000..d14f0134beef
--- /dev/null
+++ b/tests/generic/901
@@ -0,0 +1,143 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Anand Jain <asj@kernel.org>.  All Rights Reserved.
+#
+# FS QA Test No. 901
+# Verify fanotify FID functionality on cloned filesystems by setting up
+# watchers and making sure notifications are in the correct logs files.
+
+. ./common/preamble
+
+_begin_fstest auto quick mount tempfsid
+
+_require_test
+_require_loop
+_require_command "$FSNOTIFYWAIT_PROG" fsnotifywait
+_require_fanotify_fid
+_require_unique_f_fsid
+grep -q "Enforcing" <(getenforce 2>/dev/null) && \
+	_notrun "SELinux is enforcing, fanotify FID may be blocked"
+
+_cleanup()
+{
+	cd /
+	[[ -n $pid1 ]] && { kill -TERM "$pid1" 2> /dev/null; wait $pid1 2> /dev/null; }
+	[[ -n $pid2 ]] && { kill -TERM "$pid2" 2> /dev/null; wait $pid2 2> /dev/null; }
+
+	_unmount $mnt1 $mnt2 >/dev/null 2>&1
+	_destroy_cloned_loop_devs "${devs[@]}" 2> /dev/null
+	rm -rf $TEST_DIR/$seq 2>/dev/null
+	rm -r -f $tmp.*
+}
+
+# Wait until fsnotifywait reports that its watch is established (or exits)
+wait_for_watcher()
+{
+	local pid=$1
+	local log=$2
+	local i
+
+	for ((i = 0; i < 50; i++)); do
+		if grep -qF "Watches established." "$log" 2>/dev/null; then
+			return 0
+		fi
+		if ! kill -0 "$pid" 2>/dev/null; then
+			return 1
+		fi
+		sleep 0.1
+	done
+	return 1
+}
+
+# Transform f_fsid into the hi.lo format used in fanotify FID logs
+fsid_to_fid_parts()
+{
+	local fsid=$1
+	# Pad to 16 hex chars (64-bit), then split into two 32-bit halves
+	local padded=$(printf '%016x' "0x${fsid}")
+	local hi=$(printf '%x' "0x${padded:0:8}")   # strips leading zeros
+	local lo=$(printf '%x' "0x${padded:8:8}")   # strips leading zeros
+	echo "${hi}.${lo}"
+}
+
+rm -rf $TEST_DIR/$seq 2>/dev/null
+mkdir -p $TEST_DIR/$seq
+# Create base loop device and its clone
+devs=()
+_create_cloned_loop_devs devs
+mnt1=$TEST_DIR/$seq/mnt1
+mnt2=$TEST_DIR/$seq/mnt2
+mkdir -p $mnt1
+mkdir -p $mnt2
+
+# Mount both base and clone filesystems using required clone mount options
+_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[0]} $mnt1 || \
+						_fail "Failed to mount dev1"
+_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[1]} $mnt2 || \
+						_fail "Failed to mount dev2"
+
+# Fetch filesystem IDs to verify the kernel can differentiate between them
+fsid1=$(stat -f -c "%i" $mnt1)
+fsid2=$(stat -f -c "%i" $mnt2)
+
+log1=$tmp.fanotify1
+log2=$tmp.fanotify2
+
+pid1=""
+pid2=""
+echo "Setup FID fanotify watchers on both mnt1 and mnt2"
+
+# Start asynchronous fanotify monitors directly so $! tracks fsnotifywait
+stdbuf -oL $FSNOTIFYWAIT_PROG -m -F -S -e create "$mnt1" > "$log1" 2>&1 &
+pid1=$!
+stdbuf -oL $FSNOTIFYWAIT_PROG -m -F -S -e create "$mnt2" > "$log2" 2>&1 &
+pid2=$!
+
+if ! wait_for_watcher "$pid1" "$log1" || \
+   ! wait_for_watcher "$pid2" "$log2"; then
+	cat "$log1"
+	cat "$log2"
+	_fail "$FSNOTIFYWAIT_PROG setup failed"
+fi
+
+echo "Trigger file creation on mnt1"
+touch $mnt1/file_on_mnt1
+sync
+sleep 1
+
+echo "Trigger file creation on mnt2"
+touch $mnt2/file_on_mnt2
+sync
+sleep 1
+
+echo "Verify fsid in the fanotify"
+kill $pid1 $pid2
+wait $pid1 $pid2 2>/dev/null
+pid1=""
+pid2=""
+
+e_fsid1=$(fsid_to_fid_parts "$fsid1")
+e_fsid2=$(fsid_to_fid_parts "$fsid2")
+
+# Dump debug details to the full log
+echo $fsid1 $e_fsid1 $fsid2 $e_fsid2 >> $seqres.full
+cat $log1 >> $seqres.full
+cat $log2 >> $seqres.full
+
+# Ensure monitor 1 only captured events belonging to mnt 1 and fsid 1
+if grep -qF "$e_fsid1" "$log1" && ! grep -qF "$e_fsid2" "$log1"; then
+	echo "SUCCESS: mnt1 events found"
+else
+	[ ! -s "$log1" ] && echo "  - mnt1 received no events."
+	grep -qF "$e_fsid2" "$log1" && echo "  - mnt1 received event from mnt2."
+fi
+
+# Ensure monitor 2 only captured events belonging to mnt 2 and fsid 2
+if grep -qF "$e_fsid2" "$log2" && ! grep -qF "$e_fsid1" "$log2"; then
+	echo "SUCCESS: mnt2 events found"
+else
+	[ ! -s "$log2" ] && echo "  - mnt2 received no events."
+	grep -qF "$e_fsid1" "$log2" && echo "  - mnt2 received event from mnt1."
+fi
+
+_exit 0
diff --git a/tests/generic/901.out b/tests/generic/901.out
new file mode 100644
index 000000000000..414e12d10b27
--- /dev/null
+++ b/tests/generic/901.out
@@ -0,0 +1,7 @@
+QA output created by 901
+Setup FID fanotify watchers on both mnt1 and mnt2
+Trigger file creation on mnt1
+Trigger file creation on mnt2
+Verify fsid in the fanotify
+SUCCESS: mnt1 events found
+SUCCESS: mnt2 events found

-- 
2.43.0

