Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798157901;
	b=fjgARiJccqRfFiSQJhBsuZSSFHATbo0GPFxQJvzwMn3DulnwdRpspj9K+V8hRS+nlz+Q
	 uV0LDsSVa64R+kF2O7PN1w2g/Ggg6pxLSRuAFCyuPtpd1AXr8U0n2Zc680ohIMvkSPcHe
	 Bnf4ZVN2eb3vBLJqX84PRrU+805qXeXB5Q+QXNH/uEX3RxkSXTiIIqx+ChOK/vblu68Bn
	 RmOry/aBS8F6NMJMeldbzugbkIKvflfh8FCerg8d0kAXQudCBw4lpqzGk5snEy/W6xi/H
	 qg/wnGzDVjoFlRNTEJb9vFe7J9Q+K/wFN5yHkgTYHNGDuGuCIraGdZqJHMOZWpzATpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157901;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6qx+vlyCSjr6kh4ikuR6PAjYABcdlISdxTvF/kK27is=;
	b=UtHa1V96yn+3KH3jL3SpN9eY+XZWDtj0fXryphES3DTX6exODOxHPUZZv9X5I3cRHXH7
	 OLKMLVvKKzMs+bhlWfppcFC8UGacxXwWE4r04hs4zACX7sDX9N57ZbbwujrB6FwpD5tLs
	 42IrVFoUcBfEFZDbmdKsKFMzBWHVGhFCJnDTaVLPTesLLEvMykWWj29bpA2Jo6doX/zsC
	 pfNyPe2dov37b6JWxpLEQI9Dl2NBx8V5vUOkrjAyx2YG03yBOLdybL5P0QvnZjgPtDc9u
	 SOPkcgAJSBQYnHFQVgeZpODOZ93bmtpDc+cF69RK892qLf93driuMYyZe0AtVpGnQzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBQKh928;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38865606A322;
	Fri, 25 Dec 2026 00:18:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBQKh928
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798157900;
	b=vqq03dgH6LAPYmo0LyRiRPIA704Ubm/pv/GQ0VMGpsRnQaGaFuvrlr6/q9nHEOSN0MVX
	 wsNgGaC3lnsFthQABgM5WXSMRO3xaLtmLJ8Bzfr0E4QyfLO2nAYBRcD1//wVEJiDaIjA/
	 YCrldPmvZnnt1JkTXbO58Q1MY3TEMc/qZv/Zf14aKl0kavJa2cGfNLRnaScoLCMcIayzJ
	 DF9+zUcHygltLs3rtwh3b6QYCPOtLEaiUhh/pJW2YUq/b5cP4XPRAcprcOA0V21cnRpcN
	 4XWa3lcsQ5xo+p+p2RwQX8JvsPmyDvoqnSGrtcNPE5/W2MGLT5xgX+ceEnHRAYCzF7Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798157900;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6qx+vlyCSjr6kh4ikuR6PAjYABcdlISdxTvF/kK27is=;
	b=A4BlcA7THe2FXz99v0GTdfvCnhhkwdxwWnjGkHo+oMiMeCY/LAAUeRj92YX5FJ7XbKAA
	 9drjc/E4uhDLypoQTSyLx1sELspM4YMtIf/LsDH1iJ7E2VLUJfiOxjfB0anIkYZNcQGzS
	 n9Z7HyKVPGn+gqrFRhkq+kGSS9qpK4rFZYpoU5RbUxS0Hkhy57h6NsdL6AZmEyTMMtp64
	 GKhID6k/bsvGyYaaTz1EYPUqv7/w/F4wAz+DgoJ3l+hrP7x5fW8Xw6f/dbZCaUHsMIoco
	 yNPEJ/V/cHyh/jldltPSYVAY8VXyUhNVAVJSKIG80lRfY9Hfu7+X90daSrryKViMJ2g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7E9531F000D9;
	Fri, 25 Dec 2026 00:18:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798157900;
	bh=6qx+vlyCSjr6kh4ikuR6PAjYABcdlISdxTvF/kK27is=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oBQKh928pFNJfZQNERuEvQ/OOQFTeQPfLXaz/her2BwLmbZtXj+W8Jd5cGQN7UyUJ
	 D1oNX0XavJwdAQjRhL8swwFtnlbu1W1+FwBCDjoQZ/VpYzv97MN4EqWucDlpOL8Eua
	 5VfJ7DNAeiRxJNCfX3QqJqBbPLT8zAK0ws2y0TSA0fFrumHDz6FLfDR11llKtliRJ9
	 9svz3kpFtfksws8NreV1ZmSEWoYUPWEEnt9NELzm07vTOI8pQXkrOdZQYn17Jnz8Qj
	 VGkYulVdEZMbx5tBB1oU4kCyXWTSuLElF7l90VFGDgmCBvfti7hDePFbIt9rhA9JxR
	 DzfKdDZw47V4w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0F4CF5776B;
	Fri, 25 Dec 2026 00:18:19 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Fri, 25 Dec 2026 09:18:21 +0900
Subject: [PATCH fstests 4/6] xfs: test realtime growfs with realtime groups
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
Message-Id: <20261225-xfs-growfs-rt-test-v1-4-8a91d7182578@samsung.com>
References: <20261225-xfs-growfs-rt-test-v1-0-8a91d7182578@samsung.com>
In-Reply-To: <20261225-xfs-growfs-rt-test-v1-0-8a91d7182578@samsung.com>
To: Zorro Lang <zlang@kernel.org>, fstests@vger.kernel.org
Cc: linux-xfs@vger.kernel.org, "Darrick J. Wong" <djwong@kernel.org>, 
 Christoph Hellwig <hch@lst.de>, Dave Chinner <dgc@kernel.org>, 
 pdaejun@gmail.com, Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798157897; l=4667;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=zNE0eSNQd85Bv25gXKgeiv9vfKY9OAkpgPQiM97FUBQ=;
 b=nWTJcD23av2F65F3Hvy6JWkj/0l74lUu0k8pBuyzBZryb4OMODkQQBS9F0X+6MsdHS59Xgy4K
 ANjWEunnHrwA5BgUoDVgIJOMpSsCG7Azei58qAcL2cUdu90YO2TBRdj
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

On a broken kernel, growfs with realtime groups can

- return success although the group count does not fit into 32 bits,

- access memory past the end of the rt summary cache, if the new group
  is smaller than the others (KASAN reports it),

- give up the metadata btree reservation, if there is no space for a
  larger one,

- add an empty group for less than one rt extent.

Test these four cases.

Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
 tests/xfs/849     | 86 +++++++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/xfs/849.out |  2 ++
 2 files changed, 88 insertions(+)

diff --git a/tests/xfs/849 b/tests/xfs/849
new file mode 100755
index 0000000..4ce3b88
--- /dev/null
+++ b/tests/xfs/849
@@ -0,0 +1,86 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Samsung Electronics Co., Ltd. All Rights Reserved.
+#
+# FS QA Test No. 849
+#
+# Grow a realtime section that has realtime groups: to 2^32 groups, by a group
+# that is smaller than the others, with little free space, and by one group and
+# less than one rt extent.
+#
+. ./common/preamble
+_begin_fstest auto quick realtime growfs dangerous
+
+_cleanup()
+{
+	cd /
+	_xfs_rtloop_destroy
+	rm -rf $tmp.*
+}
+
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"xfs: size the rt summary cache for the whole bitmap in growfs"
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"xfs: grow the realtime section by whole rt extents"
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"xfs: check the new rtgroup count in 64 bits in growfs"
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"xfs: keep the metadata btree reservation if it can't be resized"
+
+_require_test
+_require_loop
+_require_command "$XFS_GROWFS_PROG" xfs_growfs
+_require_fs_space $TEST_DIR $((1024 * 1024))	# 1GiB in KiB units
+
+echo "Silence is golden"
+
+# Grow to 2^32 groups. The group count in the superblock has 32 bits.
+_xfs_rtloop_mount 1g 32t -b size=4k -m metadir=1 -r size=16k,rgsize=8k || \
+	_notrun "cannot mount a 32TiB realtime device with realtime groups"
+$XFS_GROWFS_PROG -R $((1 << 33)) $rtloop_mnt >> $seqres.full 2>&1 && \
+	echo "growfs to 2^32 groups succeeded"
+
+# Add a group that is smaller than the first one and allocate all of it. The
+# first allocation of a file starts in the next group each time. The second file
+# does not fit in the new group, so the allocator looks at every bitmap block
+# there. A broken kernel accesses memory past the end of the rt summary cache,
+# which needs a memory checker like KASAN to see. falloc does not work with
+# reflink if always_cow is set.
+_xfs_rtloop_mount 1g 4648m -b size=4k -m metadir=1,reflink=0 \
+		-r size=4g,rgsize=4g || \
+	_fail "cannot mount the filesystem with a large group"
+$XFS_GROWFS_PROG -r $rtloop_mnt >> $seqres.full
+for i in 1 2; do
+	$XFS_IO_PROG -f -R -c "falloc 0 600m" $rtloop_mnt/$i
+done
+# The new group is 552m and starts at sector 8388608.
+$XFS_IO_PROG -c "bmap" $rtloop_mnt/2 | grep -q ": 8388608\.\.9519103$" || \
+	echo "the second file did not fill the new group"
+
+# Grow when the free space is too small for the larger reservation of the
+# realtime rmap btrees. A broken kernel then also gives up the old reservation,
+# and the free space grows.
+_xfs_rtloop_mount 1g 16g -b size=4k -m metadir=1,reflink=0 \
+		-r size=1g,rgsize=256m || \
+	_fail "cannot mount the filesystem with four groups"
+free=$(stat -f -c %f $rtloop_mnt)
+$XFS_IO_PROG -f -c "falloc 0 $(((free - 25600) * 4))k" $rtloop_mnt/a
+before=$(stat -f -c %f $rtloop_mnt)
+$XFS_GROWFS_PROG -r $rtloop_mnt >> $seqres.full
+after=$(stat -f -c %f $rtloop_mnt)
+echo "free blocks: $before before growfs, $after after" >> $seqres.full
+test $after -le $before || echo "growfs freed $((after - before)) blocks"
+
+# Grow by one group and less than one rt extent. A broken kernel also adds an
+# empty group, and the superblock counts too many free extents.
+_xfs_rtloop_mount 1g 2g -b size=4k -m metadir=1 \
+		-r size=1g,rgsize=512m,extsize=8k || \
+	_fail "cannot mount the filesystem with small groups"
+$XFS_GROWFS_PROG -R 393217 $rtloop_mnt 2>&1 >> $seqres.full
+rtblocks=$(_xfs_statfs_field $rtloop_mnt geom.rtblocks)
+test "$rtblocks" = 393216 || echo "expected 393216 blocks, found $rtblocks"
+_unmount $rtloop_mnt
+_check_xfs_filesystem $rtloop_data none $rtloop_rt
+
+# success, all done
+_exit 0
diff --git a/tests/xfs/849.out b/tests/xfs/849.out
new file mode 100644
index 0000000..beb08d9
--- /dev/null
+++ b/tests/xfs/849.out
@@ -0,0 +1,2 @@
+QA output created by 849
+Silence is golden

-- 
2.43.0


