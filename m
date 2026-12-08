Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796692960;
	b=n2QdBhLnJj2dZalbF6ZUd6Rzq1URYDMQ21jdISrlD3XSHR7ZaaUsP76qoSQLbz5izOAx
	 JBz/Fu8JGPvElFuXcahshaKv3iJl1o0USVePlP7/xtMV1AzinxhfiBwR6yvP54FoKq7CI
	 1xO0bPWX/Hz6s9Yqe2z7e5/dt7St4doH1cH9pEIeSHEGykUjUTxipNpcVdKSbofoOmnpp
	 eBky8Vu0M20LFljWYft6Gt+DWfxZUuts6Jl/XGSylrwzmQICSyWsewSlZXS457bnDXQgR
	 c+NCSgaYD82HMKFz7WOAndUAEkn0XuAz4mw0UgRS/X2/TToF581Hi4q+RcSlJZ00R6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692960;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7n+cpJgmr52XVkeHRt25rTSfFYfi1nKlTWZc/sd2dys=;
	b=AT5LZFTqnD48JbYCDoXBmUvhmP4keNfwnrnG1J699+wvloluB3NKZu83eGklWmCpQqfM
	 0bczdFuw7e612vu443IzPUz6kAKMf57Ct000qlXJn1aNJCxB8V/Mr267sdXk9/5aFIko3
	 lVxYbirY8a5GYAvUmQ0ZAf9IXCyzSP+kOvqI+qrI7KbUivUOM+BZV6EqCSMp4Ve36RYzb
	 2U1eevul5nalZqAbUhKavf5tHFTgi57gnc5RdyxRl+FSrWVH/yvx71kUQpXuDrQYBuR41
	 HwCF904FtYhkRu7lPAt7DG6GZ+PF2te+9TyyEDpEhoIaggbYMoLLNRz4vZWuLhCZxaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XViR4p1C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA55606A333;
	Tue,  8 Dec 2026 01:22:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XViR4p1C
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796692960;
	b=LR4H8aYGc3d0ZXv71hjzLpIRfXb7fWrR9ur8+C0bGTtxD1PZWkHzdRb7jdi0M6t83+pH
	 sS7/64Jjn5vseGpD7q/Sl2Sma30CkWHx4DXO3dl6srCsbmfzQj0+JV1bV4ofJszF4LM/5
	 B2oGfzmyV7aB8jqRPHvLz4DfRmdtluYcTgAVTUCP1Yp3kht4ixgl0e4uh0+cIHpC5yyFc
	 lXXsde5V/2XzctgKpCIKE2vhYbY1VWhzfGVDircQ2jNLNuzugRm703hmFKAiCNVxPSwCc
	 FGdDXNG/jK1ccvqVVk9DJNNdys2Ew3GNlBrsvGFXBm8vDxYDDwPnthitVobaQU4Gylw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796692960;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7n+cpJgmr52XVkeHRt25rTSfFYfi1nKlTWZc/sd2dys=;
	b=XKOA5tdm6r5YXYVjCBXfQiLjPAX8wdHuXocMUFFSBAJsw6WPt+kmd0+Roid2oSdnQvMg
	 mHblTvb4yOP3xrU5e6ocUm4Y2m2n78pg1+NH+uZLRLmr+v3b7FTgZ2dgdOPC4ebsNXum+
	 aoHEOjbbrkgnQP39UM1A+IcAz0DUsxf/4VQAXsEFew1QoVQWi+x2XHVbOBuzkuChT1t+a
	 XhO3bs7B1q84TQ1UIC3kJNNFnUSbkBOoyieVSpoH7Ea7pZkLel79Pm64aafRK2ZgaXQda
	 +M+l+p1MA8NGCuatZ6FyceHKWvmCtmqcJMyhsPTNifvl7kThj51ffUP29iO1P+HdWKw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BC1EE1F00936;
	Tue,  8 Dec 2026 01:22:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796692960;
	bh=7n+cpJgmr52XVkeHRt25rTSfFYfi1nKlTWZc/sd2dys=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XViR4p1Cbp2PEBbATWppuRniGIYyixl+TNvx+wQYWWSFcaYXc7dyEoaN28UTFdCCP
	 ZH4daMxTrory5DVXrd6d0Dq3R9kmrJuf7lWGWyeT55AxCXebE4SwdQc0FXeZQKUaQ8
	 kZ808W634LvPSRu0R4hDEsFzn53hKBSKLsjx0hgA5CCp3HijK5tGmoUOy6BZs/suis
	 u3EhDx+XFkoHL+YrkY2PnPrPVXAb8QURyjZL/IVS2bB2Mlacvh6183GJ6+3egU9lBg
	 DQs2WY4DgDQz2dKCJtDLzgO5B2JMHnWvILiGyG0soMcEPQVZAJaNv8kXj97OIb74Dp
	 oNr6v9kf2d4pA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 488F35100B;
	Tue,  8 Dec 2026 01:22:39 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 08 Dec 2026 02:22:35 +0100
Subject: [PATCH v6 01/16] iomap: punch out a run of clean blocks in one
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
Message-Id: <20261208-b4-ntfs-delalloc-fixes-v6-1-90dd30989711@proton.me>
References: <20261208-b4-ntfs-delalloc-fixes-v6-0-90dd30989711@proton.me>
In-Reply-To: <20261208-b4-ntfs-delalloc-fixes-v6-0-90dd30989711@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5635;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=RLd9C47UmrEAaZQXgqmLQtXmBy2QHvCopuakJqOT77c=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzx6NuJ3IX3p9zt2f/zzhGbJJWdlq2djwQO7qq4PafXY
 69AjZd+RykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTACYikMPI8EDY6UJto2mY5v/K
 zhn70m9FBbzVuFwzT2Gmy+SKjfoe1owMDy+bmM5SD9WXzjpyU+NB5uL+dZ6B/VwH9i9L2pETvY+
 dDQA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

iomap_write_delalloc_ifs_punch() calls ->punch() once for every clean
block of a dirty folio.  A file system that reserves delayed allocation
space in units larger than a block can release a unit only when one call
covers it whole.  ntfs reserves whole clusters and uses 512 byte blocks,
so with 1 KiB clusters a buffered write into a hole that fails after
zeroing the first cluster of a 4 KiB folio leaves the other three
clusters of that folio reserved, and writeback later allocates them.

Pass each range of contiguous clean blocks to ->punch() in one call.
The clean blocks at the start of a dirty folio join the range that ends
there, and the clean blocks at the end of the part of the folio being
scanned are left to the next punch, which also covers what follows
them: the next folio, the gap to the next cached data, or the range past
the end of the scan.  Otherwise a clean 1 KiB cluster that straddles the
end of the scan, which stops at the block that holds EOF, still goes to
->punch() in two parts and stays reserved.  The blocks left over are
punched after their folio is unlocked, as the range past the end of the
scan always was.  XFS and ext4 punch any range they are given, so for
them this only means fewer calls.

"ntfs: punch out the delalloc reservation of a failed buffered write"
later in this series needs this, so it goes to stable with it.

Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/iomap/buffered-io.c | 82 +++++++++++++++++++++++++-------------------------
 1 file changed, 41 insertions(+), 41 deletions(-)

diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
index 25915c0f5e1..2b9bcff7ce4 100644
--- a/fs/iomap/buffered-io.c
+++ b/fs/iomap/buffered-io.c
@@ -1350,58 +1350,58 @@ int iomap_fsverity_write(struct file *file, loff_t pos, size_t length,
 }
 EXPORT_SYMBOL_GPL(iomap_fsverity_write);
 
-static void iomap_write_delalloc_ifs_punch(struct inode *inode,
-		struct folio *folio, loff_t start_byte, loff_t end_byte,
-		struct iomap *iomap, iomap_punch_t punch)
-{
-	unsigned int first_blk, last_blk;
-	loff_t last_byte;
-	u8 blkbits = inode->i_blkbits;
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
-	}
-}
-
 static void iomap_write_delalloc_punch(struct inode *inode, struct folio *folio,
 		loff_t *punch_start_byte, loff_t start_byte, loff_t end_byte,
 		struct iomap *iomap, iomap_punch_t punch)
 {
+	loff_t range_end = min_t(loff_t, end_byte, folio_next_pos(folio));
+	unsigned int first_blk, last_blk, blk;
+	u8 blkbits = inode->i_blkbits;
+
 	if (!folio_test_dirty(folio))
 		return;
 
-	/* if dirty, punch up to offset */
-	if (start_byte > *punch_start_byte) {
-		punch(inode, *punch_start_byte, start_byte - *punch_start_byte,
-				iomap);
+	/* Without per-block state the whole folio is dirty. */
+	if (!folio->private) {
+		/* if dirty, punch up to offset */
+		if (start_byte > *punch_start_byte)
+			punch(inode, *punch_start_byte,
+			      start_byte - *punch_start_byte, iomap);
+		/*
+		 * Make sure the next punch start is correctly bound to
+		 * the end of this data range, not the end of the folio.
+		 */
+		*punch_start_byte = range_end;
+		return;
 	}
 
-	/* Punch non-dirty blocks within folio */
-	iomap_write_delalloc_ifs_punch(inode, folio, start_byte, end_byte,
-			iomap, punch);
-
 	/*
-	 * Make sure the next punch start is correctly bound to
-	 * the end of this data range, not the end of the folio.
+	 * When we have per-block dirty tracking, there can be blocks within a
+	 * folio which are marked uptodate but not dirty.  In that case it is
+	 * necessary to punch out such blocks to avoid leaking any delalloc
+	 * blocks.
+	 *
+	 * A file system that reserves space in units larger than a block can
+	 * only release a unit that one ->punch() call covers whole, so pass
+	 * every clean range in one call: the clean blocks before the first
+	 * dirty block join the range that ends at start_byte, and clean blocks
+	 * at the end of the range are not punched here but left to the next
+	 * punch, which also covers what follows them.  The next punch start
+	 * stays bound to the end of this data range, not the end of the folio.
 	 */
-	*punch_start_byte = min_t(loff_t, end_byte, folio_next_pos(folio));
+	first_blk = offset_in_folio(folio, start_byte) >> blkbits;
+	last_blk = offset_in_folio(folio, range_end - 1) >> blkbits;
+	while ((blk = ifs_next_dirty_block(folio, first_blk, last_blk)) <=
+	       last_blk) {
+		loff_t pos = folio_pos(folio) + ((loff_t)blk << blkbits);
+
+		if (pos > *punch_start_byte)
+			punch(inode, *punch_start_byte,
+			      pos - *punch_start_byte, iomap);
+		first_blk = ifs_next_clean_block(folio, blk + 1, last_blk);
+		*punch_start_byte = min_t(loff_t, range_end, folio_pos(folio) +
+					  ((loff_t)first_blk << blkbits));
+	}
 }
 
 /*

-- 
2.56.1


