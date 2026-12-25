Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798157900;
	b=ml4VHTppn5BdUkhHkQo5w+hmHX333EL1JiwzFhEh2reoFENQIfT7LNSP9Vm6pBFKGBxe
	 xtTSmmlqF8j2o0yurD7owYDlp32LRkRIkQuFPO9p4toq6LTWmJM8+ANEG3DQiepgCn4NJ
	 LJ+Z9SKKErYl+lbt/AIg84cm3Mb/G30pdt2+G/+0Li7AAfyNZUP/lBbIZUcFJnEvpwAOG
	 nzYhZx3Mlt7KLWT8LMQ6tPbijrdRSFSe4cjZhyI8XZiYvljRkVkSl+1CxcjECebr3M9yL
	 ZML7sCcq6fiH5GyG4gLcinjOjfQxZL0hT7ekrcK2fAqCvWupi2VeAJ7dnXeO+vn2mOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157900;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=O5FqPYjSsZ2fvoAV3ZqCq88uGML85SXerqSyC098RcM=;
	b=MoX70hw0ZO+pBbf/KRH0DWAdtTr7OqbGFewpB/qqS2b0xDkVy1SuZY52HwganWxue5gW
	 EKjYOkQNc9CDjo+Qn16zHKXUs7QwZ40b/+HmoFlnZWtHZ1UnLgAqj+Aw4hEJrHAA5Lvyg
	 m98Dj4eWxQlAUXfg4q1/0mKCQQ9ESlOYVBeXVOR0In8YfpekmTmhKpkkAxukey5pGnY/j
	 LmryJTOKykas7jvMfA8mNqIqSSniO9bbKnks+IQOVFHmgfr+m9xo8yuRzKUopM54u6UyN
	 BrWA9mHsioEdkFswzS0lVCOu0IrCnFcMYEpB1HiI0s8F9HBCDlB9/hO0xDjl7BBL6Eg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VbW9NtgR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAE54606A336;
	Fri, 25 Dec 2026 00:18:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VbW9NtgR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798157899;
	b=rFSt/PDK5SupFvgHTxoD3b6UM7/8BffsoJ8Tmu0A3rpphAeB5UHCiprbz24xrVhagpOy
	 FVQK6nbTwW/be4QFpXBqq/mvJcfbn9jUlUUAEzRPK18IbDM/RUsnDk7uF71H1LFzGVZRp
	 qlmho/kgfrNaSAzLCrSvdRQVc6qZHbV0b8WZD4mQ1wwotOBI/hnT++reDfHzI1k7B/IRi
	 jnlqBgj+fYpIlY1vJhRfBvQYwB5onduxf0eqn9XOEZXVyooEUmySDSwyw/7j5YsL7qS6U
	 Uxk6K9e9mO/sd49CZrN6ZtQy1yi85uAguSsWZnD01On+VNHEVWkkRqDVLMcbnuTz0jw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798157899;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=O5FqPYjSsZ2fvoAV3ZqCq88uGML85SXerqSyC098RcM=;
	b=KkeE0kue+c8Td/p8hRT0Xs3QvyNA4wtg1E0uxN5Ck9NqB/QuVyOrC+Sqsi6vsPh6PzP6
	 YSR/G0+zZ3X5xa8phFRIz8XheJorufipeLCtKa2eDUH2PEujhyOsKj12sBv2fAL1HZwPB
	 2b6e1QQrSmV9tnDZp4oR0Qi1NyxU5j0ylTqXykeInzFcH6ltBFn8V/eZiNfz8yXC13+Jd
	 r9zUETV3GEUys8eO3F31uCZIdaM3Jfv+w762oTlYM7tGzx/9Mp1V7qOL5yKgkCwWb10sF
	 THcTRphJO7NHqAnw6+MYXE7PCjwAe4EFfqXdic76rXbYgF69ErN9vmX1wGD8LxgcHIA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 058101F000DB;
	Fri, 25 Dec 2026 00:18:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798157899;
	bh=O5FqPYjSsZ2fvoAV3ZqCq88uGML85SXerqSyC098RcM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VbW9NtgRMEZXxpuU8fJpxfNm++oTd5WGoC/YC0DSJ9//czYaTpYVOafo/U8hY1dUC
	 BPQvC9xHmX7NDK2A4U/CugA5oleAUx6peOefNPyOghuiH0FUrHcNT3jbPFLxmUJv5A
	 KBsoF7FKSP21ip3iy7zLB53wDw2xcxOU4jpJ8Zih/9LT3eSJVKHtAchcXE21QzW9RS
	 uHskdKftpW9VhXj7X2HF8vNd+m857RWu71FT7u4iIYL5nLyZNElXC51exfqDNSmCkb
	 mqtspqXs9tT6NAzXSPONZOTuwJEjAmtGz81FOjsX5mg0tSSNgTap+mtkzFgZI/yt9b
	 3VekA9ClWhnBg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8A45C5775E;
	Fri, 25 Dec 2026 00:18:18 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Fri, 25 Dec 2026 09:18:19 +0900
Subject: [PATCH fstests 2/6] common/xfs: add helpers to mount a realtime
 filesystem on loop devices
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
Message-Id: <20261225-xfs-growfs-rt-test-v1-2-8a91d7182578@samsung.com>
References: <20261225-xfs-growfs-rt-test-v1-0-8a91d7182578@samsung.com>
In-Reply-To: <20261225-xfs-growfs-rt-test-v1-0-8a91d7182578@samsung.com>
To: Zorro Lang <zlang@kernel.org>, fstests@vger.kernel.org
Cc: linux-xfs@vger.kernel.org, "Darrick J. Wong" <djwong@kernel.org>, 
 Christoph Hellwig <hch@lst.de>, Dave Chinner <dgc@kernel.org>, 
 pdaejun@gmail.com, Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798157897; l=6216;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=Dxa2uP7jbjWAcET1VdBBBPM8zMjZ79Y7cGYGRUqZ8dc=;
 b=l0DavcGMpdG99E3OW5/kkSKCmfUeN4fA76Ea/68dhEZVMX8MHJoxGY32LzJthGgDGICoU4z3q
 ziOAu3ztKxlD9ZbHxCnuKGXdk43q7CMOw0MeVJIrJFdN7/vlFuxq4FS
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

Some realtime tests need a fixed geometry or a device that is larger
than SCRATCH_RTDEV. Add helpers that format and mount a realtime
filesystem on two sparse files in TEST_DIR. They ignore MKFS_OPTIONS
and MOUNT_OPTIONS.

Use them in xfs/185, which left a file in TEST_DIR.

Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
 common/xfs    | 44 ++++++++++++++++++++++++++++++++++++++++++++
 tests/xfs/185 | 45 ++++++++++++++-------------------------------
 2 files changed, 58 insertions(+), 31 deletions(-)

diff --git a/common/xfs b/common/xfs
index d569566..abf3738 100644
--- a/common/xfs
+++ b/common/xfs
@@ -2041,6 +2041,50 @@ _require_xfs_parent()
 	_scratch_unmount
 }
 
+# Make an XFS filesystem with a realtime device on two loop devices in $TEST_DIR
+# and mount it. This sets rtloop_mnt, rtloop_data and rtloop_rt. It ignores
+# MKFS_OPTIONS and MOUNT_OPTIONS because they might not work with the geometry.
+#
+# $1: size of the data device, $2: size of the realtime device, the rest: mkfs
+# options. Returns an error if any step fails. Each call removes the filesystem
+# of the previous one. Call _xfs_rtloop_destroy in _cleanup.
+_xfs_rtloop_mount()
+{
+	local data_img=$TEST_DIR/$seq.data
+	local rt_img=$TEST_DIR/$seq.rt
+
+	_xfs_rtloop_destroy || return 1
+
+	rtloop_mnt=$TEST_DIR/$seq.mnt
+	mkdir $rtloop_mnt || return 1
+	truncate -s $1 $data_img && truncate -s $2 $rt_img || return 1
+	shift 2
+	rtloop_data=$(_create_loop_device $data_img) || return 1
+	rtloop_rt=$(_create_loop_device $rt_img) || return 1
+
+	$MKFS_XFS_PROG -K -r rtdev=$rtloop_rt "$@" $rtloop_data \
+		>> $seqres.full 2>&1 || return 1
+	_mount -o rtdev=$rtloop_rt $rtloop_data $rtloop_mnt \
+		>> $seqres.full 2>&1
+}
+
+# Returns an error if the filesystem is still mounted. This looks up the loop
+# devices by file because a test can stop before it knows their names.
+_xfs_rtloop_destroy()
+{
+	local mnt=$TEST_DIR/$seq.mnt
+	local img dev
+
+	$UMOUNT_PROG $mnt &> /dev/null
+	for img in $TEST_DIR/$seq.data $TEST_DIR/$seq.rt; do
+		for dev in $(losetup -n -O NAME -j $img 2> /dev/null); do
+			losetup -d $dev
+		done
+		rm -f $img
+	done
+	rm -fd $mnt
+}
+
 # Extract a statfs attribute of the given mounted XFS filesystem.
 _xfs_statfs_field()
 {
diff --git a/tests/xfs/185 b/tests/xfs/185
index a224e9f..564bd0f 100755
--- a/tests/xfs/185
+++ b/tests/xfs/185
@@ -22,11 +22,7 @@ _cleanup()
 {
 	cd /
 	rm -r -f $tmp.*
-	umount $SCRATCH_MNT
-	test -n "$ddloop" && _destroy_loop_device "$ddloop"
-	test -n "$rtloop" && _destroy_loop_device "$rtloop"
-	test -n "$ddfile" && rm -f "$ddfile"
-	test -n "$rtfile" && rm -f "$rtfile"
+	_xfs_rtloop_destroy
 }
 
 _require_test
@@ -36,48 +32,35 @@ _require_xfs_io_command "fpunch"
 _require_xfs_io_command "fsmap"
 
 # Synthesize data and rt volumes that as needed to trigger the bug
-ddfile=$TEST_DIR/data
-rtfile=$TEST_DIR/rt
-rm -f "$rtfile" "$ddfile"
-
 ddsize="$((100 * 1048576))"
 rtsize="$((200 * 1048576))"
 
-$XFS_IO_PROG -f -c "truncate $ddsize" $ddfile
-$XFS_IO_PROG -f -c "truncate $rtsize" $rtfile
-ddloop="$(_create_loop_device $ddfile)"
-rtloop="$(_create_loop_device $rtfile)"
-
-test -z "$ddloop" && _fail "Could not create data loop device"
-test -z "$rtloop" && _fail "Could not create rt loop device"
+_xfs_rtloop_mount $ddsize $rtsize || \
+	_notrun "mount with injected rt device failed"
 
 # dataloop must have a smaller device number than rtloop because fsmap sorts
 # the output by device number. stat prints the numbers in hex.
-ddmajor=$((0x$(stat -c '%t' "$ddloop")))
-rtmajor=$((0x$(stat -c '%t' "$rtloop")))
+ddmajor=$((0x$(stat -c '%t' "$rtloop_data")))
+rtmajor=$((0x$(stat -c '%t' "$rtloop_rt")))
 test $ddmajor -le $rtmajor || \
 	_notrun "Data loopdev major $ddmajor larger than rt major $rtmajor"
 
-ddminor=$((0x$(stat -c '%T' "$ddloop")))
-rtminor=$((0x$(stat -c '%T' "$rtloop")))
+ddminor=$((0x$(stat -c '%T' "$rtloop_data")))
+rtminor=$((0x$(stat -c '%T' "$rtloop_rt")))
 test $ddminor -le $rtminor || \
 	_notrun "Data loopdev minor $ddminor larger than rt minor $rtminor"
 
-$MKFS_XFS_PROG -r rtdev=$rtloop $ddloop  >> $seqres.full
-mount -o rtdev=$rtloop $ddloop $SCRATCH_MNT >> $seqres.full || \
-	_notrun "mount with injected rt device failed"
-
 # Create a file that we'll use to seed fsmap entries for the rt device,
 # and force the root directory to create only data device files
-rtfile="$SCRATCH_MNT/rtfile"
+rtfile="$rtloop_mnt/rtfile"
 $XFS_IO_PROG -R -f -c 'stat -v' $rtfile | grep -q 'fsxattr.*xflags.*realtime' || \
 	_notrun "could not create realtime file"
-$XFS_IO_PROG -c 'chattr -t' $SCRATCH_MNT
+$XFS_IO_PROG -c 'chattr -t' $rtloop_mnt
 rtextsize="$(stat -c '%o' $rtfile)"
 
 # Make sure the data device is smaller than the rt device by at least a few
 # realtime extents.
-ddbytes="$(stat -f -c '%S * %b' $SCRATCH_MNT | bc)"
+ddbytes="$(stat -f -c '%S * %b' $rtloop_mnt | bc)"
 rtbytes="$(stat -f -c '%S * %b' $rtfile | bc)"
 
 test "$ddbytes" -lt "$((rtbytes + (10 * rtextsize) ))" || \
@@ -95,9 +78,9 @@ $XFS_IO_PROG -c "falloc 0 $((alloc_rtx * rtextsize))" $rtfile
 # log a bunch of geometry data to the full file for debugging
 echo "rtbytes $rtbytes rtfreebytes $rtfreebytes rtextsize $rtextsize" >> $seqres.full
 echo "allocrtx $alloc_rtx falloc $((alloc_rtx * rtextsize))" >> $seqres.full
-$XFS_IO_PROG -c statfs $SCRATCH_MNT >> $seqres.full
+$XFS_IO_PROG -c statfs $rtloop_mnt >> $seqres.full
 
-total_rtx=$(_xfs_statfs_field $SCRATCH_MNT geom.rtextents)
+total_rtx=$(_xfs_statfs_field $rtloop_mnt geom.rtextents)
 expected_end="$(( (total_rtx * rtextsize - 1) / 512 ))"
 
 # Print extent mapping of rtfile in format:
@@ -169,10 +152,10 @@ END {
 }'
 
 $XFS_IO_PROG -c 'bmap -elpv' $rtfile >> $seqres.full
-$XFS_IO_PROG -c 'fsmap' $SCRATCH_MNT >> $seqres.full
+$XFS_IO_PROG -c 'fsmap' $rtloop_mnt >> $seqres.full
 
 fsmap() {
-	$XFS_IO_PROG -c 'fsmap' $SCRATCH_MNT | \
+	$XFS_IO_PROG -c 'fsmap' $rtloop_mnt | \
 		grep -v 'EXT:' | \
 		tr ':.[]' '    ' | \
 		while read junk major minor physoff physend junk; do

-- 
2.43.0


