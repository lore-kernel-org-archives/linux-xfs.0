Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798183396;
	b=fVf2ZIWvZuDTaw5KLiN+zedwoN2ZSNu6SZieuU4EV3TCC3A3CNKjjwcwWy+XU+UVSfbA
	 xdxMSgiRz+poI/yNM9xLy4jI78ETok5LjUwdRQVT7/K6IeYFbdKD1DLzSCBNKsP1hf4ib
	 QgrPss3Kfnyn0qPGvqjK1h8g4plRerYv7kQ65SUnBk2TtP1HcpsWmiuACqBTiu8uYCXTw
	 FJKL6vYzJTe1cWb0kJq2C7/a7dJKlCcXjup+xX6nWO4HnniYCIAq+i0/iwoWbINSz+xa9
	 eX+tfbaBf4Xs71Vc79R6gBWH2alF+x0tVXCHvTZO6xcMT5YcxMJifWiRlmkW3LJrhjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798183396;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JhQFAc5Jn211lVtQRC1xkEJALoP9qlksiQESN7JbmiE=;
	b=wF9f2rDcSN8t1a/vv3b1piP9t9Q1BuRQiJUykJ9O0Q5Zo23P5M1ppBbGnm89WRffEcjN
	 Z/y0+Kg4s9fxmxm4YrgsTXIJQ/j0t4tnkdNqM4m17C9stpJzEnpyuEQRLvRz5LMvS1rwz
	 fOi0b5aSMxVvrgAguBXijevAnMuuH9m3rFm6A3uEAL4+XJ3qs6jZBacyngPCtv4QJk9pY
	 QMjCtmGtjZAuM8jh1quN66QHlq29JwT3Af9hcfRkipNpZE8pF1KIvOyyLUYOxdtLMoGUx
	 Sh9a9z+V55Z50dGSvCztjjSfPK9vECEZtX7yrf9l7Eb1PZ/rjyGQ3cn67EyThl/0Iqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AoAiRRrq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21DC4606A68A;
	Fri, 25 Dec 2026 07:23:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AoAiRRrq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798183396;
	b=SHtDAd5b+1lt69ZGG/esBZ8edPZRJD80YFudzGPt+MpOdIXAHsg+aJp591FU4vKHJUBw
	 KdZPAqVZuMNgG9UV3n+5+8fZH24On5yq5+9hHZeX2ZkkmZfL5NaBqy6gDt+pWXCaH+a+R
	 W37Zx3x2sbcwYN3gEHvFwCUAeWBWWVJSerTEanQ/f3w9r82y1t4PvapHWWSfx3HCldwJn
	 SNDZhZVTY4a7bW2zTcwNL6sFxlTUHRdwmvn29NCX6N1jkkTpto8OudSjRfHq+5NLKRoMF
	 6blYcvEkykBADJmV8FGkZ5usRsH8kDkjSx7TB6y++r68Kic+/5CvEvdEYiTfdpfkQCQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798183396;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=JhQFAc5Jn211lVtQRC1xkEJALoP9qlksiQESN7JbmiE=;
	b=yyQ84V38cJeo0SorjO0GmAlAfBJPeGtVjk+fpyOZpOQMENCf9lRBSfCnfEsT7IK6SA9Z
	 p/GlYu1rCq/0v7iA6T97RllkgxvGxQkFVSlja98HKqpaswarGmrDmJjOH9G/Pnr3DncWu
	 34hpmqCBlx02A0RVcN6QoFkEIEursYNcyII9x6deoMaUCvlRvRonhhkH9QQpGx2QvVvkT
	 PJ5m6jc8coV08pnBboICbjJ7sRVN+i7EkxfNOARW6A0xrXKyo3g5bXfHJib57C/GE6Io1
	 qwc9sLxJIjfd4RCFqfvbO6K3APu2qiku4KW9LUU7R9140xy8oWBkM/ySaIftD+OIH3A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1FAFF1F000DA;
	Fri, 25 Dec 2026 07:23:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798183396;
	bh=JhQFAc5Jn211lVtQRC1xkEJALoP9qlksiQESN7JbmiE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AoAiRRrq8mMv97hg5mUpgl7vmxCtbhSFdXlq0dTkNL1srA9xk2AS7cPHYp+OewwZv
	 k16PzBa7Sl1GkKhdN2tQm9d+2/QatPubdYUf/Wkzrg/UGmCzcNNCoO9Wo6nRVjkBqO
	 y5sqjRf4O7x8tMsCdY+pEPgMRZotmCyYWJcgNnENLsJZttbJyDTCb0BlJIzCKBk1No
	 g7UCe1uKYTe2o/sBZfVRgqadP2nxj0nzQUL3YC4RnKcB3pcYulzqgXUJYm5tfAMpz1
	 AI1c/B7cnb1h2A4vtS41JW3Te5jpuU4GeyP1Jmmyn8k8jtTiKW/9yJQnSnQSvTPkg3
	 m5903tbDxjPfg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A5E64578C0;
	Fri, 25 Dec 2026 07:23:14 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Fri, 25 Dec 2026 16:23:18 +0900
Subject: [PATCH 08/10] xfs: handle more than eight unflushed iclogs in log
 recovery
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
Message-Id: <20261225-xfs-log-recovery-fixes-v1-8-7845129e2819@samsung.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798183391; l=9022;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=sAIx3EbtA5ErnIqyVwmaTQM/ySRXweHQy3qqifXklV0=;
 b=BE7hmXuiUMGW1LgeAxpWd6DgvxdTCoXYlUA/PlUo3lZLaeX23e0LY8UOHV1MhZd0r7aELKYSn
 NaKnPDJ7kbBBBBZeuULpf4OCAZYUMyyD3Wt1kJJy7EKEA/qMPqZl33M
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

Recovery looks for a lost log write only within 2 MiB of the head. But a
checkpoint flushes the log device only before its first and its commit
iclog. If the first lost write is further back, the mount fails or
replays the wrong records.

Look back to the tail LSN of the last record, too, and warn if this scan
finds a lost write. If the device loses a flushed write, recovery now
drops the changes after it at any distance from the head.

Cc: <stable@vger.kernel.org> # v5.14
Fixes: eef983ffeae7 ("xfs: journal IO cache flush reductions")
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
A mount that recovers the log now reads the blocks from the tail to the
head four times, not three times. With the whole series, every mount
also reads at least 2 MiB past the head, and 2 MiB past the last stale
or cleared block that it finds there.
---
 fs/xfs/xfs_log_recover.c | 122 ++++++++++++++++++++++++++++++++++-------------
 1 file changed, 89 insertions(+), 33 deletions(-)

diff --git a/fs/xfs/xfs_log_recover.c b/fs/xfs/xfs_log_recover.c
index 6457dcfece..c4f5c94a1c 100644
--- a/fs/xfs/xfs_log_recover.c
+++ b/fs/xfs/xfs_log_recover.c
@@ -287,7 +287,8 @@ xlog_find_cycle_start(
 		if (error)
 			return error;
 		mid_cycle = xlog_get_cycle(offset);
-		if (mid_cycle == cycle)
+		/* cycle - 1 is a lost write in the last half */
+		if (mid_cycle == cycle || mid_cycle == cycle - 1)
 			end_blk = mid_blk;   /* last_half_cycle == mid_cycle */
 		else
 			first_blk = mid_blk; /* first_half_cycle == mid_cycle */
@@ -326,11 +327,13 @@ xlog_find_verify_cycle(
 
 	/*
 	 * Greedily allocate a buffer big enough to handle the full
-	 * range of basic blocks we'll be examining.  If that fails,
-	 * try a smaller size.  We need to be able to read at least
-	 * a log sector, or we're out of luck.
+	 * range of basic blocks we'll be examining, but not more than
+	 * for max iclog bufs. If that fails, try a smaller size. We
+	 * need to be able to read at least a log sector, or we're out
+	 * of luck.
 	 */
-	bufblks = roundup_pow_of_two(nbblks);
+	bufblks = roundup_pow_of_two(min_t(int, nbblks,
+					   XLOG_TOTAL_REC_SHIFT(log)));
 	while (bufblks > log->l_logBBsize)
 		bufblks >>= 1;
 	while (!(buffer = xlog_alloc_buffer(log, bufblks))) {
@@ -352,6 +355,9 @@ xlog_find_verify_cycle(
 			cycle = xlog_get_cycle(buf);
 			if (cycle == stop_on_cycle_no) {
 				*new_blk = i+j;
+				xfs_warn(log->l_mp,
+"Lost log write detected at log block 0x%llx. Truncating head block.",
+					 *new_blk);
 				goto out;
 			}
 
@@ -482,6 +488,64 @@ xlog_find_verify_log_record(
 	return error;
 }
 
+/*
+ * Return how many blocks before the head can contain a lost log write. This is
+ * not more than scan_blks.
+ *
+ * Iclogs can reach the disk in any order, and a checkpoint flushes the log
+ * device only before its first and its commit iclog. So there is no fixed limit
+ * for the number of unflushed iclogs. But a commit iclog uses FUA, and flushes
+ * the other iclogs of its checkpoint first. The tail only moves over
+ * checkpoints that have completed in order. Hence no write before the tail of
+ * the last record is lost, unless an earlier recovery moved the tail past
+ * writes that were only in the cache of the log device. So do not return less
+ * than max iclog bufs.
+ *
+ * Skip an old header in the place of a lost write. Its tail is so old that the
+ * scan would read blocks which recovery does not need. If there is no header in
+ * max iclog bufs, check all blocks.
+ */
+static int
+xlog_find_scan_blks(
+	struct xlog		*log,
+	xfs_daddr_t		head_blk,
+	uint			cycle,		/* of the block before head */
+	char			*buffer,
+	int			scan_blks)
+{
+	const int		limit = min_t(int, scan_blks,
+					      XLOG_TOTAL_REC_SHIFT(log));
+	struct xlog_rec_header	*rhead;
+	char			*offset;
+	xfs_daddr_t		blk;
+	xfs_lsn_t		tail_lsn;
+	u64			blks;
+	int			i;
+
+	for (i = 1; i <= limit; i++) {
+		blk = head_blk - i;
+		if (blk < 0)
+			blk += log->l_logBBsize;
+		/* If the scan needs this block, it returns the error. */
+		if (xlog_bread(log, blk, 1, buffer, &offset))
+			return limit;
+
+		rhead = (struct xlog_rec_header *)offset;
+		if (rhead->h_magicno != cpu_to_be32(XLOG_HEADER_MAGIC_NUM) ||
+		    be32_to_cpu(rhead->h_cycle) != cycle - (blk > head_blk))
+			continue;
+
+		/* A corrupt tail LSN can give any number here. */
+		tail_lsn = be64_to_cpu(rhead->h_tail_lsn);
+		blks = (u64)(cycle - CYCLE_LSN(tail_lsn)) * log->l_logBBsize +
+				head_blk - BLOCK_LSN(tail_lsn);
+		if (blks && blks < scan_blks)
+			return max_t(int, blks, limit);
+		break;
+	}
+	return scan_blks;
+}
+
 /*
  * Head is defined to be the point of the log where the next log write
  * could go.  This means that incomplete LR writes at the end are
@@ -616,18 +680,13 @@ xlog_find_head(
 	}
 
 	/*
-	 * Now validate the answer.  Scan back some number of maximum possible
-	 * blocks and make sure each one has the expected cycle number.  The
-	 * maximum is determined by the total possible amount of buffering
-	 * in the in-core log.  The following number can be made tighter if
-	 * we actually look at the block size of the filesystem.
+	 * Now validate the answer. Scan back to the tail of the log, or max
+	 * iclog bufs if that is further, and make sure each block has the
+	 * expected cycle number.
 	 */
-	num_scan_bblks = min_t(int, log_bbnum, XLOG_TOTAL_REC_SHIFT(log));
+	num_scan_bblks = xlog_find_scan_blks(log, head_blk, stop_on_cycle + 1,
+					     buffer, log_bbnum);
 	if (head_blk >= num_scan_bblks) {
-		/*
-		 * We are guaranteed that the entire check can be performed
-		 * in one buffer.
-		 */
 		start_blk = head_blk - num_scan_bblks;
 		if ((error = xlog_find_verify_cycle(log,
 						start_blk, num_scan_bblks,
@@ -1014,13 +1073,13 @@ xlog_verify_tail(
  *
  * Storage without sector atomicity guarantees can result in torn writes in the
  * log in the event of a crash. Our only means to detect this scenario is via
- * CRC verification. While we can't always be certain that CRC verification
- * failure is due to a torn write vs. an unrelated corruption, we do know that
- * only a certain number (XLOG_MAX_ICLOGS) of log records can be written out at
- * one time. Therefore, CRC verify up to XLOG_MAX_ICLOGS records at the head of
- * the log and treat failures in this range as torn writes as a matter of
- * policy. In the event of CRC failure, the head is walked back to the last good
- * record in the log and the tail is updated from that record and verified.
+ * CRC verification. We can't always be certain that CRC verification failure is
+ * due to a torn write vs. an unrelated corruption. Therefore, CRC verify up to
+ * XLOG_MAX_ICLOGS records at the head of the log and treat failures in this
+ * range as torn writes as a matter of policy. More records can be unflushed,
+ * but one further back that is torn inside a sector fails the mount. In the
+ * event of CRC failure, the head is walked back to the last good record in the
+ * log and the tail is updated from that record and verified.
  */
 STATIC int
 xlog_verify_head(
@@ -1395,7 +1454,7 @@ xlog_find_zeroed(
 	char		*offset;
 	uint	        first_cycle, last_cycle;
 	xfs_daddr_t	new_blk, last_blk, start_blk;
-	xfs_daddr_t     num_scan_bblks;
+	int		num_scan_bblks;
 	int	        error, log_bbnum = log->l_logBBsize;
 	int		ret = 1;
 
@@ -1433,16 +1492,12 @@ xlog_find_zeroed(
 		goto out_free_buffer;
 
 	/*
-	 * Validate the answer.  Because there is no way to guarantee that
-	 * the entire log is made up of log records which are the same size,
-	 * we scan over the defined maximum blocks.  At this point, the maximum
-	 * is not chosen to mean anything special.   XXXmiken
+	 * Validate the answer. Scan back to the tail of the log, or max iclog
+	 * bufs if that is further. Only a log in its first cycle has zeroed
+	 * blocks.
 	 */
-	num_scan_bblks = XLOG_TOTAL_REC_SHIFT(log);
-	ASSERT(num_scan_bblks <= INT_MAX);
-
-	if (last_blk < num_scan_bblks)
-		num_scan_bblks = last_blk;
+	num_scan_bblks = xlog_find_scan_blks(log, last_blk, 1, buffer,
+					     last_blk);
 	start_blk = last_blk - num_scan_bblks;
 
 	/*
@@ -1452,7 +1507,7 @@ xlog_find_zeroed(
 	 *                       ^ binary search ends here
 	 */
 	if ((error = xlog_find_verify_cycle(log, start_blk,
-					 (int)num_scan_bblks, 0, &new_blk)))
+					 num_scan_bblks, 0, &new_blk)))
 		goto out_free_buffer;
 	if (new_blk != -1)
 		last_blk = new_blk;
@@ -1461,6 +1516,7 @@ xlog_find_zeroed(
 	 * Potentially backup over partial log record write.  We don't need
 	 * to search the end of the log because we know it is zero.
 	 */
+	start_blk = max_t(xfs_daddr_t, 0, last_blk - XLOG_REC_SHIFT(log));
 	error = xlog_find_verify_log_record(log, start_blk, &last_blk, 0);
 	if (error == 1)
 		error = -EIO;

-- 
2.43.0


