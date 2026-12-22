Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797899157;
	b=0uTb48DwHmDQmJYyyN/InhIuh3WNesIqWNFFyT0iS4SUUmHjzvJ3rqb3rqtYF1B7DTv8
	 UDNBkLI/2CMoBQAB5CHhDIc8UTMjhNEyQ4krU32Pel16PdJ2jisgXnqvgZc+aiNrn3Uat
	 ohN8Oa1CVbyfpIEuSWrlsifiyN6AtBTXCfCWcixTmlORXd0IZdccxPxNdkq/p5PQQ0oo9
	 Mnis1wFyCgEJyRuh9Zdz+cc4fdEDkh8H1czvDF1J5Ry4vbbglh2kPmNrXKKux8PqxyNAA
	 btZFUm56Y2L5UEy5xnxxbuirkJGz9IGRq1rTY0VpzRREa3KPgtsGXdjt+tkftCjLtKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797899157;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pXmCimS/GTV/kwZ0p4h5cwIuqnAzpmJvtl5M7EU8MCk=;
	b=BWVjLZoQiMtEcYBMdc2NAU3fICsQnLOknP6hoBgip8pcvuXugm36nDWzsC9keUykVGym
	 mZS6cX5vu5XD+J/crJh0SuNOeMyKyocx+fOMCQQ5uaM3ECVdUZvQ1EVoEctV8Ml0fh82X
	 CfS3/AanG1/Ca7SKVvDu6mrb7YLX4rPGFviubjg0Ptzmo0Pxha876kw6nieafrz60RgXh
	 YkTiOyNCPWw0d+BTTvEJdXmTdMQbcgAnfXLVYG0dHTUTYib6cJdxPJCBtrjpmv9RpqZpf
	 Kbdtr2Xmvk0mbDVy/k0idfJw9xCZT+H0lKXMPLZMegbs0OYNLngPDfCyNkruefWv52A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dN0Y/96N";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5727F606A33B;
	Tue, 22 Dec 2026 00:25:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dN0Y/96N
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797899157;
	b=Aww3m5NtHATgN9wI2iKjC6qoODFeJhV21i5M03iHID0th7l5HOf4dS4qFyCtLdrK3SdL
	 Ag9L1Fqz1TRPmBzd26Ivo88vEB8k1EF4SUtBWKe9+mpHO2WAyJQwTh4WLP6DEBckH7Aui
	 0KZsIHGw+CgteIKsiOs7ZMstvG+mnt6Set3ecTZrdQutvHMQbIyKzOHCTlZvmoENRqd4e
	 9EmtpI8b8qvVMm2MFZNqcvSGSo8ObmnK6iFvSrgkz+E7YHj94nBDFuNuS0fc490BHzyak
	 gX2C3THNNdDZYvu+eQZ9NfEe5dYjz1/VkYqqj6Nj5r4CsrXyGVxLkVTAM3jLckUy+YQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797899157;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pXmCimS/GTV/kwZ0p4h5cwIuqnAzpmJvtl5M7EU8MCk=;
	b=17kMP2paJ9v2+e6qbpa3iEl71A4WIQNU+9aRs9AdkSjJDpBR3GzSIDocner0gzFNNyQs
	 ymOzVw0IXGJFIU9KSTNlcH/EfE/ZX0koNoLZduzAc57dkOubDvOrOUBGaYHbWkJMfsdRL
	 Sm46jMbi6bQGdhZZs8pajxm00ArvJA5ygUjtT2VPWbfPzxD1KwXiajblALvT5N8kafyxL
	 9R6gm8UC+/+yqVrViBDW3LdgU/oqpkXTAgIrrkSgrRBYTavQQDU0mI+72QWHOyU0IDaIv
	 htjy+Ly34nd5ELxc/Gpu06JHk3vgIsdmeoaM3cOZP85dBG5vE2AkHa6p+MMIK8XR2yg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 497371F000DA;
	Tue, 22 Dec 2026 00:25:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797899157;
	bh=pXmCimS/GTV/kwZ0p4h5cwIuqnAzpmJvtl5M7EU8MCk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dN0Y/96N2xLmJ9M3v2l4x5/BP/Cs7extsSv68rqHueiD70aSPYGPEWrXySS0imMEQ
	 qo6+emCkEQmmjJXNwKCcTvGyXcc21xIf+6ngkVVS/zDqsgzVDOK4IiW+p80rGzMgJC
	 Zy7I+RnkNleZIeJpoYsdfVpM9hO3yJ9wTZKwOFvSlsAqjIzQYug5Hv9vOvTMrB/u5k
	 0AyQ2UhbpMT+Th+iD9+B1CjjYtc/i30U0Mj3OT1JYAb/Kgzg5j792bb5l27wce5Zxn
	 8Xc585xRvvd7/baE3GgEDf8PvBwYwC3k1wdc1OvOpHOUYLEHKFbKIcNhMtOC31pTsU
	 LSINzfhs1z1wA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CF18456555;
	Tue, 22 Dec 2026 00:25:55 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 01:25:51 +0100
Subject: [PATCH v13 02/22] iomap: add a helper to mark a range of a folio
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
Message-Id: <20261222-b4-ntfs-delalloc-fixes-v13-2-6c1c5ef47a43@proton.me>
References: <20261222-b4-ntfs-delalloc-fixes-v13-0-6c1c5ef47a43@proton.me>
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v13-0-6c1c5ef47a43@proton.me>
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
 bh=G5esWJXpj/TsHcqgjWfDJVUAErCwPPhlxfE5xnST9c0=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzNw/2bd7tVvXrKenrhZrmoZSdPfvwxR7LLpdNYwj3dM
 SH0md+mjlIWBjEuBlkxRZaO/zdCfEK+fVoWp9UHM4eVCWQIAxenAEwkJ47hf7HtQs8FHNdvKt7z
 26uStCX59SlGm//iT+TzGTd/6VOL3sPwz5DT83Wq0sbvZ6dz9D9Q8uPM8vky/62D1pezAsKze3+
 b8QAA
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
index 35969318a57..18d215de17d 100644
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


