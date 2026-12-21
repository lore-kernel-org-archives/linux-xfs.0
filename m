Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797841234;
	b=E2RaAeowqbknvJbNWjR1UYS5knUxLUDsllSKVWpc8vEovh2WiHfVz7AU2fvanKZtjbUk
	 1nflMSuOrYmdYNeFK6i7mqHHEpfjBetk1NYDt7I1/CRawqJOBe0JlFGAsVe+xu3d+vV1S
	 MCaaiQya0AolosOqR/unypoJ+mk8g172yb5pwlFbWGzKq61cyx0KrxQMcaocBya8LVxYe
	 AYLx/A2XRSC+rshAR7zh14QumlgLfJKz6GDZT2um+AIXlMdIqWZVTf/it42sgyA/IEs4N
	 nz2Ln0oV7zyhSCyjNqgDRhqBHUth7iznGEoPnQsg5N6pfLiclDVAeGW8Lsf8Bjdfp3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841234;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BLNi+CANavOVVaWFFkM1N+GU6Y9dSCzDb99bhXqxUDE=;
	b=0/7ZMFFt/e4firckyUxTCU06MIQUuIR/1BzBSb5iPkqZIQPyxnhP1rHYiwNIiPyRdmSr
	 YEpf55NI8fs7fZpev/C1py16HHXX8/OpBEK/i3/v3+Tv23g4E55K4RLJMNaNGWaZwPkkU
	 W41VmTDb57XA1q7ChNIqmmwutQEUZZPiAdqMLuQa5YdT3sffaAwFOBpwqQ6qbgE2BW9AS
	 jZH8BBlfzn46rEmRvwiJOc01ojIhBGh2A49+a5vwN3v5V32bZ/S1RmrsXBAaNfv3LgRom
	 g/QYlfSkoXV9gsiH7ARuasko8gv/PvCblxyXGk4lO0my+8GIHBdTT49JM1R5f7VFUiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W68DeWWC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F403606A337;
	Mon, 21 Dec 2026 08:20:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W68DeWWC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797841233;
	b=r+2+qRaNhEl3su0YZaArCJxXcBGWiYsSdAhbnHARua/oyMJLPwdsRgWTPLjSdQf1q2vH
	 dJnMqoZmfgfKRPS8fn/wZVPcMa51uD8shzu8lddh2pxulKvUrndvJVCwAe5RuGR6DhIZz
	 jYQIiBzC/ovKxIJRBkaIwYqKYqnyDMP60MeQsRG6IE1WOKWuq3y5WaBCks23+lfySjjej
	 4nY+blEh4oB0exou1Xy1T/5vwpP+/7RMFmIBpE1ZMN7Hiz2D9mYOlXW2AZ5nMUDa6Z+cl
	 rs6D+z2GKjTaHyNhQqA6TwSJWFsUpdORN2i2de8fM60D/0uB8gjfSF6rA25JSRwcnHA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797841233;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=BLNi+CANavOVVaWFFkM1N+GU6Y9dSCzDb99bhXqxUDE=;
	b=wHj4ALeRbMARAac0KyiV7oPCkF2D64uCxnsMmyTeTef7jTXr563hrBdWP1wRFyYaf7og
	 HkPgh7zzhCXefTB+tHgDAKETkOHuI+vrmbjFeDIcmESUNQc7HG4mv7wSGN9a+o1EO6MxC
	 V6uakRVP940mkfPYmsnQEf3XgdbI8eXru2GdMW050BAVOGqGtHkA2wDXoDzVEJUkrkQFF
	 F+S2mIQdm+93158rUdweww7HFRrE8cu+FxTFCqaOgG0IzsyuvWPGrJq31OxoyKts1C9yS
	 w883o3zCgnUjwoH7Df3Mu+G7X+BGT9lyixSdKFaPT2WvFl93RLbwuNp+teAOtqdzr8A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4A91C1F000DD;
	Mon, 21 Dec 2026 08:20:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797841233;
	bh=BLNi+CANavOVVaWFFkM1N+GU6Y9dSCzDb99bhXqxUDE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=W68DeWWCN44dvCJfXMmXuWAcDvtfZZae6PhsyEx2qqLQ1sigmcAvaX07zdfrfRUpB
	 Jd+BWQ1eaNDQCW6C1PA+bYeT3MNrjEv4w5GQgJ9utjOmv7/gZWZySvj1/RyIxGzc/f
	 TC4GvG5aIiPIxcSOZLlC3KE4DstEb/XobbjDTFuOq9wn8ogcsDCrUKIMojkLyG/JrN
	 3BeuAZrt/vPBeX9PyfdCq3LLbD5j6ENWrd28+XqFN+pEUy7ecLBimCjBz0RWiSrBEE
	 lhMclB32WTXuDCgKB9YicbtPqdLI9EsPOI/8hHn3JotT2Tz7WDwNrkVtUWf4bGfJLK
	 HRVHxBmPI+7xg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CAE3B560B3;
	Mon, 21 Dec 2026 08:20:31 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 09:20:27 +0100
Subject: [PATCH v12 01/21] iomap: punch out a run of clean blocks in one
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
Message-Id: <20261221-b4-ntfs-delalloc-fixes-v12-1-a08e6c1855ee@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v12-0-a08e6c1855ee@proton.me>
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v12-0-a08e6c1855ee@proton.me>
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
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyNh97xLoU5vQq8f9cGewZdW/NZWn9FS+brubc+afk9M
 hbS+qbTUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgIksesjwk1E9Y6nf/1KLBO95
 LwU1M31urjm/Ltoms3gV59Jz3FNPT2dkmHxA7NQl248ifp9+/ljtNHtOo9uT2F0V0cL3Wlmbyur
 NeAA=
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


