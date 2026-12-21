Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797836614;
	b=BYIQ8Xxq4fw73IwE8sxsU07oKslwc6m2aiSKbFVjcKMHV0zjsfdKP/NLesZoBzUd3H9B
	 zfSmBwIdIehZEm0PZbBwalQRAjSOk7jJKhj9d6xudDQnpTModmlWv8agDWz6lg4L6hxa1
	 2CKAwmefW/7C1VMG/BukQyB+eXrCx5SomGk+gDIbQSYzzJIpjzT0GE0TR8CbuFuKs8qoU
	 A+9qfItVnr4WP6lGBy3V0NNBf5dS/WWzE8SP75ChdbKhQh1ALLhvAJ4s5SklbYE8BG78H
	 OqRUkTpZB/C4o7ZEtIfvMZG3aTvNl+ZCge3uqtfkY+iORQMn8illDTmkWlwf78a6gKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836614;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+uXQCQpt4qxQrji3xIK8GhrNCssz8lYBC8hl3vu4owc=;
	b=pKMRiStjDUu2sY28wdy1KBf6AvgBNxy1vKHf8dPZxTvYa+CYBCINVHv3d/mQZKXJw8KF
	 tTQKvoGBFMcYnXG5sxy3o4Pnfq2aiwWpHoZp6mSkBdj/H72/pOPG6bU536bQj+KbmU9Mq
	 FSF/BecwhtdboXqZT1mLpYgtrOMm07REo5DpepXUi9v1qtsq2i85K9PeoPgYhWLoJ+2jm
	 meKjCe23tt8EpurX79gJh4iEx9/Z1V57PfOgOsvyARnCKZawaMLitFep60sgQO08Bw1Ws
	 guW0zBodRdTLv23hmI+bZjNjtwSCq1V2PojllBYa7JRsSWDOH1ZKUEtHgfqWk+08+uA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UxZ7CDmi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD95A60A5BE2;
	Mon, 21 Dec 2026 07:03:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UxZ7CDmi
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797836614;
	b=aH1dTt+cNdCV2diR2JlAu6xIX3dhZb7aXtaJM4QmQSfJpcvcA7/d2B37pm5dbBydrA1E
	 9y/L/ghZcX43R+1OsXkGf3YmL7EjXOkkulTP3QihZcKL6pv+weENGrZH7A5OuSSjuA7GE
	 axtW78O7ODoXe2I2emyRvyjuuXv+xg7WYG/idN5NQPtJmkG4Hc9PvbH/xs6KHAoB+FJdV
	 pRGKdLjJYMcDOFL8kcTt67SwPD85daU7Led9yOM9V5MO8DvwI8DtUmUr9uAd6YpfqcbA7
	 nKkZUHwG6OtyBZNBKsViDBOKnqawKFgRjdkvZ3YJcxqS0HyhaZ7ph2WBpDMOnvHiEOQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797836614;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+uXQCQpt4qxQrji3xIK8GhrNCssz8lYBC8hl3vu4owc=;
	b=01wIKdredh5o5oeb7MAYym6N4js+Wp6r/ZRjt82YKlTYlWqG7FJJMUUIq93s8k6PgL8f
	 uenOkHidY2MlMPWQWM6n4Mkhsg82t/PSGadD2gTAJ1DHphS5ZI8+FvPWnUVqRG1tcRd24
	 9TcmtUdSKq39n8TICs3i/WpItHktVosfZROVocRWC6Ij3OAHGdd/p7yGTPbyMT+N5+/qn
	 +VkcsxKVYRd8ykCPcwH7YNkiQXCp1MYiVYNYs5+WV251CK0OKB9PEgpIczboGJgwdFDxK
	 A7cNlH5AaRw5lr8yN0Xaa4Fj4SLuZdrjAxs3VfA/bw9R/+aqvzCbsAzPfRLRxRHmeAA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EB4481F00AEA;
	Mon, 21 Dec 2026 07:03:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797836614;
	bh=+uXQCQpt4qxQrji3xIK8GhrNCssz8lYBC8hl3vu4owc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UxZ7CDmiq4mPWBT9oQk5VAp9B8HpBWgIwcrZmdkndmcREVaPb/pHrreEpv8iL+/+p
	 QLl+hkFVXefZR302qNtXbiit8GFoxXue/9ezbU0GMfqLF5FAOddGJORPxEhXtcgW73
	 UwEkGNXPGK7W/WO0BVceOamspbJFD5Tl0KpMokO2l/kWWoBPkZicMdiCSvhrQw+hzX
	 SKYE4qrHtr9U4r7dQD/yjYyA5I4fa92f4zSPBH3a76VdizpBRRzk7dYBu8AZxz+95S
	 YBFUhi1swg4F1gJvPTzEhJ/OZPpyzoY3cqNvdiIUUjN5aJz37sXgquD5AmTuD16r/N
	 Di68IhFIyLg+A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 35DFA55FB2;
	Mon, 21 Dec 2026 07:03:25 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 08:03:29 +0100
Subject: [PATCH v11 12/20] ntfs: do not subtract allocated delalloc
 clusters twice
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
Message-Id: <20261221-b4-ntfs-delalloc-fixes-v11-12-b474fb252ff4@proton.me>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3800;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=gGt2R+0uI9o/oc+X5nQs4lewmL6eVs0NUdik1Qx7LaQ=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN8+ZqrycseTxz0ZJTyfun/Ehe1y5UxLbWY97Or1OPr
 lixJbxEt6OUhUGMi0FWTJGl4/+NEJ+Qb5+WxWn1wcxhZQIZwsDFKQATMb3LyLDefOGCWNPZtzfb
 ffYQXLPp6U8Gc0v1rS1f7be5flry8M1hRobf/xnvu7tLX1kY8/Dr1hvn/bnPhTgLRVocnrHUJu0
 GpxcLAA==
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
index 539f9ead1b4..06e5c79de57 100644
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
index f376af343f7..693c275f6d3 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -655,10 +655,8 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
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
@@ -696,11 +694,6 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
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


