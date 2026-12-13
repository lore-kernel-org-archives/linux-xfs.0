Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184288;
	b=kZ6ZThlq0qgzZZsJfsUJZqMOPDCvhDqeCJ1f0DwuepdrBoQuqb4vFBimQmVo6ShsYX9s
	 R9K0iYkm/8qI42dA45cnHHJn41ZUqWeVMa+L7FsjUym1twCswxx8qQVwLLx6CYtt5mY6q
	 dpdyNkcKta6aMs+ukWa548N2cUr2uSV5K9R0D/sODbjkBvveDvbwmMpcwUdEwbXVY9A28
	 Nm0711VCno8gPJc95rwHSpghbwpO2opT2qeXI4nzM3q4jauQOKZ8DjVz1FGGKUsSUUDv3
	 X/6qdA1lUaUbvjtoFE06X3UKUiuaEi0koWYLhci6NzuAukNzVY5JC3BU0jQZlf7MCBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184288;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=2HFOqEB0reUsDM7MAICa65xkBz+Q5VipWH1+IsgS+T4=;
	b=EVwiSQKy+J++ZDoO0095iXs8gj5pz/6ek562rFGdJ8OiBPR3uqHXgJGfwh4SLGUaPkP9
	 OtQXjTOaVG9pJ9qehl/18swFrS4cubCFWZSwtInjbN5wZl0N5SbhgD3i6NPKD+6IKm9nA
	 Qaf+/iofvkfgYribKOXjDC2Ke/6jBgz4Vo8SLOX2d99eI6DAALqIZhxTWvLA4gOm6IPse
	 B85HzbL7PyZPnTiehQbXnXtUR51XW1goMqjF9m6/lx7kTDoe72U98cYNCTN+4ZhAlIOlc
	 Jnvr8FCxdhI0tBaumvPRt1wiaRxvq340ObclgV3fTvkg9VdgQArGcKwLhVmGGnZVUrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JkZcqNw0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B45A606A33B;
	Sun, 13 Dec 2026 17:51:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JkZcqNw0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D3EF1F01566;
	Sun, 13 Dec 2026 17:51:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797184288;
	bh=2HFOqEB0reUsDM7MAICa65xkBz+Q5VipWH1+IsgS+T4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=JkZcqNw0phRa30y52nFKOEXzS92i7y3cgDAOgIv0Cf+uq+u/GiaLzbNA/fSutzeoW
	 pGlR5g+/wQFSQvhhfahIKGYXI1WeKTX0Yro0lx+znbUTpS4iUDxkQBEv2PL7OutYZp
	 QxOuCNY2T9Mmk+ewR/3iksTRSc8LD+k4FO/7f0YEH97U2VtcQiwMB+G5RTQSZYyHYC
	 5GDDFyrCNHprz+3VF3oZtm2MAFfv0Am1e3purD1QSCeEUFBw5q+KXoBL4sWWJwgdcB
	 jZVnmJh8RPVi2Dh6FseYQew5fac2Go2Sj0mhLP+Pek03Qx7MKOpKk0XlYDjWNyz9KB
	 x9OqKAc6iAhlQ==
From: Anand Jain <asj@kernel.org>
Date: Sun, 13 Dec 2026 23:20:23 +0530
Subject: [PATCH v3 20/20] fstests: verify f_fsid for cloned filesystems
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
Message-Id: <20261213-f_fsid-v3-20-528f214bf54b@kernel.org>
References: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
In-Reply-To: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
 linux-xfs@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net, 
 zlang@kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4358; i=asj@kernel.org;
 h=from:subject:message-id; bh=ez0s2OBElylijcySfb+sF150+1PEFMO8PGq4iBn5RmE=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLLlbr21eHE2Llzpme4R4U+vrqpVPbm0eIradhuZrrbG3
 d8PWfvd6ShlYRDjYpAVU2SZ+9E4/l3PjEar8xNvwMxhZQIZwsDFKQATsZNl+M0SMf/fSyv9wz2q
 mfnn81ffU/s99T3raklX04zrV58deWrByND1xqLp6K3JD7kWT03j2q3p0SiYMfdUSKi414o+A/U
 TWTwA
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921

Verify that the cloned filesystem provides an f_fsid that is persistent
across mount cycles, yet unique from the original filesystem's f_fsid.

Signed-off-by: Anand Jain <asj@kernel.org>
---
 tests/generic/908     | 103 ++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/generic/908.out |   2 +
 2 files changed, 105 insertions(+)

diff --git a/tests/generic/908 b/tests/generic/908
new file mode 100644
index 000000000000..cbbf11288cdc
--- /dev/null
+++ b/tests/generic/908
@@ -0,0 +1,103 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Anand Jain <asj@kernel.org>.  All Rights Reserved.
+#
+# FS QA Test No. 908
+# Check that the cloned filesystem provides an f_fsid that is persistent
+# across mount cycles if the block device maj:min remains unchanged.
+#
+# Currently, there are three different approaches for deriving statfs f_fsid:
+#   - XFS and F2FS: f_fsid is a hash of the uuid and dev_t.
+#   - Ext4: f_fsid is a hash of the uuid only.
+#   - Btrfs: f_fsid is a hash of the uuid for the original filesystem,
+#            and a hash of the uuid and dev_t for cloned filesystems.
+#            Mount order determines which is identified as the original
+#            versus the cloned filesystem.
+#
+# For Btrfs and Ext4, use external tools to update the uuid
+# and ensure a unique/consistent f_fsid for cloned filesystems.
+
+. ./common/preamble
+
+_begin_fstest auto quick mount tempfsid
+
+_require_test
+_require_loop
+
+_fixed_by_fs_commit btrfs df84f6c77377 \
+        "btrfs: use on-disk uuid for s_uuid in temp_fsid mounts"
+_fixed_by_fs_commit btrfs c2a74ed0494c \
+        "btrfs: derive f_fsid from on-disk fsuuid and dev_t"
+_fixed_by_fs_commit btrfs 72de4807ba84 \
+        "btrfs: derive f_fsid with dev_t only when temp_fsid is active"
+
+_cleanup()
+{
+	cd /
+	_unmount $mnt1 $mnt2 2>/dev/null
+	_destroy_cloned_loop_devs "${devs[@]}" 2> /dev/null
+	rm -rf $TEST_DIR/$seq 2>/dev/null
+	rm -r -f $tmp.*
+}
+
+rm -rf $TEST_DIR/$seq 2>/dev/null
+mkdir -p $TEST_DIR/$seq
+# Setup base loop device and its clone
+devs=()
+_create_cloned_loop_devs devs
+mnt1=$TEST_DIR/$seq/mnt1
+mnt2=$TEST_DIR/$seq/mnt2
+mkdir -p $mnt1
+mkdir -p $mnt2
+
+# Mount both filesystems simultaneously using mandatory clone mount options
+_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[0]} $mnt1 || \
+						_fail "Failed to mount dev1"
+_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[1]} $mnt2 || \
+						_fail "Failed to mount dev2"
+
+# Capture baseline filesystem IDs for comparison
+fsid_scratch=$(stat -f -c "%i" $mnt1)
+fsid_clone=$(stat -f -c "%i" $mnt2)
+
+# Verify that the fsids remain stable after a mount cycle, even when the
+# mount order is reversed.
+_unmount $mnt1
+_unmount $mnt2
+_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[1]} $mnt2 || \
+						_fail "Failed to mount dev2"
+_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[0]} $mnt1 || \
+						_fail "Failed to mount dev1"
+
+# Compare post mount-cycle values against the baseline
+fsid_mnt1=$(stat -f -c "%i" $mnt1)
+fsid_mnt2=$(stat -f -c "%i" $mnt2)
+
+case "$FSTYP" in
+btrfs)
+	# First-mounted btrfs device gets a consistent UUID-based f_fsid;
+	# subsequent mounts get a dev_t-based f_fsid.
+	[[ "$fsid_mnt2" == "$fsid_scratch" ]] || \
+		_fail "Original filesystem f_fsid is inconsistent"
+	;;
+ext4)
+	# f_fsid is always derived from the UUID for both the original
+	# and cloned devices, they all same.
+	[[ "$fsid_mnt1" == "$fsid_scratch" && \
+	"$fsid_mnt2" == "$fsid_clone" && \
+	"$fsid_mnt1" == "$fsid_mnt2" ]] || \
+		_fail "f_fsid is inconsistent"
+	;;
+xfs|f2fs)
+	# The f_fsid remains the same (UUID and devt based) regardless of the
+	# mount order.
+	[[ "$fsid_mnt1" != "$fsid_scratch" ]] && \
+		_fail "Scratch filesystem f_fsid is inconsistent"
+	[[ "$fsid_mnt2" != "$fsid_clone" ]] && \
+		_fail "Cloned filesystem f_fsid is inconsistent"
+	;;
+esac
+
+echo Silence is golden
+
+_exit 0
diff --git a/tests/generic/908.out b/tests/generic/908.out
new file mode 100644
index 000000000000..e07ef7c28d50
--- /dev/null
+++ b/tests/generic/908.out
@@ -0,0 +1,2 @@
+QA output created by 908
+Silence is golden

-- 
2.43.0

