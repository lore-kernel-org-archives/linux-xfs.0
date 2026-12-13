Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184259;
	b=0EnWiFS1m0RO2tQRnpLUyyyghgO+C4Iul6u8u0S4MP0/eV5eAWcScpKYZnyzHaQ14ZuE
	 MoSySPZqLIzrN46DGsbt9BPEh/I8/G9Iz8dNPh5d0+VXHJZCCTj3i/f0l4Dzl+l6BDS6p
	 F5H+5YBXvFiKmPjngB1rR2J31aEI081PM0lXOiZEi6QN9lVp5c4e5yDqxU0HbigEyXDV2
	 gfRwToiNBo977YbL2i0F0yCQl5D246Lk2L5E+2xr+G0reRjFNKCTcCyrkqs0MRS+nwxqd
	 RKmJzKZTtL2UAPb51Rv9WfnTM9skr1AziWH3qp/j5LLZTvUDLIZ1WIlr2F89mBDrV4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184259;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6ovkAwL/r0ZCYg5JnvIhBppoKIyuHH83rJ0ZmRfQEC4=;
	b=UG6e603257Oi4kY3Jr8Kn7i/rR8d90B2zjJTcGHGr55TQ030QqaNcihA/PenXj61rdjF
	 h+JMk/Eibw0o8n/3LcqTJdkO913yrWIqlW8ZPApRS64O4MaaR/EqU274cGPi+hhghhFWN
	 a47e0FlQErDQylOvjwjsUlIb4Ukd93IkgR2bfYhy0Jf3/2vErX6uO/tfQdt/RVhpL4DUH
	 ayB8/mS12/tXAM5zLxBynOQsWAp5NyhaSx85HDkB9/nyesyeDtGD1i8yY29Fjz55x1B65
	 /urIlvV8GSrDd2pjHdQNDN/JGso+JihA6IOBFOLhOvTf/SJ4VcaEh7Pz2TGY9NM4HdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RhhzHEkN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7338606A329;
	Sun, 13 Dec 2026 17:50:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RhhzHEkN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE1C91F00936;
	Sun, 13 Dec 2026 17:50:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797184259;
	bh=6ovkAwL/r0ZCYg5JnvIhBppoKIyuHH83rJ0ZmRfQEC4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=RhhzHEkNPp942/0ij9IbmUFCbw+z1+6X8grUfW/ZpWSGOx2iPnwkTy+mWMmkjQUgN
	 MtcAg8zNtx6CbZYL5bTqG+Axmrp8ebDKjkRT++XI+B+XXI3P4c66v6inGK19Doky0E
	 ivODfl7RmSs4LvMJp6Q3gBSNX9ZuK8E81vGroVcYofRj2+AbwPJxu6otcF1cXk+3Wx
	 cjG0NwfDmXuU/Ixavu5lnJ+b8AJPHUIRWUZiBxQ6WBdIgkjlcyDUvbWGnAW25lgTtG
	 ETzSnv4MOSNVGrG7IFuAVXpxhDL+c2rYXi6UlmtTfr+iR4w2qeJtOIZ03s24g0xeDo
	 9FwjN6Kaz8esQ==
From: Anand Jain <asj@kernel.org>
Date: Sun, 13 Dec 2026 23:20:11 +0530
Subject: [PATCH v3 08/20] fstests: verify fanotify isolation on cloned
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
Message-Id: <20261213-f_fsid-v3-8-528f214bf54b@kernel.org>
References: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
In-Reply-To: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
 linux-xfs@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net, 
 zlang@kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5260; i=asj@kernel.org;
 h=from:subject:message-id; bh=0L2aa0bk1hd+kcZCcy+fP+Pa6ERrotkDNK8ZeXWaQfk=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLLlbr04dqFS3fD185D4F2smZlwyn+O1OXPDqTe/94q1b
 3ief84mu6OUhUGMi0FWTJFl7kfj+Hc9Mxqtzk+8ATOHlQlkCAMXpwBMJPIow//QT0879m1iT14s
 3Xwva4IdR3N7XrNgWOEqw26LB3PPXddnZFjVF8mR55jlssHJpOid6+3jH+KYF1+6teHYKbeYrac
 +z2ADAA==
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
new file mode 100644
index 000000000000..b2ff92bd3248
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
+_require_command "$SEMANAGE_PROG" semanage
+_require_command "$FSNOTIFYWAIT_PROG" fsnotifywait
+_require_fanotify_fid
+_require_unique_f_fsid
+
+_cleanup()
+{
+	cd /
+	[[ -n $pid1 ]] && { kill -TERM "$pid1" 2> /dev/null; wait $pid1; }
+	[[ -n $pid2 ]] && { kill -TERM "$pid2" 2> /dev/null; wait $pid2; }
+
+	if [ "$semanage_added" = "yes" ]; then
+		$SEMANAGE_PROG permissive -d unconfined_t >/dev/null 2>&1 || true
+	fi
+
+	_unmount $mnt1 $mnt2 >/dev/null 2>&1
+	_destroy_cloned_loop_devs "${devs[@]}" 2> /dev/null
+	rm -r -f $tmp.*
+}
+
+# Run fsnotifywait in unbuffered mode to watch filesystem-wide create events
+monitor_fanotify()
+{
+	local mmnt=$1
+	exec stdbuf -oL $FSNOTIFYWAIT_PROG -m -F -S -e create "$mmnt" 2>&1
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
+# Permit unconfined_t domains when SELinux is enforcing to prevent fanotify
+# blockages
+semanage_added="no"
+if [ "$(getenforce 2>/dev/null)" = "Enforcing" ]; then
+	if ! $SEMANAGE_PROG permissive -l | grep -q "unconfined_t"; then
+		$SEMANAGE_PROG permissive -a unconfined_t >/dev/null 2>&1 && \
+							semanage_added="yes"
+	fi
+fi
+
+# Start asynchronous fanotify monitors
+( monitor_fanotify "$mnt1" > "$log1" ) &
+pid1=$!
+( monitor_fanotify "$mnt2" > "$log2" ) &
+pid2=$!
+sleep 2
+
+if ! kill -0 "$pid1" 2>/dev/null || ! kill -0 "$pid2" 2>/dev/null; then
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

