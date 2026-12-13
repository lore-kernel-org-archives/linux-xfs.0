Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184272;
	b=yAAJVrV22JYDTNACyCJw58Wwx2MVq1mgbPA4zl4z2kiwnGpks1Guau0o3v08UgQw+eq3
	 puFXtiUDtvpYKT6IdooJC0yYqVKQhsUfcw+fdUyngHlZVXxMl+jMGHOm+zOsPn2NwbL6N
	 wdPW7csEksjC3Rt6w9NmLPa+n/ZLA9aYAW8cqRUnCP/f3eheDibMLw8dYVMVpKUMGbAcT
	 GjRGv2aNpVbWCnTq7yh+gMgdokjU+itucvgmXTXhh8yy5UJdQB1zCCj/4tBl9twJjCIup
	 S8S2FIX+iiN3LuUMa5qO8nkGtcIDqb6n3ZwuAtz8G8JQ99fSScsyI66h5njbtbY+gJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184272;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=6/M+XGSchMaxNC8BnxKzrnysSYEAIxImaydXBVc7Ixo=;
	b=2udJAo3zf3jVyE7ojAZLTL5sRRch9ZXiAjUIlvHRUuqFpD/GaCXT1zG5OoNdVIkWUmwT
	 KqclDU2LZc3E9GBY2kxROOVV/Eds0yXhupQ+fI9eoou0k9d0/Z9ZsxMMyq1zZyj7tj/XV
	 HF09GCglwK83GDWCYg1u/vFsfd8o1Xwq2FTgM2Fa4mJfn+5rdTYpkBtXzjaeI9NjKoRlb
	 IW9Rkcfmp1/mF8FNybOwLvZvuRHJUNdWpr9G5ohwLT9FKrfdJ9LX+py426UnBs+KCTHUI
	 k4WJWYL4WZcdzAgKu7qZQDkztujtrPah5P3HOGRQ5fKPnkUfYVJpl42gCZ1bpooEYzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eT5RUfBr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25C69606A31D;
	Sun, 13 Dec 2026 17:51:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eT5RUfBr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE4321F0156B;
	Sun, 13 Dec 2026 17:51:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797184271;
	bh=6/M+XGSchMaxNC8BnxKzrnysSYEAIxImaydXBVc7Ixo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=eT5RUfBrjnuKHbahXJ+Vz0Evag72mVqoGUi4OelpOAF/rcU3bPCgQflSXoJuJZ3RM
	 obr9BRV9ahDyjL3/LAgdKy2dfsFKGl+oVDaqllngDaYqlDsTNyG6oGat2Jx22pubcQ
	 hpJbxQOYDU+SQlCyQX7ocDzVPcSH0+lioic5m6R8eNTg5fAfJurvKVp3Q9PMQSigUx
	 xE3XnW0EtC9+YZpFaHIR4+DrYTU/loNlNZhE7LRiRBK0cOHLG3CkyRrPhox/Zi+YOr
	 dI0VhP5FnL+5DOG3wuwK8/T4vMUkSb9Gei5L12OdMlUmyEIqD3Q8UuxljouTp4KwOV
	 gFTAjwVya4Ziw==
From: Anand Jain <asj@kernel.org>
Date: Sun, 13 Dec 2026 23:20:16 +0530
Subject: [PATCH v3 13/20] fstests: verify exportfs file handles on cloned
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
Message-Id: <20261213-f_fsid-v3-13-528f214bf54b@kernel.org>
References: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
In-Reply-To: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
 linux-xfs@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net, 
 zlang@kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3125; i=asj@kernel.org;
 h=from:subject:message-id; bh=X+tHfRDqPP3ytGQQCmsnz3bT7yj8GH7u+Fkf+HGstEw=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLLlbr1i8DJZa10YdEDg95+oGE+ruT/VYpZcfKO6zbcpZ
 nrA6zPhHaUsDGJcDLJiiixzPxrHv+uZ0Wh1fuINmDmsTGBDuDgFYCKXVzD8Mz7fXPWpPbvQfPL7
 cKE0KUP309kGf+wFN6QxiqTeT0jxZvgff0e/b/12g8q3cU+MZ8jdVtCVT8teMtcpdF37u/2VVbt
 YAA==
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

