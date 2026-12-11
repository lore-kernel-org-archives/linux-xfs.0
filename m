Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796978105;
	b=Yt9GKSKhSbfZlMub9L1PzA0w90qGD79r6cSI68jJASo9uYcGbOAauWAiasX2eb1XfEKa
	 zpSLDz3CxHBtGDv5DP9q+D9LGu/Nnd7mQVxyIytkxidMyhhhEIxXzP3E2VllaBn9K8wGz
	 CxoVcPzcaEa99E97fVyN4F1AJpeCXGi4UV/KJHlr3ssXLcDuECcYlE8j9nYBe/s5b5nxY
	 Z4eHPWF8oUfJo7NFhPVczW8iAjw2SebOJInbTSBO0g0rVVhcQx5+O0+HeftNPKNHkGhHC
	 G/sXL1qbj8di4jf8feQfERB7aEbjzM1pC6107ty8wQApAfbwu8xezbyK1b7nlPx2faw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978105;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=h0BEpQtjmwGKZYxuB3iNSMSJ+ElxVuUDehCOLfOnI8U=;
	b=m/OVps546BtkhW9d6EiN28NSE8ED6BiaEVTKqVeJ9v6HxHqQvRWCsbofS3OsudqG/Qyx
	 XM/EzHFUOPa8vM5lavES8D4XJ4ZywAaPSP2LgzWBkITfyVLvFAZ81JyHmANSebbTOF6Qx
	 5dkvg4ge+0SoYfWGS91hwdaV2ajjHplT+xcktkiSUOuNmkC66LG7A6DWqhYQUqglUoCAZ
	 FNa6koVeuJMLbAItz/Z0n1ZO36NFks0182iSc7GTcHtio0IgnV2+vPaoWpsYpPANUgaQw
	 30rNS9Rblyab3bTtW3OCc/8vJSKh4r/uvLp+CqagEE7wal1dVur9kwp4vhhX057IGAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gNEfLYVV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10753607EB6E;
	Fri, 11 Dec 2026 08:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gNEfLYVV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796978105;
	b=fSo7q9IYnM0jXU/XqX3yCMccuLqOHfOuT4+hd/oI79MHWhuD0prbh4F0pBnfrDggmfn2
	 o8vhJaGV057jHJhcau0YO86pZkogWIGyxkAnf0s5J17yaLFU6RTnvZOO3JVsysSuCiGUg
	 dAyIBPpuaOKFVTNvBxAJf4hjWIyD4VBEF0KPeo/dsBm/vQrYKDLYAckJFJ7gLFr3khl7N
	 exYJ0obkja4XPijdUWHb65u7p3tKpIe+PSd9MeRukffoWm/alJ4GDi3JPOGeLIMa958Gg
	 l6P0Q4AUcpIOFr8mPLYkBpLSUTl5E+d6DjBZL+seVgkFj6fAJMi82B9QrMoRwF25ZzQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796978105;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=h0BEpQtjmwGKZYxuB3iNSMSJ+ElxVuUDehCOLfOnI8U=;
	b=ZKXFHctqxxLimXBAN2nA9ZG5ehLOBwmRl4DvfJ3yKXNribGw+OwMKHVGTYXGqlQ+DR4E
	 YjqhYn+f52G1FvEsDmwG977bNNiTceRf+OiJSbyCM9jmkx7+1VgRw3KzXq9srGcpJ2J/h
	 6uNZa8dqKyyHwfYWpsPmKWkY1mqiE89PiRG3Qy9AlYfAzu2d0g6SHV+XCSlnkcttwie/G
	 zbL+uoQvxpsptKNoBYtWxQOZD0UQUzQ7by8QMcCdpL83RcIVlysIKef2+Uoj4nPDKZPxV
	 q/5tSBCCY6Y+0UwvN7WS5VkiFEXL0e5zqAAPeU+Q8LP4sHX+YQBPSZUon0YsNG3LMlg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 357BC1F00AD6;
	Fri, 11 Dec 2026 08:35:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796978104;
	bh=h0BEpQtjmwGKZYxuB3iNSMSJ+ElxVuUDehCOLfOnI8U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gNEfLYVVsopSVGi+KQNJ/C0SeDaMEsNIJfQ0qv40Za0Wg12MVoaIHli3kVQEQ7fJC
	 C8tUg1mSsrIFguRZGFmlpSMvb/qQWk8H9ocEbDPA19W5ZROi8rXtv1RJgs1+CIfW0S
	 IX6zyZCch9ypRzAkkREz/Y3tO53sai3G/uqzKyKfA4QVkLtboeDxtRswt5zlLjoLnY
	 zMcNWHynTYu6RTxtAJvQ3rG33jaR+kl51qP8L+P4ItQT/k8B/BYATz5jd+IOyGoBRr
	 W1GdsBaYhTTTZM+7xyN0sIFTv9HgkZh31Lgc5F78nqv+BmhbIWnf4AsPhl4K7IlpS+
	 rBEPu7E23NUDw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A4DCA5272A;
	Fri, 11 Dec 2026 08:34:58 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Fri, 11 Dec 2026 09:35:07 +0100
Subject: [PATCH v8 18/18] ntfs: check and reserve free clusters in one step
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
Message-Id: <20261211-b4-ntfs-delalloc-fixes-v8-18-41e2bcd7b099@proton.me>
References: <20261211-b4-ntfs-delalloc-fixes-v8-0-41e2bcd7b099@proton.me>
In-Reply-To: <20261211-b4-ntfs-delalloc-fixes-v8-0-41e2bcd7b099@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Baolin Liu <liubaolin@kylinos.cn>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=15200;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=i94z/d+dhE3QWCW/HN+7jcQEl6Ck705nU1XKiWdIYoY=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzprWuONc1sc/Yp2/3rnfCN4tVzt1ddZFqttDGaRWuXV
 4vKrsfZHaUsDGJcDLJiiiwd/2+E+IR8+7QsTqsPZg4rE8gQBi5OAZiItAgjw8SKdUuL2aa+8l/g
 z7l2ZpXF2f0yq1pefvaefk59i/WxTcsZGSYIXF0b9PYl09IE9yW6yRYb//7u29dqw76XNfy6oIm
 YLQMA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_write_simple_iomap_begin_non_resident() checks how many clusters
are free with ntfs_available_clusters_count(), but adds the clusters
it needs to dirty_clusters with ntfs_hold_dirty_clusters() only after
it has changed the runlist and dropped its locks. Two buffered writes
to different files can both pass the check for the same free clusters.
Both writes succeed, and writeback of one of them later fails with
-ENOSPC, so its data is lost. Calls to ntfs_cluster_alloc() outside
delayed allocation have the same race. They compare free_clusters minus
dirty_clusters with the count they need before they take clusters from
the bitmap, and a buffered write can reserve those clusters in between.

Replace ntfs_available_clusters_count() with ntfs_reserve_clusters(),
which checks and reserves in one step under a new spinlock,
cluster_count_lock. Every change of free_clusters and dirty_clusters now
takes that lock. The counters stay atomic64_t for the readers that
do not take it, such as statfs().
ntfs_write_simple_iomap_begin_non_resident() now reserves its clusters
before it changes the runlist, and releases the reservation if that
change fails.

ntfs_cluster_alloc() outside delayed allocation and the extension
of the MFT bitmap now reserve their clusters with
ntfs_reserve_clusters() first, so they cannot take clusters that
a buffered write has reserved. When they set the bit of a cluster,
ntfs_take_reserved_clusters() subtracts 1 from free_clusters and from
dirty_clusters in one step, so the free space they leave does not drop
in between. On exit, ntfs_cluster_alloc() releases the part
of the reservation it did not use.

When __ntfs_cluster_free() fails and sets the bits it has cleared again,
the rollback no longer adds those clusters to free_clusters and
the error path no longer subtracts them afterwards. In between,
a concurrent ntfs_reserve_clusters() could reserve clusters that were
already in use again.

For delayed allocation, ntfs_cluster_alloc() now reads free_clusters
after taking lcnbmp_lock, which every bitmap allocation and free holds,
instead of before, so other allocations or frees cannot make the count
stale while it waits for the lock. The new spinlock is used instead
of lcnbmp_lock for the reservations because lcnbmp_lock would make
buffered writes wait for the bitmap search of other allocations and
for fsync(), which writes $Bitmap under that lock.

With 8 processes filling holes of their own files one cluster at a time
on a volume with 32 free clusters, half with buffered writes and half
with fallocate(), the processes together got 33 clusters within
25 rounds, and fsync() of one file failed with ENOSPC. With this patch
they never got more than the 32 free clusters, in over 3000 rounds
at cluster sizes of 512, 4096 and 65536 bytes.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
Reported-by: Baolin Liu <liubaolin@kylinos.cn>
Closes: https://lore.kernel.org/all/d9e5e344-a073-4c1b-b73d-2f2aaecf4066@163.com/
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/iomap.c    |  7 +++----
 fs/ntfs/lcnalloc.c | 36 ++++++++++++++++++++++++++----------
 fs/ntfs/mft.c      |  7 ++++---
 fs/ntfs/super.c    | 48 +++++++++++++++++++++++++++++++++---------------
 fs/ntfs/volume.h   | 27 ++++++++++++++++++++++++++-
 5 files changed, 92 insertions(+), 33 deletions(-)

diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
index 2c5808e0616..d1bccfa6b8b 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -590,7 +590,7 @@ static int ntfs_write_simple_iomap_begin_non_resident(struct inode *inode, loff_
 	if (lcn <= LCN_DELALLOC) {
 		if (lcn < LCN_DELALLOC) {
 			max_clu_count =
-				ntfs_available_clusters_count(vol, max_clu_count);
+				ntfs_reserve_clusters(vol, max_clu_count, true);
 			if (max_clu_count < 0) {
 				err = max_clu_count;
 				up_write(&ni->runlist.lock);
@@ -608,6 +608,7 @@ static int ntfs_write_simple_iomap_begin_non_resident(struct inode *inode, loff_
 			rlc = kmalloc(sizeof(struct runlist_element) * 2,
 					GFP_NOFS);
 			if (!rlc) {
+				ntfs_release_dirty_clusters(vol, max_clu_count);
 				up_write(&ni->runlist.lock);
 				mutex_unlock(&mrec_ni->mrec_lock);
 				return -ENOMEM;
@@ -625,6 +626,7 @@ static int ntfs_write_simple_iomap_begin_non_resident(struct inode *inode, loff_
 					&new_rl_count);
 			if (IS_ERR(rl)) {
 				ntfs_error(vol->sb, "Failed to merge runlists");
+				ntfs_release_dirty_clusters(vol, max_clu_count);
 				up_write(&ni->runlist.lock);
 				mutex_unlock(&mrec_ni->mrec_lock);
 				kfree(rlc);
@@ -647,9 +649,6 @@ static int ntfs_write_simple_iomap_begin_non_resident(struct inode *inode, loff_
 		up_write(&ni->runlist.lock);
 		mutex_unlock(&mrec_ni->mrec_lock);
 
-		if (lcn < LCN_DELALLOC)
-			ntfs_hold_dirty_clusters(vol, max_clu_count);
-
 		iomap->flags = IOMAP_F_NEW;
 		if (lcn <= LCN_HOLE) {
 			loff_t end = offset + length;
diff --git a/fs/ntfs/lcnalloc.c b/fs/ntfs/lcnalloc.c
index 2fbc24e4c64..ba54f9d2878 100644
--- a/fs/ntfs/lcnalloc.c
+++ b/fs/ntfs/lcnalloc.c
@@ -189,7 +189,7 @@ struct runlist_element *ntfs_cluster_alloc(struct ntfs_volume *vol, const s64 st
 {
 	s64 zone_start, zone_end, bmp_pos, bmp_initial_pos, last_read_pos, lcn;
 	s64 prev_lcn = 0, prev_run_len = 0, mft_zone_size;
-	s64 clusters, free_clusters;
+	s64 clusters, taken = 0;
 	loff_t i_size;
 	struct inode *lcnbmp_vi;
 	struct runlist_element *rl = NULL;
@@ -219,14 +219,20 @@ struct runlist_element *ntfs_cluster_alloc(struct ntfs_volume *vol, const s64 st
 
 	if (!NVolFreeClusterKnown(vol))
 		wait_event(vol->free_waitq, NVolFreeClusterKnown(vol));
-	free_clusters = atomic64_read(&vol->free_clusters);
+
+	/*
+	 * Delayed allocation has reserved its clusters already. Reserve the
+	 * others here, so that a buffered write cannot reserve the same free
+	 * clusters while the bitmap search below takes them.
+	 */
+	if (!is_dealloc && ntfs_reserve_clusters(vol, count, false) < 0) {
+		memalloc_nofs_restore(memalloc_flags);
+		return ERR_PTR(-ENOSPC);
+	}
 
 	/* Take the lcnbmp lock for writing. */
 	down_write(&vol->lcnbmp_lock);
-	if (is_dealloc == false)
-		free_clusters -= atomic64_read(&vol->dirty_clusters);
-
-	if (free_clusters < count) {
+	if (is_dealloc && atomic64_read(&vol->free_clusters) < count) {
 		err = -ENOSPC;
 		goto out_restore;
 	}
@@ -416,7 +422,12 @@ struct runlist_element *ntfs_cluster_alloc(struct ntfs_volume *vol, const s64 st
 			need_writeback = 1;
 			ntfs_debug("*byte 0x%x, need_writeback is set.",
 					(unsigned int)*byte);
-			ntfs_dec_free_clusters(vol, 1);
+			if (is_dealloc) {
+				ntfs_dec_free_clusters(vol, 1);
+			} else {
+				ntfs_take_reserved_clusters(vol, 1);
+				taken++;
+			}
 			ntfs_set_lcn_empty_bits(vol, index, 1, 1);
 
 			/*
@@ -801,6 +812,9 @@ switch_to_data1_zone:		search_zone = 2;
 				vol->data1_zone_pos);
 
 out_restore:
+	/* Release what the bitmap search did not take. */
+	if (!is_dealloc)
+		ntfs_release_dirty_clusters(vol, count - taken);
 	up_write(&vol->lcnbmp_lock);
 	memalloc_nofs_restore(memalloc_flags);
 
@@ -1005,8 +1019,12 @@ s64 __ntfs_cluster_free(struct ntfs_inode *ni, const s64 start_vcn, s64 count,
 		/* Update the total done clusters. */
 		total_freed += to_free;
 	}
-	ntfs_inc_free_clusters(vol, real_freed);
+	/*
+	 * A rollback marks clusters in use again that the failed free has
+	 * cleared but not counted as free yet, so the count stays as it is.
+	 */
 	if (likely(!is_rollback)) {
+		ntfs_inc_free_clusters(vol, real_freed);
 		up_write(&vol->lcnbmp_lock);
 		memalloc_nofs_restore(memalloc_flags);
 	}
@@ -1073,8 +1091,6 @@ s64 __ntfs_cluster_free(struct ntfs_inode *ni, const s64 start_vcn, s64 count,
 			"Failed to rollback (error %i).  Leaving inconsistent metadata!  Unmount and run chkdsk.",
 			(int)delta);
 		NVolSetErrors(vol);
-	} else {
-		ntfs_dec_free_clusters(vol, delta);
 	}
 	up_write(&vol->lcnbmp_lock);
 	memalloc_nofs_restore(memalloc_flags);
diff --git a/fs/ntfs/mft.c b/fs/ntfs/mft.c
index 34fccfaa11c..ded9bb36aa6 100644
--- a/fs/ntfs/mft.c
+++ b/fs/ntfs/mft.c
@@ -1406,15 +1406,16 @@ static int ntfs_mft_bitmap_extend_allocation_nolock(struct ntfs_volume *vol)
 	tb = 1 << (lcn & 7ull);
 	/*
 	 * A page skipped by the initial scan has no free bits recorded.
-	 * Honor that and the space reserved for delayed allocation.
+	 * Honor that, and reserve the cluster like ntfs_cluster_alloc()
+	 * does, so that delayed allocation cannot reserve it meanwhile.
 	 */
 	if (*b != 0xff && !(*b & tb) &&
 	    vol->lcn_empty_bits_per_page[ll >> PAGE_SHIFT] &&
-	    ntfs_available_clusters_count(vol, 1) > 0) {
+	    ntfs_reserve_clusters(vol, 1, false) > 0) {
 		/* Next cluster is free, allocate it. */
 		*b |= tb;
 		folio_mark_dirty(folio);
-		ntfs_dec_free_clusters(vol, 1);
+		ntfs_take_reserved_clusters(vol, 1);
 		ntfs_set_lcn_empty_bits(vol, ll >> PAGE_SHIFT, 1, 1);
 		folio_unlock(folio);
 		kunmap_local(b);
diff --git a/fs/ntfs/super.c b/fs/ntfs/super.c
index 39ff56cecf6..dfbc189f87f 100644
--- a/fs/ntfs/super.c
+++ b/fs/ntfs/super.c
@@ -2396,10 +2396,13 @@ s64 get_nr_free_clusters(struct ntfs_volume *vol)
 		nr_free += 64 - (vol->nr_clusters & 63);
 
 	/* If errors occurred we may well have gone below zero, fix this. */
-	if (nr_free < 0)
+	if (nr_free < 0) {
 		nr_free = 0;
-	else
+	} else {
+		spin_lock(&vol->cluster_count_lock);
 		atomic64_set(&vol->free_clusters, nr_free);
+		spin_unlock(&vol->cluster_count_lock);
+	}
 
 	NVolSetFreeClusterKnown(vol);
 	wake_up_all(&vol->free_waitq);
@@ -2407,27 +2410,41 @@ s64 get_nr_free_clusters(struct ntfs_volume *vol)
 	return nr_free;
 }
 
-/*
- * @nr_clusters is the number of clusters requested for allocation.
+/**
+ * ntfs_reserve_clusters - reserve free clusters
+ * @vol:	volume to reserve on
+ * @nr_clusters: number of clusters wanted
+ * @partial:	reserve fewer clusters when not @nr_clusters are free
  *
- * Return the number of clusters available for allocation within
- * the range of @nr_clusters, which is counts that considered
- * for delayed allocation.
+ * Add @nr_clusters to the clusters reserved on @vol if that many are free
+ * and not reserved yet. The check and the update are one step under
+ * cluster_count_lock, and every allocation reserves its clusters before
+ * it takes them from the bitmap, so no two callers can reserve the same
+ * free clusters. ntfs_release_dirty_clusters() drops the reservation, and
+ * ntfs_take_reserved_clusters() turns it into an allocation.
+ *
+ * Return: the number of clusters reserved, at least 1, or -ENOSPC.
  */
-s64 ntfs_available_clusters_count(struct ntfs_volume *vol, s64 nr_clusters)
+s64 ntfs_reserve_clusters(struct ntfs_volume *vol, s64 nr_clusters,
+			  bool partial)
 {
-	s64 free_clusters;
+	s64 avail;
 
-	/* wait event */
 	if (!NVolFreeClusterKnown(vol))
 		wait_event(vol->free_waitq, NVolFreeClusterKnown(vol));
 
-	free_clusters = atomic64_read(&vol->free_clusters) -
+	spin_lock(&vol->cluster_count_lock);
+	avail = atomic64_read(&vol->free_clusters) -
 		atomic64_read(&vol->dirty_clusters);
-	if (free_clusters <= 0)
-		return -ENOSPC;
-	else if (free_clusters < nr_clusters)
-		nr_clusters = free_clusters;
+	if (avail < nr_clusters) {
+		if (!partial || avail <= 0) {
+			spin_unlock(&vol->cluster_count_lock);
+			return -ENOSPC;
+		}
+		nr_clusters = avail;
+	}
+	atomic64_add(nr_clusters, &vol->dirty_clusters);
+	spin_unlock(&vol->cluster_count_lock);
 
 	return nr_clusters;
 }
@@ -3010,6 +3027,7 @@ static int ntfs_init_fs_context(struct fs_context *fc)
 	NVolSetCaseSensitive(vol);
 	init_rwsem(&vol->mftbmp_lock);
 	init_rwsem(&vol->lcnbmp_lock);
+	spin_lock_init(&vol->cluster_count_lock);
 	mutex_init(&vol->volume_label_lock);
 
 	fc->s_fs_info = vol;
diff --git a/fs/ntfs/volume.h b/fs/ntfs/volume.h
index ed5c0ccb9cd..d9edb7201c3 100644
--- a/fs/ntfs/volume.h
+++ b/fs/ntfs/volume.h
@@ -89,6 +89,8 @@
  * @bad_clusters: Number of clusters recorded in $BadClus:$Bad.
  * @free_mft_records: Track the free mft records.
  * @dirty_clusters: Number of clusters that are dirty.
+ * @cluster_count_lock: Serializes changes of @free_clusters and
+ *		@dirty_clusters, so that a reservation sees both in one state.
  * @sparse_compression_unit: Size of compression/sparse unit in clusters.
  * @lcn_empty_bits_per_page: Number of empty bits per page in the LCN bitmap.
  * @precalc_work: Work structure for background pre-calculation tasks.
@@ -163,6 +165,7 @@ struct ntfs_volume {
 	atomic64_t free_clusters;
 	atomic64_t free_mft_records;
 	atomic64_t dirty_clusters;
+	spinlock_t cluster_count_lock;	/* free_clusters, dirty_clusters */
 	u8 sparse_compression_unit;
 	unsigned int *lcn_empty_bits_per_page;
 	struct work_struct precalc_work;
@@ -266,14 +269,18 @@ static inline void ntfs_inc_free_clusters(struct ntfs_volume *vol, s64 nr)
 {
 	if (!NVolFreeClusterKnown(vol))
 		wait_event(vol->free_waitq, NVolFreeClusterKnown(vol));
+	spin_lock(&vol->cluster_count_lock);
 	atomic64_add(nr, &vol->free_clusters);
+	spin_unlock(&vol->cluster_count_lock);
 }
 
 static inline void ntfs_dec_free_clusters(struct ntfs_volume *vol, s64 nr)
 {
 	if (!NVolFreeClusterKnown(vol))
 		wait_event(vol->free_waitq, NVolFreeClusterKnown(vol));
+	spin_lock(&vol->cluster_count_lock);
 	atomic64_sub(nr, &vol->free_clusters);
+	spin_unlock(&vol->cluster_count_lock);
 }
 
 static inline void ntfs_inc_free_mft_records(struct ntfs_volume *vol, s64 nr)
@@ -300,17 +307,35 @@ static inline void ntfs_set_lcn_empty_bits(struct ntfs_volume *vol, unsigned lon
 
 static __always_inline void ntfs_hold_dirty_clusters(struct ntfs_volume *vol, s64 nr_clusters)
 {
+	spin_lock(&vol->cluster_count_lock);
 	atomic64_add(nr_clusters, &vol->dirty_clusters);
+	spin_unlock(&vol->cluster_count_lock);
 }
 
 static __always_inline void ntfs_release_dirty_clusters(struct ntfs_volume *vol, s64 nr_clusters)
 {
+	spin_lock(&vol->cluster_count_lock);
 	if (atomic64_read(&vol->dirty_clusters) < nr_clusters)
 		atomic64_set(&vol->dirty_clusters, 0);
 	else
 		atomic64_sub(nr_clusters, &vol->dirty_clusters);
+	spin_unlock(&vol->cluster_count_lock);
 }
 
-s64 ntfs_available_clusters_count(struct ntfs_volume *vol, s64 nr_clusters);
+/*
+ * Allocate reserved clusters: they stop being free and reserved in one
+ * step, so the free clusters others see do not drop meanwhile.
+ */
+static inline void ntfs_take_reserved_clusters(struct ntfs_volume *vol,
+					       s64 nr_clusters)
+{
+	spin_lock(&vol->cluster_count_lock);
+	atomic64_sub(nr_clusters, &vol->free_clusters);
+	atomic64_sub(nr_clusters, &vol->dirty_clusters);
+	spin_unlock(&vol->cluster_count_lock);
+}
+
+s64 ntfs_reserve_clusters(struct ntfs_volume *vol, s64 nr_clusters,
+			  bool partial);
 s64 get_nr_free_clusters(struct ntfs_volume *vol);
 #endif /* _LINUX_NTFS_VOLUME_H */

-- 
2.56.1


