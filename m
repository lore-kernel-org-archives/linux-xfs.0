Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798157901;
	b=QcvjcUehWyAo7wfhdeg+o3ucLdSzhEotYkFj9egv11UFTZUtjlsvPzS5bEgZb/HeoAl0
	 PtafQfCKrX/98wMIvyo9VMbkcg8hhhSrEoe775y+rSivpRkYzy306eF5iDPICb70+ee6I
	 WfXYPZM4aufuoIUHi5pE2h7sqhhVyBUp2M8dMMITScOSbAIexShi+eyEp0Kj0i6TBd6WF
	 7StdcvJ3+lUQRMksHDRh3eAvUMpIWaaPaPVwFY/dscqMw9i+ohzMLAbflcq+hB+V8QiIL
	 jER82lkkMXiajEYZvxhrzg0yqv0v6hvKe1C6C+IK3mX/zLMNoTSZVYbwJ8p7ZA66tZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157901;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+ZmcWg2Yet8s+J/4VQZA9UkpBkn6JA6upXXxcgVx3Vk=;
	b=tYNJdM1HcT//SqmTbIarS1FxvVEdxcpX+1pzxBUnf/oh/vizeHR7DF4KjuCVj6vA8Fw2
	 Ix5n7asqDU9a0/EL3etcN+2zgp/nYdy1r58qu4egH0dUGccOCZJezqDtrDC9U7TByHfWP
	 RVwX43fw1KKJfieu1vcRe31yNt2ZSSVVmhuGT0NMJR9yLZZe5LtuTiMtQYlcZwQaLzgjm
	 2VEwG26Ogu0DbQQyIqqOkdKAAKXnakTjWiVbAMwtUQyL1gJS0Dmsp8ix3TFdbgOsCzski
	 B94CseqRSlEH1zXx/1+2sNX4Y6jln2IFP+h3WfBmSR1+iiuZ+Ts4lLC0S4Xp/IuI0gQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IVm24sUX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76610606A333;
	Fri, 25 Dec 2026 00:18:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IVm24sUX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798157901;
	b=sIcRU4WsgF/Fjesnn0Ap1YrIfgaqNmKbkePUB9ZHllLrRwIsNND9SNGsWJ8L9fj05s+O
	 +Qw+BW0e/aNCid7JvW5rfEB46YKM+vapR+x4fLzPqXkOF3UwHUusQ0Qhq43f/W+q/qiEq
	 +ftb7shSi3e5JxJkfwnJPNNKXAggd5SxzWUfObG7f3U8K0N5bveUefHUMSrK3FchUbZn+
	 tkcSwpIwCY73Ozitw1lqZyMje4zYe6h+kkAdB1x7EtJ6jXg46jijzhWNw90BjKM1Zb4jZ
	 6Y2Icl56MRJey/3eycB6FGijd69HFhANirNj7a3xQ85bjY9Ia0nFQi+O4cMIlG1VQmw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798157901;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+ZmcWg2Yet8s+J/4VQZA9UkpBkn6JA6upXXxcgVx3Vk=;
	b=F6Vs6W21ION9jILIGPWzJi24OTkVBG3smrP1HKmPqapVQon22goy4QHbjSeq1viqrGFB
	 kcYL1B1eM0SKpUx8NYEYDzcty5etP0edzo5m3Lh538+dYVhrwr7NiWzV94J+KeMUuN/U9
	 3TX+JV8oHrPLQz1eRnaHdI6//m2EpzbxqVmzp0bDpYncDGbuwdLbM+6TDv+2u4EKebxDy
	 x37cWztSVqcqFAXGXnjBcumpnPV0s/54oiFfkLCVBcV3xqvS8AVPEGsXPTkhUS1TnWGI3
	 tIp75deh6pDUlyimYGTbtSK118tBJfD65zjFAxkfVWoy99AjxMZjc6NBOWzrqcAbiDg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 053DE1F000DA;
	Fri, 25 Dec 2026 00:18:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798157901;
	bh=+ZmcWg2Yet8s+J/4VQZA9UkpBkn6JA6upXXxcgVx3Vk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IVm24sUXV5WCLjnNUjHLbjSuNOGEabh5dI0tqf+4wWSFlVXBeG7fM1LrxXQmjo6SX
	 +uKcuTSbM1YnnRHwmlhMDLiLGT1bWD/3C0qvoXGAKmAEqc1bHktw1svmCnC3eqsQvd
	 F5hkOITz+FT6iH5B3SrNE78ulktnefNatPNWWS17XavdgOHxXFkkF8Vns6tj3T0Y5W
	 IF5cPbJ1iOsojUZzpE2zbFsgnVL7b0rmUAc2ry//kb8PAzVnTbqAMBUztuOqp8wJxC
	 2emd0wPNx3Nta+e1UoAJlHNCbpVjjexX1zl/DUb0mU8FRIPNRhrCYmskeot+pOyrl4
	 fWdBxLyU9dWqA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 86E8857772;
	Fri, 25 Dec 2026 00:18:19 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Fri, 25 Dec 2026 09:18:23 +0900
Subject: [PATCH fstests 6/6] xfs: test realtime growfs with a too large rt
 extent size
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
Message-Id: <20261225-xfs-growfs-rt-test-v1-6-8a91d7182578@samsung.com>
References: <20261225-xfs-growfs-rt-test-v1-0-8a91d7182578@samsung.com>
In-Reply-To: <20261225-xfs-growfs-rt-test-v1-0-8a91d7182578@samsung.com>
To: Zorro Lang <zlang@kernel.org>, fstests@vger.kernel.org
Cc: linux-xfs@vger.kernel.org, "Darrick J. Wong" <djwong@kernel.org>, 
 Christoph Hellwig <hch@lst.de>, Dave Chinner <dgc@kernel.org>, 
 pdaejun@gmail.com, Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798157897; l=2531;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=l/hbd07MMHC0FXt5cbbkFwOGYHQdavlw53+bZMBIb30=;
 b=/g43Buyzs1MPHlf0IXHGzBkko8WiikK8wxQ84oyWPOuslgltJNLXENF3gzjow+MUiL4CMjZuZ
 GgewNykPp2bC/lKNkIgOvtgCTd+RHrwdZPRum/wjEH6QjW98jZlrH7l
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

growfs can set the rt extent size when it adds the realtime section. A
large extent size can make the realtime groups bigger than the maximum.
A broken kernel shuts down the filesystem and cannot mount it again.

Also check that growfs accepts the largest extent size that fits.

Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
 tests/xfs/843     | 44 ++++++++++++++++++++++++++++++++++++++++++++
 tests/xfs/843.out |  2 ++
 2 files changed, 46 insertions(+)

diff --git a/tests/xfs/843 b/tests/xfs/843
new file mode 100755
index 0000000..0d85a87
--- /dev/null
+++ b/tests/xfs/843
@@ -0,0 +1,44 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Samsung Electronics Co., Ltd. All Rights Reserved.
+#
+# FS QA Test No. 843
+#
+# Set the rt extent size when growfs adds the realtime section. mkfs fixes the
+# number of rt extents in a realtime group even without a realtime section, so
+# growfs has to refuse an extent size that makes the groups too large.
+#
+. ./common/preamble
+_begin_fstest auto quick realtime growfs
+
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"xfs: check the rtgroup size when growfs sets the rt extent size"
+
+_require_external_realtime_device
+_require_non_zoned_device $SCRATCH_RTDEV
+_require_xfs_scratch_metadir
+_require_command "$XFS_GROWFS_PROG" xfs_growfs
+
+echo "Silence is golden"
+
+# Format without a realtime section. A group has 2^24 rt extents and can have up
+# to 2^31 - 1 blocks, so the largest extent size is 127 blocks. Reflink needs an
+# rt extent size of one block, so turn it off.
+SCRATCH_RTDEV="" _scratch_mkfs -m metadir=1,reflink=0 \
+		-r rgsize=1t,extsize=64k >> $seqres.full 2>&1 || \
+	_fail "mkfs failed"
+_scratch_mount
+
+# The extent size is one block too large. A broken kernel shuts down the
+# filesystem and cannot mount it again.
+$XFS_GROWFS_PROG -r -e 128 $SCRATCH_MNT >> $seqres.full 2>&1
+_scratch_cycle_mount
+
+# The largest extent size works. This also shows that growfs refused the other
+# one because of its size.
+$XFS_GROWFS_PROG -r -e 127 $SCRATCH_MNT 2>&1 >> $seqres.full
+extsize=$(_xfs_statfs_field $SCRATCH_MNT geom.rtextsize)
+test "$extsize" = 127 || echo "expected extent size 127, found $extsize"
+
+# success, all done
+_exit 0
diff --git a/tests/xfs/843.out b/tests/xfs/843.out
new file mode 100644
index 0000000..87c1350
--- /dev/null
+++ b/tests/xfs/843.out
@@ -0,0 +1,2 @@
+QA output created by 843
+Silence is golden

-- 
2.43.0


