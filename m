Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796978096;
	b=l4DiJyhtPYLGZkrfEt28YTqKQeO2HUlUGR+5FEWgZ2kLHGlhNSmds9Z6rmiah/5kE3wC
	 cfp/Rn4ka3zM2VzFQzGUdRASXcshHKvfxYsC2n0W3zLnhi+gK2pa216DuX9KScHKP4VnH
	 sdAJGBsvU5fny2D9x2l6SJX5A0gsKPQWiTRN8RApKBuMnyJpVkiqS5YNjtgWORqwG0Icp
	 YBVGzhV4XB58yuCC4yIp2Kmc7ZEl8E0pLDyYqM3ZpMO8PHBpiMOoSBFyMAs7ddnaXmQKX
	 WrbF/GyF6+cz5xkliL+ldgyB22oJCK9KUIeP8rPNtSwvXiWz9QgHi5BaVglWkkDWD+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978096;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BLNi+CANavOVVaWFFkM1N+GU6Y9dSCzDb99bhXqxUDE=;
	b=nzxptg2rxrsKMD4kBY5dHZlQxIMzWAd4sGAyDF0lnantpEiJnx3GDC9MZWuRKREB8v2N
	 tsCbP17Y354N3gabJAeYPfVEGIrH+MhIAwNv20HGHKFcwP0NGz6s3k+3/XlOpjjeOiqq2
	 F9vu+AzpdjH9r5TZ+C4h6M8VclwNgl46SZBMLmsjFPubIWiKxlQqQSraZmh0XNG1AHfF7
	 nWsVNZvGiOEaBVakIV3eXltGicV/PtxozXmxd6q+iT+AeT/4BrAfJ3nfNQETQHxtOytpZ
	 T+Yz9+MgR/KzZURUOzz+GXSnm0FFJWYFA9GaBfbRWN9HWFmyLkuHxdBHl3Jl1MV4BYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mDdicCNx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D408F606A686;
	Fri, 11 Dec 2026 08:34:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mDdicCNx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796978096;
	b=ew9X0pK1eNGKu8bzy8JwVRxvrTr+rnTflTtA8ZPwrzTxurOSb/Q3x+ynrS951r2KDRJh
	 6GUL4pD/y1Ua8BB/DXS8rRMg2D1tkl1alR0KRJd0Vpudfw9uKXsLD0M0Am9CjWKyVJinv
	 Rk5JaFgN8B84qurvPE57FgeQFRvXWOmMJJzq3yXxCVG7EHlHI3WH+RekU4Q4yPzK+b8T6
	 J5s65TkcSl/83sSfL/m1RKFF2gDTFFycLECr7Yyy39ZXRdmgI1AmCcNtCWqOhxJoO09cb
	 BMTpXdnY/60dE6jegAQS/DsJuap3FrUBuJkJ1GkEYzti8Lz5zjl3SDjrJhe4dBjG9dw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796978096;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BLNi+CANavOVVaWFFkM1N+GU6Y9dSCzDb99bhXqxUDE=;
	b=DgY48YCiBJ2lfxiFHb1mcAVyNGN91ifJJDB0YnK2XMm+Z6l4fHxqLy7vSc3yXd5jrhgF
	 Lfxt4OBhUXUyX6LQPPorgDqkj2R4us8utDELMKBK+9YBe76uIg0/RW3tbtKao2CsYk1hM
	 Chbg9cHvlyLuu0Dsw7r31omzTbKlvr4WFfjEksRLgnkkIDb453v5UdWbb8WxmLNeBBat3
	 eLun8tfHZdZDgfWDy5Sg3DhtLw2p1BTJqCZJm4+dZBY9hyEdorITUxLBeRFHhVtajq9hW
	 1qfYiwgJW4gTw2muv42pv8zFflfrrPlc7hYLChw1vVVrxXW7Ck09jnM5oNq/KwNMdNw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F10AD1F00A04;
	Fri, 11 Dec 2026 08:34:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796978096;
	bh=BLNi+CANavOVVaWFFkM1N+GU6Y9dSCzDb99bhXqxUDE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mDdicCNxcvjsYz08wX+te11z3Zcr2OXOJ22NLCqkgdzjcLa8Mz0vFaEo5pgcU48cx
	 AtJGAibqo6sn8/j/6SwqBauO9A+ecf6qyt8So17mheq9teA94oAxaRKLkOOfAayjHO
	 5+PagnglTw9dKBIS70QGVy3G1j3V6aY1D2kIDv2I0f4M07m1BoVluZB2O/j1upFVXX
	 oRDlG2PUkay6Qw3acFJSts1VK/0vf05dHLnp77bFSLrWtiLk3Yp9x6cs1dKdOTvZaW
	 +129v+kbrCpItqAMm0YyojydUBnbNT8CcfjFUl4x4BMDLFdmfhzJ0nGJLrVtflJyul
	 K6b5nHzedKqjQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 79F83526E2;
	Fri, 11 Dec 2026 08:34:55 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Fri, 11 Dec 2026 09:34:50 +0100
Subject: [PATCH v8 01/18] iomap: punch out a run of clean blocks in one
 call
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
Message-Id: <20261211-b4-ntfs-delalloc-fixes-v8-1-41e2bcd7b099@proton.me>
References: <20261211-b4-ntfs-delalloc-fixes-v8-0-41e2bcd7b099@proton.me>
In-Reply-To: <20261211-b4-ntfs-delalloc-fixes-v8-0-41e2bcd7b099@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5071;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=a+RVdRo1hOOK3aIHgDhrDcxtvPrSnUlh2dncQOEyVRY=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzprauOS+pNExHm8JwgqXazeUrrrTVmk/5tNrh0kEejM
 5j/5+s9HaUsDGJcDLJiiiwd/2+E+IR8+7QsTqsPZg4rE8gQBi5OAZhI6WtGhjM5aQGnBZN2iLK9
 k717+2r0lJX9tzk5a3qT9nwJ/DFxggUjwyM96WmGqQXL2uJ3L/ywy2wfY91q39pbev9Mvn8UuHa
 9lQkA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

iomap_write_delalloc_ifs_punch() calls ->punch() once for every clean
block of a dirty folio. A file system that reserves delayed allocation
space in units larger than a block can release a unit only when one call
covers it whole. ntfs reserves whole clusters and uses 512 byte blocks,
so with 1 KiB clusters a buffered write into a hole that fails after
zeroing the first cluster of a 4 KiB folio leaves the other three
clusters of that folio reserved, and writeback later allocates them.

Pass each range of contiguous clean blocks to ->punch() in one call.
The clean blocks at the start of a dirty folio join the range that ends
there, and the clean blocks at the end of the part of the folio being
scanned are left to the next punch, which also covers what follows
them: the next folio, the gap to the next cached data, or the range past
the end of the scan. Otherwise a clean 1 KiB cluster that straddles
the end of the scan, which stops at the block that holds EOF, still goes
to ->punch() in two parts and stays reserved. The blocks left over
are punched after their folio is unlocked, as the range past the end
of the scan always was. XFS and ext4 punch any range they are given,
so for them this only means fewer calls.

Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/iomap/buffered-io.c | 65 ++++++++++++++++++++++++++++----------------------
 1 file changed, 36 insertions(+), 29 deletions(-)

diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
index 25915c0f5e1..d847b807a4e 100644
--- a/fs/iomap/buffered-io.c
+++ b/fs/iomap/buffered-io.c
@@ -1350,33 +1350,38 @@ int iomap_fsverity_write(struct file *file, loff_t pos, size_t length,
 }
 EXPORT_SYMBOL_GPL(iomap_fsverity_write);
 
+/*
+ * When we have per-block dirty tracking, there can be blocks within a folio
+ * which are marked uptodate but not dirty.  In that case it is necessary to
+ * punch out such blocks to avoid leaking any delalloc blocks.
+ *
+ * A file system that reserves space in units larger than a block can only
+ * release a unit that one ->punch() call covers whole, so pass every clean
+ * range in one call: the clean blocks before the first dirty block join the
+ * range that ends at start_byte, and clean blocks at the end of the range are
+ * not punched here but left to the next punch, which also covers what follows
+ * them.
+ */
 static void iomap_write_delalloc_ifs_punch(struct inode *inode,
-		struct folio *folio, loff_t start_byte, loff_t end_byte,
-		struct iomap *iomap, iomap_punch_t punch)
+		struct folio *folio, loff_t *punch_start_byte, loff_t start_byte,
+		loff_t end_byte, struct iomap *iomap, iomap_punch_t punch)
 {
-	unsigned int first_blk, last_blk;
-	loff_t last_byte;
 	u8 blkbits = inode->i_blkbits;
-	struct iomap_folio_state *ifs;
-
-	/*
-	 * When we have per-block dirty tracking, there can be
-	 * blocks within a folio which are marked uptodate
-	 * but not dirty. In that case it is necessary to punch
-	 * out such blocks to avoid leaking any delalloc blocks.
-	 */
-	ifs = folio->private;
-	if (!ifs)
-		return;
-
-	last_byte = min_t(loff_t, end_byte - 1, folio_next_pos(folio) - 1);
-	first_blk = offset_in_folio(folio, start_byte) >> blkbits;
-	last_blk = offset_in_folio(folio, last_byte) >> blkbits;
-	while ((first_blk = ifs_next_clean_block(folio, first_blk, last_blk))
-		       <= last_blk) {
-		punch(inode, folio_pos(folio) + (first_blk << blkbits),
-				1 << blkbits, iomap);
-		first_blk++;
+	loff_t range_end = min_t(loff_t, end_byte, folio_next_pos(folio));
+	unsigned int start_blk = offset_in_folio(folio, start_byte) >> blkbits;
+	unsigned int last_blk = offset_in_folio(folio, range_end - 1) >> blkbits;
+	unsigned int blk;
+
+	while ((blk = ifs_next_dirty_block(folio, start_blk, last_blk)) <=
+			last_blk) {
+		loff_t pos = folio_pos(folio) + ((loff_t)blk << blkbits);
+
+		if (pos > *punch_start_byte)
+			punch(inode, *punch_start_byte,
+			      pos - *punch_start_byte, iomap);
+		start_blk = ifs_next_clean_block(folio, blk + 1, last_blk);
+		*punch_start_byte = min(range_end, folio_pos(folio) +
+					  ((loff_t)start_blk << blkbits));
 	}
 }
 
@@ -1387,16 +1392,18 @@ static void iomap_write_delalloc_punch(struct inode *inode, struct folio *folio,
 	if (!folio_test_dirty(folio))
 		return;
 
-	/* if dirty, punch up to offset */
+	if (folio->private) {
+		iomap_write_delalloc_ifs_punch(inode, folio, punch_start_byte,
+				start_byte, end_byte, iomap, punch);
+		return;
+	}
+
+	/* Without per-block state the whole folio is dirty. */
 	if (start_byte > *punch_start_byte) {
 		punch(inode, *punch_start_byte, start_byte - *punch_start_byte,
 				iomap);
 	}
 
-	/* Punch non-dirty blocks within folio */
-	iomap_write_delalloc_ifs_punch(inode, folio, start_byte, end_byte,
-			iomap, punch);
-
 	/*
 	 * Make sure the next punch start is correctly bound to
 	 * the end of this data range, not the end of the folio.

-- 
2.56.1


