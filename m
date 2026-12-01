Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796146990;
	b=nN9PEUd27GBkVLybBWzx7Asg0pl3VMMdJtEs23fJnj6Ap47Hkt0hxDuGKP+X75eJnN4Y
	 DHd41WERjEEW7O6//XFveISmPASkwqaybGPKvO7GrEdkDcJScZdW4izYB9X/oSSy1Odt7
	 jD0FkBsYfHGPu1KlosclqEF0CxWp0xqccV5VWLgb1OcaqTaf/x6PX9NknsWvjaEHkwaVn
	 gIugvHfbj1O2lKr9f+EaKxuriw6ey6BKqDHj9iuDxi5mfRCcXj7LkDy3IHRLDXQKY4Sf+
	 bv0OraSlwV4YcFsMRog20QD5TqitpkOnmf6ec7eGfwizdOvbyaW/Ao9ap4lUMTXS2+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146990;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=16atzcrtpWRhOKKuyiWiUnMPjP/fQSUVRi6IRrWZ/IM=;
	b=dfK0QofDzDus6HgpwoZUbhITx4qrXUL2VLGbQ9L4EFOzbm2LoGsYNx5pk02ykVtRjguC
	 RmhbVzdzc13bsBfsq2N0h61u4zUshAg3tWlNjxZCtHzg9vGB6Y3dmHK7VWqyjwlgKfeHN
	 /B1jYxgDao9fvGwFxB7YtdoKgAq2tkSRzXNXRSZo6QFsweyXTVyK16IRCAMBNsGcYoeoO
	 COj43qLVporUqqB10drbPz7qkFbR5TXzoCPfyudH5U9PXxrjl5C+gZRiDmRODHRjPE4Jk
	 wbyXXRsY1PYGD0/mhcK108vkTeQ3HRQDqM31VWZ787f9FoZ32xU+HhSJ+Xbytdn62eg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ArGT/CZy";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0C86606A6B4;
	Tue,  1 Dec 2026 17:43:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ArGT/CZy
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796146989;
	b=vVLRfun/Xg7U1MkCJLDzLRoYk+3R3fKo1PoulXWLUZ7w9keOyomwI9Pto9IhdrHna8Hy
	 TQUnOxLzNz4JoKh472GTofdi3f+wk7egSkO0TaWJLvBAoGnK8TNQKGqYYQuUYgzbBGIbn
	 5acPg+bjL+2wwsCfhjlAZe50Y07cnQ85TzeyCeuPlUiiiVGhV0F7VuGLtTMPHbOUFFR+G
	 DceSbbiWbMbNf7UTBTj06Uh46qABMMfkQjjcR1CI++WC6kVPw1f1WP0Sf7I9rBpAPM1lz
	 zpxgpFFAqCx6X1P3EHNojbApE66b4CrNqoHs7aRVJR50QL956CxH06kvDM7k6IczgIw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796146989;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=16atzcrtpWRhOKKuyiWiUnMPjP/fQSUVRi6IRrWZ/IM=;
	b=uU/GnZEAoxTy8MofcWYkzoG25BQXFkRG9W1wfwh3Xb3lyEn7M4ohGjg6JGpSHzrVHHvk
	 zsN+NUuEyL44gTJP7B+RM305+cw+fdRZyqqIMNd600flqjJ3uu5yH82W1HJj0Gl+axjQu
	 5m8s+kxhDzYTrPoF7QiKkql0pIOnpCx2GtXkUt7VNxHEezh6WV8dKsv9zystqzbCHhuXK
	 YlbqR1hmno0PcOBoph3GqzC5+k5mTcrcP1nQP6fRb0NdshYDOswyO8STI2oJ5cp5ejXPK
	 W6v2wY01WS3W0YKPyIHD3f42QtHjhXIFPDnpCltyPNsZXdJ63cbfxGGA9KiCO/Kaz1Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E4EEE1F00A20;
	Tue,  1 Dec 2026 17:42:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796146989;
	bh=16atzcrtpWRhOKKuyiWiUnMPjP/fQSUVRi6IRrWZ/IM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ArGT/CZylE2309Tq9IqBe2LsYOWXSQiC8ZKkJ5DL22Ry63LzThQxJXpT+MMIFlUL4
	 WkERCRO38gVX9ViPAniRJrcj2SmYjEdsaMLTGiWzE3j3wclDcS8NMPXN33Sf/871FD
	 s26iC2FlyIOy1YGUHPSoYCyjGEOUDoHUvWuZGoOddqjgFEd0B6ky3nu7xJcroQ5Cbb
	 siYbpp1BaCnVTFdrcA8hOkgEGq4b2+UOJavh9S8Abj36o/WHxXIdKA1kfiaR5AWOYn
	 xzgf7baRf1xfOaKyBDMWXlXA6nUhRdMJsrKQAkFU9RF1pqWEJtbrUWL9Eg1zhu/Wdt
	 jaSxatCIq/0qA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 71AE24EF2B;
	Tue,  1 Dec 2026 17:42:39 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 01 Dec 2026 18:42:43 +0100
Subject: [PATCH v4 08/11] ntfs: punch out the delalloc reservation of a
 failed buffered write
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
Message-Id: <20261201-b4-ntfs-delalloc-fixes-v4-8-e5dd6f77016a@proton.me>
References: <20261201-b4-ntfs-delalloc-fixes-v4-0-e5dd6f77016a@proton.me>
In-Reply-To: <20261201-b4-ntfs-delalloc-fixes-v4-0-e5dd6f77016a@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=9090;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=zahtI26jVyZfUSkVOG7GkitDJDpVSL0crLJUPTGDYLI=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmx+dp6XqXnv3A5UlMfGTzq5VEc8d++avK+Ti6uKzQ1Vf
 7Hx1Yd2lLIwiHExyIopsnT8vxHiE/Lt07I4rT6YOaxMIEMYuDgFYCKdNxj+Sh8RNFGPnB3tJPFf
 IH7u4eX5MmdaOEy3/1qbyPjwY1bELUaG+RIdTDVT9j69OpUz86P+s6uC8xz+31znLbn3OYOZ9t+
 NjAA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_write_simple_iomap_begin_non_resident() turns the holes a buffered
write covers into LCN_DELALLOC runs and reserves their clusters before
any data is copied.  If the copy then fails or comes up short (EFAULT
from the user buffer, a fatal signal), the clusters that no dirty folio
covers stay delalloc.  Writeback never allocates them, so the
reservation is kept until the inode is evicted, and the stale runs
survive the writeback that fallocate() relies on before it edits the
runlist.

Reproducer: a pwrite() of 512 KiB from an unmapped address into a hole
of a 1 MiB sparse file fails with EFAULT and leaves 128 (4 KiB) clusters
reserved after sync.  A FALLOC_FL_PUNCH_HOLE or COLLAPSE_RANGE through
the range then hits the run splitting bug fixed by the previous patch.

Do what XFS does: in ->iomap_end() of a delalloc mapping that was not
written completely, let iomap_write_delalloc_release() find the ranges
without dirty data and turn the clusters entirely inside them back into
holes, releasing their reservation.  Clusters that still hold dirty data
stay delalloc, including the partial first and last clusters of an
unaligned write that ->iomap_begin() zeroed in the page cache; those are
written back as zeros, as before.  Delalloc runs are holes on disk, so
the mapping pairs do not change.

The error path of ->iomap_begin() itself, taken when zeroing the edges
of the new run fails, only subtracted the reservation and left the run
and i_dealloc_clusters in place, so a later truncate or eviction would
release it a second time.  Use the same release there.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/attrib.c | 63 +++++++++++++++++++++++++++++++++++++++++++++++++
 fs/ntfs/attrib.h |  1 +
 fs/ntfs/iomap.c  | 71 +++++++++++++++++++++++++++++++++++++++++++++++++++++++-
 3 files changed, 134 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 71fc4ca006..3de589ca0b 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -4453,6 +4453,69 @@ void ntfs_release_delalloc_from(struct ntfs_inode *ni, s64 start_vcn)
 	ni->i_dealloc_clusters -= min_t(s64, nr, ni->i_dealloc_clusters);
 }
 
+/*
+ * ntfs_attr_punch_delalloc - turn delalloc runs back into holes
+ * @ni:		non-resident ntfs attribute
+ * @start_vcn:	first vcn of the range
+ * @len:	number of clusters in the range
+ *
+ * Turn the LCN_DELALLOC parts of [@start_vcn, @start_vcn + @len) into holes
+ * and give back their reservation.  Used when a buffered write that reserved
+ * them failed before it dirtied any folio over them, so that writeback will
+ * never allocate them.  Runs that are not delalloc (anymore) are left alone.
+ * Delalloc runs are stored as holes on disk, so the mapping pairs need no
+ * update.
+ *
+ * The caller holds the mrec_lock of the base inode and the runlist lock for
+ * writing.
+ */
+void ntfs_attr_punch_delalloc(struct ntfs_inode *ni, s64 start_vcn, s64 len)
+{
+	struct runlist_element *rl, *punch_rl;
+	s64 vcn = start_vcn, end_vcn = start_vcn + len, run_end;
+	size_t new_rl_count;
+	int rl_count, err;
+
+	lockdep_assert_held_write(&ni->runlist.lock);
+
+	err = ntfs_attr_map_whole_runlist(ni);
+	if (err) {
+		ntfs_error(ni->vol->sb,
+			   "Failed to map the runlist to drop delalloc runs: %d", err);
+		return;
+	}
+
+	while (vcn < end_vcn) {
+		rl = ntfs_rl_find_vcn_nolock(ni->runlist.rl, vcn);
+		if (!rl || !rl->length)
+			break;
+		run_end = min(rl->vcn + rl->length, end_vcn);
+		if (rl->lcn != LCN_DELALLOC) {
+			vcn = run_end;
+			continue;
+		}
+
+		for (rl = ni->runlist.rl, rl_count = 0; rl->length; rl++)
+			rl_count++;
+		rl = ntfs_rl_punch_hole(ni->runlist.rl, rl_count + 1, vcn,
+					run_end - vcn, &punch_rl, &new_rl_count);
+		if (IS_ERR(rl)) {
+			ntfs_error(ni->vol->sb,
+				   "Failed to drop delalloc run at vcn 0x%llx: %ld",
+				   vcn, PTR_ERR(rl));
+			break;
+		}
+		kvfree(punch_rl);
+		ni->runlist.rl = rl;
+		ni->runlist.count = new_rl_count;
+
+		ntfs_release_dirty_clusters(ni->vol, run_end - vcn);
+		ni->i_dealloc_clusters -= min_t(s64, run_end - vcn,
+						ni->i_dealloc_clusters);
+		vcn = run_end;
+	}
+}
+
 /*
  * ntfs_non_resident_attr_shrink - shrink a non-resident, open ntfs attribute
  * @ni:		non-resident ntfs attribute to shrink
diff --git a/fs/ntfs/attrib.h b/fs/ntfs/attrib.h
index 8d72e9180c..dd073f9fd7 100644
--- a/fs/ntfs/attrib.h
+++ b/fs/ntfs/attrib.h
@@ -111,6 +111,7 @@ int ntfs_non_resident_attr_insert_range(struct ntfs_inode *ni, s64 start_vcn, s6
 int ntfs_non_resident_attr_collapse_range(struct ntfs_inode *ni, s64 start_vcn, s64 len);
 int ntfs_non_resident_attr_punch_hole(struct ntfs_inode *ni, s64 start_vcn, s64 len);
 void ntfs_release_delalloc_from(struct ntfs_inode *ni, s64 start_vcn);
+void ntfs_attr_punch_delalloc(struct ntfs_inode *ni, s64 start_vcn, s64 len);
 int __ntfs_attr_truncate_vfs(struct ntfs_inode *ni, const s64 newsize,
 		const s64 i_size);
 int ntfs_attr_expand(struct ntfs_inode *ni, const s64 newsize, const s64 prealloc_size);
diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
index ce916707f6..1909824c30 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -372,6 +372,10 @@ static int ntfs_zero_range(struct inode *inode, loff_t offset, loff_t length)
 				NULL);
 }
 
+static void ntfs_write_delalloc_release(struct inode *inode, loff_t pos,
+					loff_t length, ssize_t written,
+					unsigned int flags, struct iomap *iomap);
+
 static int ntfs_write_simple_iomap_begin_non_resident(struct inode *inode, loff_t offset,
 						      loff_t length, struct iomap *iomap)
 {
@@ -543,7 +547,13 @@ static int ntfs_write_simple_iomap_begin_non_resident(struct inode *inode, loff_
 			if (err == -EPERM)
 				err = 0;
 			if (err) {
-				ntfs_release_dirty_clusters(vol, max_clu_count);
+				/*
+				 * Nothing will be copied: drop the delalloc
+				 * clusters that no zeroed folio covers.
+				 */
+				ntfs_write_delalloc_release(inode, offset,
+							    iomap->length, 0,
+							    IOMAP_WRITE, iomap);
 				return err;
 			}
 		}
@@ -762,6 +772,61 @@ static int ntfs_write_iomap_end_resident(struct inode *inode, loff_t pos,
 	return written;
 }
 
+static void ntfs_write_delalloc_punch(struct inode *inode, loff_t offset,
+				      loff_t length, struct iomap *iomap)
+{
+	struct ntfs_inode *ni = NTFS_I(inode);
+	struct ntfs_inode *mrec_ni = ntfs_inode_is_named_stream(ni) ?
+			ntfs_base_inode(ni) : ni;
+	struct ntfs_volume *vol = ni->vol;
+	/* Clusters that still hold some dirty data stay delalloc. */
+	loff_t start = round_up(offset, vol->cluster_size);
+	loff_t end = round_down(offset + length, vol->cluster_size);
+
+	if (start >= end)
+		return;
+
+	mutex_lock(&mrec_ni->mrec_lock);
+	down_write(&ni->runlist.lock);
+	ntfs_attr_punch_delalloc(ni, ntfs_bytes_to_cluster(vol, start),
+				 ntfs_bytes_to_cluster(vol, end - start));
+	up_write(&ni->runlist.lock);
+	mutex_unlock(&mrec_ni->mrec_lock);
+}
+
+/*
+ * A buffered write that failed or copied less than it mapped leaves delalloc
+ * clusters that no dirty folio covers: writeback never allocates them, so
+ * their reservation would stay until the inode is evicted, and the stale
+ * delalloc runs would outlive the flush done by fallocate() and friends.
+ * Punch them out again, keeping every cluster that has dirty data in the
+ * page cache.
+ */
+static void ntfs_write_delalloc_release(struct inode *inode, loff_t pos,
+					loff_t length, ssize_t written,
+					unsigned int flags, struct iomap *iomap)
+{
+	struct ntfs_volume *vol = NTFS_I(inode)->vol;
+	loff_t start_byte, end_byte;
+
+	/*
+	 * Delalloc is reserved per cluster, which can be larger than the
+	 * block size iomap_last_written_block() would round to.
+	 */
+	if (written)
+		start_byte = round_up(pos + written, vol->cluster_size);
+	else
+		start_byte = round_down(pos, vol->cluster_size);
+	end_byte = round_up(pos + length, vol->cluster_size);
+	if (start_byte >= end_byte)
+		return;
+
+	filemap_invalidate_lock(inode->i_mapping);
+	iomap_write_delalloc_release(inode, start_byte, end_byte, flags, iomap,
+				     ntfs_write_delalloc_punch);
+	filemap_invalidate_unlock(inode->i_mapping);
+}
+
 static int ntfs_write_iomap_end(struct inode *inode, loff_t pos, loff_t length,
 				ssize_t written, unsigned int flags,
 				struct iomap *iomap)
@@ -769,6 +834,10 @@ static int ntfs_write_iomap_end(struct inode *inode, loff_t pos, loff_t length,
 	if (iomap->type == IOMAP_INLINE)
 		return ntfs_write_iomap_end_resident(inode, pos, length,
 						     written, flags, iomap);
+	if (iomap->type == IOMAP_DELALLOC && iomap->flags & IOMAP_F_NEW &&
+	    !(flags & IOMAP_FAULT) && written < length)
+		ntfs_write_delalloc_release(inode, pos, length, written, flags,
+					    iomap);
 	return written;
 }
 

-- 
2.56.1


