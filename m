Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797841238;
	b=4yYELGnGxl/dlD9X+U6sNeFq2ePYN7aSL+jXIiJX11GHLDTMCm+UVYEvg4hYUwkIzBUL
	 K//ClVZOjdCl1PM7XrLlDGax0t6qDpcBstkdjNjraZG+JRbkYuWNjUn8K035u9L7GqwPD
	 c5wpiudiE5cCFfuAfj+Vs98AqNw9The9tI8dDZlrcE0n3T7O0Y9GHLdxestZEu5X5UDFQ
	 iNbnPWnuQB8V5puDjGHjYvmbzB9m6Qhu1rnScncooCrdHgqe/eViSMcNxO6Oidgvi0txP
	 YQ6uPXfvFn96twSREfzoe3yTaQtRBtizwxKU4y9UZlS9uVNx5yjT4Yan1nqejFdRRyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841238;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+uXQCQpt4qxQrji3xIK8GhrNCssz8lYBC8hl3vu4owc=;
	b=J3NRQDHJEgkkA2rqNSPOZ84Inq2Gx1v+up7349/Ut4d0GIHvrNnQBtTiqqSy4BmH39tQ
	 4jLuTtCIXaBHPeSq51ATmp2NEZ6mPmX8YtKoUn0ayMY/a+mxWRZbWS/xTq84dXFa5lhha
	 fn4SCauXrDOeM4RJIgpEDTye7Vm4oJeTV2Dw9smNKKqJqdMsuzw3/xv9JBgmMJ0JThykB
	 Zq2XhGl4bOFD8MHt43QcbJcEHDHQA85xFNoNiXDs4YXPbEA4waaCm0nEe3P9UK6gr4JL6
	 OiN0VhQy2VY3pkvjVo5SnZSpQxlmANa101Ik/PO28ECNrSqT0oicnCeWMAPFfuGUMlg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kl0wx+gV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91BD160A381E;
	Mon, 21 Dec 2026 08:20:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kl0wx+gV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797841238;
	b=ISJcOX/BzR9U/sbMhStvHyUq9h/GzAMMPR2sEIfxgNxJ8s/BK71xDdHoHoeeKTkiBCnv
	 8QYShG9Ah3jsgFrU/jw5dvv9LokN45hTzmMaxQpkbIkOuwM+NKZg58HAleLgO3p83qkc1
	 nE/3cOGjB3cj9SA9dxg7Qcwbp3TpNfSMX3Qz0AbkZF2GilGg+2HG2+IfwXV+XH2j09K0J
	 lOv2rdCASggxpbxEXe/uXrurVo2v1oe3VkTue9J6erS7WLA1A47cqLUBGMVSt1/jVKxCC
	 6opAyZWW3x5OlGGpLmRPmcUvO/xAKXgf4oDs9RvLObBPGGWwr9H7Vzs7mgDoS1zVoAA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797841238;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+uXQCQpt4qxQrji3xIK8GhrNCssz8lYBC8hl3vu4owc=;
	b=SHzvl9gnhWF/ZOBY6ILZDe47mehRhtf35gK7S8UC+rTzsD/69t+JkGfGqcK2Lkf07QFK
	 SiBt/ao7oFVoFd4q9V8IES60nkgRFVtK4Me3rcRVIuLDsOq8yeI33BJJuVw21w8WLSFNj
	 LfgsfEKha55JS7l1KO8SWndxUxHaSFv2e60QspCIY8r9Z+STuwKe0mWZ3XLtFJQhUIAnI
	 /zv4oqhBiP2Of2XQVk7CrlpeEpY+n2nLmshwWWkaw5n0+UBFVzPrAHJtgEiqg4nlquhac
	 7gTYTIWJSOEsCG/uIq6GV4b3tMIuCmC7wnsgpTUcxSzvM0bKxpY1A2vKLkzD2ra8MZQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CBE401F00AC4;
	Mon, 21 Dec 2026 08:20:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797841238;
	bh=+uXQCQpt4qxQrji3xIK8GhrNCssz8lYBC8hl3vu4owc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kl0wx+gVepfbNKi99HC92YaOss1FInd/LhSOW6L+qSNnFd/mpBLcYZzhsBayPrY2K
	 n4vK48smq+3KrLnROQXvonFJTgxVYtCA4DsS/ZEktq5ra0eCe6acJdjhq/mV9mpS6h
	 Ui05kMRTH5fNpTM2g2pszkWm8vks5al1JlguldK4wBlHPEtWkm6XU7N8jbU5w/OXpz
	 GA4u9zNTcr6HvNMwY3x1lO5R8GDVQEQN4Hw6NRLj/Jy2nN7i/uAjR6NtOPTlHalK+I
	 1IXeUdxZYSrDm9E3uU6fIJdwsc4Kl4RKvM3uCmFH8azc3vn4UlqmZYrX/cJo5gDJTE
	 ZsJKtn+2V2uuw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 55367560D8;
	Mon, 21 Dec 2026 08:20:34 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 09:20:38 +0100
Subject: [PATCH v12 12/21] ntfs: do not subtract allocated delalloc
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
Message-Id: <20261221-b4-ntfs-delalloc-fixes-v12-12-a08e6c1855ee@proton.me>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3800;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=gGt2R+0uI9o/oc+X5nQs4lewmL6eVs0NUdik1Qx7LaQ=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyNhz6xu3VP/pB3XHpNLy9LefG60yV1k07dPDs/WlA2f
 WXKtvPFHaUsDGJcDLJiiiwd/2+E+IR8+7QsTqsPZg4rE8gQBi5OAZiI3T6Gf2osDUxb3FX4PzUI
 H/0ya9NBVZFNN6W9PD8wHl51f218ShYjQ8uh1ddy9t07cfH2i6pt9SZ3T1kHM7Naa2yZM0H5eF+
 7LQMA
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


