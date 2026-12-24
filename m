Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798074276;
	b=4Nkp7YC9IaCXZFi0Bg608zB3oZoHd+4/+0p5Pi3hJJNK0l3h5y9Zkt5f9eHyqLSodnt1
	 xjuWDy4cZDGDKt0lqJ8BoJL+sPdJaKOifly8jK5+Ge/y7PDfENeOzWEhi8jAVYs1EsBum
	 /DAs3M3mNwjbnFcjptiByqWVoVpbm60Ec6+EsNSFI637WzfGuSJdP3d7Ty0YYeDBDf/rO
	 QzJuJysE4S14pI/i9PA97zE4jtMbOUdV1XRPLscVc62HKGtaoLXXYTHl3gkR2/v2d2tiX
	 XEBSptFuCAd1Ht0DLYUmXZZ+3RR/lyVYaqJ502pQ4rH77XeVJu8f9ywYhEeVwptJEOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074276;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dco4QVuFI6lYwbtjG2QCy+mUG079K9GxHuNGkyQiyh4=;
	b=ea1w//0cpis14pGgXq8TwUIHG6kCzKrprBfuFvd8cr+R/dsRv9aE19O6iDWKp2H6l/7V
	 jygYcbI9SXP6rrsUeXYoIc0oOKAIfW7A9XgCKaVhxoBnODssTbRwaCBDVWkAc2z/REYNe
	 VMLAeNgcbR3lOXVSEIFghZDb/mBgsNvO18aF+RAOZfPltyBGkpAwM6fWBmfGTVr0dhw1K
	 GdRn8Wm4TY22eb9rHqwl3VhFDMQOIKdtS+WW82MB+7IkUXxH/C+3Q4T6C0LcCXuqxm9GJ
	 G5JQ4KDGae8bzsP1tWSXvsXYFUMHoRe9QXWTdLBlvu/lwm4ADm/l3w2oKi7co32s3yg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HffetTsv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 097E3606A689;
	Thu, 24 Dec 2026 01:04:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HffetTsv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798074275;
	b=p0BlW/SvfcOXN2NsiX/6vpVJzmdf8480aunrklh8QdKuGm+9Wf+FFVyHB5bUJ5rmB9qf
	 39E2xjEDh3X3nL0M3r/G2Btrth+BlAja7KA4ApnfiuPrgYJRZtfa+ooU1PO9TJzsSURNZ
	 DlmniZYbdzUcubrHQoLfu7/EybTOaS8N39NaVGCNSxMLDZfUuXv+oDr3aajd2Aft/whpx
	 Q4jDWkt4lLaFDrAKDrmChNpOTEqnYsAnxbkE4uo6PzRByySrD0jd2t82liq6Se6Bvg1VJ
	 rwiC43M+b0kyo6SdyV3Q7wMdpch/A82LOOVSRKRi7RxW4pT+LGGvrb7+bErXoLwO/Zw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798074275;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dco4QVuFI6lYwbtjG2QCy+mUG079K9GxHuNGkyQiyh4=;
	b=wsGKez0MxcmSPZPS6P53Z6h+e31i9qokOpgWy+NXuy0jRQaAdEah1EOzKZVXcv/72SMW
	 b4uQDcYdG+BCIf60tD0GX4StPG3j19bd7CV8yHjerPIkJqXJ5xtrpwWf0p2QXsnckdKTz
	 6khPMt6yESvxZ7IA9ZSpLtsqsC3Z5QXubwAVbv6CZVHXcVSBRQsN5JznJV8PfwgFvmwfl
	 ui0QhRhM3ff4z7epiA5pQ847Qan6T9tJwhwWsT+sdeEbQ3WzUUMKcB0PbgL1wLr2nkOp4
	 q7hkkpxvPFySbikQ3gCVQ9PRGyYK+NoNGHHtJCBy/6F55VuGT4t0YSZntvzTXc+I48w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0308D1F000DC;
	Thu, 24 Dec 2026 01:04:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798074275;
	bh=dco4QVuFI6lYwbtjG2QCy+mUG079K9GxHuNGkyQiyh4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HffetTsvJT/vTqOKPH4ddArN8gc/QzdtKT27yfGhRKWyELaFp/b0ym3skwR8F5mNf
	 7FnH2IHSmfn00Sk+++vXCh7fEFnA6Br6WoLHqIl8Io6bZHvCvo7syK4PTiMR/ep6Kg
	 xiwaVZIzNjCSKWSPa5d7Ylm246DuwG12GBgEl0SGITUwFr8jkL1Cg6DM80B7uubfcz
	 I5gwdz9flBZ6kaYgC/oJrBrRyT2m2IrO8IKlBROhVwxICGZngqzFfskU65Q57vQuuG
	 OBSmZqlPClh6mT5ifxlEtAatmz+GJdkwRChfNSsqtE1GLsuuBxYryZoRH7fkb6UNSs
	 fUaslA+xdumqw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8BBC957276;
	Thu, 24 Dec 2026 01:04:34 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Thu, 24 Dec 2026 10:04:36 +0900
Subject: [PATCH 3/4] xfs: flush before overwriting a log tail that recovery
 can still find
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
Message-Id: <20261224-xfs-log-tail-v1-3-4d020fec59b8@samsung.com>
References: <20261224-xfs-log-tail-v1-0-4d020fec59b8@samsung.com>
In-Reply-To: <20261224-xfs-log-tail-v1-0-4d020fec59b8@samsung.com>
To: Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org
Cc: Dave Chinner <dgc@kernel.org>, "Darrick J. Wong" <djwong@kernel.org>, 
 Christoph Hellwig <hch@lst.de>, Long Li <leo.lilong@huawei.com>, 
 linux-kernel@vger.kernel.org, pdaejun@gmail.com, stable@vger.kernel.org, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798074273; l=5769;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=6a/nQy/+atIsgq4Ea7m+9cDQe7q+q8uwiG4ynzalXg0=;
 b=lXS6aMv/yzvH8EYyPKLLrRgzmI5Gnw4WBbBGtohtxx3NDyNU2iMgnhoY64BGKR7tKgDYbkrLV
 ZULN5m1pBuUDYf2p60nWtFER+AAH+7q72mBKUXMEmBsh2J7OWy//fbI
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

The iclogs in the middle of a checkpoint do not flush, so the log space
behind a new tail can be overwritten before a log record with that tail
is stable. After a power failure recovery then finds the old tail, which
is gone, and the mount fails or metadata is lost.

Flush in time to make a newer tail stable before the oldest one that
recovery can find is overwritten. If the log is too full for that,
recovery has to skip the overwritten records. The flush then makes the
metadata behind the new tail stable.

Fixes: eef983ffeae7 ("xfs: journal IO cache flush reductions")
Fixes: 919edbadebe1 ("xfs: drop async cache flushes from CIL commits.")
Cc: stable@vger.kernel.org # v5.14
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
A log write that fails while another shutdown is already running still
counts as completed, as it does today. That needs its own fix.

xlog_verify_tail() does not always skip an overwritten tail correctly. That
is an older bug and also needs its own fix.
---
 fs/xfs/xfs_log.c      | 79 +++++++++++++++++++++++++++++++++++++++++++++++++++
 fs/xfs/xfs_log_priv.h |  5 ++++
 2 files changed, 84 insertions(+)

diff --git a/fs/xfs/xfs_log.c b/fs/xfs/xfs_log.c
index 74b324f915..935472fc38 100644
--- a/fs/xfs/xfs_log.c
+++ b/fs/xfs/xfs_log.c
@@ -447,6 +447,80 @@ xlog_state_shutdown_callbacks(
 	wake_up_all(&log->l_flush_wait);
 }
 
+/*
+ * Can the iclog at @head_lsn or the next l_iclog_bufs ones reach @tail_lsn? The
+ * last of them reuses the buffer of the first, which has completed by then.
+ * Recovery fails if the head is right at the tail, so that counts. @tail_lsn
+ * can be 0 or more than a cycle back, which xlog_lsn_sub() does not allow.
+ */
+static bool
+xlog_iclog_reaches_tail(
+	struct xlog		*log,
+	xfs_lsn_t		head_lsn,
+	xfs_lsn_t		tail_lsn)
+{
+	int64_t			blocks;
+
+	blocks = (int64_t)(CYCLE_LSN(head_lsn) - CYCLE_LSN(tail_lsn)) *
+			log->l_logBBsize;
+	blocks += (int64_t)BLOCK_LSN(head_lsn) - BLOCK_LSN(tail_lsn);
+	return blocks + (log->l_iclog_bufs + 1) * BTOBB(log->l_iclog_size) >=
+			log->l_logBBsize;
+}
+
+/*
+ * Return the oldest tail that recovery can find once a flush that is issued now
+ * completes. It covers the iclogs that have completed, the others can still be
+ * lost.
+ */
+static xfs_lsn_t
+xlog_lowest_logged_tail(
+	struct xlog		*log)
+{
+	struct xlog_in_core	*iclog = log->l_iclog;
+	xfs_lsn_t		lowest_lsn = log->l_done_tail_lsn;
+
+	do {
+		xfs_lsn_t	lsn = be64_to_cpu(iclog->ic_header->h_tail_lsn);
+
+		if (lsn && XFS_LSN_CMP(lsn, lowest_lsn) < 0)
+			lowest_lsn = lsn;
+	} while ((iclog = iclog->ic_next) != log->l_iclog);
+
+	return lowest_lsn;
+}
+
+/*
+ * Flush early enough that recovery finds a newer tail before the oldest one is
+ * overwritten. If the log is too full for that, xlog_verify_tail() skips the
+ * overwritten log buffers, and needs the metadata behind the new tail to be
+ * stable.
+ */
+static void
+xlog_iclog_check_tail(
+	struct xlog		*log,
+	struct xlog_in_core	*iclog)
+{
+	struct xfs_mount	*mp = log->l_mp;
+	xfs_lsn_t		head_lsn = be64_to_cpu(iclog->ic_header->h_lsn);
+	unsigned int		flush = XLOG_ICL_NEED_FLUSH;
+
+	/*
+	 * An internal log is on the data device, as is all metadata but the
+	 * RT superblock. Mount checks that one before recovery, so the log
+	 * tail does not matter for it.
+	 */
+	if (mp->m_logdev_targp == mp->m_ddev_targp)
+		flush = XLOG_ICL_NEED_FLUSH_LOG;
+
+	if (xlog_iclog_reaches_tail(log, head_lsn, log->l_stable_tail_lsn))
+		iclog->ic_flags |= flush;
+
+	iclog->ic_stable_tail_lsn = NULLCOMMITLSN;
+	if (iclog->ic_flags & (flush | XLOG_ICL_NEED_FLUSH))
+		iclog->ic_stable_tail_lsn = xlog_lowest_logged_tail(log);
+}
+
 /*
  * Flush iclog to disk if this is the last reference to the given iclog and the
  * it is in the WANT_SYNC state.
@@ -516,6 +590,7 @@ xlog_state_release_iclog(
 
 	iclog->ic_state = XLOG_STATE_SYNCING;
 	xlog_verify_tail_lsn(log, iclog);
+	xlog_iclog_check_tail(log, iclog);
 	trace_xlog_iclog_syncing(iclog, _RET_IP_);
 
 	spin_unlock(&log->l_icloglock);
@@ -2447,6 +2522,8 @@ xlog_state_iodone_process_iclog(
 		lowest_lsn = xlog_get_lowest_lsn(log);
 		if (lowest_lsn && XFS_LSN_CMP(lowest_lsn, header_lsn) < 0)
 			return false;
+		log->l_done_tail_lsn =
+			be64_to_cpu(iclog->ic_header->h_tail_lsn);
 		/*
 		 * If there are no callbacks on this iclog, we can mark it clean
 		 * immediately and return. Otherwise we need to run the
@@ -2568,6 +2645,8 @@ xlog_state_done_syncing(
 	if (!xlog_is_shutdown(log)) {
 		ASSERT(iclog->ic_state == XLOG_STATE_SYNCING);
 		iclog->ic_state = XLOG_STATE_DONE_SYNC;
+		if (iclog->ic_stable_tail_lsn != NULLCOMMITLSN)
+			log->l_stable_tail_lsn = iclog->ic_stable_tail_lsn;
 	}
 
 	/*
diff --git a/fs/xfs/xfs_log_priv.h b/fs/xfs/xfs_log_priv.h
index 529720a498..f427807b41 100644
--- a/fs/xfs/xfs_log_priv.h
+++ b/fs/xfs/xfs_log_priv.h
@@ -211,6 +211,8 @@ struct xlog_in_core {
 	u32			ic_offset;
 	enum xlog_iclog_state	ic_state;
 	unsigned int		ic_flags;
+	/* stable tail after the flush (0: unknown), or NULLCOMMITLSN: none */
+	xfs_lsn_t		ic_stable_tail_lsn;
 	void			*ic_datap;	/* pointer to iclog data */
 	struct list_head	ic_callbacks;
 
@@ -446,6 +448,9 @@ struct xlog {
 	int			l_curr_block;   /* current logical log block */
 	int			l_prev_block;   /* previous logical log block */
 
+	xfs_lsn_t		l_done_tail_lsn; /* tail in last done iclog */
+	xfs_lsn_t		l_stable_tail_lsn; /* oldest recoverable tail */
+
 	/*
 	 * l_tail_lsn is atomic so it can be set and read without needing to
 	 * hold specific locks. To avoid operations contending with other hot

-- 
2.43.0


