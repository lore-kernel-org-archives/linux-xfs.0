Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797026566;
	b=yjEHTuuz233ylXHgnrfptdaLsyjGaQPbAnMyNxH7qwaiyDimNN/ZEhMB+m+Rf/bY0fex
	 Sr4wuhek2ig83uOx7kGfB5zORrn/bnR1ih99N7+ShgbVqwhZO7vDJFvledC2ttMng+WWg
	 lkrJscrSk71tGp1XOZCrjqclxDMETksz2JWrBpADTcI3bMXgmgkgr5Di155YCWNKW7tt/
	 YPfhZEXx/q1/lWjkPNnYV21vbqSsqvTfv0gwWNqMr1wD+oOjJ3gCciHzYIMXWVmVCObYQ
	 mN1mbcleWmbt5+GxheIAwzc2t2QsvcldWpKG1DdT3oMpRnqx4cGS1RK4X/Wp691Zsdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026566;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BLNi+CANavOVVaWFFkM1N+GU6Y9dSCzDb99bhXqxUDE=;
	b=Qae/J7s98002HtyyihlG6z4X3AZxUrKa5PDjKVr0dlhM3jVSZZz15lL35SWMXER9gqlJ
	 f9EtdLYiJzihb/Gs2WPs6eDtUkHBijUHPTrVJN6rb1nPIlcAufk008b+DvrFb30ZCcTSN
	 ei2R7LyjJ2SnVvJ+OOQ+6b3SebwAIRulPl0fcFmojjX+2gBD6tTuf2Yo3pKvI4X99zx7f
	 jcRt2fnAe12/gw34/b59D3Mi4AcK5j+WRDkJucT6UkdVmruXtuKJzJyyxscyQ93DOjBR9
	 EdLzpu5hCjxilCDdvwcR9oIdDQYfjmcHrrtNFdk6oS33xyia/2f3fHr1uInF/q2ajww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FVA8wn3j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2800606A31A;
	Fri, 11 Dec 2026 22:02:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FVA8wn3j
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797026566;
	b=0ZiECVIeVRoU2KfCzKUuqP0mugAJ3uA0Ua+ti14e6qB00Unv+H0+6xCCeQpMeQj8AKLC
	 cVaBr2wrFXYJr9xxwbCIF3bMHOb8tRpOezetSTZ9tLxy5p0sIaCBd3pUm7rTSDAyQLtW5
	 Vvuy8EnB1ON9RQyI3rw1SFQMGs0qPYNomt0a1ywZsrgngLiTozxnCtl6zGT66QrEzJsbe
	 fkmL0dMqyz319ouWdrzogsrwHP18l2UdGmi7G7Iv8SmTMNQQsxmQUMAL/lawXhKpuufv9
	 adMZnGBEZuS/P5ytAh5FSiPANChly3Mq/yjTSPdJ5aArFvkIS5NAPESzL5xrqM4EZ8Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797026566;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BLNi+CANavOVVaWFFkM1N+GU6Y9dSCzDb99bhXqxUDE=;
	b=qLZaA4CJ0U2NPNiXCnnkJ9N0wVgFH4MKokHJxDAozlF3iPUWJfpGKsOQCLggXWkSBhi9
	 m9FmF48UtQ5yMKNcdlFmEnbHxYdHuK6UHrIeMm53priMLg/8R1IhLLRMkCdwNDdd8CvN2
	 xYoE546LcwShRW9xaD6jKKSic3luZHYRVsLlA9vUzQ+vln1YUQiukL71AXYYCnNpTU6Es
	 WZGdPhPVDAuysUXW79V4krTdBfI3ASHbhKI8V/zUfuQrfnWnN/YMacOLSw0rDspsVTVJF
	 ZyCKlPoqkqAtlFVqDhggANjz+TwJ7YxXz+3LhHXLrfcO4qnSK9i7YuSECtOivf0vaJg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C24151F01564;
	Fri, 11 Dec 2026 22:02:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797026566;
	bh=BLNi+CANavOVVaWFFkM1N+GU6Y9dSCzDb99bhXqxUDE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FVA8wn3jN8HBW11cAjcVSTtYUkX1EJnlZZxRlTESvOppfrAbSPQ3V5DLdvSr9ldGn
	 9UxWSbrmvVM66O0Q5uAbgZJWG2axRl3q+TUl7INmj63Znw0uPV4TVeplG1tViA1odb
	 hZFB9j/2xgIgokR7TXc3avG/iE2RY0rcAdila3pac/g7NSJsUdTIKPBN7DNFQAho38
	 NfW0fb3wS7+UK2WsBK9DHMgJvVG6bLG2dCS9bNcv/eGgKJ6l8fj0QwM8fXqsItO/bg
	 bzNsReGA3cirzLrL/z82NyLdZu2xSJ9K/LfSn+OI9AJCTbzVD9TBiqHME4vsJczmPZ
	 gItwnqsmZc8Vg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 52A1252AE5;
	Fri, 11 Dec 2026 22:02:45 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Fri, 11 Dec 2026 23:02:40 +0100
Subject: [PATCH v9 01/18] iomap: punch out a run of clean blocks in one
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
Message-Id: <20261211-b4-ntfs-delalloc-fixes-v9-1-989a44664d2d@proton.me>
References: <20261211-b4-ntfs-delalloc-fixes-v9-0-989a44664d2d@proton.me>
In-Reply-To: <20261211-b4-ntfs-delalloc-fixes-v9-0-989a44664d2d@proton.me>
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
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyZYkYnZucl0z0P71jueODQB//Li4qnvfB5mLu+4H1f+
 0Nex1bTjlIWBjEuBlkxRZaO/zdCfEK+fVoWp9UHM4eVCWQIAxenAEzElZHhf6JdA8/fHV4iDgYJ
 SX2ljEsU3kXOefv8sJQo9/WOQ0V6Dgy/mGSnLFDVfR/9KlPh9QEp15msl5qevl0TEBIwc90Xhg9
 9fAA=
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


