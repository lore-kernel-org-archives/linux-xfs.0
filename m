Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796692963;
	b=nxchSLISAq7He6pXrzqwDl30YebUdN+Of+L3CyD2a7njPU+y6IXw3QGU1VHwpwKv2cQI
	 i102KBPHDgHwVc9RcJTaE+VWEvV+vI81wMfcbw8qjJZMauysshc51ct8lMD9Vf4W10Jnt
	 7/DaIhBdFlA/kTaixyV0icUBv7dxduB9Gz+DutwnAalZZVPB6NpBohqrgvuubeHNQ2Ydb
	 US4id+X5/sNQlNaatGddVFa8PHAvHktgaMjQj8S/79OIIKPQknkGeftA0GlyWAvMvfgbk
	 Pcix5s+0v0HdwBbKrXqn1BuWFXSYPTt5UscyG81jPCef6ppJIyW0tTx1RN5wziI6H7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692963;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=A5vftaW/dOTtnk7PgawQ8Eer+mrJsF9BWO/UNDu+usw=;
	b=cuts1kRBA5aM8cgLXCNOSAqmvsCsl3XbmbvMuGG1il5c73s6Gv7Kb61QXbymZZC9vxF2
	 D1cpipwTKlGXvlH+2E2AvdC+3mvlon40bKQI/4ElsirD2a9BaudNra5fJHtEefj5c3xmz
	 ML3EArIQQCNmj7JxZgfkCdGC/gULZqvQPNkUY2IvZDy68w7ACbSPUJwdg4sCsVIz/e1Zu
	 UY0JsPDEkLwXScQhjgHyBOpua5qbhP9U83LyHw7txKoOhoLJoH1jzarmfl1Ugz2Lj+Di0
	 TIGKSnjxBhpLFfHYgp2A+aDa0XmnJZT/35p2LIsShu2BzYlFC78v7Oq4PbGkr81UpSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a9OBIHCl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7782A60A2613;
	Tue,  8 Dec 2026 01:22:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a9OBIHCl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796692963;
	b=i0rHmc9ZO8haLZ1w8zLp0AyzYn7HOjqQXN8DaT5xItF1TsH6a9N5Ro+bXWh9Dx73URIG
	 znzIVyv2dgrXaiH3a+m2Tk1EExe8htNQUdUnYsWXiqOW3ChJWi2ECNY7R24RH2tHGxw3t
	 4czgXfC8pg+S0lVsc+HxQxdlvkDyFBkuhPWVBmmxH5OmimWPTARZFlRDnofdhjvd6wZp+
	 xyK8nLYL5nvYp9thV3sRdciAAInP2XGCeuYblUUbn/QnaWPirWShZXUNkfbXX6Glfe5mq
	 7kFSYFpYy9BTA/lIFazuJ3g/rlW2U+gYkyUgqXhML+d+BFjRjIHbEemHRrfgs8PKUxw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796692963;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=A5vftaW/dOTtnk7PgawQ8Eer+mrJsF9BWO/UNDu+usw=;
	b=g8ovGr1+NBJVbC5+RdvVxy6HnUKULaBHmj1K/26KJwlx6aU8C/xhLkHSWo4Sh3hojWUR
	 ORcvpatoMj94P9YQlBuD4+FmG8EoDe98e0BcWmMWVT2iS2hsUSz5MKMffchBvtYNxz6C1
	 77jMFYFQnw7gb4PFVC6AuUbBt9t4c93RK07M29uzvE3TXQWJzfeO2SV8S7froESZrJmb6
	 t+IoXYPeUvfjc4HjRWTO9jCADEbJZLW9IFJgs3StcTHVJa3uJVoluc9M21jPFQ14PpUSg
	 SROWOpv0RFlAdCHgwLXT4MRt8SLCbfDE/6KLoiWxVsZx9rbRYnnNiF7S+hlkDVRGieQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F2B5C1F00A13;
	Tue,  8 Dec 2026 01:22:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796692963;
	bh=A5vftaW/dOTtnk7PgawQ8Eer+mrJsF9BWO/UNDu+usw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=a9OBIHClXTZPg+r50ULTkXWgUWzn2Ou/Dcox2MUH+0LFY51cI+ZalXVOMAlFaMUMJ
	 pam9sR+c0/4RRiL4DHSq5PSALnVClCZP5MrmQ1Qtd/Z3+LREkidboQVrGO9kvGzp//
	 prRfTyXleuu/TvG4uFE1TvmSGOczUDPOqOOZ2fvnoMg1S1VLIJeRKQ0P3ABV1/W7Ta
	 TDbMthoyKnuhjpEn4bMAon2jyxujDOAQs/a/nwm5MoXunB8W3wAJTZWPLB0nF5VPF4
	 vNxpSvDeuc7UEEUs1udCTVzCyIkhl2rRYr4tSo2ehKWiGo+xFcNGrV+rGuBK8FjBgw
	 FRNYFxPQkd2DQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0EC3451020;
	Tue,  8 Dec 2026 01:22:40 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 08 Dec 2026 02:22:39 +0100
Subject: [PATCH v6 05/16] ntfs: keep delalloc reservations when a cluster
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
Message-Id: <20261208-b4-ntfs-delalloc-fixes-v6-5-90dd30989711@proton.me>
References: <20261208-b4-ntfs-delalloc-fixes-v6-0-90dd30989711@proton.me>
In-Reply-To: <20261208-b4-ntfs-delalloc-fixes-v6-0-90dd30989711@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Baolin Liu <liubaolin@kylinos.cn>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=6043;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=bKKzAxicJBVgpNC4v/RzK3O0LHyPlqlhlYNAT1htCBc=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzx6Dspj1dG3401/bVuty1XW4jS/12mkQ1aawRfxHP8i
 yrSeeXWUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgIn8Mmdk2Mb6rucua2fnOneh
 s0/W3XupZvPQyP6Wp7yuXsG3mWHM/xn+V3ZraJcsut1k1bU4esam1vvTvjdlFWZqbTzx+aFR+Kc
 WLgA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_cluster_alloc() sets vol->dirty_clusters to 0 when it fails after
the free space check, which in practice means -ENOMEM or -EIO while it
scans the bitmap.  vol->dirty_clusters is the sum of the reservations
of every delalloc run on the volume, and those runs are still there, so
the reset makes statfs() and the next allocations treat the reserved
clusters as free.  Buffered writes then reserve the same clusters a
second time, and writeback of the delayed data later fails with ENOSPC
and loses it.

ntfs_attr_map_cluster() has the converse problem on its own error
paths: once the allocator succeeded for a delalloc run it has taken
that run's reservation, but when the runlist copy, the runlist merge or
the mapping pairs update fails afterwards, the clusters are freed and
the run stays delalloc without a reservation.

Reproducer (fault injection): write 4 MiB to file A without syncing,
then fsync another file with /proc/thread-self/fail-nth set so that the
kvzalloc() in ntfs_cluster_alloc() fails.  statfs() free space jumps
back up by 1025 of the 1028 clusters A holds (4 KiB clusters). Writing a
file of the size statfs() then reports and syncing loses about 4 MiB of
that file's data; on 512 byte, 4 KiB and 64 KiB clusters alike.  Fault
sites after the allocation (the runlist copy in ntfs_attr_map_cluster())
raise the free space by the clusters of the failed request.

Leave vol->dirty_clusters alone when the allocation fails, and hold the
reservation again when ntfs_attr_map_cluster() puts a delalloc run back
after the allocator consumed it, before the clusters are freed, so that
no other writer can reserve them in between.  If freeing them fails too,
the run keeps the clusters and the hold is dropped again.  The error
path after a failed mapping pairs update now returns the error without
also reporting the freed clusters as allocated.

Fixes: 11ccc9107dc4 ("ntfs: update runlist handling and cluster allocator")
Cc: stable@vger.kernel.org
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/attrib.c   | 24 +++++++++++++++++++++++-
 fs/ntfs/lcnalloc.c |  1 -
 2 files changed, 23 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 31ee8114588..3944e32764f 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -5465,6 +5465,19 @@ int ntfs_attr_truncate(struct ntfs_inode *ni, const s64 newsize)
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
@@ -5476,6 +5489,7 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
 	struct runlist_element *old_rl = NULL;
 	s64 vcn = vcn_start, lcn, clu_count;
 	s64 lcn_seek_from = -1;
+	bool was_delalloc;
 	int err = 0;
 	size_t new_rl_count, old_rl_count;
 
@@ -5563,8 +5577,9 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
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
@@ -5578,6 +5593,7 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
 			 old_rl_count * sizeof(*old_rl), GFP_NOFS);
 	if (!old_rl) {
 		err = -ENOMEM;
+		ntfs_map_cluster_rehold(vol, was_delalloc, clu_count);
 		if (ntfs_cluster_free_from_rl(vol, rlc)) {
 			ntfs_error(vol->sb,
 				   "Failed to free cluster allocation after runlist backup failure.");
@@ -5591,6 +5607,7 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
 	if (IS_ERR(rl)) {
 		ntfs_error(vol->sb, "Failed to merge runlists");
 		err = PTR_ERR(rl);
+		ntfs_map_cluster_rehold(vol, was_delalloc, clu_count);
 		if (ntfs_cluster_free_from_rl(vol, rlc))
 			ntfs_error(vol->sb, "Failed to free hot clusters.");
 		kvfree(rlc);
@@ -5613,11 +5630,15 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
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
 
@@ -5635,6 +5656,7 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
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


