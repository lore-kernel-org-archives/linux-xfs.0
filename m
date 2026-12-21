Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797836607;
	b=b6PgOAzXBjPu7f38L/fIJmDpJkId4QYPREzmQBPZ4yT1uxElOr6++fNRwxixYi1nSkZD
	 oSn0FwNJQB2pspHN+aB0vxVcyfMSph7euAQ0dJpz/GZCib4BshM55QKcfniD9e6+ioJhY
	 dHlMZyVdzlVsqgYAHroQlrBTrB8jx+fwrDaA6dq6cEsUpr6AWo/e6PFLA7L9WXXPa0KGB
	 v1Z3uy0HAr+Rhpc5wwz3Gskb/xibt9xMEdeOZL0CKTB1uQPBIQuWm9YjgkTkyQWLphnJk
	 hYxvN9ggfRoD+diInDVlMJgdf7BggmAQAluv0wN36PeVQ/cnQXKoxNorvdnRFDpKDBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836607;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EofgMwI9aTDkJeGSr6ji5SMhSwW7ymz8ROEuys2jsMM=;
	b=xVu7jQTWlJgOuRgpHjzRqzJ8TXtOgOR0rHckBecaY/LQvZ0HnEag8I1Mpvqba2I+4MZa
	 kYFdmNUQ0ElBYXSDJ23u/qAD143jvqVpa5zyOvrX33HuFR7Atsji3+kn8Jn07ypECNawl
	 uP2zTDy33FZILQ+rFbPhpM2yTtEKDqDTyi+O3U8E6XGEAwA+llmMwom+ef3ux/tOSKxoY
	 WCKDLM+nrweVRHDD1emZp6Qpo2BCDn1oUJ5fZY4ou0ynK+t7fqfIQglFm+YX5mC8taVvc
	 vTBspEjbPanuxjYPfm5RPugEtPuSeVW6zqKVJtfsbzBfVVhu+NwcdgiRx0eLel5wCLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZBr5Xld;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F095606A680;
	Mon, 21 Dec 2026 07:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PZBr5Xld
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797836606;
	b=P2twGvhM0WZSVjLle4kwRG/irheKlFT3Osxxn8pCwZT4MrSbcnwHEnjaTsBqzGWXR8ie
	 H2JMisN8Q/9UZAmblEgmhNlrM/jC00w0v9a0S6qejzqGKVVPIj7fbCK/ZLPSj53+ms+Up
	 thUuIHA1vACvzfihAbwXSuc865bvjILfF4j/lPTPBvm8NH1gI/ttv60/xfTkx3JC35aNH
	 Sd6BVm0DwY6jqzOpNC5ZvBsSlrqcsdwKr3ZqmJdG/M6+CRAlchZKvcpPYBKnoRk9Sjcfe
	 klKSsGOdquh+G3H3QVy3XV+TVtiqWyfOEU28I9IevMqnhb6uAXrqLdELKHm3FIiuonA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797836606;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EofgMwI9aTDkJeGSr6ji5SMhSwW7ymz8ROEuys2jsMM=;
	b=m97+97mFo8w/UtZnHNJyK/TpdcvHEfYhAPRl2LmHr9NkCfk8UqjeinJei+XwD9ZgB5Nv
	 Pojp+CplqzjCI7Df6KdZp6ihN25txqEpGNZwzATJrLkMfnZb+1SPtBZWLDzqXq4J2HnFz
	 +eLDSCpgijq4MpScWOs/Pw9QL9uldCuLKf3T2+jGJs98fM0ou557TP/TEwqJG9CNCFwWW
	 IeVzgayprW62ycZ3bsiD1lkf4LHL2gsZY1SZUSDUUKjIaFXbGpNpoAQ3nR/U9HHZiDoCm
	 FeljxkOFHpzxY8uveKWeotXLyL+G8YqmGYDj2U7X8nhPCdiRR3aCmd7Oex/Yd39tGkw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7BE5F1F008B5;
	Mon, 21 Dec 2026 07:03:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797836606;
	bh=EofgMwI9aTDkJeGSr6ji5SMhSwW7ymz8ROEuys2jsMM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PZBr5XldzpvoLAB1X9vMHgIMnGq4BR+59OuY4DrUGlkcrgZG6X32eOpGWeTVEJuBu
	 Jj01GXzBO7ZVQwFClLXvWP/CQVHAcOw52onhgMMJDP6rG4iDaaDlUmhom0DZMVqteX
	 QVcNSliS3VhUtCCmP7VZ3wcVLnuLu+H6bEQwhL9BcTd8nQE4DBxU/8TO6EJMM5Ci1D
	 +UkbL9qQNf1Edi+VlfTeOQxydu8RrXnXH3tiUNWiWNjX91ZwjGQsgOFuqXXc0FeyY6
	 umMFQhD6DlHSAZy8U1qNvilf3udayoUsU82GeRwTKk3BBtjxgw19T12/Ir7R455Rf0
	 PqRhenDHhGfKQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9F34355F96;
	Mon, 21 Dec 2026 07:03:23 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 08:03:22 +0100
Subject: [PATCH v11 05/20] ntfs: keep delalloc reservations when a cluster
 allocation fails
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
Message-Id: <20261221-b4-ntfs-delalloc-fixes-v11-5-b474fb252ff4@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v11-0-b474fb252ff4@proton.me>
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v11-0-b474fb252ff4@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Baolin Liu <liubaolin@kylinos.cn>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=6037;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=VsswKApWY8e6m6y11fvWLw0tfjS8eo3Gd7eYE2T3+P0=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN8+YTGSSvLHomdv1X6uNz8uLBqcc6PXoNWNte7BBbl
 x8m0Hqso5SFQYyLQVZMkaXj/40Qn5Bvn5bFafXBzGFlAhnCwMUpABNZM4Xhn7Eip8H0q6/nFgc/
 3KVnZ+LxfX6Hves3PZW56+tP7FkU/Y6RYZbMBL87T3a+W6x77+4N74i5k3inH+A2eXdv88G/6xY
 ed2UHAA==
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_cluster_alloc() sets vol->dirty_clusters to 0 when it fails after
the free space check, which in practice means -ENOMEM or -EIO while
it scans the bitmap. vol->dirty_clusters is the sum of the reservations
of every delalloc run on the volume, and those runs are still there,
so the reset makes statfs() and the next allocations treat the reserved
clusters as free. Buffered writes then reserve the same clusters
a second time, and writeback of the delayed data later fails with ENOSPC
and loses it.

ntfs_attr_map_cluster() has the converse problem on its own error
paths: once the allocator succeeded for a delalloc run it has taken
that run's reservation, but when the runlist copy, the runlist merge
or the mapping pairs update fails afterwards, the clusters are freed and
the run stays delalloc without a reservation.

Reproducer (fault injection): write 4 MiB to file A without syncing,
then fsync another file with /proc/thread-self/fail-nth set so that
the kvzalloc() in ntfs_cluster_alloc() fails. statfs() free space jumps
back up by 1025 of the 1028 clusters A holds (4 KiB clusters). Writing
a file of the size statfs() then reports and syncing loses about 4 MiB
of that file's data; on 512 byte, 4 KiB and 64 KiB clusters alike. Fault
sites after the allocation (the runlist copy in ntfs_attr_map_cluster())
raise the free space by the clusters of the failed request.

Leave vol->dirty_clusters alone when the allocation fails, and hold
the reservation again when ntfs_attr_map_cluster() puts a delalloc run
back after the allocator consumed it, before the clusters are freed,
so that no other writer can reserve them in between. If freeing them
fails too, the run keeps the clusters and the hold is dropped again.
The error path after a failed mapping pairs update now returns the error
without also reporting the freed clusters as allocated.

Fixes: 11ccc9107dc4 ("ntfs: update runlist handling and cluster allocator")
Cc: stable@vger.kernel.org
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/attrib.c   | 24 +++++++++++++++++++++++-
 fs/ntfs/lcnalloc.c |  1 -
 2 files changed, 23 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 7897d20bb4a..583e3cb4ef6 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -5528,6 +5528,19 @@ int ntfs_attr_truncate(struct ntfs_inode *ni, const s64 newsize)
 				    HOLES_NO : HOLES_OK);
 }
 
+/*
+ * The allocator has taken the reservation of a delalloc run whose clusters
+ * are about to be freed again, the run staying delalloc: hold the
+ * reservation again first, so that no other writer can reserve the freed
+ * clusters in between.
+ */
+static void ntfs_map_cluster_rehold(struct ntfs_volume *vol, bool was_delalloc,
+				    s64 clu_count)
+{
+	if (was_delalloc)
+		ntfs_hold_dirty_clusters(vol, clu_count);
+}
+
 int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
 		s64 *lcn_count, s64 max_clu_count, bool *balloc, bool update_mp,
 		bool skip_holes)
@@ -5539,6 +5552,7 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
 	struct runlist_element *old_rl = NULL;
 	s64 vcn = vcn_start, lcn, clu_count;
 	s64 lcn_seek_from = -1;
+	bool was_delalloc;
 	int err = 0;
 	size_t new_rl_count, old_rl_count;
 
@@ -5626,8 +5640,9 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
 	 * fallocate(), direct I/O or page_mkwrite() have none and must leave
 	 * the reservations of other writers alone.
 	 */
+	was_delalloc = lcn == LCN_DELALLOC;
 	rlc = ntfs_cluster_alloc(vol, vcn, clu_count, lcn_seek_from, DATA_ZONE,
-			false, true, lcn == LCN_DELALLOC);
+			false, true, was_delalloc);
 	if (IS_ERR(rlc)) {
 		err = PTR_ERR(rlc);
 		goto out;
@@ -5641,6 +5656,7 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
 			 old_rl_count * sizeof(*old_rl), GFP_NOFS);
 	if (!old_rl) {
 		err = -ENOMEM;
+		ntfs_map_cluster_rehold(vol, was_delalloc, clu_count);
 		if (ntfs_cluster_free_from_rl(vol, rlc)) {
 			ntfs_error(vol->sb,
 				   "Failed to free cluster allocation after runlist backup failure.");
@@ -5654,6 +5670,7 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
 	if (IS_ERR(rl)) {
 		ntfs_error(vol->sb, "Failed to merge runlists");
 		err = PTR_ERR(rl);
+		ntfs_map_cluster_rehold(vol, was_delalloc, clu_count);
 		if (ntfs_cluster_free_from_rl(vol, rlc))
 			ntfs_error(vol->sb, "Failed to free hot clusters.");
 		kvfree(rlc);
@@ -5676,11 +5693,15 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
 		if (err) {
 			s64 freed;
 
+			ntfs_map_cluster_rehold(vol, was_delalloc, clu_count);
 			freed = ntfs_cluster_free(ni, vcn, clu_count, ctx);
 			if (freed < 0 || freed != clu_count) {
 				ntfs_error(vol->sb,
 					   "Failed to free cluster allocation. Leaving inconsistent metadata.\n");
 				NVolSetErrors(vol);
+				/* The run keeps its clusters: drop the hold again. */
+				if (was_delalloc)
+					ntfs_release_dirty_clusters(vol, clu_count);
 				goto out;
 			}
 
@@ -5698,6 +5719,7 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
 					   "Failed to restore mapping pairs after allocation rollback.\n");
 				NVolSetErrors(vol);
 			}
+			goto out;
 		}
 	} else {
 		VFS_I(ni)->i_blocks += clu_count << (vol->cluster_size_bits - 9);
diff --git a/fs/ntfs/lcnalloc.c b/fs/ntfs/lcnalloc.c
index 7e00016f42a..2fbc24e4c64 100644
--- a/fs/ntfs/lcnalloc.c
+++ b/fs/ntfs/lcnalloc.c
@@ -799,7 +799,6 @@ switch_to_data1_zone:		search_zone = 2;
 	} else if (err == -ENOSPC)
 		ntfs_debug("No space left at all, err = -ENOSPC, first free lcn = 0x%llx.",
 				vol->data1_zone_pos);
-	atomic64_set(&vol->dirty_clusters, 0);
 
 out_restore:
 	up_write(&vol->lcnbmp_lock);

-- 
2.56.1


