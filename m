Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043522;
	b=eYBFmZD4fu4p2eGcphlky9m10n9k4E8KBZsY9/ZbNakJpTcgXnj+xzU0ukXhWIoEyQic
	 BiThu0LOncbTi1X88EY2HRPnGg6htUlApi/NA1jLvxuGb1iv5z9bKrPEY4r0HMkPpJxpR
	 eNVYbX5UYe40GcSTOlAUIKLlRnvscbLKecmAD7eMj6ZTV42oYtL/Dt01DBWlr9rH4xWoJ
	 U3jagCMqAX3RHYTGSL6X+IBV3E4S7/kv8eVzdVf0t0ABjz/yJ/gLJAb71+PNAmpD3zzPh
	 A1O/NDWPJP5xg/wy5tLG7RaPdYBjv/oRrD9J8gGt2ykpk6t6sMmB0E4bvrO8KhA4bqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043522;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8FaH88GHzj8Uf7kGlq6Jar+piphhkgFDF2tjnXJ01yE=;
	b=uHLJVjW6AUXmBqREVIdZdewh+whIEdalsWsoPOz7IHBo3SJLWbYcjNzA/p23MKM0oB8d
	 i+pBMkCG9zjk4zc3Pa2qf5eiUFwQZIA1972jfRlB0hog0PW0420Z73E//JwQNA6oOiZMI
	 ouTEPY9QvZr0HXCtGix6A2+LPkbzNjXRli8zUZa77xQC9G4SQSk54swxjGP9U0M0tcWSX
	 M5s6E96Cbl7Vm4VR+qIRl2g61MgNeBmjM3GY0Pt/GyD0/Qy+Ci5FYNUbYwtv7JdGrrhTy
	 gawEzUuA6Scs1GJrLoM9QNrPzFg8wLZNDKgidecTwHCfOOfdHEUtCShS3WJx6p0aahw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cyPNjtvF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5256606A68D;
	Mon, 30 Nov 2026 12:58:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cyPNjtvF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796043521;
	b=yPvKJPOeywhvZnQTN0GyQtnVUr31ahj+ixfV8IRqVf44fOLHC7aVOflrJVfQZcaLBBQn
	 T8ZrSUCzZ5y6HAypSbOf4lhMK11W8pnx7b5GAfNu9Hl9r7H+Unhs99+HcdehwBCIedF19
	 9GZwDeDyOuHODTC+oK041Emcgqgq0aNbGb2d0VzHKBbViaBFbm6raUyHTHzo8RRX+Nnj2
	 R70wsjFnSNEXSu/VM7GB1cKGte6f4fEvsFta7OUJ4b02DZWKU52id6V2Ebb1+4c3gj3Or
	 yZQNFXI+VwToKZXieXkbh8Rr10l7mNgyZLN6lbh3z//rzn3gXIrZz4Mm8ael21Lz4Hg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796043521;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8FaH88GHzj8Uf7kGlq6Jar+piphhkgFDF2tjnXJ01yE=;
	b=WrLa3v0og3CbfdXbe+xCNosV3O1Hbqmid+aB8nCC1TN4IODb6AQ2XuHrGr55EOMzhjnH
	 210axd0P6l0KWVuLCNZSfmvu+Iwm4RvZgMs0pHxTS++QMVI0uhI88+9Zwt11I62Op7zDg
	 2WTdFQ1LnDNM+UPTUJVqbEJA3jXwfMbQYLyf686BSdnaY1nZOwXTM5Hk4iJWpHPAE0JIU
	 uubUchA82apmO27okEbwhEgJwDM2q32a5Xm8sS9YOln3re47e7skyoUaTNGtkGTjokoG8
	 V1/imgD9Nl+goB88Wf0mPbi30q00iOorr6SBilWCYFS8HzuCQeRTAsltwJqpBs98BrQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5E7851F008A0;
	Mon, 30 Nov 2026 12:58:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796043521;
	bh=8FaH88GHzj8Uf7kGlq6Jar+piphhkgFDF2tjnXJ01yE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cyPNjtvFUEau7b+cB1+OMFwBDSPawORQUjd+w3LUi3XQBqFj0uPH0sqDavndGhluG
	 1V1ev2biyx3toePlHNIakmEHPL9v555FHCzy2nVUDiZvF0hwqxhw52g6YfxyiwWvsK
	 MyWGSrEmCFZlS6nivOt5Gh4KUWdokm9KVB0tYHWdQLiE1Eo+DHu7ku4cAGei8c0WsE
	 AX7kwcWuFFIUV6aZPQfVJIKAhy0JBQJfUjltGrzY1TJ/l8XdVkeYOauf/q5cLqP63f
	 420rKOZ9v/EtqBUlye4R8EH//FRP0T+XDdD6lPovZyCjDJc5wlVOnSzH+gDeAKC31d
	 Rf57R3YzphbZg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DF1304E85C;
	Mon, 30 Nov 2026 12:58:26 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 30 Nov 2026 13:58:25 +0100
Subject: [PATCH v3 02/11] iomap: add a helper to mark a range of a folio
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
Message-Id: <20261130-b4-ntfs-delalloc-fixes-v3-2-874d34a6f1fe@proton.me>
References: <20261130-b4-ntfs-delalloc-fixes-v3-0-874d34a6f1fe@proton.me>
In-Reply-To: <20261130-b4-ntfs-delalloc-fixes-v3-0-874d34a6f1fe@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3685;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=kVEf2BHXyJlkjr75kU2M/ab5XEp5CAH6JK3ScQM9xjg=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzeog88VSEB3xQ0s96LBghfUF3+LeQp8xRh/SzW91teF
 P+rOZLRUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgIkoWDH891U2j/F/rZF7QaKn
 qHup2SL3vxoTO7fyJr23KZxjc1K/hZHhN9O3K0U/qu7kV/xyWyv6Rosze66t+iUbocyqTKaq8NV
 sAA==
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

A filesystem that allocates in units larger than a block may need
writeback to write blocks that a buffered write did not copy into.  ntfs
reserves whole clusters for delayed allocation, and after a short copy
into a cluster that was a hole, writeback must also write the rest of
that cluster, or the cluster shows its old contents on the disk there.
folio_mark_dirty() marks every block of the folio dirty, so the delalloc
release that follows no longer finds the clean blocks of the clusters
the write did not reach and keeps them reserved: with 1 KiB and 2 KiB
clusters, writeback then allocates a cluster that holds no data.

Add iomap_dirty_folio_range(), which marks the folio and only the blocks
covering a byte range dirty.  It and iomap_dirty_folio() share one
internal helper; iomap_dirty_folio() keeps passing the mapping it is
given, as ->dirty_folio may be called without the folio lock.

"ntfs: zero the rest of a new cluster after a short buffered write"
later in this series needs this, so it goes to stable with it.

Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/iomap/buffered-io.c | 32 ++++++++++++++++++++++++++------
 include/linux/iomap.h  |  1 +
 2 files changed, 27 insertions(+), 6 deletions(-)

diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
index b6dd56f1bd..6fb783808f 100644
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
index 78a1b7603a..f80da4d8ff 100644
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


