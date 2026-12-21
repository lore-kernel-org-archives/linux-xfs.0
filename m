Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875242;
	b=baFZqxNIaWZBSwgMvrTxh5j02epXBfcE2y3a6cCpjUt17J1JEc9mbKk/lEmQ9gNoV3pq
	 mB9xzDk6ETBW2QnFV4fWVIWbGlZVec1X9Tw8Nvt6H/fIL6mliyHMqjoJOq3I+5lbh0gen
	 Oby/b18ESQPku4NcaiGhq2j4lh/+x28oKe1VukKKkp3DBfvjLvoblFn4KyJVCttTxbyZI
	 P9vR89T1yTog3KMIn94iZVOlTJOOPx5heSZrbmNuLwzuedDiX/RVr3wKXXit0leaq5QJ+
	 FpksmXkNOjohjrRYZl/QlewEITmvBwyox2m5s5J22qpG3BQALSb/CxqYalBswPpCI2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875242;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wpDpR2xBkV/ICJB73HFCjkQTpyainyiMxjUHppgdmZE=;
	b=jaD6Scw5+GBlkHuy+pOlJvHf2TamVZb++qlPE4OBxMvu4rJy9aDQ8sstiOJwrU8m3JIb
	 KG19UnpqgIrff4MkU70Cgu8c64HakFFrBN3WOP1MntRc4h41E/GJF43KDgXlxiTKHV9NC
	 +D/vAcjYFWCDEY+AzFkH3QKfapbFP3IUYUMfkpq3v6Igzr5rOVhuvwMFxM4SGcK8sObbI
	 WLjefuhgKarARs2x9l66yhKfPuRifk0+7js9oEkMW7PQEYk1wVR5O972U+bcsjna6zwbt
	 1z6NE/7FUUtklZjTTlLks8+yjizXrw60Yf+JV+MGjJpnAKsvPx43hSNA27/PG3oWK+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XHgkCLEk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB5C56192CE0;
	Mon, 21 Dec 2026 17:47:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XHgkCLEk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C489C1F000DD;
	Mon, 21 Dec 2026 17:47:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875242;
	bh=wpDpR2xBkV/ICJB73HFCjkQTpyainyiMxjUHppgdmZE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XHgkCLEk4X3NW5BH6TAe6gm0Y72cPlfG93Gt9Oe5nh76baaIYNu5zDPMuMAhiPBMG
	 9Gw6mqFR0fZ45uHkQ7P2XaPO10lj9gXQJtTYSoZNfRSMDWWdUpFfMJX3He/ej1pGHQ
	 VjCOas6CKTH/paxZRxkVYA/ftrLwVRsgl62a9KVgzAGL4gG8P2I3JianzqU4FDnlwd
	 Zvv40R5YrNH//Khu9Pm1TRh5eVaiyzy9xHC2kfiuutcInVsVHDjjZQ+VNkS2Q0i1EQ
	 FkEv+khX6zFTId2T4BfMY/ykYSpQvGlPPfPUrYeVzT5L6B9kgOtKSKF0ngG224owhR
	 tSGxVzPFZBUYg==
From: Andrey Albershteyn <aalbersh@kernel.org>
To: "fsdevel" <linux-fsdevel@vger.kernel.org>,
	"linux-ext4" <linux-ext4@vger.kernel.org>,
	"linux-btrfs" <linux-btrfs@vger.kernel.org>,
	"linux-f2fs" <linux-f2fs-devel@lists.sourceforge.net>,
	"Eric Biggers" <ebiggers@kernel.org>,
	"Christoph Hellwig" <hch@lst.de>,
	"Carlos Maiolino" <cem@kernel.org>,
	"fsverity" <fsverity@lists.linux.dev>,
	"linux-xfs" <linux-xfs@vger.kernel.org>
Cc: "Christian Brauner" <brauner@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	david@fromorbit.com
Subject: [PATCH v23 09/27] fsverity: hold shared invalidate_lock over metadata reading
Date: Mon, 21 Dec 2026 18:46:27 +0100
Message-ID: <20261221174645.47242-10-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261221174645.47242-1-aalbersh@kernel.org>
References: <20261221174645.47242-1-aalbersh@kernel.org>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The reading of fsverity metadata, such as fsverity descriptor and
ioctls, should be done under invalidate lock held. The
read_cache_folio() expects mapping->invalidate_lock to be held. Even
though, fsverity inodes are read-only and should not be changed, future
integration with XFS will have repair features which could strip
fsverity metadata. This will require truncating the page cache under
invalidate lock.

Let's hold the lock to serialize it with other inode users.

Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/verity/pagecache.c     | 16 +++++++++++-----
 fs/verity/read_metadata.c |  2 ++
 2 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/fs/verity/pagecache.c b/fs/verity/pagecache.c
index 85dac3840194..ed42562f984a 100644
--- a/fs/verity/pagecache.c
+++ b/fs/verity/pagecache.c
@@ -92,14 +92,19 @@ EXPORT_SYMBOL_GPL(fsverity_fill_zerohash);
 int fsverity_pagecache_read(struct inode *inode, void *buf, size_t count,
 			  loff_t pos)
 {
+	struct address_space *mapping = inode->i_mapping;
+	int err = 0;
+
+	filemap_invalidate_lock_shared(mapping);
 	while (count) {
 		struct folio *folio;
 		size_t n;
 
-		folio = read_mapping_folio(inode->i_mapping, pos >> PAGE_SHIFT,
-					 NULL);
-		if (IS_ERR(folio))
-			return PTR_ERR(folio);
+		folio = read_mapping_folio(mapping, pos >> PAGE_SHIFT, NULL);
+		if (IS_ERR(folio)) {
+			err = PTR_ERR(folio);
+			break;
+		}
 
 		n = memcpy_from_file_folio(buf, folio, pos, count);
 		folio_put(folio);
@@ -108,6 +113,7 @@ int fsverity_pagecache_read(struct inode *inode, void *buf, size_t count,
 		pos += n;
 		count -= n;
 	}
-	return 0;
+	filemap_invalidate_unlock_shared(mapping);
+	return err;
 }
 EXPORT_SYMBOL_GPL(fsverity_pagecache_read);
diff --git a/fs/verity/read_metadata.c b/fs/verity/read_metadata.c
index 6694149f7b46..dbae8bf88854 100644
--- a/fs/verity/read_metadata.c
+++ b/fs/verity/read_metadata.c
@@ -54,7 +54,9 @@ static int fsverity_read_merkle_tree(struct inode *inode,
 		struct page *page;
 		const void *virt;
 
+		filemap_invalidate_lock_shared(inode->i_mapping);
 		page = vops->read_merkle_tree_page(inode, index);
+		filemap_invalidate_unlock_shared(inode->i_mapping);
 		if (IS_ERR(page)) {
 			err = PTR_ERR(page);
 			fsverity_err(inode,
-- 
2.54.0

