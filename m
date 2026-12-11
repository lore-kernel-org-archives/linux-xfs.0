Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006097;
	b=khDMaiJ8+iZyLRI0FQcCuxHRTIcKDDQNWwF8ueED7PLESRaZIPOOwvabpemixwGJBIAr
	 pFNogI8LLT/mAzUjTvzPOs1/z2tnhYr0Xau6i4Ac5VQEe9orWZTkSTM+JnZcamXFAk/I5
	 iDYJtkIzK2lTyG62UdJFmjxoGjDuSnBh7kJO7g6Dla6+4NV3FtEQV6eTYVSsVJvD5eU5R
	 HiEA3i5jrcMki4v/nu4DSei47yPfD1v7OcMtgKvU7Z3WDUvhTQ6RgDWTDoG6EYpHnt6TL
	 ibNnh5t2UtBXQ3itCl575s0UCnSlB9P4AOpyjZOAYtlPCfMmiucDVDHpR61ut5WQFvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006097;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=VQg7gy0130O1+sfv1kyQYf6uQIbkvC7llRoiLShnouA=;
	b=G5Fcj/gy28AsJQavWCnnpvHJD4wlAW9DzEWCh/b09Kn4vld+mBcwcKJknGVTD7htzjGq
	 IX1775s94PCNIabc0Ydv5OCtIIbY5tzlU80Ws+CG+1dX28/+zgaqJpihfKFUgDK/KKvBO
	 GNnpor4j4tHvPx6jQ4ZUrMucCbznEc3vxNHYwbZh3Ns27rDx24Duo8BD3oB+Dbn+Ovasm
	 7OoCFKV28JrK7e5QiCtGp3oUKrHoR4P1ulXWf9GuZX6+EwnCKah28UkzUflBJz41tryfh
	 w+/3mBUCxQIKNhM2YMcUnkU3ySbYl9DCiWOhDXwdnaB/Pb6Thf2EXFIK50y4gGfzySQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=YjSHd3kt;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=aqBX8ukz;
	arc=none smtp.remote-ip=202.12.124.140
Received: from flow-b5-smtp.messagingengine.com (flow-b5-smtp.messagingengine.com [202.12.124.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3CB0606A31A
	for <linux-xfs@vger.kernel.org>; Fri, 11 Dec 2026 16:21:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3CB0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=YjSHd3kt;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=aqBX8ukz
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 25E8A1301019
	for <linux-xfs@vger.kernel.org>; Fri, 11 Dec 2026 11:21:36 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Fri, 11 Dec 2026 11:21:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797006095; x=1797009695; bh=VQ
	g7gy0130O1+sfv1kyQYf6uQIbkvC7llRoiLShnouA=; b=YjSHd3kttVyo33gNDt
	SWgjlFNVc5oa1wuPFlZlU+WOkTU5v7Geh3uIsk3ejMNsqJ5jgYkN7KCfd3l1Nm4c
	BcJZ2G2Ccu2sM+QfQuyqwnF7qlsZ3nGPByBVtUiIZY+cgBoBV1aFEKZGKthy2d/u
	BLEBEDWnV155SFMRsz4yhuQxmGDQOZzBdZdKuuC4BPMHwnlF1dpKbDrIrRCUaZjj
	TxDKWjhuJ/DhhCs4xiKPDhcgNH09rX2TRQLZKAzEiJY8kLAlyZ7srtr1Sq7qtDGG
	3iGNFpQBKftNAaJ0gikfjgtuu7r5vJE2+4/9QKudmK3E6DZ+CqICELZ9ezyatp0T
	4LKg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797006095; x=1797009695; bh=VQg7gy0130O1+sfv1kyQYf6uQIbk
	vC7llRoiLShnouA=; b=aqBX8ukzCfWBFAMv3b6R6UB93kVkiRDltDOI4Nzqui0l
	e4a50gW+n+ZaEI/sbM+RDiJcOVAII6MBy3apTQkFpS7+cyXR706iS7WLIeJp42gT
	Eu2vuZas0S/xPQVMYGdzxO/AD00KXa7ENWHZmG7aS/owkn7fr9fG4oA4W8++vkWD
	53TOuli0qfXIkYpyf7ZUbwmYZepOaXUvseWTmdMqNEt2mgC4oMz7G2YWpAFNpNxQ
	Ok4q9HnVc5CH4WhzFp2h9XhFGBgiBoXGv2N3ifXGYECVDiLQbh3zUkuDXPs2FJXA
	V86mRW72uXnLaBWE5WsFunC1x7rBpdjb2d1wsRO6Ww==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797006095; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LXhmc0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Y4hjUK0vh7ftUFxrA1fkGeK1b0rotQFrQ5TPYcXSsE35yn/
	iyGDuQI8etdT/Ki6G1zxLult0GtBPKcMfqbOD+nHuytEMZn+nNhcmuY9lTdeXlYT
	pij2HQLyLoBfmmAiVM3byp469/re6MjXxOjJqXgPC7/MmfqC+SCgliN0S6I0ayVQ
	4nL+PbySw3IFYA8CaUiQ01ZLSsnYquUBDYNyPjXIA/Pt8UDDzZRqRQ/+/jwayxrG
	6YU8zU6YclJPtc20MpTbIUVHesqzj/96/OiPXIqwep+rgW+O4bSlCaLkC3qn7Zo+
	ESYZZ86kYj0abWwB6ZCi0Nu3Yfvq686XIwNfYQw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:t+UrbKKubpBDu6LhhpciXTAr3yIkbV35PR2npCgSTZ0=:gcOxzcJ0TWxFYDypxs+3L++SzW9meVcE3FtH7kwr4SM=;
X-ME-Sender: <xms:DyMca7DB-eaF2DyWp0HcVjL50Yn0UUbbaAIjW3LRfu_ma9rfTe9BDQ>
    <xme:DyMca8VrKsa-EYmv3yhUQqO2F4k0wTDUxfCguVvAu10cpCXXi7_imHKLpTNDBtI5K
    zsE2JSz3ofSiWoLFqsmBnqzaUTH9zuZ5zDqJ77iJ0rhje6-2W5xzS6L>
X-ME-Proxy-Cause: dmFkZTGrMi2ALbhc2VtfEcrCknphE2JxzNinNDt/+vTBHbtHoiyIBeOuvl38NI5xgJ0LEV
    RnlTDNX9BDZO5nRte0Lz6eEzjImk11+fT4MKagTN6yfWfaWW/4Db3tmDq+jCNLz2x4Ol9y
    ykiyO1bhgc3JRA1pU+RIoQcsaYg+OJqYpq+9xhlNdBlXwYtfcDgSt7yMasK5oU3zB57s6y
    zScPcM8U7QLPv9wTko3ruBbET8jlvqEbtoWw4u6uHt6QdBwX2yGcgA5OIKFw5sm2Fhz0HU
    VKSt5sPU+U8Ma392vztBxGoIInBLgJVmjjkULQHgI91ABBjctRlcvEf0ahlM6UnAZwenQz
    gQSVilxElqjmt8Z8KMr7W3QCbU2NWyfUTlj5lU72pSoa6bNv/3agWMGXIc25DbifQ8MLEm
    5STPPWqS4LIuDcOQo9DkmI2No4BU8ujUbr7PdWynoSSADx2sWlzny8stmVDZkAxJHv877F
    dHdnZ7/bLw4K5t/KfVCvYqGOQioiuMYDmspKSqOF8Bra0zX+J9LDsv8WYKOtQ8QrXK19Uq
    ffeDpgBniWbz2ceF1dzoDhYy+YTQnZY1Ulm5oNSduzTeFo8khO7ZJ4J/rVBAmGbVJ1O8pL
    YXgVxJSYgib6jPD8LGe7UKZ3aoPi0mo3f2G/RwjF3QSwi0aIwul5ObVZlCCA
X-ME-Proxy: <xmx:DyMca8poNevOY1QLREbPbNI3A3RfZb1sTU46ygBTVn5AhHd23vvPgw>
    <xmx:DyMca-FnsTaSxkQ5erfBoj3YPM1sjfWtAQQDQ7U-kJiphY1vFQJPKA>
    <xmx:DyMca0t0NBbKCb4GCii5QeBgryCUCbbDjUWwIuBWl_Z30DT4c2XY1A>
    <xmx:DyMca4XMIe-LaeDGlSErn58-YZea_it2YSL7buPVAVkz7SDw0PSHoQ>
    <xmx:DyMca4s4aUKROTv8VfkioK0wxdZA-KYj2tl8Os4iAWoleBYz_7-_EzK7>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 4387CB6006E; Fri, 11 Dec 2026 11:21:35 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AKKx9uB8Yi1R
Date: Fri, 11 Dec 2026 11:21:14 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Zorro Lang" <zlang@kernel.org>
Cc: "Darrick J. Wong" <djwong@kernel.org>, fstests@vger.kernel.org,
 linux-xfs@vger.kernel.org
Message-Id: <20261211-b4-syncfs-flush-test-v1-1-66a0d8b1c312@bacik.io>
Subject: [PATCH] generic: test that syncfs flushes the disk cache
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

XFS only flushed the disk cache in syncfs() if its log had something to
write.  Writing back an in-place overwrite doesn't dirty the log, so a
power failure could lose the overwrite after syncfs() had returned.

Overwrite a file, commit its timestamp update with an fsync() of another
file, and call syncfs().  Then replay the dm-log-writes log up to that
point and check that the file has the new data.

The kernel fix is "xfs: flush device caches in syncfs to avoid data loss".

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 tests/generic/816     | 64 +++++++++++++++++++++++++++++++++++++++++++
 tests/generic/816.out |  4 +++
 2 files changed, 68 insertions(+)
 create mode 100755 tests/generic/816
 create mode 100644 tests/generic/816.out

diff --git a/tests/generic/816 b/tests/generic/816
new file mode 100755
index 00000000000000..4e05dd812a4c33
--- /dev/null
+++ b/tests/generic/816
@@ -0,0 +1,64 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Josef Bacik.  All Rights Reserved.
+#
+# FS QA Test No. 816
+#
+# Check that an overwrite survives a power failure after syncfs, even if the
+# filesystem had no metadata to commit.  The disk cache has to be flushed in
+# that case too.
+#
+. ./common/preamble
+_begin_fstest auto quick log replay thin
+
+_cleanup()
+{
+	cd /
+	_log_writes_cleanup &> /dev/null
+	_dmthin_cleanup
+	rm -f $tmp.*
+}
+
+. ./common/dmthin
+. ./common/dmlogwrites
+
+_fixed_by_fs_commit xfs xxxxxxxxxxxx \
+	"xfs: flush device caches in syncfs to avoid data loss"
+
+_require_scratch_nocheck
+# dm-log-writes only records the main device
+_require_no_logdev
+_require_no_realtime
+_require_log_writes
+_require_dm_target thin-pool
+_require_xfs_io_command "syncfs"
+_exclude_scratch_mount_option nobarrier barrier=0
+
+# Use a thin device to provide deterministic discard behavior. Discards are used
+# by the log replay tool for fast zeroing to prevent out-of-order replay issues.
+sectors=$(($(_small_fs_size_mb 200) * 1024 * 1024 / 512))
+_dmthin_init $sectors $sectors
+_log_writes_init $DMTHIN_VOL_DEV
+_log_writes_mkfs >> $seqres.full 2>&1
+_require_metadata_journaling $LOGWRITES_DMDEV
+_log_writes_mount || _fail "mount failed"
+
+$XFS_IO_PROG -f -c "pwrite -q -S 0x61 0 64k" -c syncfs $SCRATCH_MNT/file
+
+# The overwrite updates the timestamps.  Get them committed by calling fsync on
+# another file, which leaves only the dirty data for syncfs to write.
+$XFS_IO_PROG -c "pwrite -q -S 0x62 0 64k" $SCRATCH_MNT/file
+$XFS_IO_PROG -f -c fsync -c syncfs $SCRATCH_MNT/other
+_log_writes_mark synced
+
+_log_writes_unmount
+_log_writes_remove
+
+# dm-log-writes holds back a non-FUA write until the next cache flush, so
+# replaying up to the mark leaves out whatever was still in the disk cache.
+_log_writes_replay_log synced $DMTHIN_VOL_DEV
+_dmthin_mount
+_hexdump $SCRATCH_MNT/file
+_dmthin_check_fs
+
+_exit 0
diff --git a/tests/generic/816.out b/tests/generic/816.out
new file mode 100644
index 00000000000000..152f4ff31296a5
--- /dev/null
+++ b/tests/generic/816.out
@@ -0,0 +1,4 @@
+QA output created by 816
+000000 62 62 62 62 62 62 62 62 62 62 62 62 62 62 62 62  >bbbbbbbbbbbbbbbb<
+*
+010000

base-commit: 51346b3cce8c5a8b60b1ad890fa8773b558d0369
