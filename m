Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797899170;
	b=pOSgtRbBd7vW/DP2dEpwMH2i4CnPNyjkHp9T9Vwyhl/bemaDADeQ5fZ+XIJjaZHphjyY
	 MhCHH+C/CQuelw1oqtZqq+B9kjAn8vX8zbjGgYlp3OZchUXG30E7HXNQde8ctL6B3Ryji
	 3Mo9cEZ2TMVz8T21mH0jDSqTs/ptDhQuBSCFRXtq4o4IZUjO/l508u/Kf69vKyiUu1ZHz
	 B1YRVEAeHcKL72vZ+nPLNG+cZPe8oW6MAYCFvX+uqmgRgp84ZjdqTvbw+NTo2CxBSK7Wo
	 Wt5sVol3o4HWXsrJ2iOrK5LFHmCahsXHN3HcbG/ZuzD+O/bzJ18P+xHMsPWGcelb08A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797899170;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HlB0A0rlk8pIE6U+/oyrZdZSEonehxAdoSb/46+0HhA=;
	b=HNX2k7hKxc+mJ0Fr6JIMKXryoj/vVWrSZyizfKIUXYeCFjlEtihkeooAyqxtj/NlyUQM
	 Hfu+3gvU7YHB/CjA9RF02UrrBKGRJA3cJZhAoziKkn7Io+6JOIhG2ARHbJueJcUWgQbaY
	 eNEMVXLaZsXCvIBZnq/AF0Pgb8IFDkmgrgFaoshc0kn8AgJTIRQmVQMTk6qI3gxQYmMUB
	 nJ044e1YS8Cax1f48Yd8Hiqb6GIoUyQ5jng7LdyGHT7x2h8N6PkvR2jIO13EJoEce2k0z
	 znHRS23XqNBmMSnhxSRfBgeZHmBbW1RbWBH+KHwPE+LO+VIN7kS7GvLODyRPpJ0OWgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ixcxDdGF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36E9D606A69B;
	Tue, 22 Dec 2026 00:26:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ixcxDdGF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797899169;
	b=Uo7PKzTv+AGtPmEbEBlqKPgP1uqb6vWl40zrsdr1A0zqSkQsEvX3wswM5xHf7Mfitv/R
	 yRx1WIdKsfzAS2Uk9O6t57qSslhrtFm8G+bXiumg0eSv5Gb/ngB2dkmyU42pq/Ygu/kjz
	 jhQXMjOi5idP3wfjAsV/jDN88JaCbigRA6gJd2z6zGLKTe822sycE8nDZyEfhoe9tKTkb
	 pnzpYvZ7HAPxcjlsF+LGeod6PIgP4WLDgczXjlt12HEh9K5aMotG+wiOLJK9hbJRVqgKN
	 3b3vI6a6wPVEduxyXcLH9sn1TF7VNlXiv/DZgwUwa+ntx24M/aKeMhQmT7KqYsxSGYw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797899169;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HlB0A0rlk8pIE6U+/oyrZdZSEonehxAdoSb/46+0HhA=;
	b=Lhlc+sebtnYOkOxk4hVpVKJ9BYHTEbfKmTnPRtro6NOVD7r837w8T6Sm6AO8u9qdDxFW
	 499BqPzRuvJ13/Z/gsxLrSd0gftzp7Cm3KpO9kwF+si9PCxysHwaM5CVh3Uq+aWP18kU1
	 9ZvH5RERLCGBE1F0pXskjimpPmX82IQ2czTClfNil97RuY/CuxehdM5ecbkGIf7n7Be9/
	 nDzYjayutv8/iyCsIOCJgPul1GreKb59+QCOT8ax5OkjNU35lWy/eemvNQcqM1Ejc3xIe
	 qYmjcKE77RFrnqOk2qpyd7Db6wgyZwDqpmeWZAlzKN3Y+N3/RfETYawuqfXiSDj9xlQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7A0861F00AFF;
	Tue, 22 Dec 2026 00:26:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797899169;
	bh=HlB0A0rlk8pIE6U+/oyrZdZSEonehxAdoSb/46+0HhA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ixcxDdGFH+aQzdJd2SnajEfIEDG6mKWJMVMDH262tX+frVi5HN303VVeJkEqPhn81
	 j0wp16U/NOUL7M1NPKtfm6pSnX5VDYc2z4aHR7xLvns6X9WKBTaUJQwKKkD+2RDZGg
	 Mt3TDnaaqqwmJaxm8DF4qDtO8UrIkhtftICKeOBzhclUygIsDEFuva1q9aR/ADx3/Q
	 miJvDLg08VI0kgVd+nZeWvdXd6FOOXXg7VefaM7HLr6RgLYZYeoE2CX4KfPVfAdpt5
	 Cx6g3qwc96fgA2cdvtob3yqv2cnR46mpNw3t533Uci4scs1caVIbndQJS3EmX6YrH2
	 /pS/9oChUTo9g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0196E565A0;
	Tue, 22 Dec 2026 00:26:00 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 01:26:09 +0100
Subject: [PATCH v13 20/22] ntfs: zero delalloc clusters that a failure left
 partly filled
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
Message-Id: <20261222-b4-ntfs-delalloc-fixes-v13-20-6c1c5ef47a43@proton.me>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=12822;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=1y5zYLC06wxjD6jrViPFVwsPmtEUzN5Q3rgBcJ5HuZw=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzNwxPnySRHc56ue1QS+OMfo9s8sbwonwV6jo0tn7QYf
 05l0X7SUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgIlsOczIsGPt+6y7bL2H/mW7
 neRuE645bXBv0SqpN/axuUq6E2uFgxj+e0QXRlz2mnYkiGmH8VmJ4g2GM4+fkdpWNHH7M1V1gxB
 GbgA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

Writeback zeroes a new cluster on disk before it maps it when some folio
of the cluster is not dirty. It looks at the dirty tag of the folios
only, because every other delalloc cluster is dirty as a whole: a write
into a hole zeroes the parts of the cluster that it does not cover.

Three failures leave a delalloc cluster that is not:

When writeback cannot allocate the cluster, for example with -ENOMEM,
iomap leaves the folio clean.

When a short write cannot zero the rest of the cluster its copy stopped
in, only the first blocks of the cluster are dirty.

When the source page of a copy goes away after it was faulted in,
__iomap_write_end() sets the dirty tag of an uptodate folio although
nothing was copied into it. At the start of a cluster larger than
a page, that dirty folio can keep the cluster delalloc while its other
folios are clean.

Later writes find a delalloc run there, not a hole, so they do not zero
around the bytes they write. Once they have dirtied one block of each
folio of the cluster, writeback allocates the cluster without zeroing
it and writes the dirty blocks only. The other blocks show what
the cluster held before, such as data of deleted files. After a failed
writeback, one 512-byte write is enough on a volume with 512-byte
sectors and 4 KiB clusters.

A new cluster is also incomplete while ->iomap_begin() zeroes it.
Writeback remembers up to where it found dirty folios. If those folios
are then punched out and written again, it can allocate the new cluster
while its zeroing still runs, without checking its folios. When
the zeroing then fails, the folios are dropped, and the old contents
of the cluster stay.

Keep two flags in the inode, one for a failure and one that is set only
while ->iomap_begin() zeroes a cluster larger than a page, and let
writeback zero every cluster it allocates while either is set.
The failure flag is cleared when a write adds a delalloc cluster and
no other one is left, because then none can be incomplete.

Also let ntfs_uncopied_limit() zero the cluster when the copy has
not got past its first byte. iomap can have dirtied a folio there
already.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/attrib.c |  5 +++-
 fs/ntfs/inode.h  |  9 +++++++
 fs/ntfs/iomap.c  | 78 +++++++++++++++++++++++++++++++++++++++++++++-----------
 3 files changed, 76 insertions(+), 16 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index d71e60283a6..dc258790fe0 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -4536,7 +4536,8 @@ void ntfs_release_delalloc_evicted(struct ntfs_inode *ni)
  * them failed before it dirtied any folio over them, so that writeback will
  * never allocate them.  Runs that are not delalloc (anymore) are left alone.
  * Delalloc runs are stored as holes on disk, so the mapping pairs need no
- * update.
+ * update.  A run that cannot be dropped stays delalloc over clean folios, so
+ * set NInoDelallocPartial() to have writeback zero its clusters.
  *
  * The caller holds the mrec_lock of the base inode and the runlist lock for
  * writing.
@@ -4554,6 +4555,7 @@ void ntfs_attr_punch_delalloc(struct ntfs_inode *ni, s64 start_vcn, s64 len)
 	if (err) {
 		ntfs_error(ni->vol->sb,
 			   "Failed to map the runlist to drop delalloc runs: %d", err);
+		NInoSetDelallocPartial(ni);
 		return;
 	}
 
@@ -4582,6 +4584,7 @@ void ntfs_attr_punch_delalloc(struct ntfs_inode *ni, s64 start_vcn, s64 len)
 			ntfs_error(ni->vol->sb,
 				   "Failed to drop delalloc run at vcn 0x%llx: %ld",
 				   vcn, PTR_ERR(new_rl));
+			NInoSetDelallocPartial(ni);
 			break;
 		}
 
diff --git a/fs/ntfs/inode.h b/fs/ntfs/inode.h
index d4cc3066ab4..3853612cac9 100644
--- a/fs/ntfs/inode.h
+++ b/fs/ntfs/inode.h
@@ -192,6 +192,11 @@ struct ntfs_inode {
  * NI_RunlistDirty		runlist need to be updated.
  * NI_StreamUnlinked		Named stream is unlinked but still open.
  * NI_ExtendSys			Inode is a system file in $Extend.
+ * NI_DelallocPartial		A delalloc cluster may be neither written nor
+ *				zeroed in part, so writeback has to zero the
+ *				delalloc clusters it allocates on disk.
+ * NI_DelallocZeroing		The same, only while a buffered write zeroes
+ *				the edges of its new delalloc clusters.
  */
 enum {
 	NI_Dirty,
@@ -215,6 +220,8 @@ enum {
 	NI_RunlistDirty,
 	NI_StreamUnlinked,
 	NI_ExtendSys,
+	NI_DelallocPartial,
+	NI_DelallocZeroing,
 };
 
 /*
@@ -277,6 +284,8 @@ NINO_FNS(HasEA)
 NINO_FNS(RunlistDirty)
 NINO_FNS(StreamUnlinked)
 NINO_FNS(ExtendSys)
+NINO_FNS(DelallocPartial)
+NINO_FNS(DelallocZeroing)
 
 /*
  * The full structure containing a ntfs_inode and a vfs struct inode. Used for
diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
index 473f17d086c..f1b21fdc905 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -38,8 +38,8 @@ static void ntfs_set_uncopied(struct ntfs_inode *ni, loff_t start, loff_t end)
  * into yet.  iomap dirties a folio before ->put_folio() moves uncopied_start
  * past it, so dirty folios can reach into such clusters: stop before the
  * cluster holding uncopied_start.  When the copy stopped, or is still going
- * on, inside that cluster, its blocks after the copy are clean but the
- * cluster is allocated whole: map it on its own, and set @zero when it is
+ * on, in that cluster, its blocks after the copy are clean but the cluster
+ * is allocated whole: map it on its own, and set @zero when it is
  * larger than a block and starts below initialized_size, so that it is zeroed
  * on disk before the runlist shows it.  With @dirty_end, a mapping from that
  * cluster on also stops after the dirty blocks iomap passed in (clusters
@@ -65,7 +65,7 @@ static loff_t ntfs_uncopied_limit(struct ntfs_inode *ni, loff_t offset,
 	}
 	if (dirty_end)
 		end = min(end, dirty_end);
-	if (ni->uncopied_start != cstart && offset < cstart + cs) {
+	if (offset < cstart + cs) {
 		end = min(end, cstart + cs);
 		if (cs > i_blocksize(VFS_I(ni)) &&
 		    cstart < ni->initialized_size)
@@ -511,8 +511,8 @@ static int ntfs_zero_range(struct inode *inode, loff_t offset, loff_t length)
  * That can still fail part way (ENOMEM).  When it fails below
  * initialized_size, drop the folios it zeroed, so that the cluster is not
  * left zeroed in part.  They hold nothing but zeroes of the former hole.
- * If writeback has allocated the cluster since, it found a folio there that
- * was not dirty and zeroed the cluster on disk, so nothing is lost either.
+ * If writeback has allocated the cluster since, it zeroed the cluster on disk
+ * (NInoDelallocZeroing()), so nothing is lost either.
  * Past initialized_size nothing has to be dropped: whoever raises that size
  * zeroes up to it.
  */
@@ -558,7 +558,8 @@ static int ntfs_write_simple_iomap_begin_non_resident(struct inode *inode, loff_
 	struct ntfs_volume *vol = ni->vol;
 	loff_t vcn_ofs, rl_length;
 	struct runlist_element *rl, *rlc;
-	bool is_retry = false;
+	bool is_retry = false, zero_first = false, zero_last = false;
+	bool zeroing = false;
 	int err = 0, map_err = 0;
 	s64 vcn, lcn;
 	s64 max_clu_count =
@@ -673,6 +674,9 @@ static int ntfs_write_simple_iomap_begin_non_resident(struct inode *inode, loff_
 
 			ni->runlist.rl = rl;
 			ni->runlist.count = new_rl_count;
+			/* No delalloc cluster is left that could be partial. */
+			if (!ni->i_dealloc_clusters)
+				NInoClearDelallocPartial(ni);
 			ni->i_dealloc_clusters += max_clu_count;
 		}
 		iomap->validity_cookie = ntfs_alloc_cookie(ni);
@@ -682,6 +686,24 @@ static int ntfs_write_simple_iomap_begin_non_resident(struct inode *inode, loff_
 			iomap->length = rl_length - vcn_ofs;
 		else
 			iomap->length = length;
+		if (lcn <= LCN_HOLE) {
+			loff_t end = offset + length;
+
+			zero_first = vcn_ofs ||
+				(vol->cluster_size > iomap->length &&
+				 end < ni->initialized_size);
+			zero_last = max_clu_count > 1 &&
+				(iomap->length & vol->cluster_size_mask) &&
+				end < ni->initialized_size;
+			/*
+			 * Zeroing dirties a cluster larger than a page folio
+			 * by folio, and can fail in between.
+			 */
+			zeroing = (zero_first || zero_last) &&
+				vol->cluster_size > PAGE_SIZE;
+			if (zeroing)
+				NInoSetDelallocZeroing(ni);
+		}
 		/* before writeback can see the new delalloc clusters */
 		ntfs_set_uncopied(ni, offset, offset + iomap->length);
 		up_write(&ni->runlist.lock);
@@ -689,8 +711,6 @@ static int ntfs_write_simple_iomap_begin_non_resident(struct inode *inode, loff_
 
 		iomap->flags = 0;
 		if (lcn <= LCN_HOLE) {
-			loff_t end = offset + length;
-
 			/*
 			 * The whole mapping was a hole before this write.  Only
 			 * then are its delalloc clusters new: ->iomap_end()
@@ -698,15 +718,17 @@ static int ntfs_write_simple_iomap_begin_non_resident(struct inode *inode, loff_
 			 */
 			iomap->flags |= IOMAP_F_NEW | NTFS_IOMAP_F_WAS_HOLE;
 
-			if (vcn_ofs || ((vol->cluster_size > iomap->length) &&
-					end < ni->initialized_size))
+			if (zero_first)
 				err = ntfs_zero_new_cluster(inode, vcn);
-			if (!err && max_clu_count > 1 &&
-			    (iomap->length & vol->cluster_size_mask &&
-			     end < ni->initialized_size))
+			if (!err && zero_last)
 				err = ntfs_zero_new_cluster(inode, vcn +
 							    max_clu_count - 1);
 
+			if (zeroing) {
+				if (err)
+					NInoSetDelallocPartial(ni);
+				NInoClearDelallocZeroing(ni);
+			}
 			if (err) {
 				/* Nothing will be copied. */
 				__ntfs_write_delalloc_release(inode, offset,
@@ -831,12 +853,24 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
 					     &zero_new) - offset;
 		max_clu_count = ntfs_bytes_to_cluster(vol, length +
 						      vol->cluster_size - 1);
+		/*
+		 * After ntfs_uncopied_limit(): a write that leaves a cluster
+		 * partial sets this before it clears the uncopied range.
+		 */
+		if (NInoDelallocZeroing(ni) || NInoDelallocPartial(ni))
+			zero_new = true;
 	}
 	err = ntfs_attr_map_cluster(ni, vcn, &start_lcn, &lcn_count,
 			max_clu_count, &balloc, update_mp,
 			ntfs_iomap_flags & (NTFS_IOMAP_FLAGS_WRITEBACK |
 					    NTFS_IOMAP_FLAGS_DIO) && !dio_append,
 			zero_new);
+	/*
+	 * iomap leaves the folio clean, while the cluster stays delalloc: a
+	 * later write to one block of it does not bring the others back.
+	 */
+	if (err && ntfs_iomap_flags & NTFS_IOMAP_FLAGS_WRITEBACK)
+		NInoSetDelallocPartial(ni);
 	up_write(&ni->runlist.lock);
 	mutex_unlock(&mrec_ni->mrec_lock);
 	if (err)
@@ -1153,6 +1187,7 @@ static void ntfs_write_delalloc_release(struct inode *inode, loff_t pos,
 					unsigned int flags, struct iomap *iomap)
 {
 	struct ntfs_volume *vol = NTFS_I(inode)->vol;
+	loff_t stop = pos + written;
 
 	filemap_invalidate_lock(inode->i_mapping);
 	/*
@@ -1174,12 +1209,23 @@ static void ntfs_write_delalloc_release(struct inode *inode, loff_t pos,
 				   "Failed to zero [%lld, %lld) of inode 0x%llx after a short write: %d",
 				   start, end, NTFS_I(inode)->mft_no, err);
 			NVolSetErrors(vol);
+			NInoSetDelallocPartial(NTFS_I(inode));
 			/* the write returns the bytes copied; let fsync() see it */
 			mapping_set_error(inode->i_mapping, err);
 		}
 	}
 	__ntfs_write_delalloc_release(inode, pos, length, written, flags,
 				      iomap);
+	/*
+	 * A copy that stopped before the first byte of a cluster can still
+	 * have dirtied the folio there: iomap does so when the source page
+	 * went away after it was faulted in.  The cluster then stays delalloc
+	 * with only that folio dirty.
+	 */
+	if (vol->cluster_size > PAGE_SIZE &&
+	    !(stop & vol->cluster_size_mask) &&
+	    ntfs_pos_is_delalloc(inode, stop))
+		NInoSetDelallocPartial(NTFS_I(inode));
 	filemap_invalidate_unlock(inode->i_mapping);
 }
 
@@ -1321,8 +1367,10 @@ static loff_t ntfs_dirty_range_end(struct ntfs_writeback_ctx *ctx,
 	 * comes back here for a folio inside the range that was found dirty
 	 * then.  Look only past that range, or a file written into fragmented
 	 * free space is scanned once per extent.  A folio of the range that
-	 * is clean by now was written back or truncated, and a buffered write
-	 * that dirties it again is held off by ntfs_uncopied_limit().
+	 * is clean by now was written back or truncated.  A buffered write
+	 * that dirties it again is held off by ntfs_uncopied_limit(), and a
+	 * cluster it has not filled is zeroed (NInoDelallocPartial() and
+	 * NInoDelallocZeroing()).
 	 */
 	if (folio->index >= ctx->dirty_index && index < ctx->dirty_end)
 		index = ctx->dirty_end;

-- 
2.56.1


