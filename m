Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796978097;
	b=Mq+ix9moH6wCxDgEniTjB6miRG+ufN5qKeswcFCFRy6qn+c08iI7dCfuriqtKqDySpAK
	 Woc/QTnVvP3ZVdvrcktIWa5NTwXQJb6X7SNSVxITEoMxX1Xkp58mtryCUIb/v42TLi2Nu
	 CWkvUzEKr9n1BA1oL1j5xReQybf48l4fMb/tbYH8itwAdJSCdv0a8Lq6mMaySA+YDXI0K
	 XpwoMwryk9AwHUrG9TatEgmDROkMXM774GM+AwtttjtMauHVGjxlP7GhCBFB0F2T4hMav
	 Pod6Rb0E+rNlbd+9TZmXhXItAIzJOdwZMpHPyJwGZ9UzmhE8GSY1bbm7ZsFEmQenGrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978097;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nW46OrbfChPKPS3Pu7UZgLPiZ2jb+kljBGEPGMORy/s=;
	b=dNIsfDlDWMp6/A33O0OEGTDXH+euybZn12MLkSDlheup3YCy60Va6r4yzMXjN5IfeWzu
	 nqWERf7oCOAiGFNHZS+q3ecuXEmbSREjCu90ObUCE2ypzmO9eUntUux4kUcO/p+XXBFWC
	 EzulLdH7sGxGrOkQRAUXxaAj5LfUqu65xDEE81aGqvkP9gi31kABeN8mb1acXyi4YFXhN
	 Cof5lDVNSkvmzQ8x3N6tHDvBZdNDUISph424OX4Zg3X9QVbSfGAN+13GQnDYGyVk1BnIx
	 +R0fjMObMzGcrA7MzEzhLgFjYgFpczIPb4nvTIXCiHykHEnqkxbdNVHdn+3OQjTCqjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=amgtQMUZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7277F606A6A2;
	Fri, 11 Dec 2026 08:34:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=amgtQMUZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796978097;
	b=10PLQm0A0d83SX3bie41XtUsni9laFOFMBwwcZnav9WpuQUdVqBvoIRJyGl60LEjV3lB
	 k4AQi2HGM7sX+b75KxQ3OfKdJ34lvCKAT8F+qGgm52j0vJ0jU0+puWd93c4wuXki3Welo
	 LOQLBK6/uspOh+6BxB5cQz5xnBU6TJxdKOQp5aQxNNXi4aUl9Y83axaieaQjVwVb+Ro78
	 JaC32fxo2JKa4yENB1CBkMb8kDeWma9aqEAUMRvIT0sWNy0hwn7fzhQQd36PorJUVXsnb
	 J3bpqfWSIP6oN3sXA+mSZVJLLgpH06VUpct4VH8E8nqWOfHrQnOG/joXvpgNWbk/lXg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796978097;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nW46OrbfChPKPS3Pu7UZgLPiZ2jb+kljBGEPGMORy/s=;
	b=EWwvbUzk4stcLjlGpmn+kIrDvUh69QAJHew0lLkU4Cgoptyu5tZIIlDnDHE2bdU+EStJ
	 2QN7+Ps2vlDjz6WrqxIHUWdLpR7YMbfQF78lLXk9mAIZ7zSf3mmC3hTve8hWpyjC4QP73
	 VEEYfTv40tJqewBVGpKfOS1GYNUUQQvrDTelolDfUHhRJYfX2FoslXEi0pMAAkZ4D7nJF
	 KyQn7XCcRwoh0bBb4g8w/GJ83J1iYKOyoql4FJSRg/Xs7fpGNE8wmNEBJz8b4JBoZ+aTr
	 NOq18nG4GRNR/g3/T2O0JIk7AE17S5fN8tZx8/mZQBZ9ffpwWz4XA5NSil+y8vlrP5g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 29FB31F00A07;
	Fri, 11 Dec 2026 08:34:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796978097;
	bh=nW46OrbfChPKPS3Pu7UZgLPiZ2jb+kljBGEPGMORy/s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=amgtQMUZn90zmbRbaCDRbzZc49To/7Li1fI2gcBiTpPZIC8w0daXQQhftCPLeou28
	 0xludrl7UJKOePTVtc546/ypVBF35Nm4/Z1dlb5s05HV00iFqyEWuAuUkQjLh6dTXI
	 Q8Cwplop9EOVGIJJXMEb9TTlhuw1aWrcroTUeiHWC3ScYBsCYcusnQhg42oWz8NkK0
	 WpFUaE0VjSrJid7bb8Gcq+DlIWVzHo+kt4EwXAjMJXk/snfMmtrVxiGUp4kyXm4Pe2
	 ZYTh7hKTd02KL2DBMrgCpWGXt6Z/9fv1U9KW2z22N9F7HZqBbCiDWEyCfK51weBL6W
	 NFzljIiqezmQA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A7053526EF;
	Fri, 11 Dec 2026 08:34:55 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Fri, 11 Dec 2026 09:34:51 +0100
Subject: [PATCH v8 02/18] iomap: add a helper to mark a range of a folio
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
Message-Id: <20261211-b4-ntfs-delalloc-fixes-v8-2-41e2bcd7b099@proton.me>
References: <20261211-b4-ntfs-delalloc-fixes-v8-0-41e2bcd7b099@proton.me>
In-Reply-To: <20261211-b4-ntfs-delalloc-fixes-v8-0-41e2bcd7b099@proton.me>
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
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzprav0Py1Ya1Jx+EjxykClS2wVD1SY1sycHq7LsJxrn
 7vkQ4XTHaUsDGJcDLJiiiwd/2+E+IR8+7QsTqsPZg4rE8gQBi5OAZiI2gSGX0y7rnsefx7sWtXG
 w91dsoND5HFpU73f7SU7pwgunmS+bhHD/6zPO3+mdsRkH11tlz47ZVKVzKuziu+eXNIKFFTqDZR
 PYAcA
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


