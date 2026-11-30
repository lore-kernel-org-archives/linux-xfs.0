Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036667;
	b=P3czo8QWuu3oxN8C/5AXfML7dEzSMG1+FuOun2IRlLrFy9nkWEL/OBSOab7r2RG5jpBI
	 e4FhVuqFofaW+7+LmbJlEw1FVszBGjBFZwb6jKNpNZsGuRnQIN+6Ro0zX33jTEEocgAlZ
	 KLuOdvgSBNXsAcU+khtg8AQQd9znDaKD05ABF+p7TF6dhuubwS70z7Z+vfiPBr5wLQfcy
	 PK2KyYRPZBANaYO+AS/n/TL2wgzxTsEEOHqCgnugnCJ7wCpAHY/lL6OjCeAFwelXTf34b
	 HH5A5sDXADADSns89AdF4QRZmLZRw2scfrDKz5Wa8moQIa5KV9LLEFt40JUgi/qteEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036667;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OVI4wo6uiU1e9k7yv854VHmCyLx/fETT6qttJg4Mzf0=;
	b=MQ5ZoIlrA7IMlyWuOQIl4Up5M3TGOwDPDgBOrjvISF4dx4vLeWsDj1Bw8eF5aqsqPyxE
	 tvbq5wYqs22VB4ho8bj61UWdEJW3jCUnQ3uYW1mDu13Ji3Q/GUuSWU95YcwfDmOyTwDZ1
	 +zq6ILIvLseeW/AqpjWpJ85/P+k3p2rYB4ODIPXiQCm0WeP5s344Vmd/nXhB7JQDRPqSx
	 NMrAsMHWx5fCfo9DrmglnNb1d0fsrEw3xz3IGgUIQBZLD+pVFMohA8dFmNEBoAbvusOAi
	 7dpWtPnQoyEYGvhbbvRe71DOzfYvcqgWrSasuFWXAHljJjRzXp3qOI5dQdkfKbRTCuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EvePQSEw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67417606A329;
	Mon, 30 Nov 2026 11:04:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EvePQSEw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97A3A1F00934;
	Mon, 30 Nov 2026 11:04:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796036667;
	bh=OVI4wo6uiU1e9k7yv854VHmCyLx/fETT6qttJg4Mzf0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EvePQSEwdEGLSvFK5JFmD9J3us5FJ2nnuPM3DkvsIsylMXBQGPM8NgvdX6QSDq+XP
	 zTWPpOdsUfVIlEgz0dcz/f5FBIjxlFAEDHSQcPgxvHyFZQ/wR8QiUAN1g6lq7HC/vm
	 ut2oXuwNADKIXP+Z41pyrswg2V9NLt2fBSNY4CecDpytzZzrS40LDM/k05z8suEmzX
	 8xle34R8uyOrmODpJZNf+mlCN80cY67OxqTfB8447A1Gcs5HdwFs5OlEsslmi7oJO7
	 2AoDTrpo/tq40jTkjy2Y0ng3XEXIdFD0pR8X7nCILs6VvmLokexzpyZJXLqoenp+Ov
	 isp3ftbt7glyg==
From: Anand Jain <asj@kernel.org>
To: fstests@vger.kernel.org
Cc: zlang@kernel.org,
	linux-btrfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net
Subject: [PATCH v2 20/20] fstests: verify f_fsid for cloned filesystems
Date: Mon, 30 Nov 2026 19:03:22 +0800
Message-ID: <20261130-f_fsid-v2-20-c11fd1a5eaeb@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130-f_fsid-v2-0-c11fd1a5eaeb@kernel.org>
References: <20261130-f_fsid-v2-0-c11fd1a5eaeb@kernel.org>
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
Content-Transfer-Encoding: 8bit

Verify that the cloned filesystem provides an f_fsid that is persistent
across mount cycles, yet unique from the original filesystem's f_fsid.

Signed-off-by: Anand Jain <asj@kernel.org>
---
 tests/generic/908     | 88 +++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/generic/908.out |  2 ++
 2 files changed, 90 insertions(+)

diff --git a/tests/generic/908 b/tests/generic/908
new file mode 100644
index 000000000000..ae30c0c263e4
--- /dev/null
+++ b/tests/generic/908
@@ -0,0 +1,88 @@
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
+	rm -r -f $tmp.*
+	umount $mnt1 $mnt2 2>/dev/null
+	_destroy_cloned_loop_devs "${devs[@]}" 2> /dev/null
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
+fsid_mnt1=$(stat -f -c "%i" $mnt2)
+fsid_mnt2=$(stat -f -c "%i" $mnt1)
+
+case "$FSTYP" in
+btrfs)
+	[[ "$fsid_mnt1" != "$fsid_scratch" ]] && \
+		_fail "fsid does not match the original filesystem"
+	;;
+xfs|f2fs|ext4)
+	[[ "$fsid_mnt1" != "$fsid_clone" ]] && \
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
