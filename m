Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796692964;
	b=QUBklOkEJm4m2NjgbPaQBfpGcao/tfkvFKKXYo1hF6ow5Z31zq9wTrf9zu3Pjo2sS6G/
	 SyK5mz9CbR1UK82FLCI+YhqlAi9hHNPZSoBHDJn4vGeOiPnTIia/BHBgCj1yKEvbAzkZa
	 duzbhb33FNIstWpa2npNFPAYwub8J6RetoNiv7S/Fpvott7cNzVsa4SUEkelCkj20wlqR
	 Y4hGTIeQ5tbgBWKVf6lJuhQUNdeipF+Ju5jkwtacE1G/5x9C45/WaLUEo2ojNHEStwEAi
	 pzsA2SR0LURo/gGWsH63BZKO1ubLaFhOtn5EL5nPnf9YfcBYXMBBRKTLY9vu/itpJVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692964;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+VBQwTAey5Cb02CL+LhK0VUbYNouvPkuDKtCxtDm/zc=;
	b=TbDwPfEZLCLtauFc0vzYY4ZI9bhl+VpWvpDqCz73R7pFeHILRFmFNYGpKzAPehS/ZeED
	 uNtXZC/dR1VRlGuNui9mId1oc3u6gHf0QbnYBqJkDPvzX4ZWMXRJrocpCj/z9ZAprYLpo
	 EOQ1uY3BgBOPaXYIs2SVYoccdsokRBsQaW1YOp7zLryOVHsLwiq5qr9pceDZWe2kowwsn
	 wpPs5Q1HZde5j6/5nGSXrBpR40UbYxcte3ZmgFD/dDOxB7S+1X4KVeNdT7JT+0z8Z0USK
	 evTNkub55KH6Y3cKVxd80b4bw+z8Ij7UE/XZ4v+7NiWrdGfRUv3UNetmUPNEbFQV5wA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="KTW8xS+/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C5A560A2635;
	Tue,  8 Dec 2026 01:22:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KTW8xS+/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796692964;
	b=xDyWlq0qKF05t0XhOzwVYl7ji/Tquqn1Q4nXa5nFf+O4j9iROM1kL2DYT0zbd/dAJ4Fg
	 7vXWZ9nWlCzgZEYeSM/OvUsvRQ6lVyGZJANT3kIzzpK3CLnLIV153OAgaq+N6Y8T3M5DG
	 xM5bWsLwpAyBlVtIyZr294JPvgMbFUi05mQQ7r0IHa8Vlvmo522uADYxT682sQVxXdwBe
	 n6zfbGMNKEzinR8NTX5j25oIn0IZBkqeLduDwVgLq6idAPVaIpTf4UWjQxFkiNFztSRfS
	 gMfF2SZmeMAquNLC3/RhFJGeQI2WzwQP0vsQmWuJoCNxLgk4x+1uwFUzlZ+FBAWFjNQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796692964;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+VBQwTAey5Cb02CL+LhK0VUbYNouvPkuDKtCxtDm/zc=;
	b=B31NjIKS4pdLl5SQS4mzfODwsob4eLa43NLvZHFUZRmySIfvyy8SDP5YH7VvyxtClgMW
	 6o+BXnBjAZsWIeN16SjQcNnGmjDagaZHu5C7oiIDA7FdWSd5Tc/Lz87Eb/rrS2ikodljH
	 qIRIH0NOOiyW+OnbzARD6aYzClWIRRRPvRQp9tyB1HaPC1bjo0r7IkluofOY/AUul38E5
	 LwyjduzEySAEDU5gSGguNyGwHbS8K8r9uKXozG5K0TcSUXQNaGQGNkz+LRYgBUj+fXINd
	 DsgvoknNNVURxYe78WyCUyqxftv8oCTrDsc/90ZhCnMZphmSVtefLlRGcZd3HLLa85A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 76D6E1F00A2B;
	Tue,  8 Dec 2026 01:22:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796692964;
	bh=+VBQwTAey5Cb02CL+LhK0VUbYNouvPkuDKtCxtDm/zc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KTW8xS+/FL0rfQqNGAXoUxCczobkmIeFFlFIhhup/BwwVx0Kq4bXM8aZqKENzcpkf
	 sBRTEXpRb22rMQutnXxHABYLPa4MJkD2fftu/Da5uKM2bruIZiPAQlxA9SnZO/AJSx
	 3urRJAGW7KBJLEw9D7UF9R+ff7opHPgnAe1o24ER016dsMzaLRGkOqPXgkFb6+dHH6
	 0X2CxS/LxE2squwDfoHvg8zccezCeVrF+97/y7lH+V8Kug8KdMrvQVYlIgJiYswb3i
	 cZpLYFImHwlDFWt01aan5p6Ya8t0FnHyAN2jgniNNjs5lq77l5/Bmz3BvnLwr4v6LV
	 +BIoyZAP+qMLg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7C0BB5103D;
	Tue,  8 Dec 2026 01:22:41 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 08 Dec 2026 02:22:47 +0100
Subject: [PATCH v6 13/16] ntfs: zero a write fault's new cluster before the
 runlist shows it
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
Message-Id: <20261208-b4-ntfs-delalloc-fixes-v6-13-90dd30989711@proton.me>
References: <20261208-b4-ntfs-delalloc-fixes-v6-0-90dd30989711@proton.me>
In-Reply-To: <20261208-b4-ntfs-delalloc-fixes-v6-0-90dd30989711@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=6749;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=mUYozQTyet+vHzNKx1RoY94pa2a+j6n4y6RsL4gE4mw=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzx6LuTzhQ/yBB70ijFGu9/9AzTuTrJMxOUhTY0+TiJ+
 q3h73jbUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgImsfMLwP1rr0fLT3Q+8Nv9l
 PqT2/22JTPbVUk7BLUrspb0Xex+c6WD4H/Lk56W1HEzB+56viKo9XyUZ9f1I2jStkvoX0ziXXGg
 8zQoA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

A write fault into a hole of a file mapped with mmap() allocates
clusters in ntfs_write_da_iomap_begin_non_resident().  It calls
ntfs_attr_map_cluster(), which puts the new cluster numbers into the
runlist and drops the runlist lock and mrec_lock.  Only after that does
ntfs_write_da_iomap_begin_non_resident() zero the clusters on disk with
ntfs_dio_zero_range().  The faulting folio is in the page cache, but
when a cluster is larger than the folio, the rest of the cluster is not.
Until the zeroing is done, a read of that rest through read(), another
mapping or splice() finds the new cluster in the runlist and reads its
old contents, such as data of a deleted file.  The page cache keeps that
stale copy after the zeroing, so the old data stays visible until those
folios are dropped.

Reproducer: on a volume with 64 KiB clusters, fill the free space with a
file of a marker pattern and delete it.  Create a sparse file and store
single bytes into its holes through a shared mapping.  Meanwhile, other
processes drop the range being faulted in from the page cache with
fadvise(DONTNEED) and read it through new mappings and splice().  The
marker shows up within seconds.

When the faulting range does not cover whole clusters, zero the new
clusters in ntfs_attr_map_cluster() before they are merged into the
runlist.  Only direct I/O still zeroes after the mapping.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/attrib.c | 28 +++++++++++++++++++++++++---
 fs/ntfs/attrib.h |  3 ++-
 fs/ntfs/iomap.c  | 14 ++++++++++----
 3 files changed, 37 insertions(+), 8 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 1eebf467b20..07b70290b84 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -5561,7 +5561,7 @@ static void ntfs_map_cluster_rehold(struct ntfs_volume *vol, bool was_delalloc,
 
 int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
 		s64 *lcn_count, s64 max_clu_count, bool *balloc, bool update_mp,
-		bool skip_holes)
+		bool skip_holes, bool zero_new)
 {
 	struct ntfs_inode *base_ni = ntfs_base_inode(ni);
 	struct ntfs_volume *vol = ni->vol;
@@ -5669,6 +5669,26 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
 	WARN_ON(rlc->vcn != vcn);
 	lcn = rlc->lcn;
 	clu_count = rlc->length;
+	/*
+	 * Zero the clusters before the runlist shows them: from then on
+	 * readers map them, and they must not see what the clusters held
+	 * before.
+	 */
+	if (zero_new) {
+		err = ntfs_dio_zero_range(VFS_I(ni),
+					  ntfs_cluster_to_bytes(vol, lcn),
+					  ntfs_cluster_to_bytes(vol, clu_count));
+		if (err) {
+			ntfs_map_cluster_rehold(vol, was_delalloc, clu_count);
+			if (ntfs_cluster_free_from_rl(vol, rlc)) {
+				ntfs_error(vol->sb,
+					   "Failed to free clusters that could not be zeroed.");
+				NVolSetErrors(vol);
+			}
+			kvfree(rlc);
+			goto out;
+		}
+	}
 	old_rl_count = ni->runlist.count;
 	old_rl = kmemdup(ni->runlist.rl,
 			 old_rl_count * sizeof(*old_rl), GFP_NOFS);
@@ -6324,7 +6344,8 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bo
 						NTFS_INODE_MUTEX_NORMAL);
 				down_write(&ni->runlist.lock);
 				err = ntfs_attr_map_cluster(ni, vcn, &lcn, &alloc_cnt,
-							    try_alloc_cnt, &balloc, false, false);
+							    try_alloc_cnt, &balloc, false, false,
+							    false);
 				up_write(&ni->runlist.lock);
 				mutex_unlock(&base_ni->mrec_lock);
 				if (err)
@@ -6357,7 +6378,8 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bo
 		mutex_lock_nested(&base_ni->mrec_lock, NTFS_INODE_MUTEX_NORMAL);
 		down_write(&ni->runlist.lock);
 		err = ntfs_attr_map_cluster(ni, vcn, &lcn, &alloc_cnt,
-					    try_alloc_cnt, &balloc, false, false);
+					    try_alloc_cnt, &balloc, false, false,
+					    false);
 		up_write(&ni->runlist.lock);
 		mutex_unlock(&base_ni->mrec_lock);
 		if (err || fatal_signal_pending(current))
diff --git a/fs/ntfs/attrib.h b/fs/ntfs/attrib.h
index f7bb397b5b1..acd8ac87b5e 100644
--- a/fs/ntfs/attrib.h
+++ b/fs/ntfs/attrib.h
@@ -94,7 +94,8 @@ int ntfs_attr_size_bounds_check(const struct ntfs_volume *vol,
 int ntfs_attr_can_be_resident(const struct ntfs_volume *vol,
 		const __le32 type);
 int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
-		s64 *lcn_count, s64 max_clu_count, bool *balloc, bool update_mp, bool skip_holes);
+		s64 *lcn_count, s64 max_clu_count, bool *balloc, bool update_mp,
+		bool skip_holes, bool zero_new);
 int ntfs_attr_record_resize(struct mft_record *m, struct attr_record *a, u32 new_size);
 int ntfs_resident_attr_value_resize(struct mft_record *m, struct attr_record *a,
 		const u32 new_size);
diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
index e6432795aa6..5d1ece5b50a 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -611,7 +611,7 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
 	struct ntfs_volume *vol = ni->vol;
 	loff_t vcn_ofs, rl_length;
 	s64 vcn, start_lcn, lcn_count;
-	bool balloc = false, update_mp;
+	bool balloc = false, update_mp, zero_new;
 	int err;
 	s64 max_clu_count =
 		ntfs_bytes_to_cluster(vol, round_up(length, vol->cluster_size));
@@ -621,10 +621,17 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
 
 	update_mp = ntfs_iomap_flags & (NTFS_IOMAP_FLAGS_DIO | NTFS_IOMAP_FLAGS_MKWRITE) ||
 			NInoAttr(ni) || ni->mft_no < FILE_first_user;
+	/*
+	 * A write fault into a hole dirties only the faulting folio: the rest
+	 * of a cluster that the folio does not cover has to be zeroed on disk
+	 * before other readers can map the cluster.
+	 */
+	zero_new = ntfs_iomap_flags & NTFS_IOMAP_FLAGS_MKWRITE &&
+		   (offset | length) & vol->cluster_size_mask;
 	down_write(&ni->runlist.lock);
 	err = ntfs_attr_map_cluster(ni, vcn, &start_lcn, &lcn_count,
 			max_clu_count, &balloc, update_mp,
-			ntfs_iomap_flags & NTFS_IOMAP_FLAGS_WRITEBACK);
+			ntfs_iomap_flags & NTFS_IOMAP_FLAGS_WRITEBACK, zero_new);
 	up_write(&ni->runlist.lock);
 	mutex_unlock(&mrec_ni->mrec_lock);
 	if (err)
@@ -649,8 +656,7 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
 	iomap->addr = ntfs_cluster_to_bytes(vol, start_lcn) + vcn_ofs;
 
 	if (balloc == true) {
-		if (flags & IOMAP_DIRECT ||
-		    ntfs_iomap_flags & NTFS_IOMAP_FLAGS_MKWRITE) {
+		if (flags & IOMAP_DIRECT) {
 			loff_t end = offset + length;
 
 			if (vcn_ofs || ((vol->cluster_size > iomap->length) &&

-- 
2.56.1


