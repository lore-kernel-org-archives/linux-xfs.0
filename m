Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796146972;
	b=Kf7Qd+5MQjrowiv0vyxWnsIcPg5KiqoUPk41i8LuhLJtOLhFy8wclBcMIBSyIZ2wyII/
	 RSEPcqY18EPQ85KqAByrV6jzlwE0Kr2bJnSmhHbVZMTKeCJR2a+z8DAwJ3o2qQyWJPiwF
	 R9kjIytAKjOJ9OUAq6vPUuus3nw3ZLw//FJ7z3ZcsCHJmlkxiLYJWatQO5gqtk+bDiq+0
	 OOtYhKtKpKrL4tzn/0+CyFmFPKJrnIdb6cvMayqpjfWM5wa0GELxH8Y3g+AoTpPbjWGHl
	 XCnrfORG7AqpTo3J0DayL1IbCmo/Z7WT2oLHyEcdH2hLuDTS0HVRd8FnjCCu8zD6rhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146972;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8FaH88GHzj8Uf7kGlq6Jar+piphhkgFDF2tjnXJ01yE=;
	b=pS7dgUibyAISPVF0AuBBw2gDO2WypFMFWxTXKfo72ZBmfjJGO/GIGk0K7oFNKedeb7P8
	 QylcJlTMxuqXLQSHkbthjDsr6kTmR02booIsFZBUKqpQ9tbfiLQOve/JQ55bGS9HQMPJE
	 c4LaTniT6WIYi72HfwjhQV+LmI63Y9CKUIR5Y1BCb5XcBzxrd2MDnKXitPi+AFZW+LO/L
	 xnEvs+FViaIE6t96iPcrGJvtT+03Cl5LirkepdeKmMwYCcR9d9LMWBfTuueHd6QgcOfVJ
	 lSzrePJXHXXOqK0JD2thRJ1iqRLZ8sDqGulTcLlPBfx3YUpbcRKyy7CEi+wLKYrLASA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IL3f1x33;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3034F606A6A1;
	Tue,  1 Dec 2026 17:42:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IL3f1x33
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796146971;
	b=kY1McU6Yyk3WFxuHl9+kAcXlJLIcRxNT9s9SHlbatkgMaLPZL+h4Nh7KkniAyAzJGZAM
	 L7yQQraKiz1XC2tcnNb6WHhQJ06t/7L0YzNz+pS4TqSW9MkaQlwbF884MgA2Zj5qFQVHS
	 MJXx5T6HwioYVJyeQgtQOKDG5HxKZWDSDPrl4VKD0FMzqNg4BIo/aerGKB6FTQvuWbEJU
	 H94HW6twbFd4gxVrWik8+CHF5ATmJDDBv3F2B5En3yt7Axbw/ZxfOtaFQxSD1AvsopZKs
	 4YRPCnmnY+nqyv+Kb7xheBtlyToDDOf72GXarbevw6isR0uBlH3eEqE7eCuRJt3aq3A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796146971;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8FaH88GHzj8Uf7kGlq6Jar+piphhkgFDF2tjnXJ01yE=;
	b=TUtl6QgiHpBD9om+DCiVLLWen1t4MlyCr6eMg1wiOZT/dYkEM7+lEnd9/OpoQtjCQ2O2
	 tdPt/+93Z+xXI7p55MhzzMMXAX4Vajt5lP0A/9FCEBvpYQkNV5yeDLdpCS7h3c4H46pqm
	 xdUWzZKnPYYoWkwq7cEPi49PBZ5SvO6IJzgAeclNgHYVIDVNf3J+KePzXa/IHB3ZpT1uw
	 zWHjacrnfM5ckqNneu4cuZ4Q/t4fr2QgYyGU5uEHdUfQx1dMWkj6qyojRNG31TDcyE2xe
	 Xzt4ZPYa/y+HS9HgzdXRKeaCNXQazORawQUWVSuMkbebPY+vhEk5CLPR0D3lv1eJQeQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 435951F0093A;
	Tue,  1 Dec 2026 17:42:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796146971;
	bh=8FaH88GHzj8Uf7kGlq6Jar+piphhkgFDF2tjnXJ01yE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IL3f1x333T5a7rlin/kGA7d4e1+xLKFQnjSA5raWeEz8JI9HGcYER0zOsqK7a6ad4
	 4VYBLaS2J1mirrpIxjrkqW1vjS0YYD/L6jkW4niK/+0OoyPHhuDnVihydcbP2OYwsN
	 dJCZpquGWRXcfpYWuTsfO5fXaKWbmwXJm6oIuWus2i1Fn3XwpnqJ6fh1NhvkE0t8HU
	 LR9xIBB9vWMI/hvrUYCSsxLzPIGblQvoUKP6oi5woISFC2G234u4SbWJsrVPhUHPDD
	 8ZEXiatupvK9LpxIiaZ4+AxSVw56wgFrpvZMdsAKDJC6aimY/0+BcfBL59o5fMEBTk
	 rttzgtX+SZ79g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8E29E4EF13;
	Tue,  1 Dec 2026 17:42:38 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 01 Dec 2026 18:42:37 +0100
Subject: [PATCH v4 02/11] iomap: add a helper to mark a range of a folio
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
Message-Id: <20261201-b4-ntfs-delalloc-fixes-v4-2-e5dd6f77016a@proton.me>
References: <20261201-b4-ntfs-delalloc-fixes-v4-0-e5dd6f77016a@proton.me>
In-Reply-To: <20261201-b4-ntfs-delalloc-fixes-v4-0-e5dd6f77016a@proton.me>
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
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmx+dm6re8d5H2rHXJFrOlXIERr+MFzuqL+VbcwDBX7H7
 6debozoKGVhEONikBVTZOn4fyPEJ+Tbp2VxWn0wc1iZQIYwcHEKwERuz2b4n3z+QofynlvH7PvC
 L5d81XLrD1V2DtmkmV+QIXN217bmGkaG1+lcLVFp6pJ39Iz0ek7OSwtRbdsvI3RtX2OOm6axczM
 bAA==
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


