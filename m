Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798074275;
	b=z12fYoqdtKlx+MxbQ+y6tLrJEfVY5hhxNbIRyHCKiCtaLmR6rySWRDMj/gzmUPu2+6gl
	 91sr2EKj9X7iwUq5ml7/2T9a4DRGFY9s0gWj96QDRxChJAM1V62LyJI+VtUlAUi1K5/9a
	 GFMnAQPKW25atz5nGjW8QO6eikz6Woofgo8DOAlN2H7V+Q21KnUG81cbh1g459pEG2+4/
	 zS2/f6FrRWKdbXreEbDDYSUkxlz02gz4bkq3puc4vr6Ea5TZmc9norF6p9F9RYcb0uh+z
	 LSP7anuWDpagMCh2JHXPlc7dkcmsXpQYyq0ZP9rBuM8DwFnJdwOkLV1mRV33Vx5kS3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074275;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=WSjlFqirsV+HlZjnVkSU54bzh1zD035XX/VlxgptfY8=;
	b=yF29rlFeFlWIHvzm00rT6bt0dW7wExlsBmOguqLcnNLlju3BgzsRkWvSIBq3zHGRVYon
	 pKI/VxfCQ4GFHnyj3XgWm6Zx5EVKNxen52lsxmpv3nUU3S7dGwxVlVciH5nxw562BLK2d
	 cVGqWsFG/Ry/4PUiMP3Weq/afQvRa7vIoNWLX9r/2zypCnfR1iPCnGniKlx+WZ7NyjkXZ
	 HkHIhGEaVQEsM6qQZGQa0ibLeBeXPAWCNh4GWJDFHnYcKjDqyoxWUgDKCW0kbhL5cVwHM
	 DwoRf0dh2Rqf0Q8n4vM4f58/FjyDoz//EwC3qhvBNvlB0nej4FoYbHTq0bBXx+0xgRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TPbv9tPV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57DD0606A31F;
	Thu, 24 Dec 2026 01:04:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TPbv9tPV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798074275;
	b=yzpTXshIE0DMvZQI5CUuDj+BWMrP1gXoDF/2vtDbI8eD+ymOXcoQGzGSzY3oyCyw9cmr
	 M8yrwuBLQXMtTxCjzKSI2QKI2lSYyGBRRxaEJXo2EfJvqFk+myUISBweuI2bBlFCYSfG8
	 jiIB9Lyf5CUf+Ya4yYKunjh0hosv+1yragCnRRT4Hpla0DzYplpNRqESY6wSCu92cLH/4
	 Fl3KnMcLGsazpXHeaANPNVHanIAQJX7oeXU+6xOhAkQo7Ox5bmULlh+TK9Iyc2VKuN3nO
	 KRJjeWUFdl70Y40sr8b14/2fFyr8pkoK2PEysD+mpyaQ3zS+M2zpAU1uW8SlQyIo9Nw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798074275;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=WSjlFqirsV+HlZjnVkSU54bzh1zD035XX/VlxgptfY8=;
	b=C1NDg/+U7aOw/fMx+p/BJbiIaCSD6Y+wve3nTYNr3uwxbPNmkTWmEOOY8D0SKiojTgkB
	 krX2XllG23mqmukTJ+i5fyp8uYJKjlxaQpXGEKze3SGUkdnum/qsL7BuqoDE/0LKRza5H
	 8IAG7Txr1KKveXnoAZiLSqnHpehiuSM1YUO0QNe9j7fS2a9DjZtKtmogiWp0VjpIoYvHz
	 XC6hw/sN8Jzg1RPhj0pT6+cWgJDftWSI+s6aV7OwmxDJvrwLsEI1tTDyFhWeBzJV1Belk
	 57fQTr7JGo6njHa9WogCwheiaGvy1yF1YuD3KKnk+VncJv/0hkLVX2a71e0beR/dz2g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7CD381F000DA;
	Thu, 24 Dec 2026 01:04:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798074275;
	bh=WSjlFqirsV+HlZjnVkSU54bzh1zD035XX/VlxgptfY8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TPbv9tPVlNlROiQ5VNnGtFFpnfGsybbGMtNW/3G7I8WrpjZaJSm0chIMVp5HiIJ1B
	 UisZ6iahWPYvcEMiaCzLys/iCtyfYpAKg8q6QpoYqdKXTbKBOJEvvIEcAvHwdgZILe
	 Mc6Te8pe6vLhxWdh9DAU+bRLgVQSCNKZeJT/9982bM7t/ggnYbih6Wn08FTAvOA7oS
	 PkJVgrZio9DOmesoNPRnXyVAECZCokdisU0rXGFtBHaQO56FPwWuEOcShqw0YUqyu3
	 msY02skScrA8dxFpGgB0SboX/FbwIGv0I9bfbgvlItgUIOAcIP68TfBmGEVOFpbN45
	 Ni0YE9W1D2ASA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 125665726F;
	Thu, 24 Dec 2026 01:04:34 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Thu, 24 Dec 2026 10:04:34 +0900
Subject: [PATCH 1/4] xfs: fix incorrect tail lsn tracking when AIL is empty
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-xfs-log-tail-v1-1-4d020fec59b8@samsung.com>
References: <20261224-xfs-log-tail-v1-0-4d020fec59b8@samsung.com>
In-Reply-To: <20261224-xfs-log-tail-v1-0-4d020fec59b8@samsung.com>
To: Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org
Cc: Dave Chinner <dgc@kernel.org>, "Darrick J. Wong" <djwong@kernel.org>, 
 Christoph Hellwig <hch@lst.de>, Long Li <leo.lilong@huawei.com>, 
 linux-kernel@vger.kernel.org, pdaejun@gmail.com, stable@vger.kernel.org, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798074273; l=5334;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=iQT4GCeerdLRYQWw4Z61eLQNiFqsHu3wUhxw2Nk7rTQ=;
 b=5I2VO19eTM0nVvcGPDM7oFbYJmLEEoQ61uPI8L90AsLP+73Xd2A/7NjhUCo6Wbh2owqeZ6eH9
 1xXmIRR3WhmDW9cikSAXMDJkkNfTVRHycG4IfeNoH5X+D9Q6OKAKLFI
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com

From: Long Li <leo.lilong@huawei.com>

When the AIL is empty, we track ail_head_lsn as the tail LSN, where
ail_head_lsn records the commit LSN of Checkpoint N, the last checkpoint
inserted into the AIL. There are two possible scenarios when the AIL is
empty:

1. Items from Checkpoint N were previously inserted into the AIL, have
   been written back, and subsequently removed from the AIL.
2. Items from Checkpoint N have not yet been inserted into the AIL, but
   the preparation for insertion is complete, and ail_head_lsn has already
   been updated to Checkpoint N's commit LSN.

For scenario 1, the items in Checkpoint N have already been written to the
metadata area. Even in the event of a crash, Checkpoint N does not require
recovery, so forwarding the tail LSN to Checkpoint N's commit LSN is
reasonable.

For scenario 2, the items in Checkpoint N have not been written to the
metadata area. If new logs (ie., Checkpoint N+1) are flushed to disk with
the tail LSN recorded as Checkpoint N's commit LSN, a crash would make it
impossible to recover Checkpoint N.

Checkpoint N    start N       commit N
                   +-------------+------------+--------------+
Checkpoint N+1                           start N+1      commit N+1

Scenario 2 is possible. I encountered this issue in the Linux 6.6, where
l_last_sync_lsn was used to track the tail LSN when the AIL is empty.
Although the code has been refactored and I have not reproduced this issue
in the latest mainline kernel, I believe the problem still exists.

In the function xlog_cil_ail_insert(), which inserts items from the ctx
into the AIL, the update of ail_head_lsn and the actual insertion of items
into the AIL are not atomic. This process is not protected by `ail_lock`
or `log->l_icloglock`, leaving a window that could result in the iclog
being filled with an incorrect tail LSN.

When the AIL is empty, the tail LSN should be set to Checkpoint N's start
LSN before the items from Checkpoint N are inserted into the AIL. This
ensures that Checkpoint N can be recovered in case of a crash. After the
items from Checkpoint N are inserted into the AIL, the tail LSN tracked
for an empty AIL can then be updated to Checkpoint N's commit LSN. This
cannot be achieved with ail_head_lsn alone, so a new variable,
ail_tail_lsn, is introduced specifically to track the tail LSN when the
AIL is empty.

Fixes: 14e15f1bcd73 ("xfs: push the grant head when the log head moves forward") # further than this
Signed-off-by: Long Li <leo.lilong@huawei.com>
[daejun: call xfs_ail_update_finish() after the insertion. If the AIL is
 empty by then, nothing else moves the tail and wakes the waiters for log
 space.]
Cc: stable@vger.kernel.org # v5.4
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
 fs/xfs/xfs_log_cil.c     | 5 ++++-
 fs/xfs/xfs_log_recover.c | 3 +++
 fs/xfs/xfs_trans_ail.c   | 2 +-
 fs/xfs/xfs_trans_priv.h  | 1 +
 4 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/fs/xfs/xfs_log_cil.c b/fs/xfs/xfs_log_cil.c
index b54a421cab..55a3e6e8fb 100644
--- a/fs/xfs/xfs_log_cil.c
+++ b/fs/xfs/xfs_log_cil.c
@@ -866,6 +866,7 @@ xlog_cil_ail_insert(
 	xfs_trans_ail_cursor_last(ailp, &cur, ctx->start_lsn);
 	old_head = ailp->ail_head_lsn;
 	ailp->ail_head_lsn = ctx->commit_lsn;
+	ailp->ail_tail_lsn = ctx->start_lsn;
 	/* xfs_ail_update_finish() drops the ail_lock */
 	xfs_ail_update_finish(ailp, NULLCOMMITLSN);
 
@@ -950,7 +951,9 @@ xlog_cil_ail_insert(
 
 	spin_lock(&ailp->ail_lock);
 	xfs_trans_ail_cursor_done(&cur);
-	spin_unlock(&ailp->ail_lock);
+	ailp->ail_tail_lsn = ctx->commit_lsn;
+	/* xfs_ail_update_finish() drops the ail_lock */
+	xfs_ail_update_finish(ailp, NULLCOMMITLSN);
 }
 
 static void
diff --git a/fs/xfs/xfs_log_recover.c b/fs/xfs/xfs_log_recover.c
index b370346302..770d584b4f 100644
--- a/fs/xfs/xfs_log_recover.c
+++ b/fs/xfs/xfs_log_recover.c
@@ -1178,6 +1178,8 @@ xlog_check_unmount_rec(
 					log->l_curr_cycle, after_umount_blk);
 			log->l_ailp->ail_head_lsn =
 					atomic64_read(&log->l_tail_lsn);
+			log->l_ailp->ail_tail_lsn =
+					atomic64_read(&log->l_tail_lsn);
 			*tail_blk = after_umount_blk;
 
 			*clean = true;
@@ -1211,6 +1213,7 @@ xlog_set_state(
 	if (bump_cycle)
 		log->l_curr_cycle++;
 	atomic64_set(&log->l_tail_lsn, be64_to_cpu(rhead->h_tail_lsn));
+	log->l_ailp->ail_tail_lsn = be64_to_cpu(rhead->h_lsn);
 	log->l_ailp->ail_head_lsn = be64_to_cpu(rhead->h_lsn);
 }
 
diff --git a/fs/xfs/xfs_trans_ail.c b/fs/xfs/xfs_trans_ail.c
index f955479a08..9404016597 100644
--- a/fs/xfs/xfs_trans_ail.c
+++ b/fs/xfs/xfs_trans_ail.c
@@ -764,7 +764,7 @@ __xfs_ail_assign_tail_lsn(
 
 	tail_lsn = __xfs_ail_min_lsn(ailp);
 	if (!tail_lsn)
-		tail_lsn = ailp->ail_head_lsn;
+		tail_lsn = ailp->ail_tail_lsn;
 
 	WRITE_ONCE(log->l_tail_space,
 			xlog_lsn_sub(log, ailp->ail_head_lsn, tail_lsn));
diff --git a/fs/xfs/xfs_trans_priv.h b/fs/xfs/xfs_trans_priv.h
index f945f0450b..4ed9ada298 100644
--- a/fs/xfs/xfs_trans_priv.h
+++ b/fs/xfs/xfs_trans_priv.h
@@ -56,6 +56,7 @@ struct xfs_ail {
 	spinlock_t		ail_lock;
 	xfs_lsn_t		ail_last_pushed_lsn;
 	xfs_lsn_t		ail_head_lsn;
+	xfs_lsn_t		ail_tail_lsn;
 	int			ail_log_flush;
 	unsigned long		ail_opstate;
 	struct list_head	ail_buf_list;

-- 
2.43.0


