Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797957633;
	b=xI+BV9PTazYzH1EyjXmAJoT8AYtuiVP/4jfn6CnyPyptSgbg4U1aI1+zzh5u3MpLb2yh
	 54wn3mKtwbyOKuBffuws8bkutYyL0xO68CRSZm3dZ6Y6NV+aAXQbuN6uuZu4QBtYdMLT1
	 Ykez5HY2zQap0EN8fCWea+B0M56rqeh7vGVLpZtc9lrmRCQPjPjWREnD3EXAgGR5eCQ8i
	 R5kYqE/GuO1Rne0gdhdqtvUO8afrktHOznREQ6qHfQOW19cilOyrFXR3WfH1ARaUJRbR2
	 pbAlSizSheSKnS698yRlqJC+mjbboZeQHB8EeIIvCFespMoOBRfundpKlMe0jp0+dTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957633;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=T55V8lF4URDmpHAyjaReIrxaMwPkRAXGa2nbr+LbloM=;
	b=Y75mlimrIgZl/I/efUVctO8pQxWMPCwuDsqqlFSRSI3UZDxOkjP/zJoK1E3ZGX2SFGuG
	 sFXiWRWATk4x8xzKPMVpfIXMo3QCR21WHzZH4jOTuVXGmhMGhtv9M95pcW9WQxi+rdF+H
	 8UfzQTYhJ9dayT0Yk/0RSJ/QtTdXobbXPGXpB77eXjjxXipg9c0AkJ3SdaquyvBfWGSRN
	 YajqNQFVyDTeL7zvwg7S/uLtrrQzeWVtdvuUeOs/CbktCjDsdnoNksPU4wtyg3dDmA1rU
	 rTzcqg7TmoHQESZxR8enCYL9/WVF0cfq/kwTtFEhFDp5ZHBcMHVWKIwxO5WOJkf1p/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B4XkPdPi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EBD0606A696;
	Tue, 22 Dec 2026 16:40:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B4XkPdPi
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797957633;
	b=tHP8tVjUsK+LzMBrHJV+zOu2UBFlD0XnZ9/XmXRNhvj5vA46+hY4c21rZF7Kin3OvzVJ
	 Pcgz7B3l6XXbb5e/dOS072SPLinQ9b3dDtN8yB7jHpBj07xZ2uvXze0W/+BQcm2NwmCg5
	 YxE+yKWqpXFrRNoUhV5Yhmh80y2QhqeoS1w5DoW4xiO3f7gtQknfw1GBSd59A0lrJKrkt
	 YujdbSCfMtIIGGxsB9SVF2iNHx2vuA4fAT/bz5SM8XQpM4D2NXPS0Vx/Hx3CyZPy9w0Vs
	 lMmrD+Fkh/I8JyL6UwKrdIkxyzDpgc2cPrdgCwYb9XVAm7Cv4vAbFfhgOUxocvwJDaQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797957633;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=T55V8lF4URDmpHAyjaReIrxaMwPkRAXGa2nbr+LbloM=;
	b=D/JOADxZ4BkWJCZVH5w3jSUWiGDygBd5kNqQFaBsDkeUQTFJJ2JJv62hz51FCNktmoBR
	 HcSLhWDbT48JloJO/J2r790310fjhEBHt3O+Zd9nIwErcz985EIEdXDkOcLssr4hwRBDP
	 7igJY4x71qlKRtaEPBvy2NGC2V4ofdGqK5oxvzoYSO1Ko7zilviZmVn7SxWnRj97Rutzk
	 +wuiF+YvyzJAVs5ia2nEv0K0MQG6qSi6R4EGZNzAB80wayZz1W7vgy++NyxDI4PLfaVzf
	 N26YkgJEh5H+HSos7m/jx9O3Gkmla0daJByDHpoZA/tbXpDoWqo4mdE3b+NzEH1XnAw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E9A651F000E8;
	Tue, 22 Dec 2026 16:40:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957633;
	bh=T55V8lF4URDmpHAyjaReIrxaMwPkRAXGa2nbr+LbloM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=B4XkPdPi/F5cqm/tg/oYBKfFkEIVAT5UdPrE8hsdA4mtZWdqx0zb6pNUdETYBrQmF
	 SDQsDZiXWtYWCh6+yFg/3xvwYElMLtJjTiDjB21yxIOvMURtIAfqD23Fczc0yZTNHm
	 +DKUwvbfTy/9mnMQkwy2co3ZDromxwXFUY9b4DlR801n2uOBLFbSL4hFYHbWQrzBEn
	 rbciBUY3cBw8z4lolINjFmfdq4bW7m8xGEqdJ4DCqPuoYyFIEtbuyx1mAmr69+TCB+
	 7ye02LV7UPzZ7L/jV2FPDoCOcLpJ4Vv9HcIPp5ksTUfcEAT3Qvald/k2bC4xHFt1ho
	 +2GMk/D+iUeTA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 72DB95693C;
	Tue, 22 Dec 2026 16:40:31 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 17:40:27 +0100
Subject: [PATCH v14 02/23] iomap: add a helper to mark a range of a folio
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
Message-Id: <20261222-b4-ntfs-delalloc-fixes-v14-2-bd44bfa84fa7@proton.me>
References: <20261222-b4-ntfs-delalloc-fixes-v14-0-bd44bfa84fa7@proton.me>
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v14-0-bd44bfa84fa7@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Baolin Liu <liubaolin@kylinos.cn>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3788;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=suMim096ON9d6lgiFNj4EtNunmwk3m6e96in0j03+VA=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyt5b/+9xztln9SWKYceTz5UUHX6x8svAkruvYVHBOTP
 xl8tPVuRykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTACbyQYKR4ccJt3fWu9P/LakT
 XLz5yoRDFwIso5Rt5v56Y/LW9JhRaTPDP60MvsuFVr6Rr891zdlcEy3P0vPl1z/Oup/Sb0LSp0c
 pcgEA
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
 fs/iomap/buffered-io.c | 35 +++++++++++++++++++++++++++++------
 include/linux/iomap.h  |  1 +
 2 files changed, 30 insertions(+), 6 deletions(-)

diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
index 35969318a57..57eb9886704 100644
--- a/fs/iomap/buffered-io.c
+++ b/fs/iomap/buffered-io.c
@@ -847,15 +847,38 @@ void iomap_invalidate_folio(struct folio *folio, size_t offset, size_t len)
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
+	/* As in folio_mark_dirty(), readahead can have left the flag set. */
+	if (folio_test_reclaim(folio))
+		folio_clear_reclaim(folio);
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


