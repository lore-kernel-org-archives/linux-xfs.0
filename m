Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797841236;
	b=SIt5OnxCuuuRQooF302EyKDtFyN94eRoHCRTxIrOVqxF1DUMqwIxpQVZ5i23mUepL6Gg
	 ArMT48T7ZeLVEl+zH5+ey58xCmBJy1l5HZ2x05bZB+ODt5VQJjUweIsmZiNonbHBO0mnG
	 Q9AYFUjmhZfEqyrySDNqV5k6dVuLfNrcmz4u0pvJcAHamw6RjEAuTZD2xsX7/Rr5TsM0r
	 k+jklZHGPbnu5cWYjcBx12CDcPxoEcxU2VhWbKfsTnf0GIgiBHeftEwoWKDUnaTfUpD8x
	 ZHbRU9vrqy8cxB40psg/KyJNj/D5+DyGM65UTTwxg5iRhy8Op8RzefFJX13zyZcJFJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841236;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EofgMwI9aTDkJeGSr6ji5SMhSwW7ymz8ROEuys2jsMM=;
	b=QxDsJIdy6ppyZgXeK+HTC4bLUCnQZpuD4AqUXwbK7BbaWGl+X0kvSRZUTED7/Cs9G1gn
	 oT3kusb6+rqf1CoJuXmzRnl1aXeYdWghsNS3sTfydNz/HJvUvk33igU2pPKCefeWLjlBV
	 SXM8U2wEyGjq2N/n/gEDx6E/o8804VVGCf5dxguR+fGM/+mQFgj1wKSDETvNVz7BedplQ
	 yg5IsSRh0qo7Fw7yznnqqPumWQX50JXIS9H+KFUAmKVG3p0NQhWUI4K7KICG5QNFXnAUi
	 G2DgF8A1kWIE2vqvuKcKfrfi9FrzMT3FyP3nS+UJ2e6CszmoAzu00M6JTVzQu8SnCWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dstm8AmZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56C7160A2610;
	Mon, 21 Dec 2026 08:20:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dstm8AmZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797841236;
	b=z32EQqY6Hlzf5FQ2NF8xVktggzLKYALmlQlDvLbvATRhrWNUp/TtNFO3jmT97T/C7Gtd
	 Rzb/Z4ySccQEJSmqDawhjPMr5in9j2qAPaxnx1j8v2Qwbxf/gjAMV1FbxBkK9nVCG6nHt
	 9sIWzCqnEJBbmo6ihRySYzQAQu6EZoYDjv4yixGb/vw+imCvjlf0gzpNz4JyS+uN1QzZX
	 z9e/LYfUEMQif8GaD6FQn8Xwl/xEIZKLkVL7WlAxlJ1zruydI/AxIeQZBjaJf79T1hGI5
	 tHnZaBRgmxhfLJKx48s/Bih67DPkr1pVP/q4oq0VvVpDUcjBDltuu3Kc8KiGgCLwfwQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797841236;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EofgMwI9aTDkJeGSr6ji5SMhSwW7ymz8ROEuys2jsMM=;
	b=fsGL6Erk/CbCxj7KfDNIrafRbX/EtYLt9rlSD88j61RgMLoYYCr0SXVunbg2BTx2KYEf
	 2/eej5DwRDoBmwiCMMzmiygDADKlWUv/3dVQ6iKQesqzOyuHpxzFtqsiYyYP91Kc1Yjzd
	 trRIirXFwS0r0fkIdNeksJAM5DMnXlPEgtTQN5iT08tOH5I0yl+ajf48df/JzVvqsT2Ql
	 m/+b/4TshT36QDoSnjvD3cQs/C+OLY7RwxD5rgZFDMGTKbmk+QE/JTMKhnuCi3dgZrArH
	 N/xoc9quDBbj4/0inW4fS3d11r6/pUmOKRy3gNebaJTxE/omUtY65VvLIundZF1iyVA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 122F51F000DB;
	Mon, 21 Dec 2026 08:20:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797841235;
	bh=EofgMwI9aTDkJeGSr6ji5SMhSwW7ymz8ROEuys2jsMM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Dstm8AmZULI8CROO862fJ0RkQkSYeMfWrb6dyJpstuC3p6+IX5UV7s1/VDI0XAOly
	 oqY1qaeqLbxtwB+Rs7D/bEDrCinfWGTz7TNX+/+cef4WqM2NnFyW1WOoXxSvmzBTE7
	 t31FYoAE6VnTVlYiAUabWZnH39aKh2RyDuE7TLnfZmD1uVZQvWCUkoeGdnyo46b6PK
	 dnITbh++ToVDDGJzgwpwncmbQ4i38nEkFpWSp626Wx5gHxTRhiz+MZua2uGwBXTHbg
	 kr5mZTBU5CbjhsLzkqhnfZxwzM+v2pv0zJ/O4OC8BPaV8IlztzpFhD1L8+5AkUyEf9
	 LLesPOUp02/OQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B7A67560C0;
	Mon, 21 Dec 2026 08:20:32 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 09:20:31 +0100
Subject: [PATCH v12 05/21] ntfs: keep delalloc reservations when a cluster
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
Message-Id: <20261221-b4-ntfs-delalloc-fixes-v12-5-a08e6c1855ee@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v12-0-a08e6c1855ee@proton.me>
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v12-0-a08e6c1855ee@proton.me>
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
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyNhz59eybd1BQy7zJrz9GIvvMhaXbBbaHlz+77/1aXY
 M1o1zzXUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgImc9GVk+KffLigSel9c45ai
 4PZdjgfcI3xrlMKue/N+aZwh90j3LSPD9MUJy2ZlJ549WxicNcGu74WK4tTcc1Zd4gfNFn9JF7v
 ODgA=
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


