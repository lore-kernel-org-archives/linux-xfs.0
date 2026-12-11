Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796978102;
	b=MvMbUfuU25VhPQTWitNa+ilTsrR/9xCcBghG+bwDTlq8zmYGJB9DbYrf+18cxw4Kvbvb
	 pLuKq6DUrtxhlLt7Okt9/BoztCCdMfpZMoX8aBlkn3Yna3Bilz0hI+1BfHkdLtNtkpfbL
	 2eU5ug6jGVSVRY9/LcWVUB70YO56VfS60Ax2LY/VH6dSQUh7dSDXgqs2pEE1k2DW35wRw
	 EAd+ITCC6jW+GMUIiPyEF9b9KUkBN7SaGV2iD771nlc/0RTKA47sMBQfvT7IM+Z0BjYct
	 rfnKcAqlx5imM/4AyHqK8nlnbLM08V0vxYh12AfUNF1TfGBYyBlK+IelpNGlCbTC29w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978102;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8ujeX31vRoSwtnCIipy2y5XlxHgV+hH6CWPiOAQelT0=;
	b=kGP7WZG/os/4fjjMyUuscOOcXGkVK8Kh3Zy5DwXYkQsXOtQkWuXOivEiLF65TvLV1Xsr
	 Jj2Kr+9lfGSYYOTVGDzr8/6fD2S5Uk6BkRAvlbASLDL/VPuTom21uOl3MBqtRNdouvXCs
	 CW7J//ORbV18J+BFMwHtBoyimZONeVeUQJuhEWT2gCFui9VO5P4NkWbTz8nuDHy/Vt9tt
	 xjqlDJ6w8A6lYds2LBNMwcGtRtl+2UU/tiPyeVJf8PMNZ5ZoyQRAb1ua95C4Bbkm1j4bq
	 HZy2TOebp2R3v4aCSWRBzQAUIiHiAUifQxd4lkd4q2PUotlZs+ioQul5UGZJxCT/GhQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nvSYNpfm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D216360A3823;
	Fri, 11 Dec 2026 08:35:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nvSYNpfm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796978102;
	b=h+eVWset0tgMvfhZ0WxZUePxHlCRE1F/lbRxmc6F4B58UH3VsJBJvTvPtPThgg1nswQA
	 RkRIRG96DcsG9hByOf8cg15v2wgg02nLyaq8Ck2wVcL0+jroeiwb7m39slYUFCP+VcMg2
	 AJrKLT98McBtg0OpO69kEylOb+Rt+6MToCGVAjdJ3WTn1qzJbMEnxJTFuPBbsTAR7pbZY
	 vyble5Pqy3fkMai+cF2ldlBul3S/tLw0zmF2lQ5jlBesTq5UczdKXll1680sx0aJk1ES5
	 LhRbfWbBbzA99Ov+1xpmZQTLmXeWM+yX8v4VfP5cxeuIxWYU1dbvmdmBTMkDEhgx8DA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796978102;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8ujeX31vRoSwtnCIipy2y5XlxHgV+hH6CWPiOAQelT0=;
	b=F35KYWmi6Z8cQXqWgXX5egWhZi7kLo0U+XkX/IAZwgB3w+75F/92Ao2uHsz0BV/zCa7f
	 RpIR/b840kDpxxPrwOJQZqYgHXfAE+KQA3dyR7Hv80sNmhYIdMpJrl7N4+TdtMvFQKV1o
	 ajfbdHJhC5sG/DeeHOzVxgthGqtx+dcugBGeeNhy/6qZ1ybIQooc0HAEmJfNNUHabav8q
	 7i7GGgu0nynJE31d6LtkkmY9xs1b1NvR1CgMMMbQ1yP0QBK6rKMhToEYIGye+BRfZlwX5
	 LVPOJKsLXN0njdQP8fQdbehxEm65sDWqWTc4vAliN9VcJ7KiK4NpIxsWVLWGXbietWQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B88971F00A20;
	Fri, 11 Dec 2026 08:34:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796978102;
	bh=8ujeX31vRoSwtnCIipy2y5XlxHgV+hH6CWPiOAQelT0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nvSYNpfmE+zrVMETD7bZZepSGLZGdcallABTckFBKY9c9pLeaJhjFMTyWXiuyq/u4
	 qnGQ6SUFU7QDONFLxCmwq55L/CtdQ4sOWk+nB+jd4nlfc7gbxTeQRCPPaveYAv54Ta
	 X9aZMRvvJxZHDh8SzXEuGU0jUG4DanVonAO8sAQ8E9i1VXdshFJJOe/blU69nOqA2p
	 vm3XSWOfxiAIIEUWHDG4buTQMKMs77IQt9vOCK/3rkPKreP0Iyfk+id0GzpmRVJMr7
	 65e16gdLfUjJYKKq2f1amOQGlGR22ih1zDEBJ/7ceHwNVygAIqJVh8okAL6dH6lDNN
	 TsihkjKxY/XuA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 248225270D;
	Fri, 11 Dec 2026 08:34:57 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Fri, 11 Dec 2026 09:34:59 +0100
Subject: [PATCH v8 10/18] ntfs: zero the rest of a new cluster after a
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
Message-Id: <20261211-b4-ntfs-delalloc-fixes-v8-10-41e2bcd7b099@proton.me>
References: <20261211-b4-ntfs-delalloc-fixes-v8-0-41e2bcd7b099@proton.me>
In-Reply-To: <20261211-b4-ntfs-delalloc-fixes-v8-0-41e2bcd7b099@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=8903;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=7l/KxbfccNHUDFrKZ0amhCfu5qOLVabeOTJSE1VbUfo=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzpravTPkcJHC7jSf2vPl3afe//6Znlx26aJBqY32CSV
 r2goVXZUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgIls3sjIMKl6ysdI2an7xeU8
 bI/ebHhYk9jJs8byyIqjKlMrSuxsfRj+F+4OuiMZdou7+fI81dPaeZoTOy/uCj1YNcFNZOodu6C
 FjAA=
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
a buffer whose readable part ends 5096 bytes in: the write returns 5096,
and after fsync and drop_caches the rest of the second cluster (4 KiB
clusters) or of the first (64 KiB clusters) reads back the old file
contents.

Mark the mappings that ->iomap_begin() made out of a hole, and
on a short copy make writeback write the rest of the cluster the copy
stopped in, before the unused delalloc clusters after it are punched
out. This runs under the invalidate lock. While the cluster is still
delalloc, only the write and its zeroing of the cluster's edges have put
data there (a write fault would have allocated it), so zero the rest
of the
cluster: iomap_zero_range() dirties exactly the blocks it zeroes.  Once
a write fault or writeback has allocated the cluster during the copy,
an mmap write's data may be on the disk only, and zeroing would
overwrite it. Then mark the blocks of the range in folios in the page
cache dirty as they are, with iomap_dirty_folio_range(), and leave
the rest to writeback and write faults, which have to zero a partly
written cluster on the disk before they map it. Either way the other
blocks of those folios stay clean, so the punch still releases
the clusters the write did not reach. When the writer has a fatal signal
pending, iomap_zero_range() refuses to run in its context (-EINTR),
so the zeroing goes through ntfs_zero_range_unkillable(), which
the short write fix added to file.c for the same case and which zeroes
from a worker then. It is no longer static, and it now checks with
lockdep that its caller holds the invalidate lock, as both callers do.

If the zeroing fails, the write still returns the bytes it copied,
so the error is also recorded in the mapping with mapping_set_error(),
and a later fsync() reports it.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
Suggested-by: Hyunchul Lee <hyc.lee@gmail.com>
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/file.c  |  5 ++--
 fs/ntfs/iomap.c | 89 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 fs/ntfs/iomap.h |  1 +
 3 files changed, 93 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index bbd1d09515c..9aa868e0214 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -904,12 +904,13 @@ static void ntfs_zero_workfn(struct work_struct *work)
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
index dab827fff0e..294241594ba 100644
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
@@ -486,6 +489,9 @@ static int ntfs_write_simple_iomap_begin_non_resident(struct inode *inode, loff_
 		if (lcn <= LCN_HOLE) {
 			loff_t end = offset + length;
 
+			/* The whole mapping was a hole before this write. */
+			iomap->flags |= NTFS_IOMAP_F_WAS_HOLE;
+
 			if (vcn_ofs || ((vol->cluster_size > iomap->length) &&
 					end < ni->initialized_size)) {
 				loff_t z_start, z_end;
@@ -843,11 +849,94 @@ static void __ntfs_write_delalloc_release(struct inode *inode, loff_t pos,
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


