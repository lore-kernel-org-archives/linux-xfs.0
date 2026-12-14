Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260835;
	b=RddJuxrgjjXeMMsZattZt4jKW/PniIIQNDCLEk3Gjfjxzz+lKnqXuBOsNcrgNREeXFVY
	 RckChkAhWe+7Dcwzptkwt2INnNhiTHNbrF5SOL4IBNhEsQAs9KA44VqtsdnRk52+Y/zRf
	 DScsiQaSUX1ShqsWItPVmdGbZy4OzpWgKqsfmVHfSnc0RFEvF2KbK5GWa5wR+qntg0RQq
	 qugO7wcyW1pGIIzO/BJfx8oMHbJP9J4P8ch47vAQlz1D24gMORdPPC4Wmv6kTS/9Obfow
	 wrqUiXDrCVX2vM6ztUq7v684E2I5BGPNJGuGT+gfP/PagKo5GDQgDGL4nVqwQuufylA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260835;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=x9qe5DvT6LDIUVjNap50J3M+8H3QuZKqx5veMrGhTjg=;
	b=TIVyNBCM4imXGoh6ah5Vm0QI3ernEcc63w+Yjkok0+IfId7aRwaMkwNV3FFrs5At5S/R
	 FYzHDCXnHnx2yIvlXW9iVp9wfZnV6skrmJidw6z28TkSfywStN8NTgAN7bYdF3OSCNPhz
	 xIX6cdhU5cl/HX+ib5obOxUskitIdPXgWRQUl5Y8K+LuzMh1DD2CIA+J9j9x3AbcZv6kl
	 hlyZ3sEpUC5Uqy/p86vHBABDm8g0lAV02OQe0C+Z0P9fWLgtUpZlZIwgNJAgzEdEDqex2
	 MjU0SOWwp9dAH2Ika09V8YzE99KON5DR6ggmPGbXNqS0xogLClQWc/jCbF0kJqamhsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=YMhFiiDS;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=WViUDw1y;
	arc=none smtp.remote-ip=103.168.172.137
Received: from flow-a2-smtp.messagingengine.com (flow-a2-smtp.messagingengine.com [103.168.172.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF991606A69F
	for <linux-xfs@vger.kernel.org>; Mon, 14 Dec 2026 15:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF991606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=YMhFiiDS;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=WViUDw1y
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.phl.internal (Postfix) with ESMTP id F238213802A6
	for <linux-xfs@vger.kernel.org>; Mon, 14 Dec 2026 10:07:13 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Mon, 14 Dec 2026 10:07:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797260833;
	 x=1797264433; bh=x9qe5DvT6LDIUVjNap50J3M+8H3QuZKqx5veMrGhTjg=; b=
	YMhFiiDSEWN3qsIlfAU51reBXl+ig05rnkJfXNzUVPGeGHKxwWABOWN3RmN4oaoy
	O0HWdwC/9+bdTNK3kqqmcPss/LwwEWs9Q5zvwAWjWw3+moLTrEB8Bud84TjDvLLv
	EQIW9r3lYo1Od9Tq8KZc0cPixVosojAMdve3L+qi91I4azz01CCJ+oY+Pr3DLPvC
	xSlHwipkEFiJ2xkdY/H5oYgprX4C9X6KY/BsYEWp75E6MgfDQQg4l1/aWk81XKFF
	1jbImRB+J7j0+l6DxmRFkVdNj1FqyMbqt8qUGwtjPxcxjsTe44UTd28qR6rHR7VW
	SqZj0lgRMKh2ULIV3hqL2g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797260833; x=
	1797264433; bh=x9qe5DvT6LDIUVjNap50J3M+8H3QuZKqx5veMrGhTjg=; b=W
	ViUDw1yq8GL61u4iv5H6c5eFAmR7Mn8c2Or4cbmvSBHITf6yg2ZEA283lRpsbcxt
	aYl3Kutz1IriWqcox+wrPPUIOvPjafFqhX0mVmBfmGQul2iY5oet0boi+xNNuLvQ
	VPc8S3DqIiFjWUNNeqj7fa8WdMwgvHlPtmmgYxBPmWLe+ybR4aJScyj2zWQHcEnA
	F9nXU6HW6scZVkzJi6SuVoysCfMjBctmNzyDGRi5DPP0pC/TEUC7cQTOsxvuooZG
	ez3otGmIwR52ChIDl4PDDgSsmoxzvHkMDGXLAaANjlh+25VDvewmjrWOSolL0Twq
	RVP1cqE6l9UNzxVM/uxFg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797260833; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LXhmc0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:jKuxxhzn0t2wqXjHSk3qYeHxvjN6ABJUqybzxRDTiedMiVj
	gF6kl1zcZKfRM+ErECOdYQ2xtH+zJiZQqlWek50chzRe4EHw5G68l0cTHVqvebJl
	lIjndvYg8aVoYKIW1jYuQzo4pG7aucjZSBiXdtx4SitDuG2V34eAZHZLczssgwlw
	0nqYelX169+7IhjN6NeJFz2xz+2C3c7YSvStcaiQjA8Oy7+/J2N6z2J3HUqOkdui
	12bqOTO+S/4lUxjGg9viRmJBOKI1BDBQJQUyKZdH09lo9e1NjEQASY188JHh9L4Z
	lrS5RnATlmZlzXvw1/k0DDvF/VdRzNkgtSGt1YQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:tMLuHaVZUnIH9NvDR47PydplXiLoU8ohs/PiUp+X8P8=:xBlo+L/y4rF7XC8qCy8D2KKmyIVmPOu4R0hBMFxtAjI=;
X-ME-Sender: <xms:IQYga_fleUZ4zl7ioSuG6CrbX1bGPea2FoRlQ2ceiHrCJxhpb1wz8w>
    <xme:IQYgawCoxZPevqYMJYFyxrhzQlbyS8PElmPd43CjxctFE_PlS8BarZpmRefPlyPvs
    sgIMuLkoEcohlk79xbUGnjxd1rSupyLUfwEiFNQi0GFpDR7124CiWg4>
X-ME-Proxy-Cause: dmFkZTGZJEUxbccd5jxKnr7ie75N1tity0aO5OfY3YuOT6A7PaUdQcJWb8KHPAxOf5cVNw
    7rkztPdgEg+zgVprBJvzzxfrK4mrCb7MklwGTaPqHvM//Y7LZx2Topqlw26aTfCw2TLpmc
    p6zQnj0681tUimug3+LMkhPeYqZL3UoWbm0wq8Of6vGYTmgnsJO8366lIBdeNJjDswRGTk
    fgeoFlk5/GqP8GMbQ5Y5eRBgEYHM8hwhOHzdUlaOZ0CQEHr6do0RFu6D3F3I4XqjYkHCUJ
    rNV6bsDnGTVZwJtMvjP/ZRNnjze877ZS5c6RBwvn9xHG7xFB2D2785rOz37X3gv/PlVVsO
    lI+VVUAckNZCWHr9cbbSwR0g7huZCRWD0lcKxH3Rpa6stcm3C3WszHOfUZVhV6KimGXlFE
    8TvIyz39huiKABNkA2Jc70ZwpWMG57CeK4/n2lDbOPB1gcFTwO5DoiMI/HklrNvCawJS0V
    Pqe4bQr/Dq0KjQdhKF1i3bg4waZyQykbIpLExyBMNlpcub/c4vjZE7yP8M3L/X/1ulzrFS
    FfQtdVuy0+Oz0iLInUJ+cLIts7lzEKFX7Oda4Fi0itUunqSyjZW7OYspVNxKRoU67vuaT4
    4qdWVDZo5f4Ip/JD19SwikQYuScwDvwS4zZB5yHCAUd4jB7mol2/OnJkRmVg
X-ME-Proxy: <xmx:IQYgaw9mvvtYVESe-3RSfArdKm8YS3lZNHBctwdn3cspN_WjME6tKA>
    <xmx:IQYgazoNx-YV525ul3Cnuskgwfl2XXc-SlcQK4RYwomVKsdwog3ntg>
    <xmx:IQYga1A0I6QP29ZgnKSTozD0GI9Pf3dOBVdYd2x716-2-2darJZPwA>
    <xmx:IQYga1wqixxQQ5UJfWVc08fwtvK0z2iZ49Bg0sdlzwqP1NQ_sWEO5g>
    <xmx:IQYga2tSg0ypyDYc1WB0wp-x3olnUiGf3GXQLddtzLUmauw0uUXJORzS>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id B8DB9B6006C; Mon, 14 Dec 2026 10:07:13 -0500 (EST)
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
X-ThreadId: AE52JQJOoZFN
Date: Mon, 14 Dec 2026 10:06:53 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Carlos Maiolino" <cem@kernel.org>
Cc: "Darrick J. Wong" <djwong@kernel.org>, "Christoph Hellwig" <hch@lst.de>,
 "Dave Chinner" <dgc@kernel.org>, linux-xfs@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261214-b4-xfs-syncfs-flush-v2-2-d7d5dbbddaae@bacik.io>
In-Reply-To: <20261214-b4-xfs-syncfs-flush-v2-0-d7d5dbbddaae@bacik.io>
References: <20261214-b4-xfs-syncfs-flush-v2-0-d7d5dbbddaae@bacik.io>
Subject: [PATCH v2 2/2] xfs: flush device caches in syncfs to avoid data loss
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

xfs_fs_sync_fs() only forces the log, which flushes nothing if there's
nothing to write to it.  That's the case for an in-place overwrite whose
timestamp update has already been committed, by an fsync() of another file
for example.  syncfs() then writes the data, but leaves it in the disk
cache, so a power failure can lose it.

Fix by flushing the data and RT devices if the log force didn't.  Don't do
that on a frozen file system.  The freeze has already done it, and if
device-mapper has suspended the device, sync() would block.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/xfs/xfs_super.c | 32 +++++++++++++++++++++++++++++++-
 1 file changed, 31 insertions(+), 1 deletion(-)

diff --git a/fs/xfs/xfs_super.c b/fs/xfs/xfs_super.c
index bdab50bce3c9d..8e84f2dfa2307 100644
--- a/fs/xfs/xfs_super.c
+++ b/fs/xfs/xfs_super.c
@@ -855,12 +855,28 @@ xfs_mount_free(
 	kfree(mp);
 }
 
+/* Flush the write caches of the devices that can hold file data. */
+static int
+xfs_flush_data_devices(
+	struct xfs_mount	*mp)
+{
+	int			error;
+
+	error = blkdev_issue_flush(mp->m_ddev_targp->bt_bdev);
+	if (error)
+		return error;
+	if (mp->m_rtdev_targp && mp->m_rtdev_targp != mp->m_ddev_targp)
+		return blkdev_issue_flush(mp->m_rtdev_targp->bt_bdev);
+	return 0;
+}
+
 STATIC int
 xfs_fs_sync_fs(
 	struct super_block	*sb,
 	int			wait)
 {
 	struct xfs_mount	*mp = XFS_M(sb);
+	bool			log_flushed = false;
 	int			error;
 
 	trace_xfs_fs_sync_fs(mp, __return_address);
@@ -871,10 +887,24 @@ xfs_fs_sync_fs(
 	if (!wait)
 		return 0;
 
-	error = xfs_log_force(mp, XFS_LOG_SYNC);
+	error = _xfs_log_force(mp, XFS_LOG_SYNC, &log_flushed);
 	if (error)
 		return error;
 
+	/*
+	 * Flush the device caches if the log force didn't.  They can hold file
+	 * data even if the log had nothing to write, because writing back an
+	 * in-place overwrite doesn't dirty the log.
+	 *
+	 * Skip this once the filesystem is frozen.  The freeze has flushed
+	 * everything, and the devices may have been suspended since.
+	 */
+	if (!log_flushed && sb->s_writers.frozen != SB_FREEZE_COMPLETE) {
+		error = xfs_flush_data_devices(mp);
+		if (error)
+			return error;
+	}
+
 	/*
 	 * If we are called with page faults frozen out, it means we are about
 	 * to freeze the transaction subsystem. Take the opportunity to shut
