Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797836615;
	b=Fst+apWdS716F6qfDI1QkAviktIeYWqD9MwPNtYRBXeDbczJQ51JfFDifE0Y/w7XlTNv
	 /08Zo3M+E/b5499UrlW9LybBBr8glKpd1e1IC/xqCPyQuTkncd1Qiqe78iVM8PBp/UrWo
	 M2qBUwmx0KMaR8sUwVFbfNBUpNfCGe/3V2vCjx4w6q/d4xMPSUjfExGcFVf2zHdFlcoDR
	 rEgmBE+TcNK/pVrHf5Z9UPdckibDShXUH6U800HWxJaDlDJnKjRPcQmMKuciJNAh99PvJ
	 51GDLaop6EDZR5olC7LhBCuQlhvXPPYGGw5LnH20u0MDZJnE2abOLHIZfN88YLTNwWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836615;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9y9n4lWL4QWwAWgxS2uTQF67vzM8G/iNd4YLytivKs4=;
	b=n9WldUFmMALZCBsHLQnd9xxZhpk5ZooxVN+ARz/SdJQfq9jqMAB5haeJyA9rx7TvAX9u
	 vRaqk9WX34rdSp8Aa+LQ+Rr8sykw0dpEUn5CnTooxA1xDherkMfcfnXEa8/y0l82HhCbC
	 itP+6HuNb39HNmkTpGPbsR2Zz4Qplea660VV4qvDUqCfVrGUIIfKdmeyu02qpFOU3oF9X
	 29PvCgzwNtEd716vpvSEUg5MfHhIV0ByL/VseKXNvOz8r5eTh33kwcn6yYIAkRXtxEKmf
	 l0Yto9yUPWfL2Y2lySUqRsjJV89PlhK3cBxAZWB0h1k2JtELxjaggaNp2pKBbvRdA8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eqeA6n5a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B020F60A6F47;
	Mon, 21 Dec 2026 07:03:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eqeA6n5a
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797836615;
	b=buQk1QuCRZ516bsZBRgrWGgd9h7p/jYc1DET0P0t1PfoUpZCquOfzVMCiqlPkdJsbn6L
	 Dt1D+8nJgWZ6OGZvTbr+LpxmxMf14aLCpxiutMtudZ6Dg40FQWgDHmCm9cvUAZgU53D4X
	 j27bnwdbrO7p8aH1nCUE9JwWYPAbUQgVmwMdyJkObE5ijpHamhTBIZ1rzmupTad9VGie2
	 LQrJLdPL3uHTdNV9qzOtGI5SFghhARw6kOtBpz/QNgUrHxXrRHLNLMUqOt6ulUg7M8pBB
	 uHEguh3Ip/zf1IpzesEvJbkxB+yzwXf+6VLqYleMhgtNe/oZUlSC2T4MyupQe2iQniA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797836615;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9y9n4lWL4QWwAWgxS2uTQF67vzM8G/iNd4YLytivKs4=;
	b=QJpSoc+TldayLZc3vmHrXTnwO1/Vdf50luLxNQHYMhJ9ZkDfWYxMrQD92RdNQpS+XCh3
	 HpDQbbkhMOJmo/5oIsdgPoO7WKjMePXPx/3ypjKcdues1TIbnTBze5t6Jc0mp1fb+wA4P
	 7M/FeMMNsVYLb8/ObNI4BDuImxficCp9SM5wRzJM2HaceZC/iJmT7lMxBSgmNJLO4/pZN
	 xeaXVi8NMMnfZQaiZ3G7B2jTqLJHkglZ6kSlJKpZYCP6YFjDRN4Mi4DYUVbkZY24hXFtG
	 hG6BavVVUwfDRp0D5PNHdxBd7/D1GeWeW4JVMwQxvW+DEcBlSjhIRubDjfuLEpAdd+A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BF9B61F01544;
	Mon, 21 Dec 2026 07:03:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797836615;
	bh=9y9n4lWL4QWwAWgxS2uTQF67vzM8G/iNd4YLytivKs4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eqeA6n5aRQzg338c+q75Ny5PZSTpJAHQ69U4CjCDZGmRyard5CmfFtxsfeGzNmMqs
	 qxwJUH2VRqIABb+2nbIARl6nCYVIBBwe79okZHxvPSRIMapPMpEWBGg7Gu8cIZS7Rx
	 25LfbXb2057mTB0yEvNYs2ZvD1TEjk12lU0T6Qz8Qv8pyfx8oS+exkNotIklOOKu/C
	 OyXfr7RUL/D9ucG3dP9R8O6rLHaDwkuTIulM7A5iHgpcBR0Ws+PEECVqBeUaNUruAz
	 N51w85qYkJuEGycpI0EtHlEENE6xobRg4wgpaPh1Jv16Ng21FO8zf96ErS1gZikQCa
	 G0X+T20NSQLzA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DFEB155FC9;
	Mon, 21 Dec 2026 07:03:26 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 08:03:36 +0100
Subject: [PATCH v11 19/20] ntfs: zero delalloc clusters that a failure left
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
Message-Id: <20261221-b4-ntfs-delalloc-fixes-v11-19-b474fb252ff4@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v11-0-b474fb252ff4@proton.me>
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v11-0-b474fb252ff4@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=11522;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=tiLfeItIODTkqvFEuapb9nhBBQ7yljMWBRIgdCuFNYU=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN8xbX9bvFZ97aP5eZy7lJfa+M//z/TzLznsdvbi+Vy
 Yr7VWrVUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgIk4pzH8L5krbHh/o0CHQO2x
 4lUO+8R3LXLL5ea21Th1YrG32VNfF4bf7AW3Ldkk9Opf+O45sMJj+pqZyrluvyc+1M82/OG83fw
 8HwA=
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
 fs/ntfs/inode.h |  9 +++++++
 fs/ntfs/iomap.c | 78 ++++++++++++++++++++++++++++++++++++++++++++++-----------
 2 files changed, 72 insertions(+), 15 deletions(-)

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
index efe7ad79c11..0b783df61ee 100644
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
@@ -826,11 +848,23 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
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
 					    NTFS_IOMAP_FLAGS_DIO), zero_new);
+	/*
+	 * iomap leaves the folio clean, while the cluster stays delalloc: a
+	 * later write to one block of it does not bring the others back.
+	 */
+	if (err && ntfs_iomap_flags & NTFS_IOMAP_FLAGS_WRITEBACK)
+		NInoSetDelallocPartial(ni);
 	up_write(&ni->runlist.lock);
 	mutex_unlock(&mrec_ni->mrec_lock);
 	if (err)
@@ -1142,6 +1176,7 @@ static void ntfs_write_delalloc_release(struct inode *inode, loff_t pos,
 					unsigned int flags, struct iomap *iomap)
 {
 	struct ntfs_volume *vol = NTFS_I(inode)->vol;
+	loff_t stop = pos + written;
 
 	filemap_invalidate_lock(inode->i_mapping);
 	/*
@@ -1163,12 +1198,23 @@ static void ntfs_write_delalloc_release(struct inode *inode, loff_t pos,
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
 
@@ -1310,8 +1356,10 @@ static loff_t ntfs_dirty_range_end(struct ntfs_writeback_ctx *ctx,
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


