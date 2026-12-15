Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297202;
	b=xIzAaI+EtxtYL/7FYGaG+E4FpU+VZISeNP9W5YfuxtXCKMRlW8wx113M5p6MBGP4rdWx
	 ipUDHQzP3aOa0DamnxspqiiRP7XrWAKaUsW08lB+iTnh7E7jd6Yacdn5L3J00zbhCtKJY
	 fOlLvR9g83PGEplWRfqCQZ/x6Px0xHWQ2xNm9nFnWikBBbqigEJRYuxeAub35ouF9zzIT
	 3ndi8786DWQJ1vF67crCrRaRZHietq3ekErwuun47IDktHRhKRQLVZ/kGOcnmpp7zJdke
	 JzcEzFLLHtInlWLeDmTgdj9lZz3y1nebgJRbOE9lIC2QpACCEioA67asoDVzzcMZkIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297202;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xwmatXWLksB5z6SYr9ZI2k/SguCQhTatBgjeyQ2h7OY=;
	b=M+hGy5bXd7d2dKSQtZ0KiWOe0ZiF4wIT7ySD+3IJKG9RgjcZ/Aa+uYPZXGyTghvaKqHc
	 yzloa2Blg0MILf+w2S6NLZ4tPrO8HC3gkwIY6Fv1Ujw5rM7r6x5VB0NA5Ywu/hZVDxMPf
	 ax05EZ0cpNNrKeB3kSj9Nxtx/pk+9ROuZH/ZYhqFbMOw3sx9mb3S2Aa7r86CI07bB+E1F
	 6xAkv9KhTIhuEyPze9suvzPZHpYl8qeFjPbrKiigWBFMPXML71u7vHl9i1uSaMbPmsHcM
	 uFxyqhDaE+jWjucKDGGq/KpK6jvagVCPm5choesMwVQ+D1h9qqHXexW5DbYWi2ysRZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WusvflT0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C00D660A5BC7;
	Tue, 15 Dec 2026 01:13:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WusvflT0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797297202;
	b=MqaZSkUJcU6vaVSWek6nTmD2zOxQpfxa/7A6COg1k83D8EFunGD+bbUpdForv3KfyDkP
	 gEJtgSW/HVJ4vhQ8Gh3Zlg5XafIpqFJlcoWeAmE8lcuAQxnMwAt2AelufjojEGkjke7V0
	 m+jmCVR7JxwAQ1NF+TSAWenVCSe+QnpjhRDWS9Q6P1+XXNt3/vDRILfnROJs60s0QxSdl
	 7fVfpmpZ0TUqykavywd1XEOTExNhms5Sr904ErPN/isPXEKMqIGgKXix9I2JO+BKkFo1e
	 RiiGGtBN/Vcw3ztn2WrTIrzJ/J2/GsUdDrqkd3Zjij5aL1W5WhCJjiIssyT2DuCzIgQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797297202;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xwmatXWLksB5z6SYr9ZI2k/SguCQhTatBgjeyQ2h7OY=;
	b=rPMJkm/J4gzZWiTQOFrDLZDCTZB9CEHK5kcpW3dzrWx8Lrqrk+PfNNbEZIu1KeqMqm9B
	 nvr35Q0c5lzFPbJe6OKzDeOZKYSUU0JgWF754rQ+/DSoPQYkdZF7RQt9h/kumec/RyN3M
	 9g4eyPKy1jR/TfC44H+nUsxJngZHfNQ5PqI1ri7FcKcmbjMyOeEcKWqwMjRnunl2X0NNN
	 j0FNUsvpbhB0fL4I951vQOj+FitKOZirAiZudtxTW3CcRjN0IRohpkf1SLEKsgG+jR51t
	 V6YI1xAQjrnpX8Xkp4ajwkvqCuyirrSk7gF5nJxgbzn3Qxcivh1PWDszBXSedjQgHOw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 729521F01805;
	Tue, 15 Dec 2026 01:13:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797297202;
	bh=xwmatXWLksB5z6SYr9ZI2k/SguCQhTatBgjeyQ2h7OY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WusvflT0H06LLlPYQFoVAjZDy24Z1IDZTr8mrlBJoWwH/+zfOad+Cf6HD/9vWEf7y
	 hkgtq17VtemZYgNPher3cej01YAlWKdCG0xSmgaFxEkB9/8LoJAyrr+ZdmAUtmIkSQ
	 nMONusJ7bY2A4/Cd8Os/SpblJNdgO15TOpI8G+UvkkQsYCrhb3tL5DVb+RxRmJdxRF
	 coBqVJqac5PIylgfw6v7ftKHsbNxPW8cYw2kZoMOXv1jelSo0ruDl7f96fV/S+OBqP
	 p3yyQk/pVASn6Vag+BHcq50yiDUqoo/8gpuAdVvA2HZNhnp9tb8v9ldu9HGz/5KEpH
	 vA6PKPCoxQrjQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CE71553ECD;
	Tue, 15 Dec 2026 01:13:15 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 15 Dec 2026 02:13:24 +0100
Subject: [PATCH v10 18/18] ntfs: check and reserve free clusters in one
 step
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
Message-Id: <20261215-b4-ntfs-delalloc-fixes-v10-18-0ddc527ea7b8@proton.me>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=16518;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=TI3svR1lvpj5cDjMH4qJ+oJ4FNYL6uYABdKDejwJ6Oo=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyFKWqXGNpv/Nl4NPZbwkVpzx7zkmAvJd9olds8xhGhc
 YHib9d1lLIwiHExyIopsnT8vxHiE/Lt07I4rT6YOaxMIEMYuDgFYCKHLRgZDsSw7PmVlhl+9XT0
 u5BPx0s36f/bVaRwe7Xpwu8PbRMm72VkeLg3YKbq2hvW9RLWXY0XNQLr1vF8vFF14fj+ia2OwiH
 tjAA=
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
a buffered write has reserved. After the bitmap search,
ntfs_take_reserved_clusters() subtracts the allocated clusters from
free_clusters and from dirty_clusters in one step, so the free space
other callers see does not change in between. Delayed allocation uses
it as well, in place of lowering free_clusters in the search and
dropping its reservation at the end. Lowering free_clusters cluster
by cluster during the search, while the reservation is still
in dirty_clusters, would count those clusters as used twice, and
a concurrent reservation could fail with -ENOSPC. On exit,
ntfs_cluster_alloc() releases the part of the reservation it did
not use.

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
 fs/ntfs/lcnalloc.c | 44 ++++++++++++++++++++++++++++++++------------
 fs/ntfs/mft.c      |  7 ++++---
 fs/ntfs/super.c    | 48 +++++++++++++++++++++++++++++++++---------------
 fs/ntfs/volume.h   | 30 +++++++++++++++++++++++++++++-
 5 files changed, 101 insertions(+), 35 deletions(-)

diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
index b19a6a6e253..efe7ad79c11 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -628,7 +628,7 @@ static int ntfs_write_simple_iomap_begin_non_resident(struct inode *inode, loff_
 	if (lcn <= LCN_DELALLOC) {
 		if (lcn < LCN_DELALLOC) {
 			max_clu_count =
-				ntfs_available_clusters_count(vol, max_clu_count);
+				ntfs_reserve_clusters(vol, max_clu_count, true);
 			if (max_clu_count < 0) {
 				err = max_clu_count;
 				up_write(&ni->runlist.lock);
@@ -646,6 +646,7 @@ static int ntfs_write_simple_iomap_begin_non_resident(struct inode *inode, loff_
 			rlc = kmalloc(sizeof(struct runlist_element) * 2,
 					GFP_NOFS);
 			if (!rlc) {
+				ntfs_release_dirty_clusters(vol, max_clu_count);
 				up_write(&ni->runlist.lock);
 				mutex_unlock(&mrec_ni->mrec_lock);
 				return -ENOMEM;
@@ -663,6 +664,7 @@ static int ntfs_write_simple_iomap_begin_non_resident(struct inode *inode, loff_
 					&new_rl_count);
 			if (IS_ERR(rl)) {
 				ntfs_error(vol->sb, "Failed to merge runlists");
+				ntfs_release_dirty_clusters(vol, max_clu_count);
 				up_write(&ni->runlist.lock);
 				mutex_unlock(&mrec_ni->mrec_lock);
 				kfree(rlc);
@@ -685,9 +687,6 @@ static int ntfs_write_simple_iomap_begin_non_resident(struct inode *inode, loff_
 		up_write(&ni->runlist.lock);
 		mutex_unlock(&mrec_ni->mrec_lock);
 
-		if (lcn < LCN_DELALLOC)
-			ntfs_hold_dirty_clusters(vol, max_clu_count);
-
 		iomap->flags = 0;
 		if (lcn <= LCN_HOLE) {
 			loff_t end = offset + length;
diff --git a/fs/ntfs/lcnalloc.c b/fs/ntfs/lcnalloc.c
index 2fbc24e4c64..4ec858adfbf 100644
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
@@ -416,7 +422,7 @@ struct runlist_element *ntfs_cluster_alloc(struct ntfs_volume *vol, const s64 st
 			need_writeback = 1;
 			ntfs_debug("*byte 0x%x, need_writeback is set.",
 					(unsigned int)*byte);
-			ntfs_dec_free_clusters(vol, 1);
+			taken++;
 			ntfs_set_lcn_empty_bits(vol, index, 1, 1);
 
 			/*
@@ -749,6 +755,17 @@ switch_to_data1_zone:		search_zone = 2;
 	ntfs_debug("After outer while loop.");
 out:
 	ntfs_debug("At out.");
+	/*
+	 * Count what the bitmap search took in one step, after it: lowering
+	 * the free clusters cluster by cluster would make an allocation that
+	 * reserves meanwhile see the delalloc clusters of this one twice.
+	 * A failed delalloc allocation keeps its reservation, and the
+	 * rollback below adds the clusters to the free ones again.
+	 */
+	if (is_dealloc && err)
+		ntfs_dec_free_clusters(vol, taken);
+	else
+		ntfs_take_reserved_clusters(vol, taken);
 	/* Add runlist terminator element. */
 	if (likely(rl)) {
 		rl[rlpos].vcn = rl[rlpos - 1].vcn + rl[rlpos - 1].length;
@@ -770,8 +787,6 @@ switch_to_data1_zone:		search_zone = 2;
 			err = -EIO;
 			goto out_restore;
 		}
-		if (is_dealloc == true)
-			ntfs_release_dirty_clusters(vol, rl->length);
 		ntfs_debug("Done.");
 		goto out_restore;
 	}
@@ -801,6 +816,9 @@ switch_to_data1_zone:		search_zone = 2;
 				vol->data1_zone_pos);
 
 out_restore:
+	/* Release what the bitmap search did not take. */
+	if (!is_dealloc)
+		ntfs_release_dirty_clusters(vol, count - taken);
 	up_write(&vol->lcnbmp_lock);
 	memalloc_nofs_restore(memalloc_flags);
 
@@ -1005,8 +1023,12 @@ s64 __ntfs_cluster_free(struct ntfs_inode *ni, const s64 start_vcn, s64 count,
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
@@ -1073,8 +1095,6 @@ s64 __ntfs_cluster_free(struct ntfs_inode *ni, const s64 start_vcn, s64 count,
 			"Failed to rollback (error %i).  Leaving inconsistent metadata!  Unmount and run chkdsk.",
 			(int)delta);
 		NVolSetErrors(vol);
-	} else {
-		ntfs_dec_free_clusters(vol, delta);
 	}
 	up_write(&vol->lcnbmp_lock);
 	memalloc_nofs_restore(memalloc_flags);
diff --git a/fs/ntfs/mft.c b/fs/ntfs/mft.c
index c998fc1d1e9..0efe1d9d3ab 100644
--- a/fs/ntfs/mft.c
+++ b/fs/ntfs/mft.c
@@ -1410,15 +1410,16 @@ static int ntfs_mft_bitmap_extend_allocation_nolock(struct ntfs_volume *vol)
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
index c091825e2c7..823b5c1462d 100644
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
index ed5c0ccb9cd..1bf80054f0f 100644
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
@@ -300,17 +307,38 @@ static inline void ntfs_set_lcn_empty_bits(struct ntfs_volume *vol, unsigned lon
 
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
+	if (atomic64_read(&vol->dirty_clusters) < nr_clusters)
+		atomic64_set(&vol->dirty_clusters, 0);
+	else
+		atomic64_sub(nr_clusters, &vol->dirty_clusters);
+	spin_unlock(&vol->cluster_count_lock);
+}
+
+s64 ntfs_reserve_clusters(struct ntfs_volume *vol, s64 nr_clusters,
+			  bool partial);
 s64 get_nr_free_clusters(struct ntfs_volume *vol);
 #endif /* _LINUX_NTFS_VOLUME_H */

-- 
2.56.1


