Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313048;
	b=NhlHD09yPXepCWt2fxWjaUA82iXiKmyEGUgdA951jvh/73MZmIR4droyXgEdCVOXwQUR
	 CkI5ChTuhKFIUFRxN39c5gWZmEdqWtyvm9o/d4FMXAl3lXqHR6JR/rg+c1fwuLy7bWLZQ
	 GPtok2468z9aYVeLVnnhp27bMnJYsPhYm9VfTxOfO+9Z64DtAMPx3ZnjhyyzsuI9HqSPF
	 5bLZ4SK8WGVKRyTgNIczopnNXAH+RRmtEROp+bvQwJaTLgTvuCnUD9Sx7u3H7FBf+piMT
	 Lykgx1UOvnWlHvLkfQVgUvsODCkr3qIoH1NFHEZuJvwemf/eq6jr6EICA8CqtSUUH7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313048;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=gcAM82bGPIwCbgwxlHBPVLyP+xi8AY6ff45oQdvLbs4=;
	b=3tfDoZZY6ymaNCjkyCzRo4YthFeBcWCkJKFdcG/r0CgDMp+YjFkBW5O/Hon03PDXkQUG
	 bciSXJcUJUBrdCgAwjiwNsRYGuoTADyfIwhxPSLYDDqIUQFk1mKM2FUegG3+va74+j+me
	 vw3yxt7Ngf6b0x7LaiRYf4vfl0Zvhd89xqO53V7cjoMgNuGxQa0Qta1gs/DJa1rSHoorL
	 HoRQGBbrXw/mUZaG0HtjchaujegINvwm5xtcGrFadqYCm/3Dk/y44Sud00CSlt/fG0Dc1
	 om/9VmaaTZa3T6ARzzN7sQ+1wElVpJGVsv8xW85LydtUNMI4yYB7OJ06gYMTDJ7cMuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=oDUtnD8y;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=UTHqJXPs;
	arc=none smtp.remote-ip=103.168.172.136
Received: from flow-a1-smtp.messagingengine.com (flow-a1-smtp.messagingengine.com [103.168.172.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C914B606A32C
	for <linux-xfs@vger.kernel.org>; Thu,  3 Dec 2026 15:50:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C914B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=oDUtnD8y;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=UTHqJXPs
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.phl.internal (Postfix) with ESMTP id A7B17138036B
	for <linux-xfs@vger.kernel.org>; Thu,  3 Dec 2026 10:50:46 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Thu, 03 Dec 2026 10:50:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1796313046; x=1796316646; bh=gc
	AM82bGPIwCbgwxlHBPVLyP+xi8AY6ff45oQdvLbs4=; b=oDUtnD8yxvVzyalD0W
	F7lsHMMT4HYSlvbgBAhD3eupE5qqByuSdFzvhXVk4c1Dm3Ec6GK60Q/qbEb5hR3X
	GpTUx2CYYcX3Eitc9GJa4NK/2m2Hd0pR3iLmABXSYeariwyBCe+KyrVFoIepc5fL
	I5H0ul07URkiQvTXDsPVAdstVRl6xUrwiu10BSf6hEN8otrD9p5gQpKhyJ00orDC
	69e+oLzN0SVZccRaeOfS0qfOuVgiyYCC8VauugJ2UKd/HhrtdH8B7FYDJ8ikMeUJ
	ygWVUp9t1x0zTW4H35uatQ+8HR9zGxnCN2Fmc24cAUQqurTxjkbDBhlnm/bfqxQO
	NT8g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm3; t=1796313046; x=1796316646; bh=gcAM82bGPIwCbgwxlHBPVLyP+xi8
	AY6ff45oQdvLbs4=; b=UTHqJXPs0W5E5p+dbmB5yMPisMvbzmsSAooACSUyxaxk
	Bws3NuuaVPWD/z8aPyKUVt0tVEfVzaL3lNaux2sSf7mkdCqn+gtC8R9bAIBp0XIg
	G5J5shLltKtamU79a7ZkTdbmQcp/17Gdxcaqbem3uhXse/Xp0sor0hiWRajGyUZI
	HoPx6iygfAq8ZZjredre1UANtgAMUPNDZbByBq8pZg+kcgIZgv+8K5qeQlnCpf3t
	EsWfuwXJSpTTfM7dEG9d7V4i5t8uciMErj+wHb7odbG/CZYyacAgKa8cht5Wo72x
	quu42tAS1hgGFoAkenMMOz4EgCzGpjQQCicpkPBQxA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796313046; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LXhmc0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:HE1hHChip5y2MmqCOk4BSBr4ZMm0yA2ZPFtyMVFrpJ0BJsd
	3UNgOXMLvii9pdJY/NYWYYlmKWYGrtgSC2i2HMSQ0K8FPqk+NOFNriU6OQl9xjvx
	0m6Ama7etsklftjZ5B/RVSAZVnjHEeVAgf7ztcrBKiUTgFUQ005mplhha+exrhIx
	BNenF1F9QyjuRHA+40+VzL0k6tm/VhKUaMhXkeLV6+EcxVR1jDZc62JtKe5/k87p
	pExr6EoMSzR/ps/JpJRr7U3q+bXlThpYt97+QPOpD5HnQ3tM/+kIojaUn1qyXIWw
	SUIUG39ssR+4bfPRi6tFZq3z6JSIk/8uhfZd1zQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:OEeALp5Nuldnjgd486C4UJKJX0DZNLUJ3bqHup8nIBc=:NZP9BPnFWIWqR8J4mv9sGzb1iLj8tfp8GHmcN9IqodI=;
X-ME-Sender: <xms:1o8Ra6-zIRgYyTCgwN2zuUq95vNqw4rzyBV522ZM2VLXsnNbJ5EtAg>
    <xme:1o8Ra1iPq9CLOtz3qzG_vlTDdV-RCuDps64JI7Mhuuo8kX82YYRfAhb71DMNYcILl
    OU9UyCzDFssUrzJFTBWNYr7YP4d8zkwGY-NAPgclQr0P84oII_R_KTY>
X-ME-Proxy-Cause: dmFkZTGDLN+AHrwCoN0VAXF6Iw+RiAByF6+BNYjvBc2giSJhxttfW1Vs4hCXdAYwWrsJ2X
    ehOlDxj5OSiRRU0HxnJY4O49jbWV4j4hAkvLupcT7GJctY/Atfl9Rxb+GZuMx/qmGSO8C+
    begG8v0d4IRdU0aFrHvr8im38ZUmozmy0RmUuhAivKoL8ti3AWV4NsxJ7Ut67S+Gt2QpyI
    WSrrmmMNBKQh8F3Jg+5frVtYlW/PCqcAidmN7edzh67vvLqCaPMhvUmHsNTpXovi5utFcx
    VB9cU5Hi34Xmh+xNq/FOCH4opDCDFZnHbb31NUZdpZpqHGqDaJqziBXG/a72o+QphEBQTB
    8erk2r7p1emwNP1EkUHV4R3WIBq2gp0pWWpiUuUwhV24jcr+1qRAUEfRZUslTp1jOGx7Rw
    RxweTwUcVc09+hUIyHxyjLMVM0+FYMRt4AIHnHGyj6dPxM4bgqJyN+v7692juzRSQguuCU
    Y1Nt1LwLwVp78ZKt0OiMuWCE1j4r/YPbiWbxyY1fuscOkEQT8+l7u4WdvvXKLhCR1YB0OQ
    QgGp84x+jh39t4a7Z7f/q3JSCYxFuPjWyCyQ6Bi2VFRxvHz8JvR8nGxRVN4j4aakmQdK5y
    kqaaYC1um8krUlJWHEXHoGAzOu+4wheAiOs/qViycAvWLzPmjLNZXkEGqY1g
X-ME-Proxy: <xmx:1o8Ra3GEMUSttS0zHaPMxgAb8o9YZ721-0PM_xxrACShBuT3HL4fLA>
    <xmx:1o8Ra_w31epusE7w5kNyOvX37Lwz61hMF8KSbkfZrc_DyEPGSemk6Q>
    <xmx:1o8Ra8pRUDnsy7EdvJ4w-p7qd7uMnbGaC1E0ydD5Qt6fr_3JHHkHMQ>
    <xmx:1o8Ra5g1Ez4S_M2aog_oj212pD62TSBSwuawHeAMHE5QTRNBAvt50w>
    <xmx:1o8RayJf_nNP5bDUVqKI91bqfGRMTA5GdITvVyucKqPjsTiPe9H7gMtJ>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 722B8B6006E; Thu,  3 Dec 2026 10:50:46 -0500 (EST)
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
X-ThreadId: A0wJU0XoqJgc
Date: Thu, 03 Dec 2026 10:50:26 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Zorro Lang" <zlang@kernel.org>
Cc: "Darrick J. Wong" <djwong@kernel.org>, fstests@vger.kernel.org,
 linux-xfs@vger.kernel.org
Message-Id: <20261203-b4-xfs841-compare-once-v1-1-25ac85599035@bacik.io>
Subject: [PATCH] xfs/841: compare the tree once, after the last mkfs
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

xfs/841 fails on v7.3-rc7 with xfsprogs 7.2.1 because the first of its
three images differs from the other two:

    ERROR: Filesystem images differ!

mkfs.xfs -p copies each regular file by SEEK_DATA and SEEK_HOLE, and for
an unwritten extent lseek reports data wherever the page cache holds a
folio. The test reads every source file between two mkfs runs, so the
runs do not see the same map of those files:

    mkfs 1             unwritten ranges with no folio are holes
    _test_iteration 1  diff reads each source file and fills the
                       page cache over those ranges
    mkfs 2             the same ranges are data, copied as zeroes
    _test_iteration 2  nothing is left to fill
    mkfs 3             same map as mkfs 2

In a run that records what lseek reports for each source file around
these steps, the map changes across the first diff in 150 of 940 files
while the extent list of every source file stays the same. 150 files
hold more blocks in the second image, which has 578 fewer free blocks
than the first.

A delalloc extent can change the map in the other direction, since
lseek reports all of it as data until writeback leaves the parts that
never held data unwritten. No run has shown a change from this, but
writeback between two mkfs runs would cause one.

Fix by comparing the directory tree only after the last mkfs run, and
by syncing the test filesystem once fsstress has finished.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
A version of the test with sync -f on the prototype directory where
this one calls _test_sync passed 10 of 10 runs in KVM guests with KASAN
and lockdep: 5 on v7.3-rc7 and 5 on a development branch based on it,
with xfsprogs 7.2.1. This version has not been run, and no run without
the change was made alongside.
---
 tests/xfs/841 | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/tests/xfs/841 b/tests/xfs/841
index 175e709c701ab..629c68ad68af0 100755
--- a/tests/xfs/841
+++ b/tests/xfs/841
@@ -82,6 +82,12 @@ _create_proto_dir()
 		-f rmdir=1`
         _run_fsstress $FSSTRESS_ARGS
 
+	# mkfs.xfs -p copies each file by SEEK_DATA/SEEK_HOLE.  A delalloc
+	# extent is all data to lseek, but once it is written back the parts
+	# that never held data are unwritten and report as holes.  Write
+	# everything back now so that every mkfs run sees the same map.
+	_test_sync
+
 	# FIFO (named pipe)
 	mkfifo "$PROTO_DIR/fifo"
 
@@ -174,14 +180,16 @@ _create_proto_dir
 
 echo "Test: XFS reproducible filesystem image creation"
 
-# Run three iterations
+# Run three iterations.  Compare the directory tree only after the last one:
+# the comparison reads every source file, and lseek reports an unwritten
+# extent as data wherever the page cache holds pages for it, so a mkfs run
+# after the comparison would copy blocks of zeroes that an earlier run left
+# as holes.
 hash1=$(_run_iteration 1)
 [ -z "$hash1" ] && _fail "Iteration 1 failed"
-_test_iteration 1
 
 hash2=$(_run_iteration 2)
 [ -z "$hash2" ] && _fail "Iteration 2 failed"
-_test_iteration 2
 
 hash3=$(_run_iteration 3)
 [ -z "$hash3" ] && _fail "Iteration 3 failed"
---
base-commit: 71641219a506ac62bfa231592394265ca812670e
change-id: 20261203-b4-xfs841-compare-once-25ac85599035
