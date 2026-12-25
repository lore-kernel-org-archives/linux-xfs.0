Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798183395;
	b=xZdNro32m2HAXQ8XRDhmr7VD7BTrXMnJZ0OEJeNjiwXp8ZwoxqKaGNezn7h/jqbpaUiX
	 kc+6IaTMtbNThAHi3tK7pqHqT+NlGvwKcNXrln2FzLWVHhBpUBSGnZSMe0p+1oSqg8EC2
	 qyba0RZSm56k+JFjgsQ2SNaZfhmWJ78S14FXSy9HKjQVgdPC8PdgaiQ4YIkDw1SL+VuOo
	 h3kk/DwW/scl58S0Gf1Mr84SjpYQL8Z0CDxkJ0/VkcX6zEEi1TVQ2/EpvfJH+V9MBGzdZ
	 YcqPYicwIazjeeqEhhyb8MkOQHNFk6sjCTJs/gYW2+v/u5qxiqcKrcUyz07L/M1FhSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798183395;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=W6gd0cBH6AnfIlCUPui7TAdFgFpb9XTMRue+Cvqy2dU=;
	b=1S2Di8NPEzFi4+d85ZcdtFFcaUPJN66fHL8CYMfS3YGK7YfezHvMt/P2NsWAbZJQJ1l/
	 KCJHP+NEWl1l5SrHdhCqM5BkxCTdQcw0puQZdBK3ggPLywHyqNoOgYJgj3vv78AXTlV0+
	 96+7bRZqFJ54W6RKVM+y/9xAenU/GndmJQDP5N6tMGlF5A8axnhbGp92uYPzxwsJklzYU
	 1N++OjcED0VA60jlJ8dNWJQMd7UYyyHpSQ+FlAEMyfsKKngZjsOz0lvecPjCawVYpZxas
	 rp3zTTs4rCtlk1Zq2OvxU7AjHOz6WDyN657e4V/qC0tJuTWU6bSbGRRwMgnGLIfuUGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kSjsuRcO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A3B0606A682;
	Fri, 25 Dec 2026 07:23:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kSjsuRcO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798183395;
	b=hG1yWCKvhsxbWuHH/T5yA7nKgJhvGqStsY2FzjfN7XTK1cAnu+V3dH9xRjIggmBqtTKJ
	 zB2strPmV3UeMMMD6Z/f02aGMM5K4efIHGT/ahE0qXO2dLQ87JV3v0hMC1j290qa5cWcD
	 36WgDb3ScNtEPrwToJWbY0eA7gynQf5WUqYleHegNPGHBX7T3SXqKGiKkRMDl1ecurF+a
	 CMY1hEiMsxnJA20NMpcAx6mTyffQGhbyOXxtwCWbDluvv1tYh+0xXfhcfVwul9sXhqAjp
	 FrwIVrX2lY/Btd1rrOrEc3PLW1pvIxuVPwa8cj+xo2GS77m7otlmO1NxMr8Y9e0MrPw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798183395;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=W6gd0cBH6AnfIlCUPui7TAdFgFpb9XTMRue+Cvqy2dU=;
	b=QelbNQafrxcDYfVtexRe6MN+MZ7w/cSQIea+QMPF6VOIW7NVXERfYYTGMZ1q6sfR3c+g
	 Ohex2Dr4zuZ+bYml2/eMepboQGhvUpak8uNngjkOhDd9jnvAf9iFoQ1tL+Jd3w1YbUx0z
	 WO/gcp6oIfIfB7dBrX+4RvdV272HxWlbWtD/SavHgxC7eEo0wO9WTT8ZP0XChh1RUT52g
	 YLwzngu1tw9KAuIC+cJLV+dP3eDh+luxZ89gHrrUUIIlYSd3VFbUGtQPT/CYuR3HsNox5
	 dRIL1RNmTNzXYZ98lsOmVdlccwlmTHgmldlxDuyCBp3f5eEmFLJMa+Ff+knN5+9yGSg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8C3DC1F000DB;
	Fri, 25 Dec 2026 07:23:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798183395;
	bh=W6gd0cBH6AnfIlCUPui7TAdFgFpb9XTMRue+Cvqy2dU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kSjsuRcOX2xRCFBxGDrmMHQIzZGN/P0Dsmhti71cNcz/lB7xo5Z3uowykMrevK298
	 OHuf229OKrWMdMJYOtZe/+Kfl+ATFZdHy2Vhi+iErlXh9aAkd/DfYxSZZq44hFAsuW
	 4tiT466wAqfUlbc+/05yRqZCTCCbeUmwM5CFJ4LqUtUWeRZYN9ntGTgtNiTRBierto
	 6feNJMachl8zare0bLLyLhdzoVoIjthFkSnhJM73CLM2Og2BtgT9zoqXup50RjWlhg
	 ntpuvxIt3UCd6fO/ApgWXNo393YjleuQmBSYeQI1HnTFrcfQ1MHXJDMnclju4q/c4B
	 XSL1dWxtnaGMg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1ED75578BA;
	Fri, 25 Dec 2026 07:23:14 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Fri, 25 Dec 2026 16:23:16 +0900
Subject: [PATCH 06/10] xfs: factor out reading a log record header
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
Message-Id: <20261225-xfs-log-recovery-fixes-v1-6-7845129e2819@samsung.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798183391; l=4881;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=0mOL6bSIAgsnY4xDMoN0O7O6cgXjuRhKZZeek4+H6RE=;
 b=v6FgwlPwIGz43tqPVHknIlKrG1GRSeSdkvD8pnFWBEO6pX3ex7ie3fD7Ub3xoY+MZS0yQCNKM
 6I9fZ40fagHBR1uX+MLHQCIJjLnLZtMOWM05/oXwu+riMN6yJQepLqn
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

Recovery reads a record header that wraps around the end of the log in
two parts. Move that into a helper. The next patch uses it for every
header.

Drop the assert on wrapped_hblks, which was always true there. No
functional change.

Cc: <stable@vger.kernel.org> # needed by the next patch
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
 fs/xfs/xfs_log_recover.c | 108 +++++++++++++++++++++++++----------------------
 1 file changed, 58 insertions(+), 50 deletions(-)

diff --git a/fs/xfs/xfs_log_recover.c b/fs/xfs/xfs_log_recover.c
index c77d524dfc..f3995b08f2 100644
--- a/fs/xfs/xfs_log_recover.c
+++ b/fs/xfs/xfs_log_recover.c
@@ -2993,6 +2993,61 @@ xlog_valid_rec_header(
 	return 0;
 }
 
+/*
+ * Read and check the header of the record at blk_no, which can wrap around the
+ * physical end of the log.
+ */
+static int
+xlog_read_rec_header(
+	struct xlog		*log,
+	xfs_daddr_t		blk_no,
+	int			hblks,
+	int			h_size,
+	char			*hbp,
+	struct xlog_rec_header	**rhead)
+{
+	char			*offset = hbp;
+	int			split_hblks = 0;
+	int			error;
+
+	if (blk_no + hblks <= log->l_logBBsize) {
+		/* Read header in one read */
+		error = xlog_bread(log, blk_no, hblks, hbp, &offset);
+		if (error)
+			return error;
+	} else {
+		/* This LR is split across physical log end */
+		if (blk_no != log->l_logBBsize) {
+			/* some data before physical log end */
+			ASSERT(blk_no <= INT_MAX);
+			split_hblks = log->l_logBBsize - (int)blk_no;
+			ASSERT(split_hblks > 0);
+			error = xlog_bread(log, blk_no, split_hblks, hbp,
+					   &offset);
+			if (error)
+				return error;
+		}
+
+		/*
+		 * Note: this black magic still works with large sector sizes
+		 * (non-512) only because:
+		 * - we increased the buffer size originally by 1 sector giving
+		 *   us enough extra space for the second read;
+		 * - the log start is guaranteed to be sector aligned;
+		 * - we read the log end (LR header start) _first_, then the log
+		 *   start (LR header end) - order is important.
+		 */
+		error = xlog_bread_noalign(log, 0, hblks - split_hblks,
+				offset + BBTOB(split_hblks));
+		if (error)
+			return error;
+	}
+
+	*rhead = (struct xlog_rec_header *)offset;
+	return xlog_valid_rec_header(log, *rhead, split_hblks ? blk_no : 0,
+				     h_size);
+}
+
 /*
  * Read the log from tail to head and process the log records found.
  * Handle the two cases where the tail and head are in the same cycle
@@ -3017,7 +3072,7 @@ xlog_do_recovery_pass(
 	int			error = 0, h_size, h_len;
 	int			error2 = 0;
 	int			bblks, split_bblks;
-	int			hblks = 1, split_hblks, wrapped_hblks;
+	int			hblks = 1;
 	int			i;
 	struct hlist_head	rhash[XLOG_RHASH_SIZE];
 	LIST_HEAD		(buffer_list);
@@ -3108,54 +3163,8 @@ xlog_do_recovery_pass(
 		 * we can't do a sequential recovery.
 		 */
 		while (blk_no < log->l_logBBsize) {
-			/*
-			 * Check for header wrapping around physical end-of-log
-			 */
-			offset = hbp;
-			split_hblks = 0;
-			wrapped_hblks = 0;
-			if (blk_no + hblks <= log->l_logBBsize) {
-				/* Read header in one read */
-				error = xlog_bread(log, blk_no, hblks, hbp,
-						   &offset);
-				if (error)
-					goto bread_err2;
-			} else {
-				/* This LR is split across physical log end */
-				if (blk_no != log->l_logBBsize) {
-					/* some data before physical log end */
-					ASSERT(blk_no <= INT_MAX);
-					split_hblks = log->l_logBBsize - (int)blk_no;
-					ASSERT(split_hblks > 0);
-					error = xlog_bread(log, blk_no,
-							   split_hblks, hbp,
-							   &offset);
-					if (error)
-						goto bread_err2;
-				}
-
-				/*
-				 * Note: this black magic still works with
-				 * large sector sizes (non-512) only because:
-				 * - we increased the buffer size originally
-				 *   by 1 sector giving us enough extra space
-				 *   for the second read;
-				 * - the log start is guaranteed to be sector
-				 *   aligned;
-				 * - we read the log end (LR header start)
-				 *   _first_, then the log start (LR header end)
-				 *   - order is important.
-				 */
-				wrapped_hblks = hblks - split_hblks;
-				error = xlog_bread_noalign(log, 0,
-						wrapped_hblks,
-						offset + BBTOB(split_hblks));
-				if (error)
-					goto bread_err2;
-			}
-			rhead = (struct xlog_rec_header *)offset;
-			error = xlog_valid_rec_header(log, rhead,
-					split_hblks ? blk_no : 0, h_size);
+			error = xlog_read_rec_header(log, blk_no, hblks, h_size,
+						     hbp, &rhead);
 			if (error)
 				goto bread_err2;
 
@@ -3184,7 +3193,6 @@ xlog_do_recovery_pass(
 				if (blk_no != log->l_logBBsize) {
 					/* some data is before the physical
 					 * end of log */
-					ASSERT(!wrapped_hblks);
 					ASSERT(blk_no <= INT_MAX);
 					split_bblks =
 						log->l_logBBsize - (int)blk_no;

-- 
2.43.0


