Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797957643;
	b=IJg/suiX/VakbGICHF16XwfMar/G2fQ3mG6nId8t29GPhBbgkj/ukkjbUyyQ+oOGCDQg
	 jBRhRyGMliZfppNHEfyK0GxYlwwV+JyZoLowoqLZaRYpt5srD14PA3ga39pSoQ7C/BSZQ
	 qIMs7RXAXrx6qIyZ0E18anr9KtdmZ0b/5koTetasPhDQZVeIrISTn+stzMhysqV9Rs+VS
	 BSZBuWFrzJK8uqdYdyxAlFKOxWOrM8uPd2SVWP/u1Gr+PqB9IDOv+6tGyAKt8nvkQfPRf
	 09J+WEjwh23MNaw4hNuo/Sjzvf7SAuXPWCvWxjE1Qpw0kPsi+0YXYyabkHeeoKTHMvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957643;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9xbS4K3rV8eUHyjz9FGURv8gODCdQfH150yDUNzY0/g=;
	b=X03t/249qJQmmINAm6b94x6BEm6IhV3rf6abIn6vmTvVtUFTdvgKNDyWfoAAhZviB1W4
	 uzUNVNlmBg704tFwLqXzHvb1Oq3otRPkoCHMgxKGiohe+QML3msP++te4j/KO7ORnEGY4
	 5Y14nDusAZ/93sEr3O7gW4HYpvzIllUd54Q7pYIZLO3TAfNdehKiwZKcbBtsA778494T7
	 Rx2JVg1Gogfz7jO4IXdjaqqdKSKX/De6oq3qzgFt3fH6O2AGJa6KPR9WImGfLNjOAeHUM
	 faMZdm9rwoQV64LLDk+tTBntGpC2N7PlIlQYTb+VEhhTnuQGAIAy/OZokN0faPVExtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gHWEb93I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80A50606B35C;
	Tue, 22 Dec 2026 16:40:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gHWEb93I
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797957643;
	b=qsMxld9g939JVFm9eEZVnqJ0NGIPZC4ogBT7kAcTRO6eLzI6c7JJht86r/6O6q/k9Y3F
	 b740THPMlGoqnJNgPkeMojxj7/X2MAlsKfxwxhsdKCeo42AQl8MAjI7d64Ra5NHGLM3oP
	 xDaBerBKm0mbktTf39mMajnOzQailt87PzuAvWRTZBAlLAFiCDGct4Moe5uO6XTShi/a9
	 pslBb0wEV88NhieMAZDM99/fX2PGWPe9EQxqnA5P5XFiA9pD1iEr5yNZRhZWw42StoolR
	 4mcpJtE1f3TOC424FB2Z1xtGF3wP9pjKtFTxww5tzs6qgkRhxifPbH4ODLpeYaAr/NA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797957643;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9xbS4K3rV8eUHyjz9FGURv8gODCdQfH150yDUNzY0/g=;
	b=liN4xnVpHuOuFk7+zH8DpxJSg9NS3tsjhCRaAbszanQrkOQHaO2mZsVhZ2v94GOzj9JR
	 3BvGHpLle6PgT09LbKgn616w552C7rfQ345l+mBX30rOO1nQ/+I+oa9iNebESWhymPvJ3
	 haWwZe+gUrqDx2p9Bk8J5IHR6D3o2rz1CFR4XzTRA5ZOG2FXcdOm8WDTfrwVeDxsp69yO
	 lGc6ZAZpefjjWG2jePi6FqF2n8nF0GoS6+tqBTMEq9hI9UUFqgCdz06ZTai4T15mHstM8
	 bsLyJsmZIJ9kKzEYXka+63bACvdL2G/SCU9tKvMsWUX4Kqb4FVhfU+aY1As06bhExOw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E57981F01554;
	Tue, 22 Dec 2026 16:40:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957643;
	bh=9xbS4K3rV8eUHyjz9FGURv8gODCdQfH150yDUNzY0/g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gHWEb93IaXABymSNRqZ5/f8ZqKZT4gvTykXPZSI5f5jyIsXnmfb0Ps74aVCmlb47Z
	 zAAuxzmkdJTqrtiTzaOhkS+AIbkJ3bvY+WcUNRdW0ruKmFOf2CvM/FAoyPV6LkfBzW
	 Xu0rAtlgKQgEz7YLC0LdT/k1ZMsyQKGvlUk0m41vuPP8i+XTvfBaqlszSdD8E1I2Jl
	 c951Nx6E8eaMssamLzeHANrV9wB4izVNG/DvLPZQtZtUxB7C2fPaLdEQKS9xRK9p1y
	 ZBI1SGQdviD7BNt6+lwWfZr5t6PNhAazrRNK1ZU/Dn6TzYns+Swh7RdLrg3+kDL9M5
	 Y0mh4y5syB9xw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9818356988;
	Tue, 22 Dec 2026 16:40:36 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 17:40:48 +0100
Subject: [PATCH v14 23/23] ntfs: release delalloc reservations of a punched
 or collapsed range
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
Message-Id: <20261222-b4-ntfs-delalloc-fixes-v14-23-bd44bfa84fa7@proton.me>
References: <20261222-b4-ntfs-delalloc-fixes-v14-0-bd44bfa84fa7@proton.me>
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v14-0-bd44bfa84fa7@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4921;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=IvTtDCK5mSbR4aGvw07aO5Whgjgy8magjaEkg0E0Ad0=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyt5X8zvH7vb1qsMnm5vMWPyeUy9RPa9xhPifhy2S3EN
 eWnx7Q9HaUsDGJcDLJiiiwd/2+E+IR8+7QsTqsPZg4rE8gQBi5OAZjI4gRGhqNlX2fsOynixPha
 PlGONWi++kmv0zdOzfSJztB+9qciai/D/9jQ9QJpoQ1rjrxbnyP30n65idI/7Y9V7wRdH/w591s
 tiAcA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

When writeback fails to allocate a cluster, iomap leaves its folios
clean, while the cluster stays delalloc and keeps its reservation.
A hole punch or a collapse of the range then takes the delalloc run out
of the runlist. Only runs with clusters on disk are freed, so the
reservation is lost, and the volume has less free space until it is
unmounted.

Reproducer: write 32 KiB into a hole and fsync() with an injected
allocation failure. After the fsync() has failed, punch or collapse
the range and unlink the file. With 4 KiB clusters, three clusters were
lost.

Release the reservation of the delalloc runs that are taken out, as
truncate and eviction do.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/attrib.c | 35 ++++++++++++++++++-----------------
 1 file changed, 18 insertions(+), 17 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 74780140358..1dab1281cb6 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -4477,24 +4477,27 @@ static int ntfs_attr_make_resident(struct ntfs_inode *ni, struct ntfs_attr_searc
 }
 
 /*
- * ntfs_release_delalloc_from - give back the reservation of delalloc runs
- * @ni:		non-resident ntfs attribute whose runlist is about to be truncated
- * @start_vcn:	first vcn that is cut off
+ * ntfs_release_delalloc_runs - give back the reservation of delalloc runs
+ * @ni:		non-resident ntfs attribute the runs belong to
+ * @rl:		runlist of @ni, or the runs that were taken out of it
+ * @start_vcn:	first vcn of @rl that goes away
  *
  * Delayed allocation reserves vol->dirty_clusters for every LCN_DELALLOC
  * cluster when the buffered write is done and only gives it back when
- * writeback allocates the clusters.  Runs cut off by a truncate, or left in
- * the runlist of an inode that is evicted, never reach writeback (their dirty
- * folios are dropped from the page cache), so their reservation has to be
- * released here or it is lost until unmount.
+ * writeback allocates the clusters.  Runs that a truncate, a hole punch or a
+ * collapse takes out, or that are left in the runlist of an inode that is
+ * evicted, never reach writeback (their dirty folios are dropped from the page
+ * cache), so their reservation has to be released here or it is lost until
+ * unmount.
  *
  * The runlist must be locked for writing, except at eviction (see
  * ntfs_release_delalloc_evicted()).  It need not be mapped completely:
  * delalloc runs only exist in fragments of the runlist that are mapped.
  */
-static void __ntfs_release_delalloc_from(struct ntfs_inode *ni, s64 start_vcn)
+static void ntfs_release_delalloc_runs(struct ntfs_inode *ni,
+				       const struct runlist_element *rl,
+				       s64 start_vcn)
 {
-	struct runlist_element *rl = ni->runlist.rl;
 	s64 nr = 0;
 
 	for (; rl && rl->length; rl++) {
@@ -4508,12 +4511,6 @@ static void __ntfs_release_delalloc_from(struct ntfs_inode *ni, s64 start_vcn)
 	ni->i_dealloc_clusters -= min_t(s64, nr, ni->i_dealloc_clusters);
 }
 
-static void ntfs_release_delalloc_from(struct ntfs_inode *ni, s64 start_vcn)
-{
-	lockdep_assert_held_write(&ni->runlist.lock);
-	__ntfs_release_delalloc_from(ni, start_vcn);
-}
-
 /*
  * The inode is being evicted, so nobody else can reach its runlist.  Release
  * without the runlist lock: eviction runs from memory reclaim, and taking the
@@ -4522,7 +4519,7 @@ static void ntfs_release_delalloc_from(struct ntfs_inode *ni, s64 start_vcn)
  */
 void ntfs_release_delalloc_evicted(struct ntfs_inode *ni)
 {
-	__ntfs_release_delalloc_from(ni, 0);
+	ntfs_release_delalloc_runs(ni, ni->runlist.rl, 0);
 }
 
 /*
@@ -4754,7 +4751,7 @@ static int ntfs_non_resident_attr_shrink(struct ntfs_inode *ni,
 		}
 		ntfs_attr_put_search_ctx(ctx);
 
-		ntfs_release_delalloc_from(ni, first_free_vcn);
+		ntfs_release_delalloc_runs(ni, ni->runlist.rl, first_free_vcn);
 
 		/* Truncate the runlist itself. */
 		if (ntfs_rl_truncate_nolock(vol, &ni->runlist, first_free_vcn)) {
@@ -6206,6 +6203,8 @@ int ntfs_non_resident_attr_collapse_range(struct ntfs_inode *ni, s64 start_vcn,
 	}
 	ni->runlist.rl = rl;
 	ni->runlist.count = new_rl_cnt;
+	/* A failed writeback leaves delalloc runs behind. */
+	ntfs_release_delalloc_runs(ni, punch_rl, 0);
 
 	ni->allocated_size -= ntfs_cluster_to_bytes(vol, len);
 	if (ni->data_size > ntfs_cluster_to_bytes(vol, start_vcn)) {
@@ -6302,6 +6301,8 @@ int ntfs_non_resident_attr_punch_hole(struct ntfs_inode *ni, s64 start_vcn, s64
 	}
 	ni->runlist.rl = rl;
 	ni->runlist.count = new_rl_count;
+	/* A failed writeback leaves delalloc runs behind. */
+	ntfs_release_delalloc_runs(ni, punch_rl, 0);
 
 	ret = ntfs_attr_update_mapping_pairs_locked(ni, 0, ni);
 	up_write(&ni->runlist.lock);

-- 
2.56.1


