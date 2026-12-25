Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798183394;
	b=joCLhn3MZAstKu7Lsp1JwOPBVQfHxj0duvzhyV3JvL7NokUQvuyiI633LdA6W1p3MbxC
	 2wYeeLYvSlxzzLp/Gu5M6f71a1YQxMyj+eQErUk0io+IjZEYHR+9he3gXGb/9Dx1qP+nj
	 b4XrHZXYD+v2qN30y8pUjaGaGWl4t/b2njXMT1zqVH3AQ47nxU78yyoVyvNL9u7VZRbOg
	 p4wU5rqQv/LMUCOEAZH5cyTz65z39g7Ndc6sBXkRGAX5auCdERaav1cdFjqWyH16XvFct
	 WynsD1Rc6F1h0rcWj7cVMj7flABxH4Xk5JThuQFrHY0XqDA11asVRhBC9PEmY5x5HPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798183394;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=J/R1rwUc1fzXoJl+TaE2hX9M7LNQiN6NwBwprjcuAR4=;
	b=DpF6lRbfPzYrftnrdfRDF6/i/OhuVcI6P5GpLeO8B/nmeU0LO8ixeae/EDMDYzQ4XQey
	 K5HWvRD2ZNmuq3ZnKnG7x/eKw7frZYIZP7ncy+fgjzeKKsDhT6LQUdRCSwEDC57O7H3Na
	 Liz0g5D1nM/TC09HONhSkU6W6CynjfUPeh1WtIVrA5TDRve2c6OFdg3jwqUUkYR4C/jGi
	 nRJjaV08ykWGrVJsQGUN/WuXCj0fZuDR/0FWoT2Geu8NB8OhnM3XU7cNEzmnZvGtxiszo
	 EXC82O2WKC+IXlvXHzh/OckPdBrag7ejZv1XButjsV51kqIQOL4y8We5sbkqi/l633g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VBhQGZT0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD5B2606A337;
	Fri, 25 Dec 2026 07:23:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VBhQGZT0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798183394;
	b=rh9hEwAW/kln+/xA9nHhWWA/8DfXB9ps89AELzfs5hk2nsbYtyfGRkMvlj9JvgOh9LXG
	 K2SDz7tt5aqU3WjZyrye0l2KND3REhlkfE5Vu9A9eolCnHipI/Bzal2ClsWGqcTmOVFxB
	 9JX43+0qCJP5E4wNO7eJHIPaT3/Kzl5+78/QDm4aTAHFpGILHIKKlqFJuv69ynA9CEaLJ
	 5lZVkHaHGmUWMd1UKb+DZ/oPcea/iQvlIx+N3ads0zIwDciucfSigRuMXe3a5ozR6HD+Z
	 530TNMPa7QqftNOkqUXLWYc82NJIPhaXnQWEwMdpTEFWGQyDpjo5vy+A17UX7S04IrA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798183394;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=J/R1rwUc1fzXoJl+TaE2hX9M7LNQiN6NwBwprjcuAR4=;
	b=iY/pZWx4rss+uHMLXbesDMYuA/h2UOGCStZbFhqqMmhDOU4z5b/DphoGrz6utLT36weI
	 QIWT+BEveXK6PKzyVuFsyruu2xUhTnpB4mohz+fwucqU898WB7UJ0Gxdy2rxOdhxWEJf6
	 DOb+pxs2VD+mBSopESaHGxORmv3TFGqIFX0/xL6hbTIYc+glSr2x2p72/6wbps08Fixx1
	 CocfBWug4G17z/XCU2X5/C72MINyuih6Uo2HB5wocSu6PV5DtcD6SUO95NcgO1PfRc+rz
	 t4ivVKWmkRmYPqkairYnj8YR8oHSiLSPu0OTzc9FrSl8gWoalxtEaGrP0d89OzVTB4Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 081A81F000DC;
	Fri, 25 Dec 2026 07:23:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798183394;
	bh=J/R1rwUc1fzXoJl+TaE2hX9M7LNQiN6NwBwprjcuAR4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VBhQGZT0ZR3aMeXG8fu3s+Zt/9Qgz0JPbjgqA0eVF/kwNM18qyaPm5jTZyl4c5n4B
	 tmrPOJYv4KE2nI564XB/XN6KqkBeIF+Fo7mo2rpSBGV6csxYHS9CyG/Q+7sG5BbzhD
	 yRic5SF51edYuznpKXLs0d++ZNAs5WGP8Ryc/8Se4WtV+hwf4vhSDqxtU1r56KGJh7
	 EoCHWjdpEeSM6Y9Bn/Nk7u7gLFmEg8WY1+5ifh/iHK+xMNPBVldgejsJ2t/vHqkcPj
	 /sxSGb9EdWEXLer9vv9/1WNhRXzSIupE0GXhMnbr7qiW4Isbm2zpHMmy9VbeFOM4SC
	 0bPSpuR3eDPqA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8A8FF578B4;
	Fri, 25 Dec 2026 07:23:13 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Fri, 25 Dec 2026 16:23:14 +0900
Subject: [PATCH 04/10] xfs: fix clearing of an unaligned stale log block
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
Message-Id: <20261225-xfs-log-recovery-fixes-v1-4-7845129e2819@samsung.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798183391; l=3578;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=zmZW4GJFK624129rKLKl5a3qxRK3E7kmdx/rgEt4Ksw=;
 b=+gxa+Teg60EtpbxzVS2tIkYojA0HjDwOKmFKyicKeDU38pz32/s/Cvbszk97OU06cUOup7bkg
 U4fEkiBFnxyBEq0Ldv2pppFZN+IzsQA8Hmw5enirtkSNw2mFJtN8XPD
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

If the log head is not aligned to a log sector, recovery clears the
wrong blocks past it. It leaves stale blocks behind, writes wrong block
numbers and can overwrite the tail. Commit 52a8a1ba883d ("xfs: fix
undersized l_iclog_roundoff values") describes such logs.

Write whole log sectors, and first read the blocks in them that must not
change.

Cc: <stable@vger.kernel.org>
Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
No released mkfs.xfs makes such a log. I made some by lowering the log
sector size in the superblock. On the base kernel, recovery wrote a wrong
block number into most of the blocks that it cleared. With the next patch
but without this one, some of these logs did not mount anymore.
---
 fs/xfs/xfs_log_recover.c | 54 ++++++++++++++++++------------------------------
 1 file changed, 20 insertions(+), 34 deletions(-)

diff --git a/fs/xfs/xfs_log_recover.c b/fs/xfs/xfs_log_recover.c
index f35d6d8e18..df7d543f13 100644
--- a/fs/xfs/xfs_log_recover.c
+++ b/fs/xfs/xfs_log_recover.c
@@ -1512,12 +1512,11 @@ xlog_write_log_records(
 {
 	char		*offset;
 	char		*buffer;
-	int		balign, ealign;
 	int		sectbb = log->l_sectBBsize;
 	int		end_block = start_block + blocks;
 	int		bufblks;
 	int		error = 0;
-	int		i, j = 0;
+	int		i;
 
 	/*
 	 * Greedily allocate a buffer big enough to handle the full
@@ -1534,52 +1533,39 @@ xlog_write_log_records(
 			return -ENOMEM;
 	}
 
-	/* We may need to do a read at the start to fill in part of
-	 * the buffer in the starting sector not covered by the first
-	 * write below.
-	 */
-	balign = round_down(start_block, sectbb);
-	if (balign != start_block) {
-		error = xlog_bread_noalign(log, start_block, 1, buffer);
-		if (error)
-			goto out_free_buffer;
-
-		j = start_block - balign;
-	}
-
-	for (i = start_block; i < end_block; i += bufblks) {
-		int		bcount, endcount;
-
-		bcount = min(bufblks, end_block - start_block);
-		endcount = bcount - j;
+	while (start_block < end_block) {
+		int		stop = min(start_block + bufblks, end_block);
+		int		balign = round_down(start_block, sectbb);
+		int		ealign = round_down(stop, sectbb);
 
-		/* We may need to do a read at the end to fill in part of
-		 * the buffer in the final sector not covered by the write.
-		 * If this is the same sector as the above read, skip it.
+		/*
+		 * We write whole log sectors. Read the first and the last one
+		 * if they have blocks that must not change.
 		 */
-		ealign = round_down(end_block, sectbb);
-		if (j == 0 && (start_block + endcount > ealign)) {
+		if (balign != start_block) {
+			error = xlog_bread_noalign(log, balign, sectbb, buffer);
+			if (error)
+				break;
+		}
+		if (ealign != stop) {
 			error = xlog_bread_noalign(log, ealign, sectbb,
-					buffer + BBTOB(ealign - start_block));
+					buffer + BBTOB(ealign - balign));
 			if (error)
 				break;
-
 		}
 
 		offset = buffer + xlog_align(log, start_block);
-		for (; j < endcount; j++) {
-			xlog_add_record(log, offset, cycle, i+j,
-					tail_cycle, tail_block);
+		for (i = start_block; i < stop; i++) {
+			xlog_add_record(log, offset, cycle, i, tail_cycle,
+					tail_block);
 			offset += BBSIZE;
 		}
-		error = xlog_bwrite(log, start_block, endcount, buffer);
+		error = xlog_bwrite(log, balign, stop - balign, buffer);
 		if (error)
 			break;
-		start_block += endcount;
-		j = 0;
+		start_block = stop;
 	}
 
-out_free_buffer:
 	kvfree(buffer);
 	return error;
 }

-- 
2.43.0


