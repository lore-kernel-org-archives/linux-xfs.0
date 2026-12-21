Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797841248;
	b=jj5JDmsoEKuUm/o15Ofp9urF0WHU/yC2lwHxp7UNxfOHSTn3z9btSLrQ65ZCdtYMXN6v
	 BZ1bcAV4lAE3/VV4BiN9zZwHHhl7l8Re/wqZXKFupK1fG1GZyR4eHBudT+yZV6Bk2Cvye
	 ysngQUCesxSJeDcTfC0Qb9Z8uiVC49ou4gKFcUWxzI9T5imgugVthyLmM9U+10TRPxj/V
	 WH9Upwxaij53UugQHRxboHU0g6ePZGj4KfKWDP7sDMRmoYFS5Z6dLLsCyRsfd1m1WV1EZ
	 wSqjhBpjCzk0MEO/Ww9LMZ6IO4hFtcyNe5SjE5Xq9dtsOPCPQek00Cs5wGTZStkXNjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841248;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=184G5gyDCe55U62/AuVsiHHkCjJzGkrx9ghfitM3ktY=;
	b=tnGPe/8M2vfhExOQSmcFOwoY1mnAUpAccZlwYsyhActlQ2NP/60K0kLgFlRcbrI3D8x+
	 RINlHzzIJBvv43WcopIQFErWodOUNqwjiyc5ujXVf0t+fZJZz5ptWWgQV5Y/8nCE+DBzz
	 l0othFg1a8x/1exXlzyh88xMpsupwjdSnYAmGsaKIyonw0jB5OQrGE0y9L+HzA3X9YXfe
	 TTLCDqeXdvtCiYd4lkXvYtozUDgU/5A7WeBDzFAUTfzYx7rcFh6+0mTRmDhRjurUbPk5g
	 znFyvfhGnhLSwY4vHwvKlf9AHNWWnVkM5PZDEGIPo9SQiuw5/xtbujsKAcmhOZ0L+3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ym/NiHxz";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97B8560A2614;
	Mon, 21 Dec 2026 08:20:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ym/NiHxz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797841248;
	b=fivu4Ed7Pn/PRaNA29qI+IxEzaKCKq3m8fQDyGpZzSq1wW13jVPsg/INGZ8vI2Snane8
	 aOUOUWLdNV+hMxTZQrXCj/OvJzcacN7OAk3X5wkca/mUtv19sAGRkqYjNzvRy9fe/cNYQ
	 XnU49Sm8wtHTht1hEyGyoqHBjb/3wJ++b/dr+NSAwVcVz921aDf84coIvi+zmJHFzryzh
	 4CjbdH49PK1xeT3G3MXTnAFz7NQFmQj3IZF0RiVsqfabmGhw0SFura4TuodDLpoNijnLE
	 8h9gfnHCAJlAEtMn9cQMa2CLUIoD6i1YTk1bqgwOT890hUX4QplcK+qv6D6afLUXLEQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797841248;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=184G5gyDCe55U62/AuVsiHHkCjJzGkrx9ghfitM3ktY=;
	b=Zm2Eq4VpbcPjgmQv3Jdy/kPWc+pIHpEP0UEM4GPYlgZPrCT/nmIh1I9SOOki1sjGiJOv
	 ML/eYPpCuw2ffpP6KF6/OvXFkfIsi4tP46JjNRkhVvM9/7BRafjBwwBed97bYq8i09AWw
	 nD8xzVN4jEP2hCUsNictd0OeziEJL/XOgqcvhVcoYKLIUJ773vvNsyCo1Fjyk2SYvdxGM
	 7vEAErMddP9ltglve/HxCNn6loUT1R8NjmO+1TIxQ+D3kNaiOs4oHVbcTRvjxwLYjmH8c
	 JfCoJ8vlDHhS7y6fVVezUJvCjXircfwBdMru6lyFNUW9+dADrLMeB1ionSHdTea6H7A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0ACEC1F00AF0;
	Mon, 21 Dec 2026 08:20:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797841248;
	bh=184G5gyDCe55U62/AuVsiHHkCjJzGkrx9ghfitM3ktY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Ym/NiHxzeYDxIpSpCm062yXUuvzLB+3NqzCJzV0E6+PD4PCkBlPRsuLikUhgdOIRv
	 EhKYlpEqe34CIOdKKN2cEmMwky3oeTbN31dqEzQbOwU4eK15A7wtCo1vuDOJK7xBb4
	 q43WcUmXx6m0kv32AerYDfS8YeCyRk94KFeVtl+0+FZzqQqVo7v8ta/sRy+XS9noru
	 vDziEN1h1qXvtGH6YaJ/6ST0GgZxA8N9e3s8Q5H1dfUPVr/5mdOBPQPy16lp/lgW/0
	 dB4bJli966STDhfXlk+BooolPNLuR8oZ8COPry3oHwZIZj5kD4Kv+ikrwNSM9I6Vj7
	 EdP7PTcXpKxow==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 89E13560DC;
	Mon, 21 Dec 2026 08:20:34 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 09:20:39 +0100
Subject: [PATCH v12 13/21] ntfs: zero a write fault's new cluster before
 the runlist shows it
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
Message-Id: <20261221-b4-ntfs-delalloc-fixes-v12-13-a08e6c1855ee@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v12-0-a08e6c1855ee@proton.me>
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v12-0-a08e6c1855ee@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=6778;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=4VMM9Rt6umzRPyQ8pE+uaWVVwhNs3AeZqjLBBfnBnrY=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyNh75O9wS4PE4sdpXYaNgna/2Ca0vSuyXrN/Eny8xz3
 nH94btdHaUsDGJcDLJiiiwd/2+E+IR8+7QsTqsPZg4rE8gQBi5OAZiIrybDX5GXlcnLOM3b6zim
 vEvTPRC0dNtuzjnb2/qbNJrv/PWNOsbwv/TEidrZf3J6Ytd3iz53vLo+atKBBUu7jR+mlEd/f7b
 uERsA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

A write fault into a hole of a file mapped with mmap() allocates
clusters in ntfs_write_da_iomap_begin_non_resident(). It calls
ntfs_attr_map_cluster(), which puts the new cluster numbers into
the runlist and drops the runlist lock and mrec_lock. Only after that
does ntfs_write_da_iomap_begin_non_resident() zero the clusters on disk
with ntfs_dio_zero_range(). The faulting folio is in the page cache, but
when a cluster is larger than the folio, the rest of the cluster is not.
Until the zeroing is done, a read of that rest through read(), another
mapping or splice() finds the new cluster in the runlist and reads
its old contents, such as data of a deleted file. The page cache keeps
that stale copy after the zeroing, so the old data stays visible until
those folios are dropped.

Reproducer: on a volume with 64 KiB clusters, fill the free space with a
file of a marker pattern and delete it. Create a sparse file and store
single bytes into its holes through a shared mapping. Meanwhile, other
processes drop the range being faulted in from the page cache with
fadvise(DONTNEED) and read it through new mappings and splice().
The marker shows up within seconds.

When the faulting range does not cover whole clusters, zero the new
clusters in ntfs_attr_map_cluster() before they are merged into
the runlist. Direct I/O and fallocate() still zero after the mapping;
later patches change them.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/attrib.c | 28 +++++++++++++++++++++++++---
 fs/ntfs/attrib.h |  3 ++-
 fs/ntfs/iomap.c  | 14 ++++++++++----
 3 files changed, 37 insertions(+), 8 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 06e5c79de57..7451757e47b 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -5630,7 +5630,7 @@ static void ntfs_map_cluster_rehold(struct ntfs_volume *vol, bool was_delalloc,
 
 int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
 		s64 *lcn_count, s64 max_clu_count, bool *balloc, bool update_mp,
-		bool skip_holes)
+		bool skip_holes, bool zero_new)
 {
 	struct ntfs_inode *base_ni = ntfs_base_inode(ni);
 	struct ntfs_volume *vol = ni->vol;
@@ -5738,6 +5738,26 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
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
@@ -6372,7 +6392,8 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bo
 						NTFS_INODE_MUTEX_NORMAL);
 				down_write(&ni->runlist.lock);
 				err = ntfs_attr_map_cluster(ni, vcn, &lcn, &alloc_cnt,
-							    try_alloc_cnt, &balloc, false, false);
+							    try_alloc_cnt, &balloc, false, false,
+							    false);
 				up_write(&ni->runlist.lock);
 				mutex_unlock(&base_ni->mrec_lock);
 				if (err)
@@ -6405,7 +6426,8 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bo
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
index 693c275f6d3..95806b76316 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -639,7 +639,7 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
 	struct ntfs_volume *vol = ni->vol;
 	loff_t vcn_ofs, rl_length;
 	s64 vcn, start_lcn, lcn_count;
-	bool balloc = false, update_mp;
+	bool balloc = false, update_mp, zero_new;
 	int err;
 	s64 max_clu_count =
 		ntfs_bytes_to_cluster(vol, round_up(length, vol->cluster_size));
@@ -649,10 +649,17 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
 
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
@@ -677,8 +684,7 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
 	iomap->addr = ntfs_cluster_to_bytes(vol, start_lcn) + vcn_ofs;
 
 	if (balloc == true) {
-		if (flags & IOMAP_DIRECT ||
-		    ntfs_iomap_flags & NTFS_IOMAP_FLAGS_MKWRITE) {
+		if (flags & IOMAP_DIRECT) {
 			loff_t end = offset + length;
 
 			if (vcn_ofs || ((vol->cluster_size > iomap->length) &&

-- 
2.56.1


