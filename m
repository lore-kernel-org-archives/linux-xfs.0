Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797841234;
	b=f9AbRrrubQQDXDM1MnpSmCFDcruSmdepy7YG6GSsLrPoogmd0w+tjMx/GOjkX48Ez54l
	 k/qfrBAyG/xwo6n/ZPwG49HTWR8UzHbJCTOOhpHDR46jVVQQ4oLhH3R+QcdFFCxAk7ms1
	 PtUc/YvWyIbANPPZRKqcek5/GJESCRzCFdTk8cbk7AUlYoPOZiPPMZfvjdD1WgJCz5dbC
	 Ht++HMzAgeBL6ePLbEa0XbAGCD1Ieald+p2an5F42nly/aQ/BrcZ6HqTdRElLUC/RhSwJ
	 6IYip+BClzNP9M2EjkEMg6EwDZUEUlxEalUT6osIw4uEm2JvJ/Ymhgnux7e3i+762fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841234;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nW46OrbfChPKPS3Pu7UZgLPiZ2jb+kljBGEPGMORy/s=;
	b=fNwPDoeO4e5LJSCgTx6yHsWAtqzMTarv8aR3GlAYn5cOBcb/F3+mYQORw451wa4UZ/VL
	 28oOBpBKxCWmiVb+FjpWcIACr/i3QaDa5iflxd0TQaIYK6o84/70m3Blc7Q7g8STl7QT4
	 IFZVeZhE7lNOU3agLuAbFi4uzvv8sswUy/B90pK9gkNcnGijAMHUBMQLx1mHKCtMHcqds
	 x+Z//8OUlK7ZThNmpZFqIsCoYvMTmKPsohl0kr7/pV0IISp5qxQhlVpqPHNo0SKlHk/PY
	 O1b6dwSTxEZs2xCT0kS4XPDuuV2V5QrWtmhqPPgzPVai+sgK2DG7Fe7YX5nzE4VAOSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A8hJnLLE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1147606A334;
	Mon, 21 Dec 2026 08:20:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A8hJnLLE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797841233;
	b=Ho+0GOwU7oaSWAe3kiFxlfm70U+0nzLywrrz7Kgzjurb5ilwq1yEcl9jFMIuSZf4VNEv
	 8aGfDNPOmSdZWoK3POyiwbHG9ImIbBaoAF6+iDSDho3udRCHhGuz3ik1CVvNx9GHS/PoD
	 kgHE0UnNINmqKf4/ZBc42a/ZQKrRexYAYhdRBLJZigyKog108iRzzl1jMgORlDoAAQGVs
	 crdEsizQvm14uWFfC4BBhlJyqg28A9niLM68EPdo/nmnX3fw42Zx2lNXrJDxtbRqpwf0m
	 yAwJbkGDuodxPbrTBgnYUdvCURVa2RBtF4qluoEhPSGa2/IJ30sd1TE/PogwnR/Mtqg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797841233;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nW46OrbfChPKPS3Pu7UZgLPiZ2jb+kljBGEPGMORy/s=;
	b=LtBbFPegZIwvbbhJ5HBqvoXjZxctBz6BGSqaJbR/QAT7t79K/Sm7PgX6ZdGibia8g1vx
	 Zy8qCKnPvhbQ74ZrKlU/wDIcF7ikYH3di0TEWO3PDcdtg2jc6MLLTORKwo+wrapQqTzlm
	 dKoIeNlngGlcuUoGvd2BL4gLc2vvuS6xgIsLHQYk04vDRfPy0eozIm7UU0ppMta3PyDbl
	 L803q9OVtxS4WJguMBT35jdWqCYjIKJZNUOndA/djTV7sGSLRtqv3MhECWRSLlMC2x7n3
	 +oLswxWUxfmELF/6JZ71uWbLjQb8LF5HWVX27SxC3GCd3g3wAOJse6Mowcam25tLFIg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8423B1F000E4;
	Mon, 21 Dec 2026 08:20:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797841233;
	bh=nW46OrbfChPKPS3Pu7UZgLPiZ2jb+kljBGEPGMORy/s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=A8hJnLLEKnplAKO+KGUh+rsMWXZ5uCPrCmuUAiRRJ4N8dBPqggcN2YggNPZTnh4+C
	 38gRA1pj+V9imxJaWifncx1SzJfyzxvAxSRqpJa2Rr8rtGIX76QVG/RWjd//AeIm7X
	 3KuQC22W9OIys2f06J5lY4UcVTdcxwrd5JNiOk+DOQZUZ8zJXf3vY4GwDEzfAMGl9V
	 5mRMm4xZXpBO6qv2/l1iT7KZZ2JuV+hrKQNVhCIs40ZreLHtau7Rr/E4KqgGSqaszn
	 LIsBXsJE+5sHheNnVAwpou7WIPwfXWAMmgqTiIGyrPMLbNw7qHgcfA2m+B20U5Y5ej
	 ciasTsRyfahLQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0E358560B4;
	Mon, 21 Dec 2026 08:20:32 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 09:20:28 +0100
Subject: [PATCH v12 02/21] iomap: add a helper to mark a range of a folio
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
Message-Id: <20261221-b4-ntfs-delalloc-fixes-v12-2-a08e6c1855ee@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v12-0-a08e6c1855ee@proton.me>
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v12-0-a08e6c1855ee@proton.me>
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
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyNh97Llhk7Ha6v2Koc9+7of151ZoZ0voTXIbNVwr9uv
 XuLKeNrRykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTACaybA8jw/HEHTZiwf1v4wps
 tI8WznOZ+ud3354C5p3GTKeVNvWY2TD8T/14R9f+8GRV7VeJJv1yDzy55le6FYneYhP585Dj28k
 HjAA=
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


