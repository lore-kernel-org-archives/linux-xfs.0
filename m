Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797026567;
	b=GBOnAHvgZjJdEsX+H7HLCoD5ukuSwUWE+LwO4d/qAVCHBOju1aqt9t11wuLH+m92tXyh
	 UCnraOSlYJJ7vbI3LeHrNrAQlVmNjRKzfbsW9zDkzSIM0SC6hGVgT8hvkK4sa2gWE+p5j
	 KwBqkVuaCHBQJAZCHWYHVJJPs7CJQTYezsFyTI9veFq/5XeHxGbli6PSOQn+Edpia+oVY
	 /WNX2acsn0PiYE7kP/1hjAkEbizGxSnLwHSJNzvxWPic+4za+liK+sPJFu7gh3nT+r+uh
	 ovuUgMjsc8Bpk9zOQ08EEL5Mlo+vPpRTmOB+2eGZTu6PDHHvm0ic4y3Dgl7S0q4uuDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026567;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nW46OrbfChPKPS3Pu7UZgLPiZ2jb+kljBGEPGMORy/s=;
	b=eWSqPxmMnuX+7dOncBaCScu6fl7qGUdsoSS3W97IlSrIvQpWxxCBr7NiAT+DQVyVubdv
	 2tJ3+EY6JnvoF41Oh3o+PHea0YUpcsv3v5ogQSHOwobkEXUSGOZ72EO6prZOOwqW7xcDX
	 o+f9dKd0NjfTgyaI7vx006NTLp+v3CWzDWG/9gD40v6g8DUOECe+adM/WF7Kkz9QOhOrc
	 +Lr/rywuAVxkdbPyRMACwpXVmhzVN4NmyhEFTDhq48HXatZ55Tg5T79i9efD4wPtWiJsa
	 KymdlmsTNui452JUcBA71m14gQaCTG9dvnXWfDFi5RqWUhcqy0rXegrLpo7ho01YKmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hHuV2jO3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68805606A334;
	Fri, 11 Dec 2026 22:02:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hHuV2jO3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797026567;
	b=zWh6ctRXKZ4f5Gj9I4xOXSYF8VVASpc31+Nppva8R7CSWv+EuTWpvJxgJBYvr5ONQ2UF
	 8a6q7jkIhJH6PQnq+YR98BNURV0enLjSZ3OYkvXRVs76AkyyZDVlu7cMJZ8+pHb5aoOiH
	 FUJOkfpWCrhJJuamn4OxVRcR5CiYHDrDtCWgac5Ntomw5orlCxARt6tpOmlAwH5tQpEbp
	 96uI2rxsraJ4aq0kZ/dhZjLqCQR6NluR9ifwPPnEaaAsg3e8q8uYrqy9T4ZPloV/iJ5Ap
	 ik4PyGwtldv08X/nZie+0nY6LxAeW3L5HFY5ZvFjeh+D8w4pvW0CYRRN5LbAtpqkAVQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797026567;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nW46OrbfChPKPS3Pu7UZgLPiZ2jb+kljBGEPGMORy/s=;
	b=o+/wubAUxHgTo0m7troa8SQ7lXhTUJE2iUeHvK6JA58CLYFp0szj4xfD/oxLCOAysvLG
	 sbDqIwK151MmglIM5ccE49X7+Mb7ustgj/RhNhH6Q654Fac6LrTHhGkjjze8JZDvoUok1
	 AiFGLevzT4c76w70VmenUnm1iKk3g63B6yEWsMabTFTK6izKMvj/uasZjunSBUtcQ1KCJ
	 13ssldFntYf060MqOcuFbB/ZJ0QqAxPNTGPBK+Nkvekvz7wPZmaA5ASUaoUZ7O/LzpsvE
	 7FAfq24+5ffppr00/FNLhS0Q6rCmOjXxhVMM/zuRodMXPdPkQ7CXVSaCWyFjSN2Vfew==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0157B1F01562;
	Fri, 11 Dec 2026 22:02:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797026567;
	bh=nW46OrbfChPKPS3Pu7UZgLPiZ2jb+kljBGEPGMORy/s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hHuV2jO39YHMU0HhvMq5Su92nBE5yYTds+ibI7IqtkUQtoaFACOOtpR3CLAFZp49l
	 VHR6OxOC+5LB8kvE2YPSctkyDWQEVm8JRwaFVyMvPX24nP+wHrsm83armuISiuK0OR
	 Hq3OEascypDfvBUxy5C7f2+wPdYUeYWOkIlKv7CErarCUPT4cpQZjKjm4M9oBBIRX5
	 ldHLAxClFEUOdI0UGUPpPLJsTgEwOfTcymqune405SL+G+IRCiNiffivwrmAg+z4M/
	 7gYIHQJFnN4h9ou4+D78WdRIKwo34qirThnqImzinw+L3Tw0xitoxVTxz5lUaABsqM
	 Eh7PC//S5padw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8376752AF2;
	Fri, 11 Dec 2026 22:02:45 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Fri, 11 Dec 2026 23:02:41 +0100
Subject: [PATCH v9 02/18] iomap: add a helper to mark a range of a folio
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
Message-Id: <20261211-b4-ntfs-delalloc-fixes-v9-2-989a44664d2d@proton.me>
References: <20261211-b4-ntfs-delalloc-fixes-v9-0-989a44664d2d@proton.me>
In-Reply-To: <20261211-b4-ntfs-delalloc-fixes-v9-0-989a44664d2d@proton.me>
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
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyZYsZru9quXGVwP/HIio/bY6cvezdjabFgad3HFa+mC
 aZtCz7aUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgImsyWb4p2P4o0RI/rbbpclV
 IqsDY2XLvj/h/CLyzrZxv4P81Ln/TRgZtkhO0xAqWGQ+QcnLKHFXJ9tEpk7now/ZItWWntVK+Jb
 EDAA=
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


