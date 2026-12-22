Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797899169;
	b=CELTb2fl/FdtHtSQ7rLveoZTjEUzf/5DsXWLKTa7F56F0aE5hGo7AnnAs0C6xeXbUsTk
	 /RnWxy1d9guYYJrxed5yPwt2/yjiowvwXzuHLNlWIX+DE5oeGjqOPfhELQQLq/oH8NoWb
	 YhVcjRq4e6mpx1+VnkglpkZpaCQB56+caC9bE4siSdtEIUVoYEL5r89tEDVAi3rBZBIVp
	 CfOtsh76e6WtWY/jcjulXZWf3g8a5YQTuahMNLIjxbK9vrx60f/USAt0p1Cyu9g0qdeas
	 s6kuzqPtGK4RQ8OxcM126fllsFtrsIbKua2aPr9JNya124he77omF9jTF6F60qI52VA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797899169;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8aB2hERBX5QknEHZhr342f9WJLjh++S3n97+9WDMlmY=;
	b=YwfGdTqjYb87l70ja0WoIEYtKhDfLy2e4GPcZans+k88J5/SfeRTfgpYvKFJonUpScR0
	 qZ6sbDTCUDueSMGLUPds1kpKw3cgfXbiD625TjxWK0hoVWIs+xMqCwmUlPy+O0wTWy2Mm
	 dVaPWrHGEkD0x9gclg3abh7d6z+B7VcsEpjq0tpYAUK0p/UPnNvTuw+h7QLjVur53Io2/
	 x2Ln1yWLpqzMPTqPIVBWGSW6dFfBSGc/imuN4flvp7s3r2V19nJfhakZY8ZPqxuhryr/o
	 u5iSUTp2RWSyoxdYKb5bzBmGKlDsrWDixLhZANhyA9763TsT1t7ynEWNzkSqF6tI86A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WFGJtMY5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F15A960A2619;
	Tue, 22 Dec 2026 00:26:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WFGJtMY5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797899168;
	b=Zj6XoSGopib36TC823yUojk4NpAPsCGX3YvI8F6GrylgFBnA8xsLDXz5JboTbDex9F4c
	 Nw+ohN6xSZP3X0qXxOT4mLdSAjvUmT416bd8tl+hOGwBxQzQh1ayjKL399ILKXSd/P5l7
	 gbqKDw7xMR08S4MXoNpQ3OQUC38S66rtSstAg3c/C2GXpQcTghStIp8uZxUkeO7nEkNpv
	 7LBiFtlAebShmM+J42xiNoY3BUslUlkzvehXR4anu74Utn5qxwyS2SOc6yMMWVW7A3JlX
	 sbv27vrIo3nJx9/ytIJdeE1t7edGMRp8KRkEYHaqVAGQf4CD0fIk8UiQrZjF/5HjosA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797899168;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8aB2hERBX5QknEHZhr342f9WJLjh++S3n97+9WDMlmY=;
	b=pBDMhrbSd280BZuW2bT6ZWk5NeHS/E6gfm+tHolcM6bW9nYYL6D/Iy+Eib4rBVyBsvgJ
	 n1rYR8BSxgV3G9sy2FltxNu/x6219Jec7xyBkrccz7KSxwX5Qs3dlN0Ui+hrFKoqHz9JM
	 qb/nhTOZlIbdTqLWutWFpp/vuNsLSFNzcy+CzyB4GFk7t56TSKncC8A/6Erdxofmc7sJL
	 wpE1smQlIvNAlxi5W8qJGg04B5gB6GM0HN2FQ81eQBU9+njfzSbArYg3uQuF1+10VDemH
	 WfQ8R5ZT1A2B+bAGiZMfFzLh8FbVD1UVMM4aCff6co7sJxlXPncKrBO+0vUNDPKpf9A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F1EFF1F000E7;
	Tue, 22 Dec 2026 00:26:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797899168;
	bh=8aB2hERBX5QknEHZhr342f9WJLjh++S3n97+9WDMlmY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WFGJtMY5Q0dpXIPdevNfnYwRJH6+YNPS0razrlobDLStA+l6JqweDd7BFXM70g5P5
	 zGp7qzPnrqip4UBMKz8gBnZTO1Ma+8yj2LztdqB4rS3a2o2aofKWmp/QhlBQ39AHD+
	 EoUftckHGpYE8RjIFSlkYneKTDq1qpwuexJgJMYy1mh07InZd8ifroRiizw7YOcCoe
	 GODyJn2nITNUhvyPlZZLdYwWCy4Ub/zO9q3k7lSMWzCoSGCE8wX6/wdCS910An+atV
	 xUe4ow85WCmNERD0rxYrhWBnFU8iIPhJd9AnhOgRXsiz33sNo+BWoF9D3T3hkb7Rj9
	 fdK4FMKMh1UMg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 76131565A7;
	Tue, 22 Dec 2026 00:26:00 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 01:26:11 +0100
Subject: [PATCH v13 22/22] ntfs: release delalloc reservations of a punched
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
Message-Id: <20261222-b4-ntfs-delalloc-fixes-v13-22-6c1c5ef47a43@proton.me>
References: <20261222-b4-ntfs-delalloc-fixes-v13-0-6c1c5ef47a43@proton.me>
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v13-0-6c1c5ef47a43@proton.me>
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
 bh=aF9ijncQgg105VTKwVAn8Zm8cNeiJ23SVaXz5sIS5rQ=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzNwxPn5t7cuene/h9nWW4ej7TUP3Q9qWH67uCqpT7l1
 qtq7v0N7ShlYRDjYpAVU2Tp+H8jxCfk26dlcVp9MHNYmUCGMHBxCsBEDOcx/HdQd+327eULsbxT
 XSn942fs41mtwmGHmG4vCGnnnfC2vY6R4XLs8dqFsqqvP2toijwW/ioR1sbQF5W2iFGl17m64GY
 kKwA=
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
index 26429b690ff..d670b365720 100644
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
@@ -4746,7 +4743,7 @@ static int ntfs_non_resident_attr_shrink(struct ntfs_inode *ni,
 		}
 		ntfs_attr_put_search_ctx(ctx);
 
-		ntfs_release_delalloc_from(ni, first_free_vcn);
+		ntfs_release_delalloc_runs(ni, ni->runlist.rl, first_free_vcn);
 
 		/* Truncate the runlist itself. */
 		if (ntfs_rl_truncate_nolock(vol, &ni->runlist, first_free_vcn)) {
@@ -6193,6 +6190,8 @@ int ntfs_non_resident_attr_collapse_range(struct ntfs_inode *ni, s64 start_vcn,
 	}
 	ni->runlist.rl = rl;
 	ni->runlist.count = new_rl_cnt;
+	/* A failed writeback leaves delalloc runs behind. */
+	ntfs_release_delalloc_runs(ni, punch_rl, 0);
 
 	ni->allocated_size -= ntfs_cluster_to_bytes(vol, len);
 	if (ni->data_size > ntfs_cluster_to_bytes(vol, start_vcn)) {
@@ -6289,6 +6288,8 @@ int ntfs_non_resident_attr_punch_hole(struct ntfs_inode *ni, s64 start_vcn, s64
 	}
 	ni->runlist.rl = rl;
 	ni->runlist.count = new_rl_count;
+	/* A failed writeback leaves delalloc runs behind. */
+	ntfs_release_delalloc_runs(ni, punch_rl, 0);
 
 	ret = ntfs_attr_update_mapping_pairs_locked(ni, 0, ni);
 	up_write(&ni->runlist.lock);

-- 
2.56.1


