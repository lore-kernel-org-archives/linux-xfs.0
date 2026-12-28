Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469715;
	b=0ShhOlN9N4RfAa90GlB+asFQufVVjdY2BJkSgWdE6SQoOVpYtGV2IOr9AC8KjLMxQgU7
	 A9zVdBYaRJzYicuuxmKEIkqiX/ziWYPOQ8R66yG+dIj0sA8vBSjDgomM3iPXS00lxWej4
	 i4RSglcHPvyTwSpEgTzUGSLiJj5Vk6sCfCxj8Sc80ffZWzRSFoo+wnVsJS/9Lq36om4oF
	 VyZjrZH428FjJ9j4jGg2zphQGl5DV0D86qV1XLPxOSjJ167VDqshDLlbwDyfXoMydNfqT
	 Hm+2IJaidvnSpa58mss9Fe2dM2Irr/KCgUwtcY00IdDDbAVvHrrgT3P+m+Veswc6blQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469715;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6/M+XGSchMaxNC8BnxKzrnysSYEAIxImaydXBVc7Ixo=;
	b=B6zFePcC8JutcHKD3OvPc7s6eBRKLULDPZHJAWQkfaG18+Dcgr3xLBDR5P8xbp/hudm0
	 iPtcYxAO7fN2yEnFehRn24RAAQsxRCVsP6rKGm5Ly/DcgO+f6pJ8t/C+e/gfD3AqDvcBb
	 JsioxOn6kLX1qZnAC+Qg5NUDPJJVQJjy/QX14YI9MF9FrQXPezeLn3/ez1vnkIuXZ8X5Q
	 Mk3tylHCAIHWJLFQxlmVakm7411vTdSsd5zrvzuSBeOBfizxRVH6g0Sw9h/KMx9J2uYs1
	 REB4R8WKkw9vUmjLjHlFweyPtX0yj7TCdjkypvCcEghxE6xkWNVSKqxqf5o46vjd7Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EBmg6xkV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B7F0606A69D;
	Mon, 28 Dec 2026 14:55:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EBmg6xkV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9AA61F000E8;
	Mon, 28 Dec 2026 14:55:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469715;
	bh=6/M+XGSchMaxNC8BnxKzrnysSYEAIxImaydXBVc7Ixo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=EBmg6xkVRkPXaSFdFYLVrFaAcX1iexr0gRnNB9P4I+rTcCsSNiLMAE57fI22PBLLE
	 WSB9unjrAFi2DYHW4ejRUObzMN8xI7pIcNQ59NAQzSQhHqdZ19gMnE9A4IIR5nt1P/
	 Cc8FTSf4V0wbE/ZtIwByfnxsmZPkyQBmzFQP8z+6LIBjNDhfaPkyVA3nndVDJESQf4
	 6rxQaouUrTcbBE9tfU8h8jd4SgiBJvV7X7x9IOPVxxe1Ry9kcTxBK3FXRRWwr+AKwi
	 +l4hnbkna5pLhWjAad5KS7JTBWEsVcswjGUCsZ6LncoVpyKdmaXeJJxHgpupGF/mQ6
	 nkWq1JYfP6iaA==
From: Anand Jain <asj@kernel.org>
Date: Mon, 28 Dec 2026 22:54:48 +0800
Subject: [PATCH v4 12/19] fstests: verify exportfs file handles on cloned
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
Message-Id: <20261228-f_fsid-v4-12-91121a707594@kernel.org>
References: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
In-Reply-To: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
To: fstests@vger.kernel.org
Cc: zlang@kernel.org, linux-btrfs@vger.kernel.org, 
 linux-ext4@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net, 
 linux-xfs@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3125; i=asj@kernel.org;
 h=from:subject:message-id; bh=X+tHfRDqPP3ytGQQCmsnz3bT7yj8GH7u+Fkf+HGstEw=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLKNKixubWz4n/j71qTTyVzLJF0YBFQnNS5ePWNXqfOv6
 rgglqiAjlIWBjEuBlkxRZa5H43j3/XMaLQ6P/EGzBxWJpAhDFycAjCRC04Mf7hb1Uun/1hSEuYU
 Ff0k6t/zgHyWq617C8TzpBTDv19ysmJk6LvwQ3RV6cHTt/Qmz7Tx8t7Fc4PpRvcxH2e5+++CCoQ
 duQE=
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921

Ensure that exportfs can correctly decode file handles on a cloned
filesystem across a mount cycle, by file handles generated on a
cloned device remain valid after mount cycle.

Reviewed-by: Zorro Lang <zlang@kernel.org>
Signed-off-by: Anand Jain <asj@kernel.org>
---
 tests/generic/905     | 79 +++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/generic/905.out |  2 ++
 2 files changed, 81 insertions(+)

diff --git a/tests/generic/905 b/tests/generic/905
new file mode 100644
index 000000000000..d69c613110db
--- /dev/null
+++ b/tests/generic/905
@@ -0,0 +1,79 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Anand Jain <asj@kernel.org>.  All Rights Reserved.
+#
+# FS QA Test No. 905
+# Verify that file handles encoded on a cloned filesystem remain valid and
+# resolvable via open_by_handle across a mount cycle and mount order swap.
+
+. ./common/preamble
+
+_begin_fstest auto quick exportfs tempfsid
+
+_require_test
+_require_exportfs
+_require_loop
+_require_test_program "open_by_handle"
+
+_cleanup()
+{
+	cd /
+	rm -r -f $tmp.*
+	_unmount $mnt1 2>/dev/null
+	_unmount $mnt2 2>/dev/null
+	_destroy_cloned_loop_devs "${devs[@]}" 2> /dev/null
+}
+
+# Create test dir and test files, encode file handles and store to tmp file
+create_test_files()
+{
+	rm -rf $testdir
+	mkdir -p $testdir
+	$here/src/open_by_handle -cwp -o $tmp.handles_file $testdir $NUMFILES
+}
+
+# Attempt to read and decode the saved file handles on the targeted mount point.
+test_file_handles()
+{
+	local opt=$1
+	local when=$2
+
+	echo test_file_handles after $when
+	$here/src/open_by_handle $opt -i $tmp.handles_file $mnt2 $NUMFILES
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
+# Mount both identical UUID filesystems simultaneously
+_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[0]} $mnt1 || \
+						_fail "Failed to mount dev1"
+_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[1]} $mnt2 || \
+						_fail "Failed to mount dev2"
+
+NUMFILES=1
+testdir=$mnt2/testdir
+
+# Decode file handles of files/dir after cycle mount
+create_test_files
+
+# Cycle mounts and reverse initialization sequence to check if
+# file handle lookups are okay
+_unmount $mnt1
+_unmount $mnt2
+_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[1]} $mnt2 || \
+						_fail "Failed to mount dev2"
+_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[0]} $mnt1 || \
+						_fail "Failed to mount dev1"
+
+# Verify file handles can still be resolved post-mount-cycle
+test_file_handles -rp "cycle mount"
+
+_exit 0
diff --git a/tests/generic/905.out b/tests/generic/905.out
new file mode 100644
index 000000000000..234f5ec35863
--- /dev/null
+++ b/tests/generic/905.out
@@ -0,0 +1,2 @@
+QA output created by 905
+test_file_handles after cycle mount

-- 
2.43.0

