Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032272;
	b=x14B+Z9SwMIDxKzmOWoBQxn8i+Wg6hn08rO5XBYalSS1I39LXh0OYomOQO+pR9y55gv/
	 bEp2VJiezKqZNqihDBBZDxxC1cPKy0J33Mp+pH4Z8MyMxDAMxQWNhFX18a86udwoctQqP
	 c6SYknFbwRupU2JuphxlUhCJJP3mqbLGz2zxkgXvbs0TdIi5kZap43xb9biANXY7sXhr7
	 8uQ266eESWFhtFOOf41rCEyoCixmtobs2ed8CsdyYr7eYBj+Agf8TocL3aN5UiOZ396MF
	 qGes6dzpPZEiQi8ASuH7Vpf/pwXX+mm+/zS+Dj2sfjjyMvS+pUjgAx+5NQJtNAZ2oLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032272;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=PJJKaE6iYB0R6EQ3+Ik+wHtXNFEGdfngbGbUlF1hQXk=;
	b=YirOpKJZC3hHuIJ7i4AGLeA711x1tg/6upuz7RcsSOqME8Y5baw0BCANjTEUnGTJiV7W
	 BTqRQc+J4rvDkQtzM/InGxnqMvt+/1O29E/L2eJUBLkZ1v6KGOe788eFF2fM42/KLXmwj
	 G/tymwUDeACnrnDa6mjooJfpfBdZvBBU1SKrjmclQD29iHBQ5yCEtiY2noWiXQyCfX5O4
	 s9rohuf6izCD5H9W6pTcDSUlfbu86E8GREFDS6+remwpxP9dt9V9GnUua05XsJySKWNt1
	 siKTdLQEw+3u8qY2PXFmg7BYv+oEkYERV2xLpC0UkfC6Wh2eOBE5FCy60vEjqYtWKlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ed0toVMZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BA0D606A32F;
	Fri, 11 Dec 2026 23:37:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ed0toVMZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00DE31F01569;
	Fri, 11 Dec 2026 23:37:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797032271;
	bh=PJJKaE6iYB0R6EQ3+Ik+wHtXNFEGdfngbGbUlF1hQXk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ed0toVMZRsotRNcg3DmTNEqAkj+MCMFSafJHh7HsraLll1Tfm5HRHILvK6pcik+ur
	 5/R1YogoXgqzVzxZJo5N/Ztrfzgr0Dx39usi1r3ZEZJU6GRfUsfGlFsEiBGwyW9LKK
	 X4SYzhMxVnE4jbCbzC74n59zjdFbqEbEFyCORgKvwpaX3rpPgVMBG7r05fop3KanM+
	 r/MMlzTJj576au1aZNlV7q67uxdNCGXFVW5PmAmKMuaKXiTgWU9ZK/TKcI3NL7DkF2
	 2fjVK0rfAKWlzX/RpZn2j4qY/GdVSRbu+JzR0FLgUXKNlMMf58bBtZaixQN1MUjUCk
	 BhE95WL3XOCNw==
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
Subject: [PATCH v22 10/26] fsverity: hold shared invalidate_lock over metadata reading
Date: Sat, 12 Dec 2026 00:32:16 +0100
Message-ID: <20261211233232.76047-11-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261211233232.76047-1-aalbersh@kernel.org>
References: <20261211233232.76047-1-aalbersh@kernel.org>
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

