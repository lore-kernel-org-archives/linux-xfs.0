Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184283;
	b=WVSArU2H6Owze3ltBHrxhdzcVLCeQGOUkA83p+BRTWhkr6rb07x8IirM8zOp8WIO1bHa
	 aq1BzUU9pdz+TqCSmtbLolI1R6guWWBqVgkN324u3awyiv/wYW/A98TbSG3q/qsbfKvqC
	 AaZSx7yxia/EQNSDs1neFIzirJ7ShG5zWmP7YzucBej7v9iz1ziGG5SjXI2LZbHQduKf0
	 eFTUlksacAJ7w0TCV6quF++ploFfQc/t7Sil1sD8ngvmF5KT7RUwX8w08NMf9wMyOa7cm
	 WS2zTI1xJGerzVLyzxQNtO71PRDIrsh5qMjzlYClOjr0R4B4BW47hPpbz48EFsv64Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184283;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=J95hVPSQWiyRJPTJ7+NZGQEegBLZpKQSgW3mUc7HtgE=;
	b=TeVZB+uQ+MmCHkcFbnJ7WN6p3txKgJXh0PEeRXO0TDXQk5giY8nxgZuf/AYRcQtcOh8/
	 5Twvxb5RFaTq/QOwqU1w6BPh/lzrsd33pPnM+KRXc5TQreX1mYDsm/uEVUnOdzyaumCGN
	 l7u7lHwIWHnnPopR804zQP2gdHVN1s73Q9PAPQBZxHityoMIBXSkX6PGw2wq8d0+vPBPH
	 peqlW52apkEeKq1tlFm5B3M0gGfkQRGTvnwtYm4Q3wDoVUjEzV6miPqWbTX8FSWK6DPdZ
	 yadLkwJDNt6Q1X5Vic4lu4jdiLgBIBve7izinc5CttqREuchmruCipqsvZ2N+KcpQNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PIcT14Yj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3070606A327;
	Sun, 13 Dec 2026 17:51:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PIcT14Yj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB6EE1F00936;
	Sun, 13 Dec 2026 17:51:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797184283;
	bh=J95hVPSQWiyRJPTJ7+NZGQEegBLZpKQSgW3mUc7HtgE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=PIcT14Yju7SP9PdH0JkhPPMiI7bi0otZMP6ixQ++8bqLUndGY3sHossyQ1Ha5BICp
	 8Emx11fcHNY1fLyTJypAvDstCj7gIioRczuVpV/HWoveGsrxjBRPG+JcuJuahciGBe
	 obnyUA7CAyK2j9+vpFHCSoDgX+XKd6LAocKZUuM5iu6JChYkQszvU98oNDw/6gwnS0
	 N9uFoAAWzD0ri3d32LAkSZYRKH0JQdU+ombZM6OuDKfNqmlDYUTx4dn1A5VemzrqxD
	 rlWjppopozlkSj/ayrgjBpVSrcVTzUXG2k9yxCsXwHn9UKz+okE1PfwggTAFTSdUtD
	 1ivPZYINQPugQ==
From: Anand Jain <asj@kernel.org>
Date: Sun, 13 Dec 2026 23:20:21 +0530
Subject: [PATCH v3 18/20] fstests: generic/744: migrate to
 _create_cloned_loop_devs()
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
Message-Id: <20261213-f_fsid-v3-18-528f214bf54b@kernel.org>
References: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
In-Reply-To: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
 linux-xfs@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net, 
 zlang@kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3212; i=asj@kernel.org;
 h=from:subject:message-id; bh=qFGLZU9CXWMzMBbTsBQDCAMaTBvWPxrPlpmlhjIG0f0=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLLlbr1pyTYubVi8irX//Pl1izwnzZO83ON59HlTvvrmF
 YL/hOxXdJSyMIhxMciKKbLM/Wgc/65nRqPV+Yk3YOawMoEMYeDiFICJTGNm+Kd4MKaq0KXFKEul
 lonF94Rj+vz3h9zidzokzpyWsHqyw19Ghu9b7jeffvjV/7Nv+ySVo0dl377l0FcoPOllJqrE7Kr
 MyggA
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921

Switch generic/744 to use the common _create_cloned_loop_devs() helper
to format, modify, and clone the underlying loop devices, avoiding
open-coded clone setup and teardown logic.

Reviewed-by: Zorro Lang <zlang@kernel.org>
Signed-off-by: Anand Jain <asj@kernel.org>
---
 tests/generic/744 | 70 +++++++++++++++++++++----------------------------------
 1 file changed, 27 insertions(+), 43 deletions(-)

diff --git a/tests/generic/744 b/tests/generic/744
index 330d86ce826a..c522d6f46713 100755
--- a/tests/generic/744
+++ b/tests/generic/744
@@ -10,71 +10,55 @@
 . ./common/preamble
 _begin_fstest auto clone volume tempfsid
 
-_cleanup()
-{
-	cd /
-	rm -r -f $tmp.*
-
-	_unmount $mnt2 &> /dev/null
-	_unmount $mnt1 &> /dev/null
-	[ -b "$loop_dev2" ] && _destroy_loop_device $loop_dev2
-	[ -b "$loop_dev1" ] && _destroy_loop_device $loop_dev1
-	[ -n "$seq" ] && rm -rf $TEST_DIR/$seq
-}
-
 . ./common/filter
 . ./common/reflink
 
-_require_clone_mount
 _require_test
 _require_block_device $TEST_DEV
 _require_test_reflink
 _require_cp_reflink
 _require_loop
 
-clone_filesystem()
+_cleanup()
 {
-	local dev1=$1
-	local dev2=$2
-
-	_mkfs_dev $dev1
-
-	_mount $dev1 $mnt1
-	$XFS_IO_PROG -fc 'pwrite -S 0x61 0 9000' $mnt1/foo >> $seqres.full
-	_unmount $mnt1
+	cd /
+	rm -r -f $tmp.*
 
-	# device dump of $dev1 to $dev2
-	dd if=$dev1 of=$dev2 conv=fsync status=none || _fail "dd failed: $?"
+	_unmount $mnt2 &> /dev/null
+	_unmount $mnt1 &> /dev/null
+	_destroy_cloned_loop_devs "${devs[@]}" 2> /dev/null
 }
 
-[ -n "$seq" ] && rm -rf $TEST_DIR/$seq
-mkdir $TEST_DIR/$seq
+add_foo()
+{
+	local orig_dev="$1"
+	local temp_mnt="$TEST_DIR/$seq/temp_mnt"
+
+	mkdir -p $temp_mnt
+	_mount $(_common_dev_mount_options) $(_clone_mount_options) $orig_dev $temp_mnt
+	$XFS_IO_PROG -fc 'pwrite -S 0x61 0 9000' $temp_mnt/foo >> $seqres.full
+	$XFS_IO_PROG -c 'fsync' $temp_mnt/foo
+	_unmount $temp_mnt
+}
 
+rm -rf $TEST_DIR/$seq 2>/dev/null
+mkdir -p $TEST_DIR/$seq
+# Setup base loop device and its clone
+devs=()
+_create_cloned_loop_devs devs add_foo
 mnt1=$TEST_DIR/$seq/mnt1
 mnt2=$TEST_DIR/$seq/mnt2
-mkdir -p $mnt1 $mnt2
-
-loop_file1="$TEST_DIR/$seq/image1"
-truncate -s 300m "$loop_file1"
-loop_dev1=$(_create_loop_device "$loop_file1")
-
-loop_file2="$TEST_DIR/$seq/image2"
-truncate -s 300m "$loop_file2"
-loop_dev2=$(_create_loop_device "$loop_file2")
-
-clone_filesystem ${loop_dev1} ${loop_dev2}
+mkdir -p $mnt1
+mkdir -p $mnt2
 
 # Mounting original device
-_mount $(_common_dev_mount_options) $(_clone_mount_options) $loop_dev1 $mnt1
+_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[0]} $mnt1
 $XFS_IO_PROG -fc 'pwrite -S 0x61 0 9000' $mnt1/foo | _filter_xfs_io
-
 # Mounting cloned device
-_mount $(_common_dev_mount_options) $(_clone_mount_options) $loop_dev2 $mnt2 \
+_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[1]} $mnt2 \
 					|| _fail "mount of cloned device failed"
 
 # cp reflink across two different filesystems must fail
 _cp_reflink $mnt1/foo $mnt2/bar 2>&1 | _filter_test_dir
 
-# success, all done
-status=0
-exit
+_exit 0

-- 
2.43.0

