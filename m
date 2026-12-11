Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006014;
	b=AB1OVjCYwzeZfDzDrAfFI3A+ntVmnNv3Slc0xPc6iglffJyvNgEr+bF1605XXggMttpC
	 8++V+/+H7D/amLbW4kT4NtXhh7fkKJY3isnmfCkY3vliCpP0si8VZHUYkZnLdoGeYyJ10
	 RkCVE0FeOk5ksNvfbGRXG5rr2CtrrW/EbqLWUtRcfc4DctPI8cLZ+VxArYjlbg8WA+mLk
	 GNP5mXVUmHxLybu/kOPY0ZAdxmmFVzGkj7klmrKJ+8oKG0P87fgvu/CGB9dTi0eKE/1MA
	 8CrHiq8jApCt9oRWvmd/7DxbuVLaX8nltZ6smxxiA9fyG4jf2MN5XRxbFT0jVooY1TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006014;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=9uD/+lTWb39Rxrrg1gps4BD80xDKagiR+8pVH3EH6lo=;
	b=FjHGvy2Z6phlD6HxoNlzKUegIjt+djYZMxEIM6Dj7pNibAadeGLAw6mLlE7SXi4naKTU
	 34gVT675S2z9rX4Sczgqy5BmupYwUrd2hVQ3kFTXhVpYg8VMXC1YrbtfvyyTrRJHu3D/0
	 DfYz+NQd22iFg0AZAIPjZ8NehEVoW5oym6cRFcMoNdps60POccpWXvZCVV6UT2wCXCAPD
	 enS6rjXyq1nEVuShmKUf2PFsypo7F3DA9o6/rdccbqiCE+QIZUJWCg8edNOrjstJB+z/L
	 iA3sJr3Q8GuqX8+0rYX8Afvc+LrVWM3aFZ6RJLWt2Hx28W0g+xwc0yxnJawtf9Ij2cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=MfvuFoII;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=o5r7eCcu;
	arc=none smtp.remote-ip=202.12.124.136
Received: from flow-b1-smtp.messagingengine.com (flow-b1-smtp.messagingengine.com [202.12.124.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4457C606A32F
	for <linux-xfs@vger.kernel.org>; Fri, 11 Dec 2026 16:20:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4457C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=MfvuFoII;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=o5r7eCcu
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 7C1E11301F86
	for <linux-xfs@vger.kernel.org>; Fri, 11 Dec 2026 11:20:13 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Fri, 11 Dec 2026 11:20:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797006011; x=1797009611; bh=9u
	D/+lTWb39Rxrrg1gps4BD80xDKagiR+8pVH3EH6lo=; b=MfvuFoIIUvCWgkXuzw
	I2e8/jj5nWPENn3kRB+cljaLNF1kihNmg+jMQ57HNFJR1iYxLCEShLjgGGCh5fM+
	Utz2PhKzrH+YNAkGVxeeohNv7lP3LMTQFitIrnRThmWX9cGWTXZd4yRsknDtZtUz
	RJyQ0sRXQ/S6sj1uCtSx/+qxFBFUFEB8dy90t5uTCZo1Lzaw98RefbbloCg7ax4Z
	B8TbvpIldudyhbyf7Si/yqxS+xM5CqE3m9XtgJGxvNJmm9CDXkYVnBOeYc6xBtBY
	VHx0vozIy+jUbcZHZCOy0AxZibzsGAVWpE3bTIyhBV7y4lFe3bLBXEXVJ2roftNa
	/YmQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797006011; x=1797009611; bh=9uD/+lTWb39Rxrrg1gps4BD80xDK
	agiR+8pVH3EH6lo=; b=o5r7eCcu5ZrTyinm016OYwOZlM8Q2Y4tf9HzSxDx0Gmh
	xHNYMobUAKjnY5uRl2x3xjEicJusZJzJ+IiqbPOO/RhPxEWNBl3xQW6saSPVELPS
	LgVIy6NVeIQUfrdmm3QjuHyJS4u5Hvr9YbvlZsTseqH5YLPRSb6lBaAC0EthMHTY
	u6FSu3qKDBHx8iXQtgVhozfFjJZ5PbxY77XVtpDopVKxwqU9vMXl3gTJC5fzWZtZ
	yNHohJ8Ef9621/dbUYMRfb1o3MZ4wTGmTAeaEL3zESsDHv6wJEAdv8YlTEdKbEop
	1NwK3XtPI37ggPgOtGLedjEvSo6Dlf8h1iunwqIF5Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797006011; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LXhmc0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:T/kosQJDgnQBF6u28kRKHFXd+BLa4nVll2zm9QF2C7/nxDi
	LUhL9REckI77SPP4x1LNE+2uiGbLgDv+w2uOG2+q/NxrtjVsKflhd1lYExfaGtE/
	E/QO6RXhbqH201SPdTFmonliKeS8zMtq/50GUEJ85LgWgQQSb5coKXAcGwCkkgBC
	D6IUKED62mAD6Gd8ZV5B/inQC4iAxKeKk5sE48R/kiLTZH7kb3AAZt1yrWQMaxwk
	5C4YQ6qrgGRSIPF9Y4Yh46SaGdLs2XLcEl/b9JS3ufn2Hhwjhj50KsvZ/ZGokedT
	Ns9w+DuNVPcyhAxcIXprQ1NsoEODDgzvFdtXJXg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:45HZcUKjBMny7W8StmhF3HSpPXFEMVObixN6eHOI2fw=:AM55nbW/HONSkBQoQpi2g3PabKYciMUrjDLzeNqtwaI=;
X-ME-Sender: <xms:uiIcawI1P-KX-MDqmefCEoBueObZp9OrLZ8wiZNZcJYQT4x2PhYxeg>
    <xme:uiIca68x8JOv_J7HB0YpXn7tEhvVbhkydTLPBjkS-qwhy_-5xogS2b2FHDO6Cyxuu
    V-DJ_WbocviiRLL6HBZBnaIlsqUnEe49v79jMM9aHJjVcTOfinaLcqf>
X-ME-Proxy-Cause: dmFkZTGjfvU7Ec5Yw7G2xQVZVxM8c++4a9UNASEeZHpYqRaaA5EgDRIPrVSXX6jMjo9SrT
    ZVjB1PKHZz5cQ+BOAekZ5m5eYggcZfATg6brfRkd/YYjL/o094kK9K/2jh2ANfg5mRkKgC
    4GgTFow408SQQA3F+Xann14Zxk3sS7ruXcEKt2BBVmEALTxUoLrj8tvNGXxjYtrJVMUp4f
    dy6J5rHgWiBiJbbYlfPiSkMN9ORcJlk6aVN3xjw0pLeHDgm9fe1QUdqdL6TRTAVapGlpO5
    mCkHNJOtnRv9VRUatu7B2NCfPrdsYk+MpHHxa3yktML4w114BJpu+RIYbSDNTVSt0ellCh
    6jtEs0Pa9/WN8AMYNwkRD9EevB8PtGIRB7xCy+8Pz70tf+Q9pYcuRwfbiZReoplq/8VCJb
    Jwpj7w5IEobp/THV849AkgmUm+AX/c1exBlQ5RkXvXf6j9EKpsPST+pGRvijpisf77szQq
    AOVXb7R6VcveExKISLusS8F/dKHpKQ2KnGWMpTYszccLWaKAAEMQL7FiLw2uFiDDkHl5pj
    Bsj84xhfcxN6QIPmlbDRtwAcUnNdQXFhySi3oNmruQOEPJmaYoVHGyGf571ieiIDu0JNc8
    7dbVtcH1AJfNSdfIZEz9WL9mnLHZbMxvTZbZugMnoDYWL0qYHswqpOKq4jyA
X-ME-Proxy: <xmx:uiIca2pKIcjf_-KkWfQLZ_kmQKo7TwSsHegjwj5REa0saRdVY7RkMQ>
    <xmx:uiIca0WtOi6QnioA4Y6AzlI_e7DCkaRpFfcndI9_DmCMgirtrrGW_A>
    <xmx:uiIca21KvFpgcz9yfnXBBhfcVF8YWvK6bkoTkIOv4bnesjwjX2XUAg>
    <xmx:uiIcaxvi0-ZRMGQ7QxWRX9l5Uw6kfm6R8AyW3pQ-vQMUtcV99wGGNw>
    <xmx:uyIcaws87BEAsN7AzNa635LiqZ9A8_4kEvV8UW2nvL7prNqeQa-kkPeh>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id AAF4EB6006E; Fri, 11 Dec 2026 11:20:10 -0500 (EST)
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
X-ThreadId: A5BJjS3E9Aes
Date: Fri, 11 Dec 2026 11:19:50 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Carlos Maiolino" <cem@kernel.org>
Cc: "Darrick J. Wong" <djwong@kernel.org>, "Christoph Hellwig" <hch@lst.de>,
 "Dave Chinner" <dgc@kernel.org>, "Jan Kara" <jack@suse.cz>,
 "Amir Goldstein" <amir73il@gmail.com>,
 "Daejun Park" <daejun7.park@samsung.com>, linux-xfs@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Message-Id: <20261210-b4-xfs-fadvise-v1-0-2386dc16f74f@bacik.io>
Subject: [PATCH 0/2] xfs: don't take the IOLOCK for POSIX_FADV_WILLNEED
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hello,

On xfs, posix_fadvise(POSIX_FADV_WILLNEED) and readahead(2) take the
IOLOCK, so a large buffered write to the same file can hold them up for
seconds.  The lock is there to keep readahead from racing with hole punch,
but readahead has the invalidate_lock for that nowadays, so patch 2
removes it.

Patch 1 fixes an old bug in xfs_fs_commit_blocks(), which readahead could
hit as well without the IOLOCK.

I raced readahead with hole punch for 2000 rounds, and none of them left
stale data behind.  If I take the invalidate_lock out of readahead as well,
almost all of them do.  There are no new failures in the auto group of
fstests.  Patch 1 is only compile tested.

This is against for-next.  Thanks,

Josef

---
Josef Bacik (2):
      xfs: take the MMAPLOCK in xfs_fs_commit_blocks()
      xfs: don't take the IOLOCK for POSIX_FADV_WILLNEED

 fs/xfs/xfs_file.c | 27 ---------------------------
 fs/xfs/xfs_pnfs.c |  9 +++++++--
 2 files changed, 7 insertions(+), 29 deletions(-)
---
base-commit: ab1a77ab136c24fdbc81291530963d2be5d482d9
change-id: 20261210-b4-xfs-fadvise-b81d840a4430
