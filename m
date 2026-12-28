Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469724;
	b=bE8jntozg4kp57X6JLy8rwVrfjMFuCPIeU6L8H0ulXbWXM98HrAycsBcQG0b/645pfIA
	 vWlpEFS8iggef85nGxvREZHaUP1FW8XZ74hHqTvZgqoIu1CyUIex8+9kZaAZYlnCwHsGK
	 zBraaN55i8YlgGSRB22FQk0NjmCIHZUjRH6/XNiNCFXXpYL75nA/Lk/pnK/8tNMHHSPyK
	 XIk5U+hLVhbVtXkTKatTjPtMYgps4B0P4Np6aQ9u7wjvmoMQxmapcHqrbJsP08TwHiaZ4
	 JfqklOaCO/fF/KFNaPKNIgTxoor7BIL+sCa8CxptZekGxrWHDtdGrTqXtZ4eS/tckkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469724;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=J95hVPSQWiyRJPTJ7+NZGQEegBLZpKQSgW3mUc7HtgE=;
	b=I44g6IClajeNSVfFAgD4kvd/u1HMJleH152CgEHtkquytgR3njs79JOJ+LdwlOESdSqY
	 HpOmmPpBAhm2+FyvsjKDfWEQtKypOP3zBxN9W+qnkt9CEPuUULdLgE+sbLmmlBGGK8/sW
	 lcdlgxfASTwbpGLgU6/D+Pirb3bvmN0ebgHHSXDKxTA0gOLIyyZzqxduoRsoTJbN4qYLN
	 yqsuMHkhhYeDQo8KOPhIlRoHMgRjNYBUHnsZXa+Qmcbn0cLrZBcsS1gu713lov4zZRqq9
	 zJU6ZpEq6wj0E2cJDIoiYXSZiHkhiUnIWuoVa4TQm5raWysYB4E+65r/s748W6wJbnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cEzWhbzs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65EA7606A698;
	Mon, 28 Dec 2026 14:55:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cEzWhbzs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E005E1F00936;
	Mon, 28 Dec 2026 14:55:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469724;
	bh=J95hVPSQWiyRJPTJ7+NZGQEegBLZpKQSgW3mUc7HtgE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=cEzWhbzsvr7uLezXK+KGMHT6pcohE0RkpjbsSPiMWeGYrzH1nI7fGzSsmJCB5Lfzd
	 6aoQ7ZRZ4zt4qIYe4FBGvmpDhj8yWCN+cq0r2QvI2qfPtvporH+rv2z49M3zOl0Wgb
	 zGlXrIBH5CgEi7NIqAWugaSQZcfUUg6PLcL+aTgv5rvFrjnrKoLkTN80OJTgBi9aDa
	 58ftD+O9gKR5yaAlZZXlHgzFyc58t6DpTL2SDKu2GbcvAsZ66mZ1iuLj6eBAxl89Bp
	 0MjOWamH1m3cq0vHppnL0HAwYgpLN1mrVyYmY/Ih7bV5UIyCopzarYTU+AV+WcnfiG
	 4sB/+hCbdwRGA==
From: Anand Jain <asj@kernel.org>
Date: Mon, 28 Dec 2026 22:54:53 +0800
Subject: [PATCH v4 17/19] fstests: generic/744: migrate to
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
Message-Id: <20261228-f_fsid-v4-17-91121a707594@kernel.org>
References: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
In-Reply-To: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
To: fstests@vger.kernel.org
Cc: zlang@kernel.org, linux-btrfs@vger.kernel.org, 
 linux-ext4@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net, 
 linux-xfs@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3212; i=asj@kernel.org;
 h=from:subject:message-id; bh=qFGLZU9CXWMzMBbTsBQDCAMaTBvWPxrPlpmlhjIG0f0=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLKNKqy+rDQveisZcLf+0x+L/xmL93M+FvpnVvOYx/csR
 /1Vb9a0jlIWBjEuBlkxRZa5H43j3/XMaLQ6P/EGzBxWJpAhDFycAjCRR2mMDOvSbMv+niyLtVU/
 Ole9ZFv6zRlb1ZKXJAVqS7WuTkxym8Hwv0Dr98xrz5cv2yL8xb+FLcVqjVhAnqCZ71ZzlpnHTl8
 8yg4A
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

