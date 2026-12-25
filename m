Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798157901;
	b=wooCqrW5yFlfRT3qV7HAHfGfh+KwsOT7NsW2Oi9ksHFGolL+hRSsrXXzax1IxEMpUVAI
	 ZZAZ//t7wfRueeXuUtXxC17Ss1MwXlscxS5v5HcaernV2lHbg8ARjgrKrFvaqukbmNj6I
	 IRdoDG5nt6lZijefZmAAIuuEvBHYCcPxzp4SP1y0BySaq4tCqgcIGzNCpSppWYmNg85S1
	 0gwjHHwqMnHjwRf2E66jAvPthxNOlnFbiNvj3peHXUe9yxB+wNYZRVFcvOOnOwFgB/Onp
	 Q+qETd7jQmWHw6igG8bL32Q3kBFua81vjYWwMdGWTs+R55DXeGW+3MjVxVvJfxbmX+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157901;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mJ0g+udqEKVdGUi+lvkUi5jGd3Np4zm0Zoda5EdPNEo=;
	b=NO3iYsVrjNXP2YukQTJ/jM8yhd42X+JgymNCdZOw/C2GmM/tukvnlR1DiEoyeKmevHzh
	 amRGUbJcMApnzuQMd9aKKLCSe9eTEun1X5pGvnrzGn3nywd08Fn4dtV7zWduEUuSfGT1h
	 pPe3NPDhS9gi+sLzUd7Rw1cp4wXBuYwUq+pBgEYVHQcplcNGUxkhm6DW38v3OOTtnGtAZ
	 xrsjm++NjYR2x++TJ6TwZovmFnfK4YnsLGO1ui+4H8Wacw6BwNuPf+4hRrJyNrbbnKjAV
	 04yIBTvkdP3Xy/VZdWl9w9LoUBcd+xg7Xl9CIsghDhzy0m/KEpApaMhBeK2qEfSEZiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dh92Eonz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E024606A33A;
	Fri, 25 Dec 2026 00:18:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dh92Eonz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798157901;
	b=yq9x60bZ00YD4rJLVZOsm2czAoQ//KZPrazT/ctyXylFhJY/kM/iq/qo0fqfttFMxTKn
	 oTw+ixcSQ+VtI5gb0JX/SrFxvFwZkr8bXvwBaFMlAiWaAkQX/jlBXx373JbDsfzjFZPtU
	 +vURRxgs85jEDrqY6LYmCfucd4QG+5GaAAdYZTdnktSOxCHsQxrHQptO3Nag/x9r+cL5y
	 lQHamZQIgdbrGguIiwJfNtQH7CSTwZ6ObKdlmTX8TTnJ/5Yi90g1uO/ZiD4RD/pzIsseG
	 FyUgqO6ftBo8kQpsPh+RtzgViyw34BSgfR+1T7ZM61hS02cX552uOX+YjP09fYMs6LQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798157901;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mJ0g+udqEKVdGUi+lvkUi5jGd3Np4zm0Zoda5EdPNEo=;
	b=HKWPTXoS/SdtbAd2lh8TFMdYcFgpeB8R387mQzLpwwFmGEuDY8M+nTd8/bica40+zzti
	 CZN3rAKn2BhCWFjkEKrvZofpfJCnBQc5dl3gHkhrt9A/BIoewLmQUPz6uf78o9/aMi5Ic
	 e9+VMy1Jf1BlAbt6EuVDuOh53F7em9rZu8O4bY83CRDudtssdxK03DmLGKkcZvSCOgEA0
	 3EWbiKFdYBI7ViwqOjU22lL5KM58L8nUmV5EnO7gYoEF1PU+xFdPp4buQSsxD5g61XnV+
	 48YdaAdTL4cfmwqQ5DcKOuYvKNrC+G9g1DMfBWhd8ccTQq7FdsNxeR025QKRfOYNqTg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 41EDE1F000DD;
	Fri, 25 Dec 2026 00:18:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798157901;
	bh=mJ0g+udqEKVdGUi+lvkUi5jGd3Np4zm0Zoda5EdPNEo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Dh92EonzbIsOm6nyO2MPgZmPjXypipLnUpVK4xjQGSNNjP9NPQWQkc2qti0R+s0SH
	 BPpsuqtkR/w3DJTQoRX7KROVkLFpDDR8JnkzjbI0pMbmiPTcpB1B9oFoy4qBBVHeJk
	 TZf0NvPPNK+HEg8LvFmy8arU1Yiw5GjRPfe8L2VQwXLiPL1mUtv5+ioW+XiZ2JZxpN
	 uvXBv5ct0FXUf5zXecneHjud8hkLPWEQuRgYR1zRkmTTd5OAjBUQtt3Xglqq32H3ud
	 w3toxCztJ3bnYmSXpqJNcOzmaxq9XkB9Yvzkv2q6wcepwL2Qnb2+wPdOY8EZYhBAqQ
	 Sjb0fL1pgXY4g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C5D1D57767;
	Fri, 25 Dec 2026 00:18:18 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Fri, 25 Dec 2026 09:18:20 +0900
Subject: [PATCH fstests 3/6] xfs: test the superblocks after a realtime
 growfs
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
Message-Id: <20261225-xfs-growfs-rt-test-v1-3-8a91d7182578@samsung.com>
References: <20261225-xfs-growfs-rt-test-v1-0-8a91d7182578@samsung.com>
In-Reply-To: <20261225-xfs-growfs-rt-test-v1-0-8a91d7182578@samsung.com>
To: Zorro Lang <zlang@kernel.org>, fstests@vger.kernel.org
Cc: linux-xfs@vger.kernel.org, "Darrick J. Wong" <djwong@kernel.org>, 
 Christoph Hellwig <hch@lst.de>, Dave Chinner <dgc@kernel.org>, 
 pdaejun@gmail.com, Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798157897; l=2530;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=RYNlN0gAXTWoRjnxhscYD79zalxki7LWRwCyY91Sz6c=;
 b=HiLQPNdVoWr45qpIs15U1plaD7w4C6IyN3aE/AAQ0SR+4bho/SA9kQHjLdZyuI8PEE8XoqOdF
 NEewkpfVRDNAoIaaF4GH/Gk3ZxK2wbZXYmydog5hiZ33WEu/RGuoiOo
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

A broken kernel does not round the new size down to whole rt extents,
and shuts down the filesystem.

A crash after growfs can also leave the new size only in the secondary
superblocks. Test this, too.

Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
 tests/xfs/847     | 53 +++++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/xfs/847.out |  2 ++
 2 files changed, 55 insertions(+)

diff --git a/tests/xfs/847 b/tests/xfs/847
new file mode 100755
index 0000000..eab8d9c
--- /dev/null
+++ b/tests/xfs/847
@@ -0,0 +1,53 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Samsung Electronics Co., Ltd. All Rights Reserved.
+#
+# FS QA Test No. 847
+#
+# Grow the realtime section by less than one rt extent. growfs has to round the
+# new size down to whole rt extents. Then check that the superblocks agree after
+# a crash that follows a growfs.
+#
+. ./common/preamble
+_begin_fstest auto quick realtime growfs shutdown
+
+_cleanup()
+{
+	cd /
+	_xfs_rtloop_destroy
+	rm -rf $tmp.*
+}
+
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"xfs: grow the realtime section by whole rt extents"
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"xfs: force the log before rt growfs updates the secondary superblocks"
+
+_require_test
+_require_loop
+_require_command "$XFS_GROWFS_PROG" xfs_growfs
+_require_fs_space $TEST_DIR $((1024 * 1024))	# 1GiB in KiB units
+
+echo "Silence is golden"
+
+_xfs_rtloop_mount 1g 1g -b size=4k -r size=100m,extsize=64k || \
+	_notrun "cannot mount a filesystem with a realtime device"
+
+# The old size is 25600 blocks.
+$XFS_GROWFS_PROG -R 25601 $rtloop_mnt 2>&1 >> $seqres.full
+rtblocks=$(_xfs_statfs_field $rtloop_mnt geom.rtblocks)
+test "$rtblocks" = 25600 || echo "expected 25600 blocks, found $rtblocks"
+
+# After log recovery, a broken kernel has the new size only in the secondary
+# superblocks.
+_xfs_rtloop_mount 1g 200m -b size=4k -r size=100m || \
+	_fail "cannot mount the second filesystem"
+$XFS_GROWFS_PROG -r $rtloop_mnt 2>&1 >> $seqres.full
+$XFS_IO_PROG -x -c shutdown $rtloop_mnt
+_unmount $rtloop_mnt
+_mount -o rtdev=$rtloop_rt $rtloop_data $rtloop_mnt
+_unmount $rtloop_mnt
+_check_xfs_filesystem $rtloop_data none $rtloop_rt
+
+# success, all done
+_exit 0
diff --git a/tests/xfs/847.out b/tests/xfs/847.out
new file mode 100644
index 0000000..b7041db
--- /dev/null
+++ b/tests/xfs/847.out
@@ -0,0 +1,2 @@
+QA output created by 847
+Silence is golden

-- 
2.43.0


