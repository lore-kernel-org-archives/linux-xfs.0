Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798157900;
	b=pL31jk1mIXzbUoa+tSbbwoRFLrICsgUA7hQ0XrJCJ6vYzL8WU1aWMQFgpi7NK7ap6Uk9
	 8YUcjIWmijLz8b7DKdiyrc87TAXOKO7+VnSp5DntJCEhFuhKtAWvLLquxrBe/8edgEdvJ
	 oLC5aticjqIqWDe4q+Oy3VRE0apeZutud5tQzvO8I5M+GSP8dea/1h2V2luuvOLEfCpdr
	 7ytnNcaF2FAF2bejgJLGNGJ2IyWv/ijRQ8rrrgjc6xHubDVmS00e+AcZUogsFrAT6lAD0
	 HpcP2+i1nrFX92EvFTX2LVMhFcZENkcQX7HyuFNWRCCNmqEv+o5OAKQ69zs/MTwaN2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157900;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qLJwP2CmrSQGTyPChVVgYPOovueXMdmm6y6p317jcPw=;
	b=t22xvZgxbe5A9pQlKRH/0Hk92jLXYuiCFOscOZM/5+uTk3mqglXMSNYNF+d3QWOXgHiQ
	 NOBOEtduzy6QSqltU2xzOsS4TJr1XibJn33vqWa1Q6g4VweXiJZtbAYI0EUS9d79Z3wiq
	 sx/v/p1rgcckBodIHqR0ghSeT7eA/zPZMEpUL6N4XI88jfdeJzrnBdBUB2p2pP9tuSMTZ
	 uiMWGeU89O8K1J0TVeTzedUTvVAjujA7MOMF0J1rQw6B3iiPcWYb/Y6V4X3Qnt4MKAlGP
	 1OKQAndRkTuRyy2/NQBAHUwgFnjbsu2XCaO/nn2Qi6AOh71sBxhnzObjD42szS3kCSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W2ukCVYd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C7DA606A339;
	Fri, 25 Dec 2026 00:18:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W2ukCVYd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798157900;
	b=z2LAGGO8pt1bbqu7yfZSByRSrx6uBYGa2TPvD4/NwQl/i74KYsJyNuoJw8ZfVKVsLsBI
	 nZGT6VXeiGP93OtU96XB/lNpPt/ZVSNzoQ1j82/qYryx4vIyurCRwn8+oR1FfY2hNBE8X
	 ffW2accoHwGTejG2yUgPwZzYMR+Zi3zoPo6hp0E0cniYWmGcKtlB7ROofIpYEjYV1eGH1
	 Q5Pr6Wx+cEOZ/2e4nvzrGyBuOVhgMHHvv6GxIF+Dhu04Unx4w8DEuf9kjtL+/OrYu5m3x
	 Ec9YekioaaJpmAmIdOVX0PPCKhpFxoBHFCs34Y0Wzz+21LaWaz6M6BRj1p5zZ4/rbtw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798157900;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qLJwP2CmrSQGTyPChVVgYPOovueXMdmm6y6p317jcPw=;
	b=TeU/WM+PEgJSpvD0f713fH6inxXoGfC4VjuIcBf2wYa0AwfhNXchduv6Nnpaeo1rd9c2
	 y97n2V2215oZmKaOnVXTBeJFoacOc02FBKKNl/pPvD9fJTzVFGI85rIXs14J4WUQ3GU+z
	 RXdS6MnnqynyePP619Eam3gki9CQh+9ZDEQKj47WJhlScuJWhWN6mgjkA+h9MmA6N8sLn
	 hL0aIEfnyF7gkg+wO5gpaBiUrn1kZ8dUWYgUhdwK/RFoPXeQf+VwnUnkMfY+MJIGJ2nan
	 QJVEhvtfmhe+vai6lzlPe4XSuBZMgz5rUPxUlOuaQXj+p0933hj5WAN8DZrEp433tNg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BB8881F000E7;
	Fri, 25 Dec 2026 00:18:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798157900;
	bh=qLJwP2CmrSQGTyPChVVgYPOovueXMdmm6y6p317jcPw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=W2ukCVYdoRpbNx3Leq9TlvPXZSGR4mKdzw+SuR7ypkBTNcz5dh9c4zzpnKQc23p+R
	 TI9dp4Z/kK7kCtw4gq3VyRBRGuOewcBO5Fk5gkq9d00Cptw/c+IrKA+mYUBCvXQJee
	 N3eZBRgLAPU/+Ss/TIuWFWxEiTUbmSA+KeDY7KgZHln6kwH9QBonH0SFc5EwOFpUe+
	 zqEP1zwo/CVcnCD/pl4quMTbez0m3kAnzAQmUdRGw+JKRNQlTvRRspdDJTBGMVuoFb
	 NUP50Ovi4Yd/IYMg/0J6gKR+uh77u87/ajaZcfExpMHDnj8jCGQAM/aV0JPat/8OM0
	 TM+AXxsfZFweA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4BD0D5776F;
	Fri, 25 Dec 2026 00:18:19 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Fri, 25 Dec 2026 09:18:22 +0900
Subject: [PATCH fstests 5/6] xfs: test shutdown while growfs adds a
 realtime group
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
Message-Id: <20261225-xfs-growfs-rt-test-v1-5-8a91d7182578@samsung.com>
References: <20261225-xfs-growfs-rt-test-v1-0-8a91d7182578@samsung.com>
In-Reply-To: <20261225-xfs-growfs-rt-test-v1-0-8a91d7182578@samsung.com>
To: Zorro Lang <zlang@kernel.org>, fstests@vger.kernel.org
Cc: linux-xfs@vger.kernel.org, "Darrick J. Wong" <djwong@kernel.org>, 
 Christoph Hellwig <hch@lst.de>, Dave Chinner <dgc@kernel.org>, 
 pdaejun@gmail.com, Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798157897; l=3169;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=Dni20H9ruvFXiYcKXChg+DHy9T9CbQOk1VV5x7/IaPM=;
 b=XUOJWZghqWSVCbMGzJL4nobr/DWpo+lSFBuIKT/tiUZ/b6ePwJ9ek6NlO/m+xBrr27i8ZKBU9
 sNldB0Am9VdCZUi/Tz9mT+vqeglCC+8IOueNRV6n0RDDus3HOWdLhoQ
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

growfs adds a realtime group in many transactions, and the superblock
counts the group after the first one. Shut down the filesystem after
that. A broken kernel frees the group anyway. Unmount can then crash.

The test asks the kernel for the group, because an unmount that skips
missing groups does not crash.

Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
 tests/xfs/848     | 67 +++++++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/xfs/848.out |  2 ++
 2 files changed, 69 insertions(+)

diff --git a/tests/xfs/848 b/tests/xfs/848
new file mode 100755
index 0000000..3233ce9
--- /dev/null
+++ b/tests/xfs/848
@@ -0,0 +1,67 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Samsung Electronics Co., Ltd. All Rights Reserved.
+#
+# FS QA Test No. 848
+#
+# Shut down the filesystem while growfs adds a realtime group. The superblock
+# counts the group after the first of many transactions. A broken kernel frees
+# the group anyway when growfs fails. Unmount can then crash.
+#
+. ./common/preamble
+_begin_fstest auto quick realtime growfs shutdown dangerous
+
+_cleanup()
+{
+	cd /
+	test -n "$growfs_pid" && wait $growfs_pid
+	_xfs_rtloop_destroy
+	rm -rf $tmp.*
+}
+
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"xfs: keep an rtgroup that the superblock counts when growfs fails"
+
+_require_test
+_require_loop
+_require_command "$XFS_GROWFS_PROG" xfs_growfs
+_require_fs_space $TEST_DIR $((1024 * 1024))	# 1GiB in KiB units
+
+echo "Silence is golden"
+
+_xfs_rtloop_mount 1g 512g -b size=4k -m metadir=1 \
+		-r size=256g,rgsize=256g || \
+	_notrun "cannot mount a filesystem with realtime groups"
+
+$XFS_GROWFS_PROG -r $rtloop_mnt > $tmp.growfs 2>&1 &
+growfs_pid=$!
+rtblocks=67108864
+while test "$rtblocks" = 67108864 && test -n "$(jobs -r)"; do
+	rtblocks=$(_xfs_statfs_field $rtloop_mnt geom.rtblocks)
+done
+
+# Check that the kernel still has the new group when growfs has failed. The
+# directory cannot be opened after the shutdown, so the same xfs_io does this.
+# With an unknown terminal, xfs_io can print a complaint of libedit.
+{
+	echo "shutdown"
+	while kill -0 $growfs_pid 2> /dev/null; do sleep 0.1; done
+	echo "rginfo -r 1"
+} | TERM=dumb $XFS_IO_PROG -x $rtloop_mnt >> $seqres.full
+wait $growfs_pid
+cat $tmp.growfs >> $seqres.full
+
+# growfs prints the new size even if it fails. The bug needs a group that is
+# only partly added.
+rtblocks=$(sed -n 's/^realtime blocks changed from 67108864 to //p' $tmp.growfs)
+test "$rtblocks" = 134217728 && \
+	_notrun "growfs added the whole group before the shutdown"
+test -n "$rtblocks" || echo "growfs did not add a group"
+
+_unmount $rtloop_mnt
+
+# Do not check the filesystem here. After log recovery the superblock might not
+# count the new group although its inodes exist, and xfs_repair reports them.
+
+# success, all done
+_exit 0
diff --git a/tests/xfs/848.out b/tests/xfs/848.out
new file mode 100644
index 0000000..23f6740
--- /dev/null
+++ b/tests/xfs/848.out
@@ -0,0 +1,2 @@
+QA output created by 848
+Silence is golden

-- 
2.43.0


