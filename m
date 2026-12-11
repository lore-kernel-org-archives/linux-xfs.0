Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797026572;
	b=QJb5fm9zMo/ORfOJFi4VYiXx5XYIJ3u8LJgCDkVoafobO4Sv2KNtcALjCuqmXyJmC+7r
	 6yb7zmwMkBqnD3a3IfcJfjxUKYqlB7ZTklRNUWWs4iGqD7BKje6mrQAuN3zqgIiJ9nOE8
	 r2skHXdp9WbU3KlX1wTkAyt1vhgep6yBdNA72r9X90ZMiJg5DnBlnnwZougsWhkd4kzzi
	 RSNuPU8JU4flzknnux6PF/5CGyQFWA46G3lg9a6YCHH6kZkS/wHZkn9s8l7W1iRPXvFCS
	 AJ1UR0NIwzazyH7nDzOlm2aOvFdARfz2x9sHCuvfAOj/aOrKSbyuzRtMRz2e7HRyBfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026572;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xmuBqfHyh9QHmyXcbRlnpQJX78pH/JTv0qBPxrRuhtA=;
	b=ctcLwW3fmjOBB0F1sIk2ZbyLGA0aANWph5Q4YoDQIuwaBr84vLni74PisWQy9injI80/
	 /UQxZJuEF64pSdTwSxxk+TgpgHy4LJNtqVJr5x4vWuTQXxRma31YB33OCQBfnu2TiHI8o
	 3i6H9te80Kha7AwhAEpNzn0lzqYrR8FF+0TSI1Aie/zSl70sfX/TJKhRBFKgiO82wDoUn
	 In56e2E8+h2gj5mSceSH7fbuDS0IHmjGgkD6DHRoFdJjP2UrLkYG0L7x9y0j41VaUwrgt
	 t+fsHyUfxrB1bKdSu91oU6Pwbu14sQLyKm7kRK6hubXF73sA87Zj/4LbEoBn5kKuUkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DxXMCQ4W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D574060A383A;
	Fri, 11 Dec 2026 22:02:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DxXMCQ4W
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797026572;
	b=zEw77cziU7Sxyr/qxFvUX5xsjmmSPwaag5ZZOBR0DxmUA9QvNmLXuY8sDZneSB7w7mCH
	 sJG1iSjVOZn0l+jv771Tym+oOzzwI/nBYgsIL/EVCl3tZ1x2ozrt1DGH1ybugpSCXiAo+
	 dZN6u2Av6UOOLgxveb0rkgHJI07StUusicRgbcmuzeAZ/JztBlG/g4g6XjbKJTOPpbE6i
	 Q/GjCnN5ABeNTxsOJc1YCgML8CFtxkThWqUICCbcN1c2SxYQjKDkqUolngYhKevJ7bcEq
	 fH+FOVZx/LhJYH3DFigABlzb1fD81wpXays7iCpkR0j+4DSIdoDhhOcKalbOgSmHWKQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797026572;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xmuBqfHyh9QHmyXcbRlnpQJX78pH/JTv0qBPxrRuhtA=;
	b=WWGOEvxKYle2HiBjhA2FqMmvfz7m2n3ng4wOnsm+OLrc1cVOy+ZBStlZSuXzhlU5rC87
	 GUYABb89QZEHSPmASuux3u2Zqf62bOCUUJqRRsdPKx+E6IWvtv3J0yDKe7xLEQh3k2yJP
	 dDuIlpbHAH1xe7wpfCv5YiXvcmQtevkFu5+Se8dmUgzomN8KqlfxCPz2BR8tLi4Mq2s8y
	 MLyBZ231KDMaLyX76Pvhz9vzjiqalViy+kXBd8OFKyjh8Z3Ws25pyB73yGyek6palnunm
	 Afmhs5L39hmqUdGCa5wDYVlVNPqn7UJE672WlJbr5sPUMsFt6R3blEbW7jPjsCZfVMw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F344D1F01562;
	Fri, 11 Dec 2026 22:02:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797026572;
	bh=xmuBqfHyh9QHmyXcbRlnpQJX78pH/JTv0qBPxrRuhtA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DxXMCQ4W3UW0eUUORnC5ieqdItbYL4NhGI51hxqlGyYIz9Vw9Dm+axi8wjimBumwU
	 L0oG0sYLiLZAvfEs+YGXgkLQVs/YxY2jwnWH0wXkc1hO8WKqzALaxEKLCq1nXzQpzI
	 4UJf0KFCGsuMOlzIzOc/DO5fl1/8SvDx2V58GqY2gMUZ6KcTbDmzjW2OciYI4lfsqj
	 l4RjVvNsc2awL9doqtmXNdcAMr/cWQ+07cqd0zyfPbqucpVXjhAg8MS12mKsOyRBem
	 IlYaQHTyG88xIiHfrsSlTPYPUh6xwIDLBGsrUpQfXh5P/KXVxY6Cyjr0dBKPkzrGA7
	 npr6a9cnJaglA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8266C52B17;
	Fri, 11 Dec 2026 22:02:47 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Fri, 11 Dec 2026 23:02:51 +0100
Subject: [PATCH v9 12/18] ntfs: do not subtract allocated delalloc clusters
 twice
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
Message-Id: <20261211-b4-ntfs-delalloc-fixes-v9-12-989a44664d2d@proton.me>
References: <20261211-b4-ntfs-delalloc-fixes-v9-0-989a44664d2d@proton.me>
In-Reply-To: <20261211-b4-ntfs-delalloc-fixes-v9-0-989a44664d2d@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3800;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=Bm1FRMU0OcAj2A67r5ihvILQi0LwBRnYgXc0jN4u/P8=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyZYiYRIaON/cIzS66nLxf28RObUr1qyYPCpWvnvsxUl
 Jfct120o5SFQYyLQVZMkaXj/40Qn5Bvn5bFafXBzGFlAhnCwMUpABORy2dkuLp7Yt7edK9lSUdf
 bv4RnnV0dsr2mQkLPG9NOXLyY9rOB+8ZGR4knXWtZD/i3Hng+QqHVZYHag7otgrfDDja2bvhtrt
 TPAMA
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

i_dealloc_clusters counts the delalloc clusters of an inode, and getattr
adds it to st_blocks. When writeback allocates a delalloc run,
ntfs_write_da_iomap_begin_non_resident() calls ntfs_attr_map_cluster()
and then subtracts the allocated clusters from i_dealloc_clusters. But
when ntfs_attr_map_cluster() rewrites the mapping pairs right away,
__ntfs_attr_update_mapping_pairs() has already recounted
i_dealloc_clusters from the runlist. That happens for named streams,
system files, and any file once the volume has 5% or less free space
(update_mp). The run is then subtracted a second time, and st_blocks
drops by the size of the run while the rest of the delayed data is still
not allocated. Also, when the allocation fails,
ntfs_write_da_iomap_begin_non_resident() sets i_dealloc_clusters to 0,
although every delalloc run of the inode is still there.

Reproducer: on a volume with 3% free space, write 1 MiB at offset 0 and
1 MiB at offset 2 MiB of a new file, then call sync_file_range()
on the first MiB. st_blocks drops from 4096 to 2048. It is 4096 again
once the second run is written, and stays 4096 after a remount.

Move the subtraction into ntfs_attr_map_cluster(), on the path that does
not recount, and leave i_dealloc_clusters unchanged when the allocation
fails.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/attrib.c | 18 ++++++++++++++++--
 fs/ntfs/iomap.c  |  9 +--------
 2 files changed, 17 insertions(+), 10 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 305e2f997ab..6bcb35c52b2 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -5788,9 +5788,16 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
 				ntfs_error(vol->sb,
 					   "Failed to free cluster allocation. Leaving inconsistent metadata.\n");
 				NVolSetErrors(vol);
-				/* The run keeps its clusters: drop the hold again. */
-				if (was_delalloc)
+				/*
+				 * The run keeps its clusters: drop the hold again,
+				 * and they are no longer delalloc.
+				 */
+				if (was_delalloc) {
 					ntfs_release_dirty_clusters(vol, clu_count);
+					ni->i_dealloc_clusters -=
+						min_t(s64, clu_count,
+						      ni->i_dealloc_clusters);
+				}
 				goto out;
 			}
 
@@ -5812,6 +5819,13 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
 		}
 	} else {
 		VFS_I(ni)->i_blocks += clu_count << (vol->cluster_size_bits - 9);
+		/*
+		 * Rewriting the mapping pairs above recounts
+		 * i_dealloc_clusters, so only this path takes the run out.
+		 */
+		if (was_delalloc)
+			ni->i_dealloc_clusters -= min_t(s64, clu_count,
+							ni->i_dealloc_clusters);
 		NInoSetRunlistDirty(ni);
 		mark_mft_record_dirty(base_ni);
 	}
diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
index a299e617f4b..b89349ae33b 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -650,10 +650,8 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
 			ntfs_iomap_flags & NTFS_IOMAP_FLAGS_WRITEBACK);
 	up_write(&ni->runlist.lock);
 	mutex_unlock(&mrec_ni->mrec_lock);
-	if (err) {
-		ni->i_dealloc_clusters = 0;
+	if (err)
 		return err;
-	}
 
 	iomap->bdev = inode->i_sb->s_bdev;
 	iomap->offset = offset;
@@ -691,11 +689,6 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
 							  (start_lcn + lcn_count - 1) <<
 							  vol->cluster_size_bits,
 							  vol->cluster_size);
-		} else {
-			if (lcn_count > ni->i_dealloc_clusters)
-				ni->i_dealloc_clusters = 0;
-			else
-				ni->i_dealloc_clusters -= lcn_count;
 		}
 		if (err < 0)
 			return err;

-- 
2.56.1


