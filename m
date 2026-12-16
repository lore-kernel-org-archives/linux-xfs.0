Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452226;
	b=SQOsk3/Cc3zhNfVRFAp8kU48E3hcleKbkuo0Iwzq2AWNyJTAaH0vZDpWv1RLpzTfa46w
	 LYaAJ0fNJZb6T/riL2zTkOSZ0DWb4A2ppyCIZip8VTeZIeHy0F+tV5Tn7PY+fvy2mjqgP
	 myT/GrXB8RFRSjOJhL8pLzN1XFHe8EGWyNuYM9mGuVoIaUEHOqDwSiMRvFmGjLIFTxKCJ
	 7xlbVCEdqhFx4e8nPVnZqPY64N2bmNXgXDIFpfLTZOg7curDv0dz/mth+YBOtq94ZpGQL
	 W2cGNL5X96RKY9MtVBsrwMe4C3UrCAzXzVbxK28FVfpvIZtkzTTHquCHxxZiKWgjx/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452226;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=stKMrlPnr5gZuCzRy/C/YNm5K20t+a64G2mNKP54GgQ=;
	b=dpLVv7fkPKQpCOQ67/XUi4hAzlDGxYEAYDEg6ZbPTBtlvVyrIAEkCH4jSqhoVM1aY00Z
	 r4z3m9i3vzGIOJ7HMBakz4jj40NVp8NHFYjTGzSGGDxx4WokXZQov3MozBsaYO928oLMI
	 MR7nQ5J7MvH/kTN6391AnP+2OI6VCbvvnHFqeHddbXRCm2ej2qi7WQezwI4tL0H6ksQxn
	 0dDuSQHjFiuOCwNsRE/EzqIQ6et3lwmV/0XySJ3yCm/8bdlvc/cgsS8T4f/TMSp1jtURf
	 7Tbu+ThXhL084tnJGC0ue/EQBxqVytKYtPS1+3PWCDJ7NmSHywJGsAfP8luttaH7NQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b="A3i70H/7";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=BARxWW2x;
	arc=none smtp.remote-ip=202.12.124.143
Received: from flow-b8-smtp.messagingengine.com (flow-b8-smtp.messagingengine.com [202.12.124.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93380606A32D
	for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 20:17:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93380606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=A3i70H/7;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=BARxWW2x
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 220C7130019F
	for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 15:17:05 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Wed, 16 Dec 2026 15:17:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797452224;
	 x=1797455824; bh=stKMrlPnr5gZuCzRy/C/YNm5K20t+a64G2mNKP54GgQ=; b=
	A3i70H/7yvVxVb1uO3GIFBG7M2R/rVsWZzsFSbZZsOlzPIONb8iXfms9n1bw2YQ2
	4cUyNdwQOrAhFx7dzLz5rHJOmPZBZhUslcD/KJvtMSaDXsJYDg/6cJJiH+BpEAHL
	oAsBR0yLkmVUNnjY0fS6485F5EPEey9KTuaIgs1TzVIwVScUFAINdm87xcwR3y4S
	6klEUNyUKFm9NgAwn+X3ANKC7xxMUHsEZ4mOTl4lF9VO70BvpXUIqD40p1Khq3rM
	51RwvzPCMUo3Wp7L6sNF82J7yjTfujItRmTaeqGbBVgVxWWlgmjEC4hw0uTsDE65
	e3/gCN+p4ktqzDqdtJlHXA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797452224; x=
	1797455824; bh=stKMrlPnr5gZuCzRy/C/YNm5K20t+a64G2mNKP54GgQ=; b=B
	ARxWW2xsgRNm45v4wkkRi8OMBlFMjSzwRIqHKohMoQOtLxEV9dw71zHZl2uWNj7n
	c6ymwil2AmfmN7/y5Ht8jSdCDCVRtsYqqyPheDkxcv+QfJ9BdtfNPNO0QRzT4HSD
	qpFQXcLVGqqEuQ75Lrlz+peJVOn3LGtIaAN5/Odi9ty2U5govH984A3vgE7jpQ3P
	mFcVjMfZLgYMWva9bwc/Ls2VCSsZxhN6O/znMkhEO7EayVL+dS3sIvunnIs3Duym
	fTdwx+ZGrQcKavDk8/Mlcc2RDApUe9HoYSh770XxcPa1X0UHJnmnmgt1Cc5vppt8
	Jprz+ahJGrx3ftbt+brAQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797452224; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LXhmc0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Y55vF44x31JPPI0zqUiHU+e8guP+b1/6Lu/b8loHD1s1p2L
	EISFl1QESGKyJ5bXSaLei1nUVuOwrivWTk1oNBQlgAXlcOiB2SpdOTbT5PPeERwD
	ZfJCH8SDANX0BPxwYjNVn4uNctWh/InPfsyV9EAwFnMadcH87f5XgcZU54JGnrP5
	zn1LK/oeDWi26lrnZXdypyZG1ANqxmGeNSEdhh8hgyc6I4v4uOzIL0NUt6GeO5f8
	GrTY1odAbp80ysquVshBGtHb3inw1qHfDPYRHyPUAEl7yVmm51c83K/uZI6+dgN/
	jcpNaMx9PPypE8KvBAz/WV8JI+DbErHUUeC07wQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Gevjoq+cv5P6P9R3l7+xjM1/YfJkzk4/x9sSVQjk5nw=:KehZBxhFtUUIeqp10GW1u9TouCwsEhiXlENDMM1Nsoc=;
X-ME-Sender: <xms:wPEia346P-ZHNr-whempx-bcpDtKy06lkGR8SRMivFbdjl2mCZh2qA>
    <xme:wPEia3vvL-PjnICc8UMybucxCRsloGxATotR5mqwKPohVgEtyw2gWTsN23ngwTUPJ
    izCypPRpn3AhEpg_Qqwb_YAgdpsvY4FdpE5UNpnbI676S0YafrSj3o>
X-ME-Proxy-Cause: dmFkZTEf8/tZkrhM+2PFyvGGzvO9NV8OQL2LFYsYALvCr9XjWA9UPZ3C6qYYuH4KMZTz6e
    Tik5rwpDa1riNuyyt1LFxBeznaykf2Lj2A5zTYdoLaAyv7JMJ+8mF2WakHhuE6uFW6Vi1Y
    6qjOwOyWr3WSxaKcn8ISaymtYMskKf3leLK2cQgECroHo4XD/o1i/s2jZI/i8xRbY8jcZI
    WdxvfxO3TzKSK9cIkGxSEGvkYf/xCCA84hnC9leEySyzINvgIuInxYKuYXGHeegNetcHZQ
    +Yzsb9uYn2qCMfTYp7QDUICDdWQ0xsmOJ6PzxI/BPbGGMHRvO8d920jchl5ACBUb15Bycq
    nLR7YoDIrLhrQjoQFiFViho/iHNEwYtItuKRs8V/wfgcwfOUA1kq4aVdAfGjKwcxsbLe5f
    9BfZ5L2KRaf2eM9qHQofoS6ijDkCUA83zYSe84gWRbffLTXR5+tovF2qzN4ybJ0I9yMaen
    8a+g7PDvQ0P4bFUdDxwEKS9MFvqGcioO7SvIBSzIlJp4UsUS1q14v5mJpwX+4EBwG4PYbk
    MiDVrCpjgHT0MPMEmrNq4dd7qZxYsyFmV/rOL/sT+gvHdHFVw+OCyjESrPNu66rRKqCCaD
    TKE3Ikh0HmZpygqWKvUHM+b8EIVZQKtGmGaCornT3j0Fc3cG+OhtuyMCsUUw
X-ME-Proxy: <xmx:wPEia86PnTkVT6w3oAPt3b0U2uh_kh7DM3qKfrbQ6P_7dTM7ib4dPw>
    <xmx:wPEia41tYdwv56gIWDRv5E_i1ycMlMnHL2iB35peGhXCHAww1r6Ufw>
    <xmx:wPEia6fJ7K_5D9f2H_nRONgtRjmD-rK5PIxK3uERGmJObxVLb83KCg>
    <xmx:wPEia2fqv1uJhwTPMk0l_ADgyizoTqyErGSAUfdow8zmiV2OEi3fGg>
    <xmx:wPEiawJDVtwXHhzdKm8wThwQvvxVEq551r6CcvnWUYqCv78kk_JV0zQy>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id EB07DB6006F; Wed, 16 Dec 2026 15:17:03 -0500 (EST)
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
X-ThreadId: AIjx2vDhBIFk
Date: Wed, 16 Dec 2026 15:16:43 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Carlos Maiolino" <cem@kernel.org>
Cc: "Darrick J. Wong" <djwong@kernel.org>, "Christoph Hellwig" <hch@lst.de>,
 "Dave Chinner" <dgc@kernel.org>, linux-xfs@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261216-b4-xfs-syncfs-flush-v3-1-dbb6cec5c271@bacik.io>
In-Reply-To: <20261216-b4-xfs-syncfs-flush-v3-0-dbb6cec5c271@bacik.io>
References: <20261216-b4-xfs-syncfs-flush-v3-0-dbb6cec5c271@bacik.io>
Subject: [PATCH v3 1/2] xfs: report if a log force flushed the device caches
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
Reviewed-by: Christoph Hellwig <hch@lst.de>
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

