Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797899156;
	b=4RQFi+HdXeEdhLmv1JNXJdGlaILzFmrpNwRjmPv7LHL7JxnrM4MLM836bOK3XHNj+uIy
	 nNkoG+MFNrtvZN0RgfVPiL8rnu4buaWOaKojhXaQvoiifdqQ82ZsXQWcThFMYFIHYtf4V
	 a1eyOp6JdKIX/e4SP8BWL96nLVCwkF0DGaoVzHbFqBPk6VwhNR5bG5oZupareRT01QaNt
	 khthvClAoI4XMrc6f24VVM6NlKN2a8NEek0oTSOLTiITTDY0I5Mfr6gEDwAbpqSBk6w3H
	 bOrt1J2YbvmedlLZt1s9aFSBqY3T5WTC8uPCrK6Q7hTB5IsqKl6OZ7VoIjST5fh71pQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797899156;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=99/LqlV9aDuSFs4qRyNxzqNFn0iySInOakSEhfI+Hb8=;
	b=cP2dfgjGMwHH0znmeMGj+65/STXhfYa2WkZA9vdgImIl6KjlpEE9rwF4uqUsVzumzbyD
	 eyggj0XCbZVrfJDFyjLbB/Hqx0OziKGdPLJwhohGw0hjCf3ZNbwsmhFe8NLAAxYGkutQf
	 1uQh2Oja87ZB0a2rlAfPZOoxTVU6WQ8XHS9bxFLr3nrsqykrRx24RUeITv85fhOYl22Cn
	 SRZbiK9xOz0ZW5A7v0ADbeqB362ks4HBYm8RyBGnn9K2Vni8gDCP4sKrd+hAwB/qoytgu
	 vkphpQQzNr9CdJbM4ExUtvXaBJdkB/fn+wsx+kTGAaRnRraM3wvNMGamcm8lhzdBVHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CYjkRWZ2;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB05E606A339;
	Tue, 22 Dec 2026 00:25:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CYjkRWZ2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797899156;
	b=cc1WXx9ivlePZ7suYBh1qUw3p7IcJikR8849PQilMZqEckwJ+GRuffDCGXy5p3x4oOC5
	 OdUlSyF+vtjsgfOznC2k49/TJjGDlwP4v0qNpcEsTz+saOgyvuClOH0MGWRh3ldIQUWVm
	 zUSndt/lwMrMBpyc5yZBK6tCDnvsWY/HwoHgzvwmJfpqH2Bd/GwXtPGqgC325iE7Rf18M
	 uOn/jSbwNfSK8jh81bA/Wp5It5geK3XnK+4qp3NmDBe1bXoTZUPTbTgvcOij880O7ecH1
	 ODzG8qi3LBGSP5aUadGoLOSPeWf7jSb6giCFtKDHmX+7QUvdsCx1YiYXFxD+GfP2mfg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797899156;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=99/LqlV9aDuSFs4qRyNxzqNFn0iySInOakSEhfI+Hb8=;
	b=1Ony5hU46tGXEJwkJamfFRkJMbaD2PskLJ8zpAQMubqQDIRKtdEx6bQpz/hYFl5kE3OI
	 80QRqR3KbXKkCEqt3K1BlYKZ+CqfRT5YKmZTzW51cMSuaS3upvqmK4wgTwnVEQyUgbv8u
	 yEzuxg2OQRg0a053s9PmcMxp0+/Nr7C6GvT9uj2GVJhwDtfur+/ZG0q0gt+8wM8AiOYzw
	 O2358XRnCWLJgqo+bMfCtfX0B8oUqd3X7a2Ma+/L+ivUar+zLpzyNESuJ+8fSbVM0kDwy
	 QF8E8536FszKPRLi6N2y7eRl5k6j3lq8fCZacYWauk+KxyZ41Hp7C57CAyvLMbhmO8g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 14B781F000DB;
	Tue, 22 Dec 2026 00:25:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797899156;
	bh=99/LqlV9aDuSFs4qRyNxzqNFn0iySInOakSEhfI+Hb8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CYjkRWZ2y+fU68vWgYHsUVuAj6Z0uHuNZg0cceruFE6Mbgw+lJ7Yl+KDe1GI4e0g/
	 vwVB+VRA+h6MWyFe0WjY36+pjha55MxA73YVxVlWtTS9zCq7TTSfDpMXmiOv+fP9nm
	 YUHo4qADLFpJWVDdaT5+IzRRcdjusbYt0fjsZMFcwKdMXdcpQRx57qbcQ4Jbvh607n
	 NIpNxefG0UTzp0GcTn6dJ291jL4X5Lw4relYd+uClOcRZp/QMLSHUfpuH2/YeYwJKl
	 Um4/qxi3H0h2qW++yRHwPfYG1mm5HG6GAn2cEMoI6wEKjvd/rMHPNv6SIjE6mYui9C
	 Dx2wOddcpAO7w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 99FD656558;
	Tue, 22 Dec 2026 00:25:55 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 01:25:50 +0100
Subject: [PATCH v13 01/22] iomap: punch out a run of clean blocks in one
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
Message-Id: <20261222-b4-ntfs-delalloc-fixes-v13-1-6c1c5ef47a43@proton.me>
References: <20261222-b4-ntfs-delalloc-fixes-v13-0-6c1c5ef47a43@proton.me>
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v13-0-6c1c5ef47a43@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5154;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=vboP4PDhmabNVmFrXHKdskrybui+Kr839b90FYWaPHo=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzNw/3Zz24xVa38PfvQmi2CjGJXO+TX7D2zL29jirXLi
 fkHtjNt7yhlYRDjYpAVU2Tp+H8jxCfk26dlcVp9MHNYmUCGMHBxCsBEHr1l+B8SvPDZi8juuUcK
 hbduWMOb2x71s5vvvyL7jtC4jf2TVisx/Hc8uqXt1WxXlr0BfRdWsoSzcn+K1o60Cn3TmcNybeX
 +32wA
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
 fs/iomap/buffered-io.c | 68 +++++++++++++++++++++++++++++---------------------
 1 file changed, 39 insertions(+), 29 deletions(-)

diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
index 25915c0f5e1..35969318a57 100644
--- a/fs/iomap/buffered-io.c
+++ b/fs/iomap/buffered-io.c
@@ -1350,33 +1350,41 @@ int iomap_fsverity_write(struct file *file, loff_t pos, size_t length,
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
+	loff_t last_byte = min_t(loff_t, end_byte - 1,
+				 folio_next_pos(folio) - 1);
+	unsigned int start_blk = offset_in_folio(folio, start_byte) >> blkbits;
+	unsigned int last_blk = offset_in_folio(folio, last_byte) >> blkbits;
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
+		/* u64: the last folio of a file can end at 2^63 */
+		*punch_start_byte = min_t(u64, last_byte + 1,
+				(u64)folio_pos(folio) +
+				((u64)start_blk << blkbits));
 	}
 }
 
@@ -1387,16 +1395,18 @@ static void iomap_write_delalloc_punch(struct inode *inode, struct folio *folio,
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


