Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798074275;
	b=muMaW3nDqR9RC222JP+2jECx15tErIZw9HmJ13t4NwPQtkl9nhrv7/yxubmaTBi+WxxR
	 qOLnwBpzWvDffElcK/uPyjywA1wxGQ+eNwvOTpU5u5Ew6Iuy95C7MtYf9AdX9eg8bvJFz
	 MZ0OsBME1wO+pMYwaTNr92G/zPFTRvreUwDe4xuCbuE676f/8pP8nt1ThFzoZaG+CxLzq
	 pLgaRhBD8VEb+ticwRrRkuwOWP62tTowhfRYoqO2khDqTGPO1ZL+SwKzMfu7giocoeSfT
	 fhygs8WatJNyuVyu6QPm2rpWwZ78kFwzpqyaOD8uhzRYUkT14kQ/wkAYicSYmayDpFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074275;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FmAy8WY3te3aviFabMoOjoScxfml0LkfU8kn+BD+nN0=;
	b=umUYrNxXOhSVe3SmeXUb0WggsOd60g+VJ0911DPaNUp2iiOQ3fUCwvtXxcJUWYRuU5+I
	 nFSjLEO8udtfs6RGula4qY+ee61aFmJeb4x1tD/oex5bwcdUX/rdLfF+FtYQu/nA0UWUR
	 X13Q2WOio7R2wyeZXlZKvHtwXWQx5W6m7KUsTPpwGLJKG6lgQmcOws1oR4d7MGlLO7Zwj
	 XbHGjpakW88Slsk5PGGO+zevD8Oxw2N6Xd4TF5+/JHgTaNdj5LtTEAL3MUd6ALC7xHwP2
	 MljffhjEyZJ2gBZAtFUkEA8M63UJLbyt2JiTvs+kh3UPc+PhOaTejeh9EhqAs/sktrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JtZYKNc1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 808CD606A33A;
	Thu, 24 Dec 2026 01:04:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JtZYKNc1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798074275;
	b=obayd8DsUZz12kgKlXQ8nMZTXjJeE+JBiRG0DXLbYisTtGeyigeuwJ8w+BX9wM+Z1gzD
	 yUYq27sBUCmGqScpPZfxjCohv0+CoKbzWtNmoOEQ6M7EL5UW0UMrY+L71Y0gUaXYajIZM
	 +yoSRc2PUtVo9D3ydyzRVdiqUEBSlV62KOa9jbdm/omH3M+KchSmluu7RUKKkoe5npwy9
	 z7oCoI05wmphFL86FEJHj14FrvevEsNF9QFq9CiogQxQWg1Ca5PKhDZsSsNAZ/uIytWyq
	 6l+GHQ3tjaC7ZxVEnsCuQsJAn4OEpptqwXsBkpFDadk4JGUdLajd1e1OEDshIpsE8WA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798074275;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FmAy8WY3te3aviFabMoOjoScxfml0LkfU8kn+BD+nN0=;
	b=bClvL87f3kOL1HN8XQh1uUvtaUcIbB4T3l775wEeiq1/V5DkOGXDj6ZzIsGUlvc8i/Up
	 cvSi5j5zWQMbDYSb0VPG8eScVm0lScYp87Dedcf2rFwBFSx/iYRl0Zx+lEd6Eniage1C8
	 qDNRWIrurahpf2IxVm4mgNgcn0Pw0MY9rD0i7A2zC84hEFack5Pe2FjWti1GSOb+2MJ4x
	 Yuy/Ng4EiaHUl0RKkq668jRfhJULSb14kymgOVxe3Jyr9+8EVkYu0iDIiF4L9D8HLzWuP
	 mU7w8P9BaVvLcgrhzvP/2hfOPaOvhXJZU1L1Tx4PSBm4fX4M9XzY2PBTGIubfSJ4Zcg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BA3D31F000DB;
	Thu, 24 Dec 2026 01:04:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798074275;
	bh=FmAy8WY3te3aviFabMoOjoScxfml0LkfU8kn+BD+nN0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JtZYKNc1TRs/naMUEs+dBVkxX0eWsmwEoyMjt4gUx9ovWvjQcl6YnqZx+q/Og+uuT
	 8xGyHKczcxir7sXBOK9tYHzPLN0htajgRoLRfHKjgDbeh6iYMrnFXjDvmEW0JCKMhM
	 q03eT5fkR8VWLtbSPfNNycBI7//Ci4JAEx7XPE7kM6938eJo1DJ1ewpg8MpTysMQAR
	 iCjnPkrfZK1DqO4JNZxhimFSG24hiwZD9L26/AtgUDMpGOi8I8CAEVKM3Lr0oW3de7
	 htVIAvYDViFwQ017rfDkcsKTdDrnhhySt9ud2gNEVfIm+mDjYK/mXvcTrw3NtspX2F
	 qMnjGMSfsMPnA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4EFEF5726D;
	Thu, 24 Dec 2026 01:04:34 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Thu, 24 Dec 2026 10:04:35 +0900
Subject: [PATCH 2/4] xfs: don't move the log tail past a checkpoint that is
 still being written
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
Message-Id: <20261224-xfs-log-tail-v1-2-4d020fec59b8@samsung.com>
References: <20261224-xfs-log-tail-v1-0-4d020fec59b8@samsung.com>
In-Reply-To: <20261224-xfs-log-tail-v1-0-4d020fec59b8@samsung.com>
To: Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org
Cc: Dave Chinner <dgc@kernel.org>, "Darrick J. Wong" <djwong@kernel.org>, 
 Christoph Hellwig <hch@lst.de>, Long Li <leo.lilong@huawei.com>, 
 linux-kernel@vger.kernel.org, pdaejun@gmail.com, stable@vger.kernel.org, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798074273; l=2326;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=/o47+I6oTim31OnUC/Hk7zJUFiX7s9EWv805gsNoUn0=;
 b=PVCxbYbmvOQi4c0tH3/sRU+4dbQJfRwjoKCqe1O5Gvr0IAgWzGwesRAyZL8rU0479U/8hLtzO
 EVGbxj6wtDuD23hjd443Xor9g3CLedNoww2Tmnccr/ufpNLWn2FoZfU
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

Checkpoints overlap. If the AIL gets empty while a later checkpoint is
still being written, the log tail moves past the start of that
checkpoint. After a crash, recovery skips it without an error, and
fsynced changes are lost.

Don't move the tail of an empty AIL past the start of a later
checkpoint.

Fixes: 39823d0fac94 ("xfs: CIL work is serialised, not pipelined")
Cc: stable@vger.kernel.org # v5.15
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
 fs/xfs/xfs_log_cil.c | 28 +++++++++++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/fs/xfs/xfs_log_cil.c b/fs/xfs/xfs_log_cil.c
index 55a3e6e8fb..07a4b4b851 100644
--- a/fs/xfs/xfs_log_cil.c
+++ b/fs/xfs/xfs_log_cil.c
@@ -799,6 +799,30 @@ xlog_cil_ail_insert_batch(
 	}
 }
 
+/*
+ * Return the log tail to use if the AIL gets empty after @ctx was inserted.
+ * Checkpoints overlap, so a later one can start before the commit record of
+ * @ctx. One without a start_lsn cannot, as it has not released its first iclog
+ * yet.
+ */
+static xfs_lsn_t
+xlog_cil_empty_ail_tail(
+	struct xfs_cil_ctx	*ctx)
+{
+	struct xfs_cil		*cil = ctx->cil;
+	struct xfs_cil_ctx	*next;
+	xfs_lsn_t		tail_lsn = ctx->commit_lsn;
+
+	spin_lock(&cil->xc_push_lock);
+	list_for_each_entry(next, &cil->xc_committing, committing) {
+		if (next->sequence > ctx->sequence && next->start_lsn &&
+		    XFS_LSN_CMP(next->start_lsn, tail_lsn) < 0)
+			tail_lsn = next->start_lsn;
+	}
+	spin_unlock(&cil->xc_push_lock);
+	return tail_lsn;
+}
+
 /*
  * Take the checkpoint's log vector chain of items and insert the attached log
  * items into the AIL. This uses bulk insertion techniques to minimise AIL lock
@@ -848,6 +872,7 @@ xlog_cil_ail_insert(
 	struct xfs_log_vec	*lv;
 	struct xfs_ail_cursor	cur;
 	xfs_lsn_t		old_head;
+	xfs_lsn_t		tail_lsn;
 	int			i = 0;
 
 	/*
@@ -949,9 +974,10 @@ xlog_cil_ail_insert(
 		xlog_cil_ail_insert_batch(ailp, &cur, log_items, i,
 				ctx->start_lsn);
 
+	tail_lsn = xlog_cil_empty_ail_tail(ctx);
 	spin_lock(&ailp->ail_lock);
 	xfs_trans_ail_cursor_done(&cur);
-	ailp->ail_tail_lsn = ctx->commit_lsn;
+	ailp->ail_tail_lsn = tail_lsn;
 	/* xfs_ail_update_finish() drops the ail_lock */
 	xfs_ail_update_finish(ailp, NULLCOMMITLSN);
 }

-- 
2.43.0


