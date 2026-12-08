Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796756530;
	b=ndA+fmzn2PYTVXvyCepzql3esAwo987dNtsVtC5fWoMcFisWujAslbhccUC+pTPa9fea
	 nAHbmCtCjvTr8LDI3wFwk+tiJE56nHhs+8pGglOkTzt/ofuw3s2YfoejTvtJr2ykWZ0BG
	 hkAtEJ7SpNdhkbpLFciS4ta8/4OvR8EFR0Ct0l7XV2/CI8J0PQQ1Nd/fB7E0msVByrqsK
	 ZIqNeQ7Uq3i9lt5nac/dIHIkImoIihB7I4h5VxRb9x3F/N+q66DtL/JhCrBfT/1Pg3BD7
	 lMvkBLOz0xfiMc7oPuvIi8YfmVCcB8sP4kF2unr+FGPoIm/kC1n3IHuvq+lhJCbPlYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756530;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nW46OrbfChPKPS3Pu7UZgLPiZ2jb+kljBGEPGMORy/s=;
	b=337Nsw03ccjWPMiFg/xeaqKqq4YZ6XP1yQzN6cKpVL6Zsq81INZCLZ4h0cnejUfu6FuG
	 SIGmBoJLVxiSaJ2NR2jMZrx6VWUq1a+YW1i2u+AcOgzN7177bSSRTrh3ckKaTU3sxyy1Y
	 zorer+eV0jltW2oZwSq+e1bSu9G3BKdqwIjROer1Gl59n2mj6NpTr2JexcjXRIUD+PqmC
	 oPlZegoKVIa4BSr6umlBI28NhvOzgt5SSROMkJDSPVi6cv0xpB/XTXvaB6nybk2dqXn6S
	 Zg5pnj6QyKnn72wchp/z/jw6pEHOW0Y9kVFpaNjIz732yVJ9Os4Ee6D9OWXRtsnQeZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k8xlY5k7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FF4B606A6AC;
	Tue,  8 Dec 2026 19:02:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k8xlY5k7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796756529;
	b=ELs0xoMPKko5PFZE14SaZX3A9BXFFltkpe6g4yX+P9tq3e+yh6wUr6keFzEjAYMGfo9J
	 dpGQTo7kK47kMnOcAMvclnPCES0vgN7k8RHMgOXSdBFx/jrrAQi1yDg5z1aqds1nJ5au3
	 nCtN82Kr947itjq5qf5AW/s41yIdhcH4YAM6QNZ+ypOweYw1HgPOzb/utpr6dflafj5pl
	 AIP+Lsr8Oja8LXp1i2hmJRFzSSuhQRB4HsE9Rmy4H8jkTFvH/U6vdxEB2hK5n5Yp3ooT4
	 eB3DvqqZQ1UlZOKVoqrIYeufXOP4ER2HdyXyMlWYxm6Oz8triZ0pPB4nz2dRaTJEHUg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796756529;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nW46OrbfChPKPS3Pu7UZgLPiZ2jb+kljBGEPGMORy/s=;
	b=B/4CAsMOOOnkzQS2O8d8RWKY/PXUQIDMCz1c+PZgIf9ByedWCjTruzgArPoBHacjoTfe
	 xzMQh73x2aYnLZOG4ZxnFopCO/rEQkqCBXJTovyVAzqZsThBZjpweiWF3o7pFWjwmhdT3
	 OQO4EaOIaOHiF3443F67X7Z4ueLjScg/Na/tu/TQ1Mwwgsf/x1NmQSXDQz3prmM4xz9bz
	 NnV3kM6ZB0+PXgXxZsqYroAw7jXxN0IqkjW/I4K9bNNI61fvV5IsceHszR6+KJzvRTzoi
	 azgqqZ+iXokGGTAptKCMZAWUQz6019aiqLXxWtiLnwMA62E/STZjl8f1uyWlhlvHYOw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0D39D1F00A04;
	Tue,  8 Dec 2026 19:02:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756529;
	bh=nW46OrbfChPKPS3Pu7UZgLPiZ2jb+kljBGEPGMORy/s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=k8xlY5k7QsdG+txkblFNyVSP/ZyAgfBevkOVngOnGm2M/VleJrjKBmANhG2LWJdHw
	 lFHbGcTfBwS1ZSnWunEd3oJNfv6livo7f9NQQ+xKzUXmdGjjsiqCPMy6lDd9UiVBhN
	 5hmV23gsne3RBJdSZSSGS8zZXaFD6f7+dexG5TMKcPhG++GqRx/s1JzGvb8AFiTbYc
	 WPItNgUXMOgbaI5YypQp4/kahs68DUFs7bNcO7wcOmFx7O4Hh4ROnVWYrATT9NfI5b
	 g0BpbrenlrxsTfBP/nbTzWPVI21+epYbL2y4bDpwwLw6zfrNRaQF0ADZyGVBXt+ZAg
	 qDONs0flYf9yw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8DE24514BB;
	Tue,  8 Dec 2026 19:02:07 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 08 Dec 2026 20:02:04 +0100
Subject: [PATCH v7 02/17] iomap: add a helper to mark a range of a folio
 dirty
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
Message-Id: <20261208-b4-ntfs-delalloc-fixes-v7-2-10746df5a0fa@proton.me>
References: <20261208-b4-ntfs-delalloc-fixes-v7-0-10746df5a0fa@proton.me>
In-Reply-To: <20261208-b4-ntfs-delalloc-fixes-v7-0-10746df5a0fa@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Baolin Liu <liubaolin@kylinos.cn>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3646;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=xYKESISrIsDr+T6PQmYYS5Fd9PUgot+YjhgkHM8bTeI=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyJEO2oMy+OOQZeWmAmMiP+soL8ieDb82/8PS7Oevbeq
 WfBW2Y96ShlYRDjYpAVU2Tp+H8jxCfk26dlcVp9MHNYmUCGMHBxCsBEPlUw/A90EkrgyVS/ai2z
 nO9FiOE0u4JOJ5PaCTeP3eF3PLtrSgIjw+JEr7lnGRh/78z6Kxu+SDZDdJ2P+PkNx+Ysv9oeUrQ
 hiwEA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

A filesystem that allocates in units larger than a block may need
writeback to write blocks that a buffered write did not copy into. ntfs
reserves whole clusters for delayed allocation, and after a short copy
into a cluster that was a hole, writeback must also write the rest
of that cluster, or the cluster shows its old contents on the disk
there. folio_mark_dirty() marks every block of the folio dirty,
so the delalloc release that follows no longer finds the clean blocks
of the clusters the write did not reach and keeps them reserved:
with 1 KiB and 2 KiB clusters, writeback then allocates a cluster that
holds no data.

Add iomap_dirty_folio_range(), which marks the folio and only the blocks
covering a byte range dirty. It and iomap_dirty_folio() share one
internal helper; iomap_dirty_folio() keeps passing the mapping
it is given, as ->dirty_folio may be called without the folio lock.

Cc: stable@vger.kernel.org
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/iomap/buffered-io.c | 32 ++++++++++++++++++++++++++------
 include/linux/iomap.h  |  1 +
 2 files changed, 27 insertions(+), 6 deletions(-)

diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
index d847b807a4e..9f1472b9696 100644
--- a/fs/iomap/buffered-io.c
+++ b/fs/iomap/buffered-io.c
@@ -847,15 +847,35 @@ void iomap_invalidate_folio(struct folio *folio, size_t offset, size_t len)
 }
 EXPORT_SYMBOL_GPL(iomap_invalidate_folio);
 
-bool iomap_dirty_folio(struct address_space *mapping, struct folio *folio)
+static bool __iomap_dirty_folio_range(struct address_space *mapping,
+		struct folio *folio, size_t off, size_t len)
 {
-	struct inode *inode = mapping->host;
-	size_t len = folio_size(folio);
-
-	ifs_alloc(inode, folio, 0);
-	iomap_set_range_dirty(folio, 0, len);
+	ifs_alloc(mapping->host, folio, 0);
+	iomap_set_range_dirty(folio, off, len);
 	return filemap_dirty_folio(mapping, folio);
 }
+
+/**
+ * iomap_dirty_folio_range - mark a range of a folio dirty
+ * @folio: the locked, uptodate folio
+ * @off: byte offset of the range in @folio
+ * @len: length of the range in bytes
+ *
+ * Mark the blocks that cover [@off, @off + @len) and @folio dirty, but none
+ * of the other blocks of @folio, so that writeback writes only those blocks.
+ *
+ * Return: true if @folio was clean before, as filemap_dirty_folio() does.
+ */
+bool iomap_dirty_folio_range(struct folio *folio, size_t off, size_t len)
+{
+	return __iomap_dirty_folio_range(folio->mapping, folio, off, len);
+}
+EXPORT_SYMBOL_GPL(iomap_dirty_folio_range);
+
+bool iomap_dirty_folio(struct address_space *mapping, struct folio *folio)
+{
+	return __iomap_dirty_folio_range(mapping, folio, 0, folio_size(folio));
+}
 EXPORT_SYMBOL_GPL(iomap_dirty_folio);
 
 static void
diff --git a/include/linux/iomap.h b/include/linux/iomap.h
index 78a1b7603a4..f80da4d8ff9 100644
--- a/include/linux/iomap.h
+++ b/include/linux/iomap.h
@@ -445,6 +445,7 @@ struct folio *iomap_get_folio(struct iomap_iter *iter, loff_t pos, size_t len);
 bool iomap_release_folio(struct folio *folio, gfp_t gfp_flags);
 void iomap_invalidate_folio(struct folio *folio, size_t offset, size_t len);
 bool iomap_dirty_folio(struct address_space *mapping, struct folio *folio);
+bool iomap_dirty_folio_range(struct folio *folio, size_t off, size_t len);
 void iomap_folio_mark_uptodate(struct folio *folio);
 int iomap_file_unshare(struct inode *inode, loff_t pos, loff_t len,
 		iomap_iter_next_fn next,

-- 
2.56.1


