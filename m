Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797957636;
	b=fdiqEAUs6xVf2sr9tcFgbGVbP0TxEEQ787GhoQ5vdqbcEoyoa1JeLkZU4K7A8r1fmf5k
	 YpDsrjVjh1yghMMZvrAoWutUaOMaEbf/0KnP0wUK4x6WhNOiCN9vBZDNPfZkzadfN9sXn
	 hr8N8s4dEkgJZxB7XP1EzPakChxAhALcO09O+vdNmYbyYq5pLq6OBZa6rMFKoLot+c6/h
	 WSt3HhKF9n7F5rmpXxYwjkRo2FHRfph92TtWClyyIUj89aVl/Z0lTdDyQzWN5LZ0pe8XU
	 qWVOenrh4YTnP2YVoNOzv/xF2yxFaacCC2ngn/OmyO+9x8lWqclinewMCsMX9n1x+SQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957636;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d/BD3LN2X0B98A9v2ZjaSJEQ8cVue21Wz8dH/ozA9mc=;
	b=RkRbPtElM54Vt8XU5F6SMnqjpzw0o7Jn8s+RIrwt/TqZA8Hx6m85tpT0TwgGcXn3DATu
	 qBXo/EdCTJ6bfow6Khxt+8B0FeLCH5qOIQkWcYRBtYtgQhtalrMv/Hg9TNiF/K148FwgQ
	 DKsV2Uv39txiKAYCrJNfpQviyrocA1x/ujR4Rg+MWESz8AqmtNht4+GMRDEBqwF9WDuLy
	 D038E1TuisgOu9Orecw9oxwB6d65Y7+5Tsc2MMa9uAVt5jB/MaoV1ujza5p/rCzt6RJn2
	 Vcb5QLUmqIZGp3iGnnQqYDk3zAs1utBr9ffvrkocCqtsSW/W6rd27Km9tRs5QKjoveA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H2KRxIjJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B105606A68B;
	Tue, 22 Dec 2026 16:40:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H2KRxIjJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797957635;
	b=dLwHuJq2ddXhgphe8CmmjVak606IVoK0izuVKHlMtqxZC0+aZGxqQ8GNI1/LmFfvczTB
	 0xrzeeZKEkybVDu1gnkUgeFf3AeP0vtWaI2xinXC3DV2uSiRKo2lqe3T4fyM+0fcR0MEj
	 bPn/R6+PgJXPZWDkPHwnWcapdm6IBBUZfkuYINyyzrV7qDhPTovp2NNuaQXn6KSe12xuL
	 8lMEJgH33ARmbRvx6/HWGoh3fizY73Bb8CAXVnl1Fwy31mULnIw1hkkon5BJ8Ae9Ke/ON
	 xltXN/Rvac0LhGL7QWoP3PLIs3a6xiILYkNnhTqvWQfDgYeSf7QamLXIgYpc094/aHw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797957635;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d/BD3LN2X0B98A9v2ZjaSJEQ8cVue21Wz8dH/ozA9mc=;
	b=rIdd+oF0jD8yTu8uydDoXvSnGlCiyUsp3UH3KOZAzy/9OZRUkx6iGjEbHddgxkIKJ95D
	 aLJS1O+t+fWUJhwnbtKfF3uCwa9Rj5ia2Gpzr18hrTZi4fQcvbEYP8fQQnPdDUjxZrRjy
	 FzMce191/QF6710mQTOBXDm6CJNG1qn7OoKkJ4TnOtyUGlOcjVdbMWo90+8v2NiJPb46R
	 6AwdVXP293Y8cDhrjrYOPuVFyjmFuBLcQ38/4flH6pn8OIPzVGj1c8TcJd2xbm7BUmuYk
	 6jsAtPeNt8PhttOeXHorrmpa5MgWdLd4wJQCk3UZiqu0fslIQC6q9/Llpm5eLh5GtyA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5B51B1F000DB;
	Tue, 22 Dec 2026 16:40:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957635;
	bh=d/BD3LN2X0B98A9v2ZjaSJEQ8cVue21Wz8dH/ozA9mc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=H2KRxIjJgEv34l5h0K/IT4reKP31XW40ab5eRkXQd71VbR1n7I/qKdttxjV4sby21
	 WRmshP1BKLrRxcyzDe19zSEwz3c0z8Jb/I13uI1y1rDiOnW/h/oKdS81ywyYlXuC5L
	 d2iG/I0laIXdpMkVqTE/gFVbHzogaReO/gX7bY3LsquLB0neZdBaODv46trSAH/S8+
	 SyDSPqhvv3kv8zeCfEMdawCHrDfz3ynF8fSCflF6VdWGd2w2PbcDZjDQMFQAADZuti
	 zX4Xfyzb6M3APS10OQdrSk+x6uJ8REjcxos8d0O34lTrr4FwmhjponoxnduaCbiVb+
	 gXKFtAf9hVmsw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BACF356950;
	Tue, 22 Dec 2026 16:40:32 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 17:40:32 +0100
Subject: [PATCH v14 07/23] ntfs: release the delalloc reservations of an
 evicted inode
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
Message-Id: <20261222-b4-ntfs-delalloc-fixes-v14-7-bd44bfa84fa7@proton.me>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6589;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=j1eKrjRfOG5nOiGNmy9bBysCFEPRpzKE9Fwsc8pfTyM=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyt5b95vRYyf/v/0M3x36w6Vu8XKowVkwymHG48a3Ajx
 vRwifiyjlIWBjEuBlkxRZaO/zdCfEK+fVoWp9UHM4eVCWQIAxenAEzE4RwjQ5uH32YtbUtHF8Hu
 ycUzPZRq81zVf/KcZG0R2L2r2/vHH4b/VS6pk/ftP12yvDZ2YrX8lhSJ7Lvv/VbevVjNa2P59F0
 mFwA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

When an inode is evicted with LCN_DELALLOC runs left in its runlist,
truncate_inode_pages_final() drops their dirty folios and the clusters
reserved for them in vol->dirty_clusters are never given back. Only
the deletion of a base inode released anything, using the per-inode
i_dealloc_clusters counter. This leaks free space until unmount when
a named stream with delayed data is removed (ntfs_stream_finish_remove()
truncates the page cache and ntfs_attr_rm() frees only real clusters),
when a file is unlinked while one of its named streams has delayed data
(ntfs_cleanup_deleted_inode() drops the stream inode, whose reservation
is not covered by the base inode's counter), and when an inode that
keeps a delalloc run no dirty folio covers (see the next patches)
is evicted.

Reproducer: mount with streams_interface=windows, write 1 MiB to f:s,
rm f:s (or rm f), sync: statfs() reports 256 (4 KiB) clusters less free
space than after a remount.

Release the reservations of whatever delalloc runs are left
in the runlist when any ntfs inode is evicted, and drop
the counter-based release from the deletion path, which would release
them twice.

No other thread can reach the inode during eviction, so this release
does not take the runlist lock. Eviction can run from memory reclaim,
and mapping a runlist under that lock can allocate memory. Taking
the lock here would make lockdep report a circular dependency.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/attrib.c | 38 ++++++++++++++++++++++++++++++--------
 fs/ntfs/attrib.h |  1 +
 fs/ntfs/inode.c  |  9 ++++++++-
 3 files changed, 39 insertions(+), 9 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 583e3cb4ef6..23963b75abd 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -4460,19 +4460,20 @@ static int ntfs_attr_make_resident(struct ntfs_inode *ni, struct ntfs_attr_searc
  *
  * Delayed allocation reserves vol->dirty_clusters for every LCN_DELALLOC
  * cluster when the buffered write is done and only gives it back when
- * writeback allocates the clusters.  Runs cut off by a truncate never reach
- * writeback (their dirty folios are dropped from the page cache), so their
- * reservation has to be released here or it is lost until unmount.
+ * writeback allocates the clusters.  Runs cut off by a truncate, or left in
+ * the runlist of an inode that is evicted, never reach writeback (their dirty
+ * folios are dropped from the page cache), so their reservation has to be
+ * released here or it is lost until unmount.
  *
- * The runlist must be mapped completely and locked for writing.
+ * The runlist must be locked for writing, except at eviction (see
+ * ntfs_release_delalloc_evicted()).  It need not be mapped completely:
+ * delalloc runs only exist in fragments of the runlist that are mapped.
  */
-static void ntfs_release_delalloc_from(struct ntfs_inode *ni, s64 start_vcn)
+static void __ntfs_release_delalloc_from(struct ntfs_inode *ni, s64 start_vcn)
 {
 	struct runlist_element *rl = ni->runlist.rl;
 	s64 nr = 0;
 
-	lockdep_assert_held_write(&ni->runlist.lock);
-
 	for (; rl && rl->length; rl++) {
 		if (rl->lcn != LCN_DELALLOC || rl->vcn + rl->length <= start_vcn)
 			continue;
@@ -4484,6 +4485,23 @@ static void ntfs_release_delalloc_from(struct ntfs_inode *ni, s64 start_vcn)
 	ni->i_dealloc_clusters -= min_t(s64, nr, ni->i_dealloc_clusters);
 }
 
+static void ntfs_release_delalloc_from(struct ntfs_inode *ni, s64 start_vcn)
+{
+	lockdep_assert_held_write(&ni->runlist.lock);
+	__ntfs_release_delalloc_from(ni, start_vcn);
+}
+
+/*
+ * The inode is being evicted, so nobody else can reach its runlist.  Release
+ * without the runlist lock: eviction runs from memory reclaim, and taking the
+ * lock there would make lockdep see reclaim -> runlist lock, while runlist
+ * mapping under the lock can allocate memory.
+ */
+void ntfs_release_delalloc_evicted(struct ntfs_inode *ni)
+{
+	__ntfs_release_delalloc_from(ni, 0);
+}
+
 /*
  * ntfs_non_resident_attr_shrink - shrink a non-resident, open ntfs attribute
  * @ni:		non-resident ntfs attribute to shrink
@@ -4639,8 +4657,12 @@ static int ntfs_non_resident_attr_shrink(struct ntfs_inode *ni,
 		if (ntfs_rl_truncate_nolock(vol, &ni->runlist, first_free_vcn)) {
 			/*
 			 * Failed to truncate the runlist, so just throw it
-			 * away, it will be mapped afresh on next use.
+			 * away, it will be mapped afresh on next use.  Its
+			 * delalloc runs go with it: give back what is still
+			 * reserved for them.
 			 */
+			ntfs_release_dirty_clusters(vol, ni->i_dealloc_clusters);
+			ni->i_dealloc_clusters = 0;
 			kvfree(ni->runlist.rl);
 			ni->runlist.rl = NULL;
 			ntfs_error(vol->sb, "Eeek! Run list truncation failed.\n");
diff --git a/fs/ntfs/attrib.h b/fs/ntfs/attrib.h
index 0415f817dcf..e894ee50340 100644
--- a/fs/ntfs/attrib.h
+++ b/fs/ntfs/attrib.h
@@ -110,6 +110,7 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bo
 int ntfs_non_resident_attr_insert_range(struct ntfs_inode *ni, s64 start_vcn, s64 len);
 int ntfs_non_resident_attr_collapse_range(struct ntfs_inode *ni, s64 start_vcn, s64 len);
 int ntfs_non_resident_attr_punch_hole(struct ntfs_inode *ni, s64 start_vcn, s64 len);
+void ntfs_release_delalloc_evicted(struct ntfs_inode *ni);
 int __ntfs_attr_truncate_vfs(struct ntfs_inode *ni, const s64 newsize,
 		const s64 i_size);
 int ntfs_attr_expand(struct ntfs_inode *ni, const s64 newsize, const s64 prealloc_size);
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index e2618ef8426..c198780502c 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -430,7 +430,6 @@ static int ntfs_non_resident_dealloc_clusters(struct ntfs_inode *ni)
 		}
 	}
 
-	ntfs_release_dirty_clusters(ni->vol, ni->i_dealloc_clusters);
 	ntfs_attr_put_search_ctx(actx);
 	return err;
 }
@@ -2484,6 +2483,14 @@ void ntfs_evict_big_inode(struct inode *vi)
 
 	truncate_inode_pages_final(&vi->i_data);
 
+	/*
+	 * The dirty folios dropped above never reach writeback.  Give back
+	 * the reservations of the delalloc runs they had, for named streams
+	 * and attribute inodes as well as for base inodes.
+	 */
+	if (NInoNonResident(ni) && ni->runlist.rl)
+		ntfs_release_delalloc_evicted(ni);
+
 	if (!vi->i_nlink) {
 		if (!NInoAttr(ni)) {
 			/* Never called with extent inodes */

-- 
2.56.1


