Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797957638;
	b=WD8xWLeLYk0fJfOnn3dvYgTb+R2OCS3x6VSbdSUnN0LQX16XMQL7+Qo8ARwfXyiHLvAg
	 JQqMIAzpmThjSdZ2PB0vfSRSzFBrh8SqjCaKC/jD1tG+XssIK+dW8/P+ykWCc1JUkwXPP
	 9EZ1EkbwBnCNn2voXxTmfNqDTKQKOREmQy8QILi0qTWPpEgzChOzc9D1wCv3NqcD9zvgy
	 pEJ4rXgvBLKbsfuoPpW07EInGQ60fCQ1H3n/Apaf6FZNOXDbVFytGCO6rk5akI0Q0noOx
	 16bsi2cpWrjpvIIpqfF7xJs7JqBQKH/oHYQzgEpeuID+J0L4UL9dfKNJur1lFwro5MQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957638;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lNJJHQKhvQkk+WwkWq5apO5aXYqXYZroXM810oxSY4M=;
	b=xUt4Vc81g3aVrIXcGmIWyaMzsRXGHE7ffAHg9Q1a5XMONEHBAZa1Id3VBt5meowjLaVq
	 Tt0QEw9O33CerN0njGIfkjVZNuZfwpDx6BOmgqa1mz5extSfz1l9hQxP9ozeMx7oD2UvK
	 Z4kT7xq4eWlPNy86vhIrD7n7eeFNbI4DkmPCl4gVOzYf+S1B/EIaAkoC60D6R1WaSfMtz
	 Oa2x7vwZM8BUj/nh4Qnzi5jIS8GI37vu/AdDB7SmF9HmQi0fNzzWcZtkV6oCdj8KQc5uY
	 jBLgMokne5SvvS5T+FNUn+xEuQ7hzYt7f8NUwcXX22rwav6oy6cUm130zctMccXOrAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TiL6iNma;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D76C60A2621;
	Tue, 22 Dec 2026 16:40:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TiL6iNma
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797957638;
	b=JFJTih/l2/Hvz9X1mscFgrzJEgEie+zLKPqaz3eESyZmbDCIB9jvnbqW7OgExCI9gMa4
	 WaJ89SBG2fhyRht6zCHiQH9/L6JRYoWmcfZdIrdBCWq+wHJn0XgP4M4scRzTpjhm8EcfH
	 CWxrhHhRfod5lFHZ6bAsm7h1924otNQn9yZNCQhn3bhcK5S7bwdnIDWkEBtkPbI7s4m+s
	 Oq8lzzfbViXjC4j+1POsl5Rnq6Y62OIBSs0TebYVIYFkaOLnPl0kwbFhUQLY82DuIURiY
	 lEzOESEzA3wIdQqyueMeqMRWxvdkDiJihbtZR7Kv2jF8PXwKmhQ1j52Xpxwfi0J6KjA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797957638;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lNJJHQKhvQkk+WwkWq5apO5aXYqXYZroXM810oxSY4M=;
	b=BBc821LcAytewQMAsDuwPa9ABthbdaERzU2e5jc16XIddvWN/ih6kT1cyAhnEWrMvZAO
	 qGR3Bp0OBYfg8cEyRSc3V6NJmEHU+LdyM5r4hVHOJJaGZ2TY1eJpWdfBWlr0GfLm+CACL
	 bQlwmVnvJu8W5k/sMtBQFKQDGIfaGNmvrjuo1c+Hc3P8M9EpwwgJ250Tc44kdMx4kj0BH
	 0t7b0aomMz2iM1ZCg1Hcr/Uv0GgddizNgnErFMHudVZYmaFyIZmlIHGlfrwrymOvmCfpq
	 gXlkohMjWxbgrTgpYsWatRD1z/qd4ZfP52AR45GxKYCrp/FLrHXaXDWO702QMclInPw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B59DC1F00AF8;
	Tue, 22 Dec 2026 16:40:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957638;
	bh=lNJJHQKhvQkk+WwkWq5apO5aXYqXYZroXM810oxSY4M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TiL6iNma4Wk1Too7b5HbLwDui9U2oK6qwKiPX2oRgsoQvLzlfwo+1rk5zbivcIyBI
	 wv+DXbzRoTU/3Mea5q6LHKj2dmvZJZ+MW1knHtjGZ6crIIiv6cKWOI2FHMgUsYX9dE
	 Ge5zGI9hMFXPkLvkDBMgdTVKRwC+pnFuJOKwbI5JUDbZtrX7LcCHLU/aD82yaZkc69
	 zWnRkEa1FaBNWTWg8qGzloYS7mZ2GMo7+ELN6N/I8LkqhLdwte0wcnVGtcX1d97Sg1
	 uKAEWPt05o/nJcYQgw46xjy/QyTcNxriNef08dCYs7fq2DQtcxXYZ49kRsRvLF+1Q0
	 UsG7/nzMMNxiA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3641E56963;
	Tue, 22 Dec 2026 16:40:34 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 17:40:38 +0100
Subject: [PATCH v14 13/23] ntfs: do not subtract allocated delalloc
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
Message-Id: <20261222-b4-ntfs-delalloc-fixes-v14-13-bd44bfa84fa7@proton.me>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3800;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=V50UF9+Lap7fiYz+liqrN4X3ySy6QgsHlwF+84EKnR0=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyt5X92+Ten3Ny/zs9XzNCE7bvoCuXK+Kh/Bh+rORIXn
 lo9TXpJRykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTACbSqsfIcOhnuMAR38DJkxW5
 1gXvsVt/lXOF+MObJX0u9ueubmgU72f4w8e8gWdPbe1c498l5TWLr+8Ou8uxWUmVe27QvKiIqId
 veQA=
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
index 60ddf6353b6..6ae54893b14 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -5805,9 +5805,16 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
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
 
@@ -5829,6 +5836,13 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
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
index 00df67e303e..cdf3cc3eb96 100644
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


