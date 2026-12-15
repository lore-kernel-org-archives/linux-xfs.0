Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297195;
	b=vpJaNUoDi2froOasjaRI1+TmFkX+iN8c/ALVr2lMwWRDPqbSaJbcVoZ5nTJKO8io8VLv
	 9MNzJEEYbTyByu1nrQ+O/he77X/PEeX1vAJtSKyx1j0sjgVboG7jCrZ4K36A2aVpV+3tf
	 uNZ+MjmczktLLB7CW7MykBQ3gwXOkpcQMmgStk6LfGqYVE0NnIHs4cxoZMwFJVN8ocTUz
	 prZFJ5IK+Qsoy+3NKK7I9UB15uZ6xRnNEsRpmhE0uEuchDuLurzPCYyKpErlhX8M+S8ju
	 n6bLBS2/aAfk5MSIASL+NZMnVcmuSRJFvF+e8fuFV7R60Y24yrlLbK8HSX3kRAOIWCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297195;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nW46OrbfChPKPS3Pu7UZgLPiZ2jb+kljBGEPGMORy/s=;
	b=A/UUmfnZC5NUvHjiMFqgbL7S3Sdd04w+umdY5oN++SJTMwJYojDVChp/z21Bc0X31EA9
	 IWTgjWTuZO/7xZ3Lt80UdL+Lxuei70c6/kdPkGn5a+HXBowxR4WWWRIwiLwixFmcUub18
	 u7KqDhmQgJm7NEs7fBuGSaVsK2TEyxGS4sxO/X+1o3Tkvse0tHalCcWhTtL7rLU7EOBST
	 LtnFZhvicJFx9LlyetSM/B8+FsgfQIlN3yZ/VoqcnJTLfxcFjKl1HOTxNBco1dtuGdwq7
	 11GpKR3U30WUKAKuX/J45FHp4sWlpksa5CmmL1areTSzFBkJL6x6MHsWtKQSCkAvIrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QENJgRJx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ACE2606A32C;
	Tue, 15 Dec 2026 01:13:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QENJgRJx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797297194;
	b=BgfdY9MV2U5wLwMACT/vJIA5ohk5H/2hJW+1+wAg1/Gj+KDoNtvY1bxQMxetZcXln8R5
	 6gArB0CNUO/cXa/nrQBP5VO8mS2IwSZbGiiZ4uq9qOsFQ/U+tNxFzmijxtvIQ5m/iz5zs
	 nDaopXgtTrKw+ohtA8m8G4NweUIRoauaxTkqS0u7AdY07dMYV7YsKko9+zyu2PHeLzCct
	 7s5HDgKbRSY2vdbisma7Xue7lL1iiCmMAI2TlY7FcFJUGh+FCYYYOemEduX+2eEEl+fOG
	 k1gsN1Xysk0IKLmlysYeD0Abf43bABpgckO0IAbHQgkQoFw0vNgi73KPw3skqsNPC0w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797297194;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nW46OrbfChPKPS3Pu7UZgLPiZ2jb+kljBGEPGMORy/s=;
	b=dnd/pAlqmFGV3QBGRJrd4L7qCI2hh86ryDJ0mR7u9BjuaCX0h9AKt7pCC29tIeSQ4brh
	 rUKS2X11iTx6JAe5LCcGX1PayIT3SlHasqiwzgURMJdkzFp8dp04MdbhygtXc/78C0T+q
	 CDti5nFgTDNNR0K1y92ozEl9tL89UEg/AkuKPRbRY6WPI2oXyun10HNddi3jN5Deg0sq5
	 U9deXi1o/tkU1LW9UmEXJvhLo7iGTm70QLQEdK6X3Otz5u1VbkJP+rQLEgzIXVcPTC3jY
	 +RPNQJGldSYA+rn2HXM+qmnwXh7AXSAjVaY1ZPy/HdnauJZqxsSunzZgrlCMpdZ4JJQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CD4D31F01566;
	Tue, 15 Dec 2026 01:13:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797297194;
	bh=nW46OrbfChPKPS3Pu7UZgLPiZ2jb+kljBGEPGMORy/s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QENJgRJxKXihh353cwwEE1Ds/fHhzzEDNWNoW/JCjLq3bhDXxbOM6cttr/fDIOkqN
	 nWznLT5DkAJzPixbxYN3ZGAx6RcHnCCqtNN2nSsEI+o4DpaBD8bw5Bnf2/COscb4m1
	 3A4lTvQE3eNwlSA05R3G1MpwwtEOowdAtF+d5ikdIYimjlK6kCVL8qsO5D4Hn+4BL4
	 YCgVXHUQE9ZBqRy9Gdf3bTM0wwGk2TqRzwx8e8OmrDdZdk5ag40JSD8YCMUGgKLT5u
	 FGEBSu2QqbdmCxRfouTKv6zAGCP8SX05rS7kJnGvwKeQnl0OyKYu11v8Aya+nnNJGY
	 jlGSdMtE0Tr7A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5EC4353E87;
	Tue, 15 Dec 2026 01:13:12 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 15 Dec 2026 02:13:08 +0100
Subject: [PATCH v10 02/18] iomap: add a helper to mark a range of a folio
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
Message-Id: <20261215-b4-ntfs-delalloc-fixes-v10-2-0ddc527ea7b8@proton.me>
References: <20261215-b4-ntfs-delalloc-fixes-v10-0-0ddc527ea7b8@proton.me>
In-Reply-To: <20261215-b4-ntfs-delalloc-fixes-v10-0-0ddc527ea7b8@proton.me>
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
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyFKSqOG+8bqmZt25a+aU65ofyKvDq1qucnqhN6wxxkr
 xt3flzYUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgImo1TP8U5Wqniq9Srrpd9/J
 vVJxTAZ5qb83LU4wfSmwdbbyht0fDzL80xeqdX24dIPVq9sT139lSZr3SupJnL1Qyd8Hc6dMN+5
 j5gAA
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


