Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006099;
	b=m2TZ3UTnb8lC2QJqZdwWXI2CgBii1zeJTXTkmoCb7K5HBDTz6lSsN7pihurrENkqK9yF
	 us83KZnBYs2q/PuC0pmUAXz+5JjgYILK6NrAovyZTMU5x+PZYwL+VYOSMJo9jZyUUI1Ar
	 VrZAiLzx4v7GykvcVctpPdi9o4Pp9cQ68M2u6Ic4dSgC+LUilHdh5QtK4gqB2AEO7N+qB
	 S/KUAvPQVJo09duilCTclm6bUcAU/kse0imUE06a2WX9wG+AtaprNfSboAik5Ib5M7KgN
	 lQgE+TfqI+54YRELPXQUwDopUjfXGpp69Cdfb/6qtHFV0V0syjlKOYiIy9SQanH8Nag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006099;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=u1qLffDo72E4QloPhKJUdYjwcbVRb6JE+80jhN9nFrk=;
	b=imNvSbZ4pT2KxC1a+WzrMts3sBrYQc6kdYJXPeiL5RijxxjNzAU04qpvfPu/eOaY76nn
	 9XIKJK0A/L0COlva+gpfX3jllihBL7vdPsWPANcIAjEmzet3Hi3tnX9+KQ0mnKVK1Mkwh
	 /xMl/H4iJWkbgyulSXCysterjs0uQulm3H6NcVOevTRXBqnpiZqa+epY0U10HZFsn4DqI
	 PjR6OoQ3h0lG3VQm6i9tE/IwcaD5sMdsMHoAVDwN+Fw779NRmZg1SRmSZU92/zlmjn3Gi
	 oyqlqd2KK6/ygI3e+AtdOpnfDmMaukapqkFayvh9PF7ETBmoN/Ldt/k53203EYkD5rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=dDz9x33c;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=WrxEcoUw;
	arc=none smtp.remote-ip=202.12.124.140
Received: from flow-b5-smtp.messagingengine.com (flow-b5-smtp.messagingengine.com [202.12.124.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2080B606A32D
	for <linux-xfs@vger.kernel.org>; Fri, 11 Dec 2026 16:21:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2080B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=dDz9x33c;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=WrxEcoUw
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 9777413010DD
	for <linux-xfs@vger.kernel.org>; Fri, 11 Dec 2026 11:21:38 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Fri, 11 Dec 2026 11:21:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797006097; x=1797009697; bh=u1
	qLffDo72E4QloPhKJUdYjwcbVRb6JE+80jhN9nFrk=; b=dDz9x33c716+psC5M3
	GqdAdDlXRvpUqYeDVBi2ezt17Ddv3OQSwhp/fz5Z3uRi0w0zFqnRfNwQg4ZZVGqi
	KobMXE5D8gGRaGP8gj2EkADgVUi+PAabCnicRS/m0e8JMjiknzVF9Pap/USnmpBm
	lbxxgAb5i7ZastBimYu56azqwhwJcMl8wOBZHHyY07C1QCF0fErAkGWd7KYL3bNY
	xSRbdVXhvYJ2Jl/9jDguhqD0iWOlJpb1dFBGPa1Y3mEbJ11+b9AUxw3bMCdIfb4Z
	8GQJ1PHPLKOmCiWaWcJA2xDvN6BI+f+OO11tgyUBIImUP/87a2SAm0NFqU1NzPnt
	jclQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797006097; x=1797009697; bh=u1qLffDo72E4QloPhKJUdYjwcbVR
	b6JE+80jhN9nFrk=; b=WrxEcoUwY5uL+5JAHzc5G/cj68zegf9l0CDc29ueAr3o
	zQr0HywhrJMEH2NwBCvNSVq9sATM/nNtwkaXctm/XJSkkyVQzfLk9Id5JlwfugKX
	8G2+ylSflXSSqOth8sKtMQEn22bGmMrneEgBnxYeP9pfWfh9tlpU22pW7xEvtWsO
	uax6mQyPzd07Tboz32GeGpnFM7n9u9j+ITIy5PJesI8Nz8eD0uyNX7Vb+PBRb8AW
	pR0+TyuZ6at1U6YBwm8lJ/V5cLOzTnyQPfxtXSq53t5K3T7TwaHzEzQfYHFzbqQE
	04bwH+IfuQDjrX0f68lbvBrHHv3ArxQHv1F4Buu0kQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797006097; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LXhmc0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Hhz+fJk5yMGYPI9c5vhp7pys50uTUtrXWRtFYTkhBaveYtn
	v1/mmMIiOSZoN7ioU3XqpJN5T+Y2jIsKbtG+BNE4RajhTn5/SMNI6hDrppnst3az
	jsLGlZnihMopygWWxJnC/9N4RCXXiVvha1AoeuNyMgVW+jkMtnz+XKTAmJnTXUd0
	m++x/xtdD1wPZsOz2p+3gF+ZXWHKFXGg1oUmOOZVl0At/WFN8ZqJVOlrW3qErgVG
	Z/x5npxoL7Lug6STJ7l3UTlOR/TmqCLYfBYZHbWTwm1YPzy/GQ/P6cu9z+opd4k3
	PKVE6cUAu0rG4v1EGNjuFwqyBijkDNmlzrJwZnw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:Qwta8SiEGxPELl5uvlXaanuKdBrhwN7synNigrb8FS4=:JJkDe3BvyAI0Uvn4h1X49SDeA0r6MBHJ/kx3oap8bG8=;
X-ME-Sender: <xms:ESMcayTIQKlrsThlJcDFARA6Eywj31vaYiFAa2ssWYKFmPYMa0dj9w>
    <xme:ESMcayljJNk1eZP9ldxUdoosmiMgBabbut5Mom6JrRZMS8z2Zrf1gLezl7jBHvBGu
    GdjfWwetPszItNtC3KImrO1Nr3l-mCZkXVBZTP2j_pfpkORbVsJZY5k>
X-ME-Proxy-Cause: dmFkZTGrMi2ALbhc2VtfEcrCknphE2JxzNinNDt/+vTBHbtHoiyIBeOuvl38NI5xgJ0LEV
    RnlTDNX9BDZO5nRte0Lz6eEzjImk11+fT4MKagTN6yfWfaWW/4Db3tmDq+jCNLz2x4Ol9y
    ykiyO1bhgc3JRA1pU+RIoQcsaYg+OJqYpq+9xhlNdBlXwYtfcDgSt7yMasK5oU3zB57s6y
    zScPcM8U7QLPv9wTko3ruBbET8jlvqEbtoWw4u6uHt6QdBwX2yGcgA5OIKFw5sm2Fhz0HU
    VKSt5sPU+U8Ma392vztBxGoIInBLgJVmjjkULQHgI91ABBjctRlcvEf0ahlM6UnAZwenn/
    wqU3MVZ0585hfD+IADowsaMHAUNqNcMsrEtTKWu/rkRW9+kxT5Xf76wde0+REIMARuk4wu
    I/+IM+rn/7Inqnl4RPO6rDjtCF3/CJ9Ecq8AYJ/0dNE58xNUAgFO9x2n2eB5bx7SQ+/1WE
    QX0M1mPQwJ9B/+98S7McNiLphhi/yRyReb0ATk+7cJm0dZBGDxI6eXVTDQaTqQsvv2JMvT
    gvkVITNHu6LCx1Fz/r5MqH78cn5Aryq6iEeAGVDQo1cvO0nesws5oum4R9Sdmyn6ws6BFF
    QM6Vw1TRxhWIZNqFLnjzsQrFyUfixZM99myC5TrnGPdBIy2o1E6c5S1eDuXw
X-ME-Proxy: <xmx:ESMca6QUdnPg-y_Q9Bnu6UBmViNsCNYg4oIw9HBYnbs9NJm7WvdDbA>
    <xmx:ESMca6tAMg5-WAX3GE9BSO-I2roweNtEHnpcxCpWL_7l7lG1NGHwQg>
    <xmx:ESMca22hKyeBIwAQtf2dvN-A3qgeYCul3VsKA6_RDO566Tdqdz4m5w>
    <xmx:ESMca7Wt5TWSacRB7B21g_prJ3A4iAKeq1EZwKO7DBI7ykuk6ZxrVQ>
    <xmx:ESMca0izVDn7857WoTsDo9qgzdewmZq1bZHY3HJpt2zrZnxWwpYUp6xO>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 72475B6006E; Fri, 11 Dec 2026 11:21:37 -0500 (EST)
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
X-ThreadId: AGpbIJhCVY8F
Date: Fri, 11 Dec 2026 11:21:17 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Carlos Maiolino" <cem@kernel.org>
Cc: "Darrick J. Wong" <djwong@kernel.org>, "Christoph Hellwig" <hch@lst.de>,
 "Dave Chinner" <dgc@kernel.org>, linux-xfs@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261211-b4-xfs-syncfs-flush-v1-1-39928fd6a012@bacik.io>
Subject: [PATCH] xfs: flush device caches in syncfs to avoid data loss
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

xfs_fs_sync_fs() only forces the log, which flushes nothing if there's
nothing to write to it.  That's the case for an in-place overwrite whose
timestamp update has already been committed, by an fsync() of another file
for example.  syncfs() then writes the data, but leaves it in the disk
cache, so a power failure can lose it.

Fix by flushing the data and RT devices after the log force.  Always do
that, because xfs_log_force() doesn't say if it has flushed them, but not
on a frozen file system.  The freeze has already done it, and if
device-mapper has suspended the device, sync() would block.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
generic/816, which I've just sent to fstests, fails on for-next and passes
with this.  I saw no regressions in the auto group, and haven't measured
what the extra flush costs.

 fs/xfs/xfs_super.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/fs/xfs/xfs_super.c b/fs/xfs/xfs_super.c
index bdab50bce3c9dd..0a7542f113dd2c 100644
--- a/fs/xfs/xfs_super.c
+++ b/fs/xfs/xfs_super.c
@@ -855,6 +855,21 @@ xfs_mount_free(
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
@@ -875,6 +890,19 @@ xfs_fs_sync_fs(
 	if (error)
 		return error;
 
+	/*
+	 * The log force only flushes the device caches if it has something to
+	 * write, and writing back an in-place overwrite doesn't dirty the log.
+	 *
+	 * Skip this once the filesystem is frozen.  The freeze has flushed
+	 * everything, and the devices may have been suspended since.
+	 */
+	if (sb->s_writers.frozen != SB_FREEZE_COMPLETE) {
+		error = xfs_flush_data_devices(mp);
+		if (error)
+			return error;
+	}
+
 	/*
 	 * If we are called with page faults frozen out, it means we are about
 	 * to freeze the transaction subsystem. Take the opportunity to shut

base-commit: ab1a77ab136c24fdbc81291530963d2be5d482d9
