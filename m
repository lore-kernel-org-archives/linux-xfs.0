Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798074276;
	b=jQ64wpNhJqwqCjOKtQrxI4ZrsqOFIddTTBxgqogJQbAy+UBSt5nSu632bPQU8BQJdQ9m
	 pj3SYXSJxD8RmIYAxaX1tYiz1/8Uyp9DW+4DXxqdH+aegeO7nogJ/T0iOjCLMmpBdynv0
	 E89SbenJP+c0KlrNe5IZ6kppKfLhh+hIDZbJzQqEXWYQ//adQ0Rkgm7XkqTt67DnOHFl3
	 LDhHJV+p6Dyc0wYczoyiHswqddaEJhfcOrZ8DdC4eYPuB6EC+g0xIDkIfxdrja/xf3PgL
	 oHR/ZOS8VrFCefYI1xuPs7mlydEK7rYSEOXhpNYzQ4NND1odiHGBDhK9QPzsms7muDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074276;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xlDVgPQSwlWBXH4he8areJV7kInIR2LsqX2Uwq5emiM=;
	b=4P9AbvYWVwhQmdMFejcwGeAJvRbX4pTGl4Emx5u3SYKzrqsIc3TL5auili20mvMvNFog
	 KOJrpcN4iSz4QuBEL5z4l+alijb2Aahand6d2eN74wlhzN/xAC0cSo9+D+AwDd+QN0QIK
	 gP4gnH9FQ2N5/MqwAdODxA2F9qUEfWcMFS/iensc0tosOiyfABvd6zYiLvfZYmMQPULJb
	 brHmfD7k0MxGVv638f9C3JUDDUMPyn5uAaQN8q4Sm3L9mhMWQBACh+K4P4W6BwHgz0lEJ
	 6mgD/Vyr5UgbZ+d/UbKCCk05PYXlIIu0lDxa7ERtG5nNlX+9GWCIWD1J29/2kGNSS1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LI5YHhRm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A7BA606A68C;
	Thu, 24 Dec 2026 01:04:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LI5YHhRm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798074276;
	b=TqpASOp8pQ6rEDS/FE7hTNFp6tfiwnjiN0qFdvrEL1+TjG7NzKS39+zTaTj5XBYSk6wo
	 KuEQwPPlWfSHms8U2wKa5HR4cJYI7c/AOVBx13BceI6Mdo0dNS1PV/OwMTcUCaoFfkX4k
	 iqBYR4FU5KiJD/LLHhFcGzb7qFqOFsHMeHPPdhGL+XJDEQOGgfwjg+BIF/uFtYPWTxeV8
	 zQa/nNM9enz44l0xh9wUbE9OZshtjEsF58SHJwNyOngABSreu1LvIqrS0bINxlwhL2MqU
	 DCE2eWaTWMDkfaz6PG/PwzbmpnUCYcWt0Jpq7MwuS1QqJYrbxwiLKR9bj3r1hxrFBww==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798074276;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xlDVgPQSwlWBXH4he8areJV7kInIR2LsqX2Uwq5emiM=;
	b=iVQ7JV6wIIDDJ7mnshFiFpYagBHUIZcEQ4PRv2WLhjmsSoihV/wRBEG7W4DS65K4gMhl
	 L2sSbZ43NXZPx6YTVQYCfDaGMNG5uxMld9+OjHWP76+l2cte0LXhrKb6MVVQglEdYfe7/
	 JOWqWgKQ4oPoAjjyjRB2inp2DaSFFwbQLsOIlAp1deZW/sTtx1PTJ52rwDr7qdEfkFOpr
	 aDyFqJKrdbFuxwEFZSB8SDReZAv5+3AJxMmlYghHKsXe4Q4TQO/4NrRdSAzk3qi5luDfw
	 2WlqgJvEQb3azsfwNi6qQobixuZE+d9ksstsVa1KDyVNmv+iTgCSSzX9n9uCtSAOgOA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3F76E1F000DD;
	Thu, 24 Dec 2026 01:04:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798074276;
	bh=xlDVgPQSwlWBXH4he8areJV7kInIR2LsqX2Uwq5emiM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LI5YHhRmA+Z46DuRwL2O1Sk8rB2Q7SRjw30wNDpM2sf52Ei3uueKuR7ww9nuvzLZ7
	 S2+Nkn9/e8ljU3BnCJjCPU9Teoz1L7CVdYCPvJD66QsBS7V4NAw+ZPgKAB95CLmqjd
	 d8TwzBfNIn+5d3XyYSLJSXym0Uj1VABzokVQndYRhfV5G4tkdWOd1jZlOKT8SvHvRw
	 i0PeEEPl9C5JxOn9SI1284JXA6iSLx8Pwl7Lme7boX4DaHiZHtCqO3CVw2TzVSPa35
	 1wPbhwl6EnBZFNxn0+ncC/txEHlmVtUQ+p2pOD7PScvtfg+9ZYrtYkJwZ2QUlToM/i
	 UgPS5QAGYrvsw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C76F05727A;
	Thu, 24 Dec 2026 01:04:34 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Thu, 24 Dec 2026 10:04:37 +0900
Subject: [PATCH 4/4] xfs: don't log a tail lsn before its metadata is
 stable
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
Message-Id: <20261224-xfs-log-tail-v1-4-4d020fec59b8@samsung.com>
References: <20261224-xfs-log-tail-v1-0-4d020fec59b8@samsung.com>
In-Reply-To: <20261224-xfs-log-tail-v1-0-4d020fec59b8@samsung.com>
To: Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org
Cc: Dave Chinner <dgc@kernel.org>, "Darrick J. Wong" <djwong@kernel.org>, 
 Christoph Hellwig <hch@lst.de>, Long Li <leo.lilong@huawei.com>, 
 linux-kernel@vger.kernel.org, pdaejun@gmail.com, stable@vger.kernel.org, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798074273; l=4038;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=GXxkkUvRqsuDsI4Yhw5kBFRsqXAZL6B8sf61w2sXRXQ=;
 b=zpQd/ZWs/SWT4MVgnuI17pS4J9vjzanY659CnKbr5mfku23mmcpmp2lpOOpa2AdmpHFlv6G3H
 OPWGdRA60rMBd41tL7SyN7auSG03HoZS9XAkx5nEWfamKsIgoiNQV3g
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

Recovery starts at the tail lsn of the last log record it finds. An
iclog can log a new tail without a flush of the metadata behind it. A
power failure then loses that metadata, and recovery does not replay it.

If an iclog does not flush the metadata, log the newest tail that a
completed flush covers. The previous patch keeps the log behind that
older tail from being overwritten.

Fixes: eef983ffeae7 ("xfs: journal IO cache flush reductions")
Fixes: fe8b1951cd81 ("xfs: optimize cache flushing for CIL commits on multi-device file systems")
Cc: stable@vger.kernel.org # v5.14
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
 fs/xfs/xfs_log.c      | 22 ++++++++++++++++++----
 fs/xfs/xfs_log_priv.h |  4 +++-
 2 files changed, 21 insertions(+), 5 deletions(-)

diff --git a/fs/xfs/xfs_log.c b/fs/xfs/xfs_log.c
index 935472fc38..8113ed9d9d 100644
--- a/fs/xfs/xfs_log.c
+++ b/fs/xfs/xfs_log.c
@@ -491,6 +491,9 @@ xlog_lowest_logged_tail(
 }
 
 /*
+ * Recovery starts at the tail of the last iclog it finds. Only log a tail if
+ * this iclog, or one that has completed, flushed the metadata behind it.
+ *
  * Flush early enough that recovery finds a newer tail before the oldest one is
  * overwritten. If the log is too full for that, xlog_verify_tail() skips the
  * overwritten log buffers, and needs the metadata behind the new tail to be
@@ -503,6 +506,8 @@ xlog_iclog_check_tail(
 {
 	struct xfs_mount	*mp = log->l_mp;
 	xfs_lsn_t		head_lsn = be64_to_cpu(iclog->ic_header->h_lsn);
+	xfs_lsn_t		tail_lsn =
+				be64_to_cpu(iclog->ic_header->h_tail_lsn);
 	unsigned int		flush = XLOG_ICL_NEED_FLUSH;
 
 	/*
@@ -519,6 +524,9 @@ xlog_iclog_check_tail(
 	iclog->ic_stable_tail_lsn = NULLCOMMITLSN;
 	if (iclog->ic_flags & (flush | XLOG_ICL_NEED_FLUSH))
 		iclog->ic_stable_tail_lsn = xlog_lowest_logged_tail(log);
+	else if (XFS_LSN_CMP(log->l_flushed_tail_lsn, tail_lsn) < 0)
+		iclog->ic_header->h_tail_lsn =
+				cpu_to_be64(log->l_flushed_tail_lsn);
 }
 
 /*
@@ -535,9 +543,9 @@ xlog_iclog_check_tail(
  *
  * Hence if NEED_FUA is set and the current iclog tail lsn is empty, write the
  * current tail into iclog. Once the iclog tail is set, future operations must
- * not modify it, otherwise they potentially violate ordering constraints for
- * the checkpoint commit that wrote the initial tail lsn value. The tail lsn in
- * the iclog will get zeroed on activation of the iclog after sync, so we
+ * not move it forward, otherwise they potentially violate ordering constraints
+ * for the checkpoint commit that wrote the initial tail lsn value. The tail lsn
+ * in the iclog will get zeroed on activation of the iclog after sync, so we
  * always capture the tail lsn on the iclog on the first NEED_FUA release
  * regardless of the number of active reference counts on this iclog.
  */
@@ -2645,8 +2653,14 @@ xlog_state_done_syncing(
 	if (!xlog_is_shutdown(log)) {
 		ASSERT(iclog->ic_state == XLOG_STATE_SYNCING);
 		iclog->ic_state = XLOG_STATE_DONE_SYNC;
-		if (iclog->ic_stable_tail_lsn != NULLCOMMITLSN)
+		if (iclog->ic_stable_tail_lsn != NULLCOMMITLSN) {
+			xfs_lsn_t	lsn;
+
+			lsn = be64_to_cpu(iclog->ic_header->h_tail_lsn);
 			log->l_stable_tail_lsn = iclog->ic_stable_tail_lsn;
+			if (XFS_LSN_CMP(lsn, log->l_flushed_tail_lsn) > 0)
+				log->l_flushed_tail_lsn = lsn;
+		}
 	}
 
 	/*
diff --git a/fs/xfs/xfs_log_priv.h b/fs/xfs/xfs_log_priv.h
index f427807b41..a45c7b7a7d 100644
--- a/fs/xfs/xfs_log_priv.h
+++ b/fs/xfs/xfs_log_priv.h
@@ -449,7 +449,9 @@ struct xlog {
 	int			l_prev_block;   /* previous logical log block */
 
 	xfs_lsn_t		l_done_tail_lsn; /* tail in last done iclog */
-	xfs_lsn_t		l_stable_tail_lsn; /* oldest recoverable tail */
+	xfs_lsn_t		l_flushed_tail_lsn; /* newest flushed tail */
+	/* oldest recoverable tail, never newer than l_flushed_tail_lsn */
+	xfs_lsn_t		l_stable_tail_lsn;
 
 	/*
 	 * l_tail_lsn is atomic so it can be set and read without needing to

-- 
2.43.0


