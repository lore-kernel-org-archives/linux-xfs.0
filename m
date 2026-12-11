Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797026572;
	b=Nc8ZQ2TqzYscGtiRiJIlwuQJVvX7igVDs0cssap3qWu+zwsrJSIA3AJr7raa/0klMh6u
	 LnMKPWqv1cqgnpp30BpTTcoiVstAGEENnTlgWf52krmqajxREEeJ3S56SutMkMmZX+whn
	 OPtWMu+4SsopwKuM7KRi2xThFHbTXEPdapzfo2qrMX54+VZLDqUMiS2RSzRYAh8WmipaE
	 oSPRH7dqxOUZWQEcmPjHstsixGUKdHWYIbMJp9EU2M0y3tHB/XLkHUm2oWsQ0+EV96Ke7
	 YqEEhVp6twBvmrkoxNuzoTfC78oR3FjjmzqbumHY/v9HFUkR7HcGrSqYDKusBr8WhZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026572;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VCiJAWScWCSuuiPDYfOCWedo+7LCJpDDSOXuEnO2EpQ=;
	b=LsikTtaOlghL3PN5p3Js0KZlABgm+0YGM68PG2Iqc6RLdkjH2RH4jZsKM/VrV2bhNQUi
	 FTIPsVIMpMssp/9fZZguctFg12jcUq/eEwZMj6T1Q/kThus/cy8zxVd02ID/5p8pdmFU9
	 Y0u/vp6FX5QfHQ6EuC2QIN4g5JLAqS3kW5VWlwrv5ML9K/VLIn3P0eucYVKAK/lV0o9s9
	 mWgiu0AStPsjQoYzGhHohHiLs3VZu3GaLUxmi2arMk99srrpBeK1zXWRJdJeqcS7igWl2
	 2YeLSVCFjDSCkO/nEW+FPSJxWbt1jQh7d7fADPTFN40Yj4mLE4+otYP5pDHua/AuUxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZeTiuVz5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 097E860A3819;
	Fri, 11 Dec 2026 22:02:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZeTiuVz5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797026571;
	b=QQrbNvNEJQWO7FEx28pPdYUY3o3Q8vqgH1Qi8MUkzoPx3WSu4+0aisXJmCcMW9Z5G9kU
	 7SrXqbxNClO8tRejthmyw8RtVjw1K5JytJ8NZp1y5vcvm7nf89MNYziKcTfBTLPGmCBDS
	 vwxDTnUsenWSf2Tulyis3yc4VK9sNXuFFeiE5eGqWxU1xnCeNvKn6uvIZofaERB0c1FoV
	 DNyatWDYSpc95kZTNUxC9/zlgq4b1n6IMMZ0pi9X/5wJ2R2s0/7kma/Ljuk6DhWn3d9fp
	 N5oyNN3ecEk1qZTq3tuNptb3nvSu5E4sQQ/54gMPx2bx1qe6sshcQ2fqCbdInZkggHg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797026571;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VCiJAWScWCSuuiPDYfOCWedo+7LCJpDDSOXuEnO2EpQ=;
	b=d49vXaNnEzHXuyZAHZ87ljiUtF5u4LdKFlMk2j9c/YTitnwcM8HqnoCNGapuVbHzdHAA
	 y4WnTCvM7VXfVe3iQSFRmR+Hom4uzGlY9ppha9PKjrBF7HSEc32dbcDweUe7f1Dq9pN/9
	 X8FekAspIDiu50T9vpmcCdT7mHSbuUz2Gzv1NBOBEYV+zexmB+FGZmf1eHXr6b2aZuTGm
	 WT/FEIWWjpi7CGbEN8Gozzos/B7ejGmpsopeBs9wpy+FNJL56J4T+Sv8PpdIha27dcFs6
	 v97pEBdQ9nbGsNBLfYWNc4+0k9aFWTXDDVvvx3AjUXBqmGcIsrH8RR0L3/a3okh3j9w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BED9D1F01570;
	Fri, 11 Dec 2026 22:02:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797026571;
	bh=VCiJAWScWCSuuiPDYfOCWedo+7LCJpDDSOXuEnO2EpQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZeTiuVz5D7zjqR07CjWYRMcITpZQm0ZlS2zrMZA7VHDmo9GBjpI0AI/wvLMNaHUTE
	 FI7jnKuBNQONSzSfd9VqpK1W4NJGXNXb0Z9z7GefN+/jEGTTYfVZYdl25p1Tre/8Oj
	 f8MI2QeiC3/7gMxtihGSTc2hWf+Yl5rnjOZMGL2C1WNGe52Hu8D+IbEPzC/my5g9Bu
	 aTxlJtKVBmhFOfbBBt7fahwMEUXYN/r8ItXmBbDhQzpVyhJyo3pPx1bfAsax6ZLxiy
	 OXNQKJZNvfisY0KF3RK9RAZsnMuRcJn8YMW2HCghWe0IZDhyImmlu6iwKOCCE4mxjk
	 gl/N3fDLtXpuA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 24EB652B11;
	Fri, 11 Dec 2026 22:02:47 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Fri, 11 Dec 2026 23:02:49 +0100
Subject: [PATCH v9 10/18] ntfs: zero the rest of a new cluster after a
 short buffered write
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
Message-Id: <20261211-b4-ntfs-delalloc-fixes-v9-10-989a44664d2d@proton.me>
References: <20261211-b4-ntfs-delalloc-fixes-v9-0-989a44664d2d@proton.me>
In-Reply-To: <20261211-b4-ntfs-delalloc-fixes-v9-0-989a44664d2d@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=11593;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=FuXVbyia/G+AW1h06fw8wxyuyJXE5T2Bkn62OnIWW5g=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyZYqZrtzcm5iW0qKczfUixuS52Uf1GomAhc4+k7MKgb
 G+pJ3M7SlkYxLgYZMUUWTr+3wjxCfn2aVmcVh/MHFYmkCEMXJwCMJGDdxgZvp+bW/hTe8NRn8zT
 vc6n94aZifHKGUw4H7a99KFe4aXfUQz/Pf3WFlaH3V4Y7lpe86LE7/YZtxdxxiuO7WnPrRN60HK
 FBwA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_write_simple_iomap_begin_non_resident() turns the holes a buffered
write covers into LCN_DELALLOC runs, and zeroes in the page cache only
the parts of the first and last cluster that the write will not cover.
When the copy from user space stops inside a cluster (the source buffer
runs into an unmapped page, or a fatal signal), only the bytes copied
are dirty. Writeback allocates the whole cluster and writes the dirty
blocks, and the rest of the cluster keeps what the reused clusters held
before. Below initialized_size, for example a write into a hole
of a sparse file, reads return that old data.

Reproducer: fill a file, fsync, truncate it to 0 and back up, write the
last byte, then pwrite() 2.5 clusters at a cluster boundary from
a buffer whose readable part ends 5096 bytes in. The write returns 5096,
and after fsync and drop_caches the rest of the second cluster (4 KiB
clusters) or of the first (64 KiB clusters) reads back the old file
contents.

Mark the mappings that ->iomap_begin() made out of a hole, and
on a short copy make writeback write the rest of the cluster the copy
stopped in, before the unused delalloc clusters after it are punched
out. This runs under the invalidate lock. While the cluster is still
delalloc, only the write and its zeroing of the cluster's edges have put
data there (a write fault would have allocated it), so zero the rest
of the cluster. iomap_zero_range() dirties exactly the blocks it zeroes.
Once a write fault or writeback has allocated the cluster during
the copy, an mmap write's data may be on the disk only, and zeroing
would overwrite it. Then mark the blocks of the range in folios
in the page cache dirty as they are, with iomap_dirty_folio_range(), and
leave the rest to writeback and write faults, which have to zero
a partly written cluster on the disk before they map it. Either way
the other blocks of those folios stay clean, so the punch still releases
the clusters the write did not reach. When the writer has a fatal signal
pending, iomap_zero_range() refuses to run in its context (-EINTR),
so the zeroing goes through ntfs_zero_range_unkillable(), which
the short write fix added to file.c for the same case and which zeroes
from a worker then. It is no longer static, and it now checks with
lockdep that its caller holds the invalidate lock, as both callers do.

If the zeroing after a short copy fails, the write still returns
the bytes it copied, so the error is also recorded in the mapping with
mapping_set_error(), and a later fsync() reports it.

The zeroing of the edges of a new cluster in ->iomap_begin() can stop
part way as well, on a fatal signal or when a folio cannot be allocated.
Its error path keeps every cluster with a dirty folio, so the cluster
stays delalloc with only its first folios zeroed. A later write into
the cluster maps it as delalloc, not as a hole, and zeroes nothing,
so after writeback the unzeroed blocks outside that write read back old
data. Zero the edges with ntfs_zero_range_unkillable() as well, and when
the zeroing still fails, drop the folios it zeroed before the delalloc
clusters are punched out, so that the whole cluster is a hole again.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
Suggested-by: Hyunchul Lee <hyc.lee@gmail.com>
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/file.c  |   5 ++-
 fs/ntfs/iomap.c | 116 +++++++++++++++++++++++++++++++++++++++++++++++++++-----
 fs/ntfs/iomap.h |   1 +
 3 files changed, 111 insertions(+), 11 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 49bf3886221..5a430d681b8 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -925,12 +925,13 @@ static void ntfs_zero_workfn(struct work_struct *work)
  * still be zeroed: zero from a worker then, which has no signal to see.  The
  * caller holds the invalidate lock, which keeps page faults out meanwhile.
  */
-static int ntfs_zero_range_unkillable(struct inode *inode, loff_t pos,
-				      loff_t len)
+int ntfs_zero_range_unkillable(struct inode *inode, loff_t pos, loff_t len)
 {
 	struct ntfs_zero_work zw = { .inode = inode, .pos = pos, .len = len };
 	int err;
 
+	lockdep_assert_held_write(&inode->i_mapping->invalidate_lock);
+
 	if (!fatal_signal_pending(current)) {
 		err = iomap_zero_range(inode, pos, len, NULL,
 				       ntfs_seek_iomap_next,
diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
index ed4c08faeb6..5c2911d2cb0 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -12,6 +12,9 @@
 #include "ntfs.h"
 #include "iomap.h"
 
+/* iomap->flags: ->iomap_begin() turned a hole into this delalloc mapping */
+#define NTFS_IOMAP_F_WAS_HOLE		IOMAP_F_PRIVATE
+
 static void ntfs_iomap_put_folio_non_resident(struct inode *inode, loff_t pos,
 					      unsigned int len, struct folio *folio)
 {
@@ -330,15 +333,13 @@ int ntfs_dio_zero_range(struct inode *inode, loff_t offset, loff_t length)
  * zeroed first are dirty), so the zeroing must not depend on the mapping
  * staying delalloc: iomap_zero_range() zeroes delalloc and mapped ranges
  * alike.  The caller holds the invalidate lock, which keeps page faults
- * from putting data into the cluster meanwhile.
+ * from putting data into the cluster meanwhile.  A fatal signal must not
+ * stop the zeroing part way: the cluster would stay delalloc with only its
+ * first folios zeroed, and a later write into it would not zero the rest.
  */
 static int ntfs_zero_range(struct inode *inode, loff_t offset, loff_t length)
 {
-	lockdep_assert_held_write(&inode->i_mapping->invalidate_lock);
-
-	return iomap_zero_range(inode, offset, length, NULL,
-				ntfs_seek_iomap_next, &ntfs_iomap_folio_ops,
-				NULL);
+	return ntfs_zero_range_unkillable(inode, offset, length);
 }
 
 static void __ntfs_write_delalloc_release(struct inode *inode, loff_t pos,
@@ -491,7 +492,7 @@ static int ntfs_write_simple_iomap_begin_non_resident(struct inode *inode, loff_
 			 * then are its delalloc clusters new: ->iomap_end()
 			 * punches out what such a write did not copy.
 			 */
-			iomap->flags |= IOMAP_F_NEW;
+			iomap->flags |= IOMAP_F_NEW | NTFS_IOMAP_F_WAS_HOLE;
 
 			if (vcn_ofs || ((vol->cluster_size > iomap->length) &&
 					end < ni->initialized_size)) {
@@ -522,9 +523,23 @@ static int ntfs_write_simple_iomap_begin_non_resident(struct inode *inode, loff_
 
 			if (err) {
 				/*
-				 * Nothing will be copied: drop the delalloc
-				 * clusters that no zeroed folio covers.
+				 * Nothing will be copied.  The zeroing can
+				 * still fail part way (ENOMEM).  Drop the
+				 * folios it zeroed, which hold nothing but
+				 * zeroes of the former hole, so that no
+				 * delalloc cluster is left zeroed in part,
+				 * then drop the delalloc clusters.  A cluster
+				 * no larger than a page is zeroed in one
+				 * folio, whole or not at all.
 				 */
+				if (vol->cluster_size > PAGE_SIZE) {
+					u32 cs = vol->cluster_size;
+					loff_t last = round_up(offset + iomap->length, cs) - 1;
+
+					truncate_pagecache_range(inode,
+								 round_down(offset, cs),
+								 last);
+				}
 				__ntfs_write_delalloc_release(inode, offset,
 							      iomap->length, 0,
 							      IOMAP_WRITE,
@@ -850,11 +865,94 @@ static void __ntfs_write_delalloc_release(struct inode *inode, loff_t pos,
 				     ntfs_write_delalloc_punch);
 }
 
+/* True if the cluster at byte @pos is still a delalloc run. */
+static bool ntfs_pos_is_delalloc(struct inode *inode, loff_t pos)
+{
+	struct ntfs_inode *ni = NTFS_I(inode);
+	s64 vcn = ntfs_bytes_to_cluster(ni->vol, pos);
+	struct runlist_element *rl;
+	s64 lcn;
+
+	down_read(&ni->runlist.lock);
+	rl = __ntfs_attr_find_vcn_nolock(&ni->runlist, vcn);
+	lcn = IS_ERR(rl) ? LCN_EINVAL : ntfs_rl_vcn_to_lcn(rl, vcn);
+	up_read(&ni->runlist.lock);
+	return lcn == LCN_DELALLOC;
+}
+
+/*
+ * Make writeback write all of [start, end), the rest of a cluster that was a
+ * hole and that a short buffered write filled only in part.  While the
+ * cluster is still delalloc, nothing but the write and its zeroing of the
+ * cluster's edges has put data there (a write fault would have allocated
+ * it), so zero the range: iomap_zero_range() dirties just the blocks it
+ * zeroes.  Once a write fault or writeback has allocated the cluster, what
+ * an mmap write put there since may be on the disk only, and zeroing would
+ * overwrite it: then the blocks of the range in folios in the page cache are
+ * marked dirty as they are.  Either way the other clean blocks of a folio
+ * stay clean: they may be holes, or delalloc clusters the write did not
+ * reach, which the caller punches out.  The caller holds the invalidate lock.
+ */
+static int ntfs_dirty_cluster_tail(struct inode *inode, loff_t start,
+				   loff_t end)
+{
+	struct folio *folio;
+	loff_t next;
+
+	lockdep_assert_held_write(&inode->i_mapping->invalidate_lock);
+	/* [start, end) is part of a single cluster */
+	if (ntfs_pos_is_delalloc(inode, start))
+		return ntfs_zero_range_unkillable(inode, start, end - start);
+
+	for (; start < end; start = next) {
+		folio = filemap_lock_folio(inode->i_mapping,
+					   start >> PAGE_SHIFT);
+		if (IS_ERR(folio)) {
+			next = min_t(u64, round_up((u64)start + 1, PAGE_SIZE),
+				     end);
+			continue;
+		}
+		next = min_t(u64, folio_pos(folio) + folio_size(folio), end);
+		if (folio_test_uptodate(folio))
+			iomap_dirty_folio_range(folio,
+						offset_in_folio(folio, start),
+						next - start);
+		folio_unlock(folio);
+		folio_put(folio);
+	}
+	return 0;
+}
+
 static void ntfs_write_delalloc_release(struct inode *inode, loff_t pos,
 					loff_t length, ssize_t written,
 					unsigned int flags, struct iomap *iomap)
 {
+	struct ntfs_volume *vol = NTFS_I(inode)->vol;
+
 	filemap_invalidate_lock(inode->i_mapping);
+	/*
+	 * A copy that stopped inside a cluster which was a hole leaves the
+	 * rest of that cluster neither written nor zeroed, but writeback
+	 * allocates the whole cluster and writes only the dirty blocks, so
+	 * the old contents of the cluster would show through.
+	 */
+	if (written && iomap->flags & NTFS_IOMAP_F_WAS_HOLE) {
+		loff_t start = pos + written;
+		loff_t end = min_t(loff_t, round_up(start, vol->cluster_size),
+				   i_size_read(inode));
+		int err = 0;
+
+		if (end > start)
+			err = ntfs_dirty_cluster_tail(inode, start, end);
+		if (err) {
+			ntfs_error(vol->sb,
+				   "Failed to zero [%lld, %lld) of inode 0x%llx after a short write: %d",
+				   start, end, NTFS_I(inode)->mft_no, err);
+			NVolSetErrors(vol);
+			/* the write returns the bytes copied; let fsync() see it */
+			mapping_set_error(inode->i_mapping, err);
+		}
+	}
 	__ntfs_write_delalloc_release(inode, pos, length, written, flags,
 				      iomap);
 	filemap_invalidate_unlock(inode->i_mapping);
diff --git a/fs/ntfs/iomap.h b/fs/ntfs/iomap.h
index 726bd3e5f0f..12721eda51b 100644
--- a/fs/ntfs/iomap.h
+++ b/fs/ntfs/iomap.h
@@ -20,4 +20,5 @@ extern const struct iomap_writeback_ops ntfs_writeback_ops;
 extern const struct iomap_write_ops ntfs_iomap_folio_ops;
 ssize_t ntfs_file_buffered_write(struct kiocb *iocb, struct iov_iter *from);
 extern int ntfs_dio_zero_range(struct inode *inode, loff_t offset, loff_t length);
+int ntfs_zero_range_unkillable(struct inode *inode, loff_t pos, loff_t len);
 #endif /* _LINUX_NTFS_IOMAP_H */

-- 
2.56.1


