Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360953;
	b=O4QGnJ7anQTB/W+5EStFVKaJ2OBCHqqBAKlM6ld60wl5SeBnAzJbETu+l0KEPOnZ0Tdg
	 iWPyqwcVw5RIBnl31O5UPoKmwaF56iqH5T3/UcEqJjfjujGvmD8OIlBxnyUUx8HTlTc7V
	 pPbSiTWFrx5GYmVagO6JlTjCMRNZrrelwGQ6j6w4JDdQ0NlVCJ7VA6b3W99MEWJtRjpyu
	 8N82bk/OABps/C3tDxeIH4idxOQiJ6HzHoZUgxEOtr4N6s4R5M5VKxfFB9ndUb5po3tU3
	 ryGoeeMdpDlQQEW7BdVTiP55mZ+OFo5nfadzvMsHqh57Y4QCP6FWpplz3OohaITJRLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360953;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wtm5HKJ0bBW6Ah9ZMD920YTevpvn3+gRWIrOqf0YasU=;
	b=i2edD2wDeYbWn4hEos3R2JutuawnZhyTZFufta6F8EnLH+r9fZ0VMks5hXyO08IxpABl
	 +Y3FUnIxSgsQ/HYzssyU1NqcScp85RzooGdigJlfZbkonZhxRbbqpZLfjxsr/WTcyzwqM
	 M67e0tnBWJq8cah35EDJVpckl13gq2Mzoq+9rS6fSUZE9OSGx61WqG0IxhRYZzFqj79Y8
	 g7+waF3Y4sOhJ8QG7DN+6BuhW5WJ79ZhN25o9ltBwOGeeJDXEWmOqjH6gwwV0DoMo4yN6
	 dOeFRw5gq/b4HyQzDpiavithJCa4CvfZcwSk5hqSuBq6H+CvI3dcitzwg6RQumQaqGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=QsXu7Q0M;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=IPhgo085;
	arc=none smtp.remote-ip=125.209.209.51
Received: from cvsmtppost102.wmail.worksmobile.com (cvsmtppost102.wmail.worksmobile.com [125.209.209.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF673606A32D
	for <linux-xfs@vger.kernel.org>; Fri,  4 Dec 2026 05:09:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF673606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=QsXu7Q0M;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=IPhgo085
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796360951;
	bh=k29YqrqNZwDPkbiZ4Mnp3NZachW2znChdm//dnqmwwk=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=QsXu7Q0MGg7vnRJEc/kdaPMockeSHKgZa+BW3yjBBPQLWGd48UFESfE30t7R0sQMR
	 Y9yS8eey25n5qCFZG7mVGfEKXxLl+tLH4m5LQpdIHENpoptlXM/55R+H3zj8cR4GD6
	 i+YtGzQw054m1pbvxkaG8/CGmDwmMR4ZWIJEcT2qOjSKXwVA4yYmYyxx+pyMl6p7fc
	 iDk0R5sPcTUN5mBczIGJOVPzJs2xk8l1Q7w9N+2/QYLFGalbDbVah5Se+B012gdqL9
	 p7CBTJcESksmHNwBY8EEOAq2chQdmHrODBpicM/oATyCAAeWfJwjUsibsvfUau5g3q
	 32BW8jh8WKa+Q==
Received: from kr1-hmac-real-8 ([10.174.201.129])
  by cvsmtppost102.wmail.worksmobile.com with ESMTP id 7GmOJTnESIq9cijjkcbOuw
  for <linux-xfs@vger.kernel.org>;
  Fri, 04 Dec 2026 05:09:11 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796360951; bh=k29YqrqNZwDPkbiZ4Mnp3NZachW2znChdm//dnqmwwk=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=IPhgo0854KXRrNu6EQosdkFdqYNcc3H37Xbw1pBahQHrIo/Sn+ehoGmxsWSvntnbK
	 bYmSVrymRL862nv/yOXt09Ooj7DkzZGL5qprsA2AMBhXFd8EkoPZ7niplpnDfIJEiX
	 cvyGd472VYi8aIsidSKdt3mDdVMFF4n/9zl/tjpNRbpeg9TuS5AjlcUej0vRI8uuzR
	 iMv7oaPr3f0KiZdSKXO5/tuSoikztiAmCcCnSfKNId8HhK3UPw7KgfFfLNS0N/1IsH
	 VLbpIwJnYpTMzidLIQvzv8YW6qE4nYOD+Dz8WmraC/ASPtmj6A91WbfGLM1MOrx6jd
	 65vKWl7MKUhwQ==
X-Session-ID: N03hx6kaTnGHryHmg+lCJA
X-Works-Send-Opt: w/YXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjApYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: YqnZKqMlFqJZ+HmmFxE/+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id N03hx6kaTnGHryHmg+lCJA
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 05:09:10 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: fstests@vger.kernel.org
Cc: linux-xfs@vger.kernel.org,
	Zorro Lang <zlang@kernel.org>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Carlos Maiolino <cem@kernel.org>,
	Dave Chinner <dgc@kernel.org>
Subject: [PATCH] xfs: test same-inode exchange range to EOF
Date: Fri,  4 Dec 2026 14:09:10 +0900
Message-ID: <179633873703.536110.12372687196121393658@skku.edu>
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

Exercise a same-inode XFS_IOC_EXCHANGE_RANGE request with the TO_EOF flag
and require EINVAL. This catches file size updates that leave mappings
beyond EOF.

Validated in KVM: the test fails without the fix and passes with it.

Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
https://lore.kernel.org/all/179611520881.292090.11074751423649760368@skku.edu/

This test was written with an LLM-guided test generator's reproducer as
its base.

 tests/xfs/682     | 36 ++++++++++++++++++++++++++++++++++++
 tests/xfs/682.out |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100755 tests/xfs/682
 create mode 100644 tests/xfs/682.out

diff --git a/tests/xfs/682 b/tests/xfs/682
new file mode 100755
index 00000000..2410bd84
--- /dev/null
+++ b/tests/xfs/682
@@ -0,0 +1,36 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Kyuwon Cho.  All Rights Reserved.
+#
+# FS QA Test No. 682
+#
+# Make sure that exchange-range-to-EOF rejects two file descriptors that
+# refer to the same inode.  The two resulting EOF values cannot both be
+# applied to one inode, which used to leave mappings beyond the final EOF.
+#
+. ./common/preamble
+_begin_fstest auto quick fiexchange
+
+. ./common/filter
+
+_fixed_by_kernel_commit xxxxxxxxxxxx \
+	"xfs: reject same-inode exchanges to EOF"
+
+_require_xfs_scratch_atomicswap
+
+_scratch_mkfs -m reflink=1 >> $seqres.full
+_scratch_mount
+
+testfile=$SCRATCH_MNT/file
+$XFS_IO_PROG -f -c 'pwrite -S 0x41 0 4m' -c fsync $testfile >> $seqres.full
+
+# Fixed-length, non-overlapping exchanges within one inode remain supported.
+$XFS_IO_PROG -c "exchangerange -f -l 1m -d 0 -s 2m $testfile" \
+	$testfile >> $seqres.full
+
+# TO_EOF exchanges within one inode must be rejected because there is only
+# one inode on which to apply the two new file sizes.
+$XFS_IO_PROG -c "exchangerange -f -d 0 -s 4m $testfile" \
+	$testfile 2>&1
+
+_exit 0
diff --git a/tests/xfs/682.out b/tests/xfs/682.out
new file mode 100644
index 00000000..fbdd8cb1
--- /dev/null
+++ b/tests/xfs/682.out
@@ -0,0 +1,2 @@
+QA output created by 682
+exchangerange: Invalid argument
-- 
2.43.0

