Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798114735;
	b=B+g1noCUNDoVu4Mh7S1m/w/EGcZK4c11vOt8xRp9Rm+YijITFamEEuQKWuw88fb1MEP6
	 V8nDXg8Qs8or7xgqqD5G/rS1OL/L6ZGMFS0VjLovYs0J10IMysCFniohp+4bGswb5T5fT
	 n1HoA0ND4NVFkyes01IBZALlfKewWE9hj7ZXmPk58IGfhV/FQ435x9RudIANEmhtyHUjC
	 o/4SG8cxdE3bh9wgcoY4ojYF1oyFQRbvpRO4TqUffcyBb1M9JQECs74+gOzlU+nYyT23q
	 Si313o3oWN54ZMVO+9gULaS8etGVmdT28tRmjzTP24dkJ0UOWRrcLYncp5GQHgZN8lw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114735;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=KQ8yt3OShn3Ub0CfZ8DGp+TFSim4V1lqntkxYHg/nf8=;
	b=OOIjcKvjuGDxst42r8ymHu549qEOXfPN2qLfExsC2jUlkdjzooqDiVprbIhEZrI8FJp9
	 iOrGBK7DitDq1P+TlhFOglxrjmKkvIcqqYNVHmzj3YD89Rtz3H64YM1/R0MvTXLWSI5ym
	 8mG1puNDSOe9Sv73Jf2QHI7lboGNPS25khTmuBOq0UF05rg5BAxDEtGT69jnu3F8tejy6
	 AtzWJw/dAQidMr+yySksSCzrRTJd4bEtoTSKFuK4EoCBg2FxjzIliBN4e/QUCA7l1NLon
	 S3lJBolw2TwRtqS9YeFcgMDiEfMXGI+89gLQ7BRg6Yzsou9mMr2Sz5PBWQ5uLH5pPxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mLSYPk0d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8F60606A32A;
	Thu, 24 Dec 2026 12:18:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mLSYPk0d
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798114735;
	b=Jscc9x0MwUQ7X5k3kZD73DYTyNBESJpDD27E3eBQHu13qnK7OvK0bvtEhY9buTD94FB/
	 gNDOcfuFg3ZoK/adDcDciqNKsyIVZVuSMNggJZCBTLEiJyLpAl6q6Nt9wdih8PZaz9DMj
	 EwZAkMC9d2LAmKpuG2MxQSgm1juhl3HfMmtV+0SG2Uz8+6Pw2FYUc1BTS4cTG/8P6yJ40
	 g4PRxfZ5eawCj5Ydpp6MUgSwj6bHIlAe3/sdQRNl25bWxtHpNuFc5KeKljN4hYI0v4H7d
	 ly/VmjSBe0sxf4Knm1NdfLMjg5xUPGCet4/GTcnIV3MN3iH7AT1FZX0vlR2v/9ICmdg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798114735;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=KQ8yt3OShn3Ub0CfZ8DGp+TFSim4V1lqntkxYHg/nf8=;
	b=T6N+Km1wgXx5w1cvjrRlQ5Qc134HX8dQ/W7IKPRCcH2YlebAFfQO5KfLPk3NBpDDqjXl
	 HpYP0ib8GBKeZEnZzEN7v89Y/t8UaXeLlerUaHmKB36bEktzecnL+c962w+3FScCTn34q
	 DrClC0TPR6Z+tUmdyjz/vpURI1siYWKa4guPSq0z3Wfvnvedi55/CVgbnAs1fv1x132LZ
	 17sQ7IKLAoEuLGcPKb06iUPx6lHynz95M8TK05+lwwB8PwUHV2ld/kJcZ0Ui8UgC+3ThD
	 506N/+yG7Tl/WBkIJtpGeQ49leWosO6wNvUARqY3L7EZvUq/vPRIgcVfagNh972M+Lg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B2F201F000D9;
	Thu, 24 Dec 2026 12:18:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798114735;
	bh=KQ8yt3OShn3Ub0CfZ8DGp+TFSim4V1lqntkxYHg/nf8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=mLSYPk0d6m7mLLJe2/dwe0niDIwXd9RO1OL/njRae7VfhPNYgUQkUKj30eU+5nb0I
	 xisRLf2GhmHZmT1c+bujJILpW53613mrtdZjJmocwJ1WCHIQI79zUygWa5qtS4sHKz
	 8X2hD5Yq0zEOU5kP3t5oHGbeiU5IJkmSDysFX8XwLglNxP/ngBRdUCtjJJkv5QiF3c
	 omJqJe+BdAUnCB4IvhYHYa4KDO8MiaB8fK9uMlngAU79rjBqsUWpd7L+f6peV0hX8b
	 dJTwommifAANupdg9JbHtJKVQiX2iUBo81owe8WajNqrbHFr0bBaKV+PSgNidTVecF
	 TbabIQq6iTN+Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 148825750C;
	Thu, 24 Dec 2026 12:18:54 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Thu, 24 Dec 2026 21:18:54 +0900
Subject: [PATCH fstests] xfs: test recovery of an exchange of files with
 different sizes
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
Message-Id: <20261224-xfs-exchmaps-recovery-test-v1-1-e1dd86b3a04d@samsung.com>
X-B4-Tracking: v=1; b=H4sIAK0NLWsC/x3MQQqDQAxG4atI1g3UIDO1VyldyPSfmkVVEpER8
 e6ddvnB4x3kMIXTvTnIsKnrPFW0l4bSOExvsL6qSa4SWpGOS3ZGSeNnWJwNad5gO6/wlbs+hBh
 uMfdRqA4WQ9bynz8o+69xep7nF9CRBrd1AAAA
To: Zorro Lang <zlang@kernel.org>, fstests@vger.kernel.org
Cc: "Darrick J. Wong" <djwong@kernel.org>, Kyuwon Cho <kyuwon.cho@skku.edu>, 
 linux-xfs@vger.kernel.org, pdaejun@gmail.com, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798114733; l=3459;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=2uoh2Fh3LiBhxoP0fzkvU+opNyFax3icigGw9a/YUHY=;
 b=MRNqcV6a01+XqLX6R/hxD+s2hyyqhrUFafhTo+DuZuW3FbJH3VKWGxxgIeh5plpOc8bYauOFl
 kKtjk5szVSoCwxxosv/kdF0Cl3tRQthg1aHx449SvwFsbdFqF4/3err
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

Log recovery of an exchange of two files of different sizes set a wrong
size on the file that shrank, lost data of the file that grew, or failed
the mount. Stop such an exchange with an error tag after its first
mapping, with either file growing, and check both files after recovery.

Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
On xfs for-next the mount fails. v7.1-rc5 has none of the three fixes.
There the mount works, but both files have wrong contents. With only
patch 1 of the kernel series [1] the mount still fails, and with only
patch 2 the file that grew loses data. With both patches the test
passes, also with 1k blocks, an external log, and realtime files with 4k
and 64k realtime extents.

[1] https://lore.kernel.org/linux-xfs/20261224-xfs-exchmaps-recovery-sizes-v1-0-6a888d5dd4c2@samsung.com/
---
 tests/xfs/851     | 53 +++++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/xfs/851.out |  3 +++
 2 files changed, 56 insertions(+)

diff --git a/tests/xfs/851 b/tests/xfs/851
new file mode 100755
index 0000000..f4baac5
--- /dev/null
+++ b/tests/xfs/851
@@ -0,0 +1,53 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Samsung Electronics Co., Ltd. All Rights Reserved.
+#
+# FS QA Test No. 851
+#
+# Test that log recovery finishes an exchange of two files of different sizes,
+# and that both files have the right size and data afterwards.
+#
+. ./common/preamble
+_begin_fstest auto quick fiexchange log
+
+. ./common/inject
+
+_fixed_by_kernel_commit b71ae66863e4 \
+	"xfs: actually recover intended file sizes in xfs_xmi_item_recover_intent"
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"xfs: set the incore file sizes when recovering a mapping exchange"
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"xfs: accept exchange intents that start beyond the new EOF"
+
+_require_scratch
+_require_xfs_io_command exchangerange
+_require_xfs_io_error_injection "bmap_finish_one"
+
+_scratch_mkfs >> $seqres.full
+_scratch_mount
+_require_xfs_has_feature "$SCRATCH_MNT" exchange
+
+# File a ends inside its first block. So after the first mapping, the rest of
+# the exchange starts beyond the new EOF of the file that shrinks.
+blksz=$(_get_file_block_size $SCRATCH_MNT)
+_pwrite_byte 0x61 0 100 $SCRATCH_MNT/a >> $seqres.full
+_pwrite_byte 0x62 0 $((8 * blksz)) $SCRATCH_MNT/b >> $seqres.full
+_scratch_sync
+
+# File a grows in the first exchange, file b in the second one.
+for i in 1 2; do
+	old_a=$(md5sum < $SCRATCH_MNT/a)
+	old_b=$(md5sum < $SCRATCH_MNT/b)
+
+	# Stop after the first mapping, so that log recovery does the rest.
+	$XFS_IO_PROG -x -c 'inject bmap_finish_one' \
+		-c "exchangerange $SCRATCH_MNT/b" $SCRATCH_MNT/a
+	_scratch_cycle_mount
+
+	test "$(md5sum < $SCRATCH_MNT/a)" = "$old_b" || \
+		echo "exchange $i: a does not have the data of b"
+	test "$(md5sum < $SCRATCH_MNT/b)" = "$old_a" || \
+		echo "exchange $i: b does not have the data of a"
+done
+
+_exit 0
diff --git a/tests/xfs/851.out b/tests/xfs/851.out
new file mode 100644
index 0000000..ba3aab1
--- /dev/null
+++ b/tests/xfs/851.out
@@ -0,0 +1,3 @@
+QA output created by 851
+exchangerange: Input/output error
+exchangerange: Input/output error

---
base-commit: 51346b3cce8c5a8b60b1ad890fa8773b558d0369
change-id: 20261224-xfs-exchmaps-recovery-test-49667687f972

Best regards,
-- 
Daejun Park <daejun7.park@samsung.com>


