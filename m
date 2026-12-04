Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360565;
	b=NDRrrWdjMRh+J7FKH2GsPBz/xbyHtuyXEq3IEFc7OcNXL0URreITItQFrU+pc/oU4HWy
	 s8UHBiJVozE6ORZ+M+lyVDy6rt7/njm8G/ZWCmZjthFzhVeAYNBvzRMDS4zbA4Cbq+gN+
	 K1lL1DZaj+BAhsK+CiMPZqeh6QZ9Dopbf+pufislHRyWwcOfqgKhozkYo+Wm9UD7+fFx1
	 Q3rj5XUCeoNZgfkmgLGzQWJRbxEoOdfJXNdcuLUmYAf8t7MIILYzDQiy/qpnzvgGSIwoZ
	 FYpzEz6vht8R11m9v+yypHtgl2dA7qRYSs84ONd9vIfu0Cl5pA9XokmvUYqA48Tpd0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360565;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GjoYJ/cuIuvjt8ilpO/BBwjEXYnmdqFEdB3ubtdohjc=;
	b=ypCjXYlbVC9nkOD2khg4e8ufbfn1QYJxL66MrNO5Ek2LqBNdFzW3OcuLEYiVt0b/is8d
	 0pFfVq+kNRLG/zlVqVx57kfsbROvg1OctyekxLaf5HbldpNM1iufAltgXZZq1gcu8JhXJ
	 sWMBLDAIFYerzYrzfe71XW9EKi3HPWxhp7x1Ss+9psF3K3Qj6+j03Z+1GTpQg9S7oOTg7
	 m2niCJ1kPCaDZGXPiZ0GjPeKM6bGWOcdU8ymGv9K52DQyHwLU9JMmUaE6G1GCOYCcwT+G
	 SWCckuTVxkF+WRWIzbmhQ8+UrJ8Qv8rOfSpyH3xQ6YYpR2JvcsrCPY2V0Ax9LH9SLXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=y4v9kPM8;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=rqH+3MIl;
	arc=none smtp.remote-ip=125.209.209.39
Received: from cvsmtppost101.wmail.worksmobile.com (cvsmtppost101.wmail.worksmobile.com [125.209.209.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E77D606A33B
	for <linux-xfs@vger.kernel.org>; Fri,  4 Dec 2026 05:02:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E77D606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=y4v9kPM8;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=rqH+3MIl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796360562;
	bh=e0jPC7/U74MjMG6lc0J/tjOplCSUMnXcN4X0nllGq/4=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=y4v9kPM84/3D8PCl/Byxp2uo/g2VS63X1Xlkq4DCQXaCdrsuLIWNv7jNrbm4LgKKh
	 xgAYpAhdyUPEfWOf9DoJQFzXlW+4VzugPJCPqNldS0gh2lR/pENAjYSrxVxw3OhxDw
	 s9uEn8lsysVBtoR6lwg6rhnKo5Lsw+fn6r2shV9n6TorbbqtSZLOuUzy3mRSVl4X5u
	 865Rhy1GeAiZFfeK1xaQ6V52ThXUzGANIHnrivoloB21RHukatTW0o5hYJ1C0t6V9N
	 1N29rb5XaGsFmQu9Kx2R7NEgwIO5VUanH0ulERR5MxSKy0fOiLTrwrcVjQvZg6utSx
	 jq8P70FnARIOQ==
Received: from kr1-hmac-real-4 ([10.174.201.129])
  by cvsmtppost101.wmail.worksmobile.com with ESMTP id r3iicETwT0yNFvB7UEYpkg
  for <linux-xfs@vger.kernel.org>;
  Fri, 04 Dec 2026 05:02:42 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796360562; bh=e0jPC7/U74MjMG6lc0J/tjOplCSUMnXcN4X0nllGq/4=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=rqH+3MIlFE2/OrTKACuU/DSeyzZedANx1LQrqC0OrVERKfpAnZ/q9LjdL3KeuylaE
	 kMswpTIFQJswnzRoIpYYtyQkaovy5rF2TawSupCenZP6Pc3Lq7pYwvYtP/vXsH+S7X
	 ZCQRm0UEmIM1f/3MDxqOFxD6126+7rdAil69/A8qZOUlAtzrPeunZuWTrZpoQN0Sco
	 EfohBgGBiaK/1aiCBDEvhSXLjyRLOqaZ8QfA1Eqlx9MNJyqPw+dQ2oLoaaeGIvjUfY
	 3303Eius9q28/ZWXRGEn2xnNaglD45/mXAJ7IKzY8OEotHZDs4h5zaG4sBBceRY2ji
	 cNnzjcYNkdMSw==
X-Session-ID: qPeiEKOPST+P4o-Nr2p7DQ
X-Works-Send-Opt: w/YXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjApYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: YqKZKqMlFqJZ+HmwFou/+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id qPeiEKOPST+P4o-Nr2p7DQ
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 05:02:41 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: fstests@vger.kernel.org
Cc: linux-xfs@vger.kernel.org,
	Zorro Lang <zlang@kernel.org>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Carlos Maiolino <cem@kernel.org>,
	Dave Chinner <dgc@kernel.org>
Subject: [PATCH] xfs: test rejection of a totally zeroed log
Date: Fri,  4 Dec 2026 14:02:41 +0900
Message-ID: <179633873703.536110.2864894262131983957@skku.edu>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Zero the entire internal or external log and verify that XFS refuses to
mount the filesystem. A valid Linux mkfs.xfs log always contains an
unmount record with the filesystem UUID.

Validated in KVM: the test fails without the fix and passes when totally
zeroed logs are rejected as corrupt.

Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
https://lore.kernel.org/all/179621433268.2670992.10410960334637658373@skku.edu/

This test was written with an LLM-guided test generator's reproducer as
its base.

 tests/xfs/673     | 46 ++++++++++++++++++++++++++++++++++++++++++++++
 tests/xfs/673.out |  2 ++
 2 files changed, 48 insertions(+)
 create mode 100755 tests/xfs/673
 create mode 100644 tests/xfs/673.out

diff --git a/tests/xfs/673 b/tests/xfs/673
new file mode 100755
index 00000000..01b3622f
--- /dev/null
+++ b/tests/xfs/673
@@ -0,0 +1,46 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Kyuwon Cho.  All Rights Reserved.
+#
+# FS QA Test No. 673
+#
+# Check that a filesystem with a totally zeroed log is rejected.  Linux
+# mkfs.xfs always writes an unmount record containing the filesystem UUID,
+# so there is no valid log state to recover from after zeroing the whole log.
+#
+. ./common/preamble
+_begin_fstest auto quick log
+
+. ./common/filter
+
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"xfs: reject totally zeroed logs as corrupt"
+
+_require_scratch_nocheck
+_require_xfs_io_command "pwrite"
+
+_scratch_mkfs >> $seqres.full
+blocksize=$(_scratch_xfs_get_sb_field blocksize)
+logstart=$(_scratch_xfs_get_sb_field logstart)
+logblocks=$(_scratch_xfs_get_sb_field logblocks)
+
+if [ "$USE_EXTERNAL" = yes ] && [ -n "$SCRATCH_LOGDEV" ]; then
+	logdev=$SCRATCH_LOGDEV
+	logstart=0
+else
+	logdev=$SCRATCH_DEV
+	logstart=$(_scratch_xfs_db -c "convert fsblock $logstart byte" | \
+		sed -e 's/^.*(\([0-9]*\).*$/\1/g')
+fi
+
+$XFS_IO_PROG -f -c \
+	"pwrite -S 0x00 $logstart $((logblocks * blocksize))" \
+	$logdev >> $seqres.full
+
+if _try_scratch_mount >> $seqres.full 2>&1; then
+	echo "zeroed log mounted"
+	_scratch_unmount
+fi
+
+echo Silence is golden
+_exit 0
diff --git a/tests/xfs/673.out b/tests/xfs/673.out
new file mode 100644
index 00000000..11fc966e
--- /dev/null
+++ b/tests/xfs/673.out
@@ -0,0 +1,2 @@
+QA output created by 673
+Silence is golden
-- 
2.43.0

