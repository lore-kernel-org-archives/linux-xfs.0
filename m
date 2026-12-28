Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469728;
	b=o4w07lpPiOhfIj2/8qShTMxgIev2DswIt6q8mGRtsjIUZ0F96aASjZjNZeYis+HGauHY
	 Bh4EaVFXrSsl7DPCQ4Bk1fI8VGhW45vzsmR1ZJfZi5JecGSHv9wU38uAaF0bUeb8F67wv
	 Z5RE2ggqgXuO92AjRfQidxaFtXZv6/Fv+7scMWMW7cX/w2PIDEFBIe3IlfIf4qC+WnS9q
	 igJfvKWnpimPg1O0o6cHt1mmFUIt2a65zCE2BkF/RPZnBhT1GDNdqVk2ARr+hwRLJTIft
	 lVOOIq0L7PSNj34kFmWQWER58n5i6k96FjiQZVEqabjYAOP6h6s2fNBS7RAxZsjkTtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469728;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=aDGHttNCbE1ZbxnGjbpYIxuz+zOJoN8mntAtNjhuVwU=;
	b=H0L7I80R76IsIox0YvjxVNErkOwHsyQ5UlpDcoZ7TRjhlkz99w4QnhYwXjld0UX1nMCf
	 bxO8ma9ihSfAoiYVxDK/Bi/DprPT1cJuGnw0+SDOfjY1hd+OffA45knpvsYsYPsF9PK7C
	 M9qj3QzG+59XIMJRZuDkiKv2N3SyI71R6b/HcW8oqTvI6DdejhmilKgM2iU8e+mbp9zBS
	 7zDhPgLff4je6kHZShctUbp0pWfNC3hQMMNj4f+p9360d8w0YVdC7AAEEm2bmwinGji4A
	 SXXM2qi5smS4tcuyuOPsV7V3F4S3WYxkcsaapH8IrKyJUWwHp9oRFQVTdIIzuykpgGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ouvCQTgs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 167B5606A69D;
	Mon, 28 Dec 2026 14:55:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ouvCQTgs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 929301F00AEA;
	Mon, 28 Dec 2026 14:55:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469727;
	bh=aDGHttNCbE1ZbxnGjbpYIxuz+zOJoN8mntAtNjhuVwU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ouvCQTgsXcAssrke2JxT55+64yetPO8dovsgsnWhDi+nadU781MJW/Vs3f6cwGXrt
	 LIfCHQPM+75yZBdi78gYecWoLYWqov31EJJrNRfDCKKYXuzQ/fJoFAg4ySaeK/iDrN
	 uRiOecHB6uzkkolMsjD1n4iRf+Ty0ohSlndI44cUCfakOqO1iXnJSujFnec28yP9gI
	 AIBsw6T7BSRElnbGz2y6olXwSBgcZUvx6yUg8O/hpqVYBKwu1lX20XjYGyaz9RDcmi
	 QHfwis7RiEgyVE4gyHdLgOLX3Vwbt9+szD2Bc7YQM9lHiCirBjL5HE3G50VabHq1U0
	 qpIipkPIgJyKg==
From: Anand Jain <asj@kernel.org>
Date: Mon, 28 Dec 2026 22:54:55 +0800
Subject: [PATCH v4 19/19] fstests: verify f_fsid for cloned filesystems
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
Message-Id: <20261228-f_fsid-v4-19-91121a707594@kernel.org>
References: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
In-Reply-To: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
To: fstests@vger.kernel.org
Cc: zlang@kernel.org, linux-btrfs@vger.kernel.org, 
 linux-ext4@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net, 
 linux-xfs@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4402; i=asj@kernel.org;
 h=from:subject:message-id; bh=cT2wZsmPeUNGjLWC6bwjaVoH8uSfK+pvEAjgdD46Dxw=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLKNKqymrOZKf+Z310vnifka/ZdS3bc98swSlC9k3fWKL
 /s+o1uuo5SFQYyLQVZMkWXuR+P4dz0zGq3OT7wBM4eVCWQIAxenAExk+XyG/8Wb5m6Q8D5nUJ5d
 0aJ9ellKSNjR7+WWZV4M265IzGML4WP4H1+z75d/zrmVLi/2pM38/5RxvcKefxG9Vi+FXN7G9+9
 6wgsA
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921

Verify that the cloned filesystem provides an f_fsid that is persistent
across mount cycles, yet unique from the original filesystem's f_fsid.

Reviewed-by: Zorro Lang <zlang@kernel.org>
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

