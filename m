Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798183396;
	b=kAEikdZdLuu5f3+J49t07jV6rwDtm8yIdhQwJB8AXXerTrNse3ciJexZRzy9ZbJuMnc3
	 3bDPHOCn6VnkkH/R1VcQU5kCYGRE/PiQvUdEtlTN8zpBUdj51nst5e3bFU+ce226tu+U0
	 zy+1KbFEwqaxA59qKPOq/PZTw3brClrZy1Vt1eh6ip19DUJnNzprlzIN7xw0twt9WbNLv
	 XJwoJbXbc6MOY0epJB1k/QdyAX5hUmJFOZiR7zhZ5kXK+C8qrMEreS65ULZ2JnPdti2Sy
	 Af/Slp/G5OlGy53G2nohFvTMQCPXan/iIM8FdjdsiijBEtRgf/QieTs4EihEihH3CHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798183396;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JGuPaztGdNV/LDzgNrrk7SvCRBZPobWaFhFjqrnZDnY=;
	b=THiTzQqdEJvz6fvERDJm3yBACeyoIil0bqhfVONgszfVofGqz9Pdn9qPWIiynQwgXzuz
	 FtrOTZjTirXdAy0qmaUHYKZZ6iRhLxrGpqY9524smu1w5bMkRvIxNOf9ndnufseRC/Eyj
	 PI1gKgSegiDyVVhjuWLniqDtSwjGfZxRqtfg4wQbAPzVL3a59skXNAYy8E8vYG99DsnhT
	 ePJyVfg8glqxV4f87+ZXtOhPkwCnTa4M4lanrTG6jP+vWsUF4T4RPwSqIFi6xSuL9SNaP
	 BU0CX3VnmMvcbKlbGg/O9i3xhzpj1HwvOi3HIDFX3pxteMsegvoLrM0k5+XFpxiUANw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ELmLSRf3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61C78606A322;
	Fri, 25 Dec 2026 07:23:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ELmLSRf3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798183396;
	b=Z5EdQDTfl9JjBf0AqCkha8Uy0Gjd5BhoBqA2ZPPnax8j4N/mIDL+rSwV8Sv6WhM0WebH
	 ipB/8bPkbkONVCidS80ySalRuYkr/zFy4hNhLkGsuvDGpjdYIJ8bGNbBSbXdVZarLPaHI
	 Dpj20K/yRESGMltMiy7edvLQ1z9lW8zyuGjxqysnKbVORIwG0EwGBtzJ78kpd5t378GPA
	 D+PQ02Ig1nMcGDNGJzi4fyWNFP7ltkgXprZBI8W3Zv6U88Lwh4mx1UtQ6ZYJk6Dd/Nu6l
	 KmDtDW5uv7Z38XOWLKb5u+rOUrnOOx7tERJ4nTJSSZfmC1z4WHx8UkxqvCrWEHJv4iw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798183396;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JGuPaztGdNV/LDzgNrrk7SvCRBZPobWaFhFjqrnZDnY=;
	b=oUQQfGDtRgjBaJcmN4J8XQrcb0g45QRGUT4wKwRFZDevtbNgnGgdMFvHuPBp7XPDJVzG
	 c32D3bmmBDB1URPyWRHSckim2fOtTKYHgH+YMLW3XXE8z3IE8NVIYkxQ7FeOE/Dx/JHf3
	 sq7MDpRLMuASjEJ4vKL3fTtKerHsmCtaOmT6IZFIUQ/cbDwGx/gLYPMAJKcxvjwT5XmR8
	 91IGq5736KR5zDQ97t6YV3J4QfOcUFZQtvpxQK34WLO8JJ94XXkcfcqlr/lLPO/v9bKjB
	 qPs8e9sGxZn8MvlPeL7neBQfqP+8DIfVC2uUMBLrnwB9dom5Hn1j0dcisIBswzLmdrw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A95491F000DB;
	Fri, 25 Dec 2026 07:23:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798183396;
	bh=JGuPaztGdNV/LDzgNrrk7SvCRBZPobWaFhFjqrnZDnY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ELmLSRf3K3qqXrwRPivByAFvB1ksqnzi2WcXNuzsfymh5oxr8ruBV508IgjcN/zt1
	 Q8pfaEhZuqhATVtu/GJbezB9ual9w7Zf0ZyZ+vbiuWnXOiiMp2V53QdyRPBvaao1ji
	 ylNMqFugYdIOP+Vkq0y14DKTgEan6IeMVV+Wp85rwus15YhR6Bgwy2Tnfc8wPkchHd
	 vjyBImafaTaSUu00dfRiRt/HAtUZLRy+BRTLNuOWOFRb3OLXpTGZaR1BwHnuVwgreN
	 qk/kJCTRRiM2dpEQIpDWBL7mSCeQYfik9feZhotpz2vEPUiBZtXqUqj/VWoFmJ7d5x
	 IBdXIbg0Ed9mA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3B90F578C7;
	Fri, 25 Dec 2026 07:23:15 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Fri, 25 Dec 2026 16:23:20 +0900
Subject: [PATCH 10/10] xfs: clear all stale log blocks that recovery finds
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
Message-Id: <20261225-xfs-log-recovery-fixes-v1-10-7845129e2819@samsung.com>
References: <20261225-xfs-log-recovery-fixes-v1-0-7845129e2819@samsung.com>
In-Reply-To: <20261225-xfs-log-recovery-fixes-v1-0-7845129e2819@samsung.com>
To: Carlos Maiolino <cem@kernel.org>
Cc: linux-xfs@vger.kernel.org, Brian Foster <bfoster@redhat.com>, 
 Ravi Singh <ravising@redhat.com>, Dave Chinner <dgc@kernel.org>, 
 Christoph Hellwig <hch@lst.de>, "Darrick J. Wong" <djwong@kernel.org>, 
 eadavis@qq.com, alhouseenyousef@gmail.com, 
 syzbot+b7dfbed0c6c2b5e9fd34@syzkaller.appspotmail.com, pdaejun@gmail.com, 
 stable@vger.kernel.org, Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798183391; l=3692;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=yhH8RMrHkpjKD2+fHrDale6HrF//2fPZCTbnMGEfI64=;
 b=MptWYZDuCWCeyrbLidxjiWZAw1Vq8/qgaHEUUAJsDQVFmdi8RTl+9pRuxywny5IlGog9dVyNM
 OWDESqPFDrkCrZbn1NVWGZwhHQEFQfvp+S9uMwzminaqKZf64zGWgIe
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

Recovery clears the blocks past the head, so that another recovery never
replays the newer records there. It stops after 2 MiB or at the old
tail, even if it has moved the tail forward.

Clear all stale blocks that the tail check found. Look for them past a
clean log, too, because a crash soon after a mount can leave them there.

Cc: <stable@vger.kernel.org> # v4.14
Fixes: 4a4f66eac468 ("xfs: fix log recovery corruption error due to tail overwrite")
Fixes: eef983ffeae7 ("xfs: journal IO cache flush reductions")
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
 fs/xfs/xfs_log_recover.c | 34 +++++++++++++++++++++++-----------
 1 file changed, 23 insertions(+), 11 deletions(-)

diff --git a/fs/xfs/xfs_log_recover.c b/fs/xfs/xfs_log_recover.c
index 91ef765e63..9341da860e 100644
--- a/fs/xfs/xfs_log_recover.c
+++ b/fs/xfs/xfs_log_recover.c
@@ -38,7 +38,8 @@ xlog_find_zeroed(
 STATIC int
 xlog_clear_stale_blocks(
 	struct xlog	*,
-	xfs_lsn_t);
+	xfs_lsn_t,
+	int);
 STATIC int
 xlog_do_recovery_pass(
         struct xlog *, xfs_daddr_t, xfs_daddr_t, int, xfs_daddr_t *);
@@ -1424,6 +1425,14 @@ xlog_find_tail(
 	if (error)
 		goto done;
 
+	/*
+	 * Look for stale blocks when the in-core head is set, because that
+	 * tells which blocks are stale.
+	 */
+	error = xlog_find_stale_blocks(log, *head_blk, &stale_blks);
+	if (error)
+		goto done;
+
 	/*
 	 * Verify the log head if the log is not clean (e.g., we have anything
 	 * but an unmount record at the head). This uses CRC verification to
@@ -1437,10 +1446,6 @@ xlog_find_tail(
 	if (!clean) {
 		xfs_daddr_t	orig_head = *head_blk;
 
-		error = xlog_find_stale_blocks(log, *head_blk, &stale_blks);
-		if (error)
-			goto done;
-
 		/* keep the head check out of the stale blocks */
 		error = xlog_skip_stale_blocks(log, *head_blk, tail_blk,
 					       stale_blks);
@@ -1504,7 +1509,7 @@ xlog_find_tail(
 	 * We can't recover this device anyway, so it won't matter.
 	 */
 	if (!xfs_readonly_buftarg(log->l_targ))
-		error = xlog_clear_stale_blocks(log, tail_lsn);
+		error = xlog_clear_stale_blocks(log, tail_lsn, stale_blks);
 
 done:
 	kvfree(buffer);
@@ -1662,11 +1667,13 @@ xlog_write_log_records(
 
 	/*
 	 * Greedily allocate a buffer big enough to handle the full
-	 * range of basic blocks to be written.  If that fails, try
-	 * a smaller size.  We need to be able to write at least a
-	 * log sector, or we're out of luck.
+	 * range of basic blocks to be written, but not more than for
+	 * max iclog bufs. If that fails, try a smaller size. We need
+	 * to be able to write at least a log sector, or we're out of
+	 * luck.
 	 */
-	bufblks = roundup_pow_of_two(blocks);
+	bufblks = roundup_pow_of_two(min_t(int, blocks,
+					   XLOG_TOTAL_REC_SHIFT(log)));
 	while (bufblks > log->l_logBBsize)
 		bufblks >>= 1;
 	while (!(buffer = xlog_alloc_buffer(log, bufblks))) {
@@ -1731,7 +1738,8 @@ xlog_write_log_records(
 STATIC int
 xlog_clear_stale_blocks(
 	struct xlog	*log,
-	xfs_lsn_t	tail_lsn)
+	xfs_lsn_t	tail_lsn,
+	int		stale_blks)
 {
 	int		tail_cycle, head_cycle;
 	int		tail_block, head_block;
@@ -1792,8 +1800,12 @@ xlog_clear_stale_blocks(
 	 * We take the smaller so that we don't overwrite the tail and
 	 * we don't waste all day writing from the head to the tail
 	 * for no reason.
+	 *
+	 * But clear all stale blocks that were found. If they reach over this
+	 * tail, recovery starts past them.
 	 */
 	max_distance = min(max_distance, tail_distance);
+	max_distance = max(max_distance, stale_blks);
 
 	if ((head_block + max_distance) <= log->l_logBBsize) {
 		/*

-- 
2.43.0


