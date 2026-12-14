Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260833;
	b=Zo0A3FdXq+Lb1rDWWw0LWTK02M/JzdN4EaUjA1Wp4jLMRv9lTk+awRgzp0QSnwPgNZpL
	 uhYpEjiQsfgScPFldTC00PTp8WRlOp4hcayTfC/KG0XhRQJ7AHyelvgZHsoSH6hrw+ajH
	 IuMUyWO/JprHv/Bz5HIRRW8N2Vupn822l1aKqNfddkxqaG8a2JixA2+pTYBbiSDooXGi4
	 wLa2xLXq8l/LH3fsI6n8sjgEmptKNC76XMXAqcWuEMEE2C8UDkasLNT/0Rs3TfsldVuTP
	 fyCkqt2p7TPGE4Pq5z0g1VEKY1kfzQIUV4yLkvF8CNwVZ0+SrQvmbMqTwID1FkY/7CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260833;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=xWfZWw8Xtt8FjTBO1q/lekeilB/ItFtRiy+2pSh/oO8=;
	b=e9lmwKP0/6gcmHhg2dm94VaI6P8J30DPbDHh1R0/WTodCKOBqnb+DO4h678VocrmDQa8
	 3fjPuWwp0miWXeqxCpjY6H6BmcujtKDvDIUinsX7CF8ZduMz98hl1adSWm3P9Uaek/smr
	 QVFHPtOSt0mPh5RxmjXjj1AnIECK4WtpZR1p4B3rd4a1d1dlewxQstjZ/b8lWuKPGLQqb
	 8c+97g52Tvn6CEtqyHh4/co3GF7zMwJInqnPOcXjC6txq9dzAeFQxJ8ceu7jTw53V1r/G
	 bImyYEgdh12+3K3QMefmUqabR3f04FFmphGewnyY4tlH4/tXb0vJ36y/wLfOoCrCigw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=fdWWFH0p;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="Ivh/qqUL";
	arc=none smtp.remote-ip=103.168.172.137
Received: from flow-a2-smtp.messagingengine.com (flow-a2-smtp.messagingengine.com [103.168.172.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D054606A331
	for <linux-xfs@vger.kernel.org>; Mon, 14 Dec 2026 15:07:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D054606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=fdWWFH0p;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Ivh/qqUL
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.phl.internal (Postfix) with ESMTP id C90B213802A6
	for <linux-xfs@vger.kernel.org>; Mon, 14 Dec 2026 10:07:11 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Mon, 14 Dec 2026 10:07:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797260831;
	 x=1797264431; bh=xWfZWw8Xtt8FjTBO1q/lekeilB/ItFtRiy+2pSh/oO8=; b=
	fdWWFH0pQ3rmGG/CQ9AnIvjYNYECQ8sOBtM7cKlo0RiznkVwhIyPZKHxiGQOUZJW
	qYDiLVuWrjf6XfGwKvSvyAoWyUSCx/TPaGQj8J2sXR42NDnBJ+TDxcTD61gEFGDu
	21OURFmSo0LF6MagKFL6W1gxfT9eHVfOQugl14S5IcKp32Mrf4F3pnIfBvlMM+Gr
	mV129+V5F47gA+FwJa5GJz7q0aVEZW52kq8VsrvSWk6rzHGQamtHGZV8YYNhpSFl
	rxlX+B8sylBxB23tbPupAMnnFJQh07yepxnjsZtZqs1yCt5gQv0wcC4ZYGxpUW07
	5khBvAdKjM5iEd5yvZStEA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797260831; x=
	1797264431; bh=xWfZWw8Xtt8FjTBO1q/lekeilB/ItFtRiy+2pSh/oO8=; b=I
	vh/qqULoXJ9CPwcUvpfVf78x0tpEVlCl27bHm5PDuZCXX9t6+4fGPcZ/YjZdE8hK
	E2IuejnYr2wf0BnN6fckWbzGrql/9KogiaPEUcv0FyGlPHzIcavE1Zw8o69aULFi
	ZBGWZ/nxdTA8hGkuNUs7VDC8YJrZvxHKlGtAmHVMgqZ/14XSrbGYWIR8heC50Bdp
	E+0ogmz0ULJ9dMQd4gLX6v67xOZRDz+OJu/G89ugdGSD+3JY0PXD4OdmI1bokIYd
	3rDXERRrRprIwThOSFcwWGiWzDn9x9gZBYXkZMEZq6kSQQ+dB4tawUk6nLsfQJ8n
	WKn22zukFlO5te5E7LKGA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797260831; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LXhmc0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:p0kdauPtjgiIT1vn1LZe7xI2FLlKa4KDox3d6FF1UjiHXrB
	GZAaIhGnJ0OMuS7TsyKU6mCwpsH2YFdFY2MXabUbxjq9blfJtic7QiHEI3abQVcD
	m9lyR+OK7qmuvx1G7n9GJWOI72oiki/D5+pBzAKS9zq4u+D2r6O67IlCY0Lb8cSZ
	vFSoZrUotNRPDnCgKlG3GLwsNPtEj7AklKMqUAerVpTVmfH2B8bKAT4j3SPeCtQI
	fjechdRlpJK8IBt2zF6NHa45+Vi2gX6hwc8KTewUvVQaQjSL6heKDBJcIF6a9rKW
	fj0WNcRZ5Q0i8jskS9mwtqhWESW9T/4EN6i0u2Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:CZIuZnJJkxgp0MEYI85+W5pKwBuQzfmtMBuLwanasmE=:yPOqdSlKR/F9tr8RhwtKkEbKtHeRB1GkAySuAtbcsZI=;
X-ME-Sender: <xms:HwYga10hPS8Twq5zKOstaZHpUuxGdXpJEMmrDo2I6CzhmuEA1sBhNw>
    <xme:HwYga26WS0x-97q9xX4qozWNwo62tSSs8PbPq4kGHnHhSsDSmvuQtI9NGUzrCyEgR
    IAaYsXeYt5EQg7Wegk7ikxgqdjfkFk97fjxj1U4XCzYf1aM6aVi9Ns0>
X-ME-Proxy-Cause: dmFkZTFAqca2FNCEG0zOkbJ7hgew1blY+lzdtzF8BvkK3yMQjTrKjTuKCb+wo1w7Cph3WI
    Imm7TatAzfGMFwxhnn7FgMgWhNh2Tt82uXxMyHRvQ/8WYFjN6BpYZBMSs6Z/9nLvMV1z4B
    jFpkoShEM/BdUx2b5wLlha5YftuQ+q/17XsM+T2M8PZ5yE72iBkxs8vb3sts1gjt5qZgIJ
    mHKdi1rOTKlchEPelCH0kzp4tKAPL95ntwVv6B0zn8HwXfqJIjnbcprH3BoJ/oa8YVCOMR
    2BMuM4YZBFoSGGIXuLn3YmT/8NVnmX5R6UBKtFYRwYXwx3It8g2lMy5KXqcDEMmMFmxhOW
    NFoAMD6jNNIxFGdMWsympe0RSgBBsPHVAvasJrfGzUZjHOpp3JWy/QLB3epYPyDYpy/g9Z
    R1LpBdS6ZanhxuY4tntBb1gT8fFphoR60KpqrQT9vj3sFianHFvrmnL5V2Q3vhU68Niwrq
    J/eNYnm6BxQ34kyd3DjUu6zqYAZeD9nf3iQpZb1DqX570DTU4SRJVD93rANvDbMTN4drb1
    gzKtSXZQHSRLN6hEFuui+oeDIGVw6e+iBizxR+YHaAXzF/vcLJROw/c1q/v/rlFmfwp25S
    nY1DLp7HNO2TPYfFX7BrUMtMHQs4SIHJHTs/zL5HRvrMgmZ+zf9/TN0EzyGA
X-ME-Proxy: <xmx:HwYga6VGBvOW4Otb8WgoLkrsnH6B0Z8B2aH5O0FAuKxo01B8pRe66w>
    <xmx:HwYgaxhxcOKRCny5h9ofOR3uPIy8zoVrS92XswZpUyxRBuAQ5jXUnA>
    <xmx:HwYga9YtpI-b3Wu-y0t4ipxGcMVfl9OHl8JULK8ltEE9D8GvXsLUSg>
    <xmx:HwYga2rMK356DFCLqeV_amblsiYiedW-exEmt9SE6DLkGeN0TuQ9eA>
    <xmx:HwYgawvaFacTy8VAAhSkZ-KWe0Rj-WyaSNVt3zp2y99O_NAaZ5cReM3D>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 84713B6006E; Mon, 14 Dec 2026 10:07:11 -0500 (EST)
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
Date: Mon, 14 Dec 2026 10:06:51 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Carlos Maiolino" <cem@kernel.org>
Cc: "Darrick J. Wong" <djwong@kernel.org>, "Christoph Hellwig" <hch@lst.de>,
 "Dave Chinner" <dgc@kernel.org>, linux-xfs@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261214-b4-xfs-syncfs-flush-v2-1-d7d5dbbddaae@bacik.io>
In-Reply-To: <20261214-b4-xfs-syncfs-flush-v2-0-d7d5dbbddaae@bacik.io>
References: <20261214-b4-xfs-syncfs-flush-v2-0-d7d5dbbddaae@bacik.io>
Subject: [PATCH v2 1/2] xfs: report if a log force flushed the device caches
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

syncfs() has to flush the device caches unless its log force already did,
but xfs_log_force() doesn't say.  Add _xfs_log_force(), which sets
log_flushed in that case, and make xfs_log_force() a wrapper for it.  It's
inline so that the tracepoints still show the caller.

Like in xlog_force_lsn(), only set it if this call writes out the iclog
itself.  An iclog that's already being written may have flushed the caches
before the caller's data got there.

No functional change.

Suggested-by: Christoph Hellwig <hch@lst.de>
Link: https://lore.kernel.org/all/20261214070829.GA8167@lst.de/
Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/xfs/xfs_log.c | 11 +++++++++--
 fs/xfs/xfs_log.h | 10 +++++++++-
 2 files changed, 18 insertions(+), 3 deletions(-)

diff --git a/fs/xfs/xfs_log.c b/fs/xfs/xfs_log.c
index 74b324f915a18..0c762c55fd634 100644
--- a/fs/xfs/xfs_log.c
+++ b/fs/xfs/xfs_log.c
@@ -2879,11 +2879,16 @@ xlog_force_and_check_iclog(
  *	4. a) the current iclog is active and has no other writers
  *	   b) when we return from flushing out this iclog, it is still
  *		not in the active nor dirty state.
+ *
+ * If this call submits an iclog itself, that write flushes the caches of all
+ * devices and we set the optional @log_flushed to true.  Otherwise it is left
+ * alone.  Only XFS_LOG_SYNC guarantees that the flush has completed.
  */
 int
-xfs_log_force(
+_xfs_log_force(
 	struct xfs_mount	*mp,
-	uint			flags)
+	uint			flags,
+	bool			*log_flushed)
 {
 	struct xlog		*log = mp->m_log;
 	struct xlog_in_core	*iclog;
@@ -2920,6 +2925,8 @@ xfs_log_force(
 			if (xlog_force_and_check_iclog(log, iclog, &completed))
 				goto out_error;
 
+			if (log_flushed)
+				*log_flushed = true;
 			if (completed)
 				goto out_unlock;
 		} else {
diff --git a/fs/xfs/xfs_log.h b/fs/xfs/xfs_log.h
index f715695e8fcb8..d4b130719cbe6 100644
--- a/fs/xfs/xfs_log.h
+++ b/fs/xfs/xfs_log.h
@@ -96,7 +96,7 @@ struct xfs_item_ops;
 struct xfs_trans;
 struct xlog;
 
-int	  xfs_log_force(struct xfs_mount *mp, uint flags);
+int	  _xfs_log_force(struct xfs_mount *mp, uint flags, bool *log_flushed);
 int	  xfs_log_force_seq(struct xfs_mount *mp, xfs_csn_t seq, uint flags,
 		int *log_forced);
 int	  xfs_log_mount(struct xfs_mount	*mp,
@@ -125,4 +125,12 @@ bool	xfs_log_check_lsn(struct xfs_mount *, xfs_lsn_t);
 
 bool	  xlog_force_shutdown(struct xlog *log, uint32_t shutdown_flags);
 
+static inline int
+xfs_log_force(
+	struct xfs_mount	*mp,
+	uint			flags)
+{
+	return _xfs_log_force(mp, flags, NULL);
+}
+
 #endif	/* __XFS_LOG_H__ */

