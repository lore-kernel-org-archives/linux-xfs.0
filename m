Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797957632;
	b=d9fL0YYPZiaqd5Sa9Jj93bCmrbWR0aLut57XytRJQItm0uMQz/LztXuMN/xNha/k/Yk7
	 7JKr89vmT2Y1nMMqtfSgRt7u9bivpygoQzmxHFLRao16JGPVVddBOwQJmNw8zJQrsGlUb
	 e26oTIkQ1E0638kFj+04pWv7hy8EllLwTxw8TuOZP/Wa4XVUD7doFarQEnu74nqXh7MuH
	 /hWlcO16/CY890t19c/iuxFCDK5iADp3CMLp0Hjq/dp+JcyJETWY1Yo2/Nm1JKIJX4jKF
	 a6DKnuVIbSa9DaZCBqwY3wIzm5iYE7tnfcbJuDqIhwCVpWHZOliHhz3WMpRj5OoeleQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957632;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=99/LqlV9aDuSFs4qRyNxzqNFn0iySInOakSEhfI+Hb8=;
	b=1TuRGFsaFt1vNRbD/HN1iRwcE6LBkQhtJsjQ9bB9jiTriJ2cSGuaYjPfByhHCNQe8ptk
	 R8qxvbBk/B8d5CacvyExSeFtz5IXr/76AX00NKw5oCgCoVFh5+3Ks/TZET0XqO1/mVfth
	 SiHQFOrmakB0UYfBcur2IA/f4+uCi9b5LpUF4+CARlOXxagq8FLF+7TegRhMfd9JFyztP
	 33ZMaTnQSvGERgg0SP1VLiqTz/D3w7YVWPsrvtSqRxON80RBgt6AtODAJSkUC+yitA28E
	 XF2fb7ucNvnuwvpSZPgGS/evHCnGq9Rn7EcJS16RgZGfaPChN7t0m6wqr64/87rSIWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dEPj3m4x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C67606A686;
	Tue, 22 Dec 2026 16:40:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dEPj3m4x
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797957632;
	b=iR6NhMUHbLIlT9GIkuG39NwK1aT3sohWyGvrZHct8zmBmJwk4/kdD0brCNWhZL/790f7
	 1YZ+vWO10Fm0GzuRfm6MDdCijH+Umv2KuXODqJ4AJIuBpcsx79lmOPLXuL8p4mIMeCAbO
	 Uma/d+9P6todXwnCH9tmktGwO0Wh8oMis0POHJ0ByX9fZ7Vgh1i6O0jAGFjq7dxKr9qdJ
	 jk1htNKeq+BnGAloT9U+1ypKShwO9f4hE+q7YnML3biNhY4RZYsF+1yEMMmEEsJu74AqN
	 5UO4NH1NCAXk6udqfWllNnjwACPkb14+MhbYLzFKhgW8p+cbhc6I69WXtI7XuSn0hbw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797957632;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=99/LqlV9aDuSFs4qRyNxzqNFn0iySInOakSEhfI+Hb8=;
	b=WoSdyWU0dET5pVGW8hE7+ScYqOFktlH+brDcYvv7afVJCOLFgsHBryIZ2V+cY71wacxo
	 ZbnbYjdFA+QBkIh0NeDjc1J9mAwGoK4W0mwOOON1L6jnVTx2n0LS6NU+ii2eqWXTJus/k
	 /oUJ3yZcAMt8NGviI1rfFau9J+M6bdYiMrULXNfwkeqUMzTfBv7ZUK1b/JYEpJZp7eU10
	 HAbTqT9EKXzCiS3ZK9nSJV2FnT7n7jwTNEWfJh/TiT6B07VW4i/KaUK3Pu2Opgc5BrPcg
	 Usdm6P7oB3EI2Y9Tazvzn/iKUujljcoVPUrF3OuX+AILhoPkG9CGrV+F0avlGtKhIEQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AECDB1F000DD;
	Tue, 22 Dec 2026 16:40:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957632;
	bh=99/LqlV9aDuSFs4qRyNxzqNFn0iySInOakSEhfI+Hb8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dEPj3m4xRrbNIuiACADSMdf7oLUTgOPYCzIhS50pl1pfktIMZrx8LOJ3J8dyOjb43
	 tXYlTtu06xgLzhJiYlGQjCLRq1AlpwuE2Z+Si8OnIoH4o9Llac8AhEuyb/P3uYkjZu
	 ArKnIYQtaMAfFDmxJE6NHJc4VEokv4klT22pAkYOBSlY9NwyoC30Iqvvp73hZTRSon
	 LZx2Mq+0jpr4ajPTAphQx2IxB0GyexwzLRhU77e9YzQwDVUzp+jeYA5TAMtKBo5yBW
	 ti2BSKqWsN67hOKOAfplIenrKVNe/hdnNeNmnYv7FxUxaazrkpgfODZ5G2/pUIVFoR
	 St9TfOem2iQrQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 363495692E;
	Tue, 22 Dec 2026 16:40:31 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 17:40:26 +0100
Subject: [PATCH v14 01/23] iomap: punch out a run of clean blocks in one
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
Message-Id: <20261222-b4-ntfs-delalloc-fixes-v14-1-bd44bfa84fa7@proton.me>
References: <20261222-b4-ntfs-delalloc-fixes-v14-0-bd44bfa84fa7@proton.me>
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v14-0-bd44bfa84fa7@proton.me>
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
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyt5b+4jacmGrFM/Vj1Kq8yqHDPms/GTWY3WHg8TtTF9
 jCvfhjdUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgIlo/GBkuJDAvW1Lj/+eOScO
 TXWtzz27+X1s3APJyttaK1RLz+1rkmdkeNSd9G7rBle2Za823mSfvqpvlfVV5u43ZxUjHwU9fXj
 bkwEA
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


