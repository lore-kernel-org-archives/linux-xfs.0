Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797836605;
	b=AuSJozE1gAt+ygEl9YdnLqflq00QYxnToMgVouWZBsOqUD2mCnEXnd+Jh8bcqfTedoM+
	 X4Xd2nyxBsRDie/wp2+j0OWy5FQpbs1V85n4LPPfaek+gNdAXpEF3FS8mCn7UnXE1HebW
	 e14dsJ+Sh5TI4M27q42Gqd6Mgs+5hyF2kOHFhHje0/gCEKX98UavLwL7eVswcVCtBZkGl
	 QWDM9LKseKJq2pOhLzvCM/hi2BMJA6dR6iO2EIJXs7QczBRzN4cMsa1sX2DZlGa2IMeMB
	 pk2ESno3OHR1MEi1qMXr88/moswbjYREe03YbayyyJvXoCLCt0SeBIihE1DZvwDEwBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836605;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nW46OrbfChPKPS3Pu7UZgLPiZ2jb+kljBGEPGMORy/s=;
	b=fN+9oGs5r5DDo5VGEyMrgZr6HduZkMwNjjVsHaAXGltG1p3tD1tQdVDTmw7uCYXs1oSB
	 s54F5lDCxLO1hE9U0XMNds2iiJFN8P7J8jzOJo2jsX9Jw321Vwr8piqyRIMmFCKudG+gu
	 oVoboY2V6kqKy6A/I4n3Pdsnn99tsCyU9b7iTjv2q9CAim9FVAmtKJjdAn+E3quV1is32
	 ZRF2MoiGsEwxyEuaKZtxnquLNnrJs5eNgqntCQkqGENfIAM40tVsf720N6HVETSkcb4Wa
	 MGfzH4WIIfBZOqrMeEUdJqlbwz6Mmlqrj/UUJK4aLafbmsHWXwUx0ek1OfJvFPW6IhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=COYOWFiS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16985606A31A;
	Mon, 21 Dec 2026 07:03:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=COYOWFiS
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797836604;
	b=pijffRrEzUsuMk3WcwMTiNA2poyufhSXcncyHKbsEXZjd26KN6Sa1iocSje8B0qJuhr6
	 ey+nvrXsysUaIWHodYDO+hr3919TPogvVp5gUGihB7fCibbiTXpRxgtCu8M+m+OfQKCj2
	 jCr0ncvXmkSx3eJ9USLFN6lS7sj6874d48W/7Z68mhR9J+KlVBlfl7fkVTo0r7AYBKujh
	 wzTzkfhfv5WMGwjy/JW4AzMTvbnQoU8l6Ewg00VOEI1q4B0Kxo9wWaCo3RmzV+Bxq6Ght
	 6uMcHvW04ciqboxST/ICwYmuNyKppUxVXNE1ltIsTa/XmoxH6l+w5Vdk0PgQRypkPAQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797836604;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nW46OrbfChPKPS3Pu7UZgLPiZ2jb+kljBGEPGMORy/s=;
	b=dAmgyfrShVkP/oFjhuQ3mMWaMFQxvwE58ch1bcVIjUs2nEsvxW9pGKXqxdEH+F3WZ/qO
	 2LXou9Qc50IrNlSx8CFB0J2gNdOhrxBB37qVI3yNQhtTGDb5o9P0acFSeUcXp8TfM8W6C
	 NLn6MQDKnpQwMMrZ5rlM8ezDf6qsMCwwL10reclyOJQDUn/JbAXo3X2yoExOePQPHAkew
	 MZzsKBp1498TZxgy/Ekg5FvQ11F376BnUBRDiLbvcK0FA0Kwxd12oZ4KBPHyTO7FKzijw
	 H3qcsSJyMo+f/stWVYxnqQoUtVCwrT4rdW7w05cz0332ILpYWq0AL3XgXVJfmtYgllg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6189D1F000E4;
	Mon, 21 Dec 2026 07:03:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797836604;
	bh=nW46OrbfChPKPS3Pu7UZgLPiZ2jb+kljBGEPGMORy/s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=COYOWFiSmlKnIHekJDBbvqWEu0yUSRsaKkEacf/KftueviaLTvnfR0NwJ+PMjPjpu
	 jI/Tt1baBYudMEHgXgwGEhArJ1eY6ZoOxTzNTgw3wwY/12nvIZp2IYysZEsEHUu1wf
	 t7Rj9404egXr1lq3vWyCI4m+eSmaMaTAfJ+aqLzrkKbueUGlKtp+JO2JCCjbBty3ED
	 KwSUbeWiSw9eqqhxesq0pYjUrLftgqwDW69BWUBj3gG3AMZNeTsP6yvBEAnhPPXPxJ
	 /NO4xeundhsFlS19fwPCr4XubQuO1c4qt8Iy8u67BhB5M4hvHYmlqGOVEUzK6BN9VU
	 Dd/GSz/UvKM0A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E650855F83;
	Mon, 21 Dec 2026 07:03:22 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 08:03:19 +0100
Subject: [PATCH v11 02/20] iomap: add a helper to mark a range of a folio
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
Message-Id: <20261221-b4-ntfs-delalloc-fixes-v11-2-b474fb252ff4@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v11-0-b474fb252ff4@proton.me>
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v11-0-b474fb252ff4@proton.me>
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
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN82aOx4q1I59GipcJFHRsYVaU8Oba1xTUfkyM793hw
 K6+QN+OUhYGMS4GWTFFlo7/N0J8Qr59Whan1Qczh5UJZAgDF6cATETnMsMfzj2GjIa+fg/SDgk7
 VPT8kPGfzmTGM7++zPHa9SMzZqzjZ2S4zZm9OXPJ6f/lL5laj0py7NTN9PFda78l//2MU2e6Gif
 zAwA=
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


