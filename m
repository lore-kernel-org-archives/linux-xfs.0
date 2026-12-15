Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297198;
	b=VWT7CDOyRY5BU99tzqNHiLr3oZEQZfD2K5+v620egeMbgwvv0wALhX9lco+EkGyj4Nuj
	 N1OwIf0CIvht90Qul87LU2gtq5zyG2lJNYAMxH1cyHPQd8oU12n01ITC8f8c4T/xEi56B
	 6jpUnBHxGk3XMuKF0dOhisjYdqxJdiD8TmPxh0y9gT8STjijkH8XhmovV6VH5jtCRAEhJ
	 7om4N1ENqMCp3F2cmnLNRtbUVXUOGaN/pIg9l8g7LsNaCvW/IUm82eo6R+c8FmlowB5Ev
	 cJMVC/Y7sQOnQ2i71UXJhmml1I0IDC/AcnLfT0Ppqml60gaOGcyOwtQcYLo9vpeIBIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297198;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=B1X/0xV00ELVE/h9hHdlnUOIE8EvPL4JiySd8E1t2YE=;
	b=IoT1yIBSt0xycLy7t3kcGKX4OzU179/wtAPApWxGzwmgr/2xchJqL4R/tqLu5XIyMWki
	 RM10N70FyXqIjFb6b/ziKMzKI2DB/n1ufhMA28dFQj97xX9xahc4iMzrVnrUh5FXTmePT
	 Zb2IqXG0SrsIBirOy4kB1l6MzsDRciX9mU71i7kpNG4c547djy4K6sMM+35X+/HcobMGJ
	 EzAQ+dW7HHv4mQCo76TZR7W7XMrWG8TK3euWO6jqqjE1fDi699yugaUmxj8zziqvSkmN5
	 3nnOxAXNOtLebk7U8bOESqzqpzlrxwVKbNl69gZ79q3gRv3iYapYfZ473xVlqMDEKRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EfrhYg5Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D384F606A6BB;
	Tue, 15 Dec 2026 01:13:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EfrhYg5Y
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797297198;
	b=nV1tU4sd6h/PiuWID/S+YEJWtBFE5QYkCnrESz17YMFWNG6A3JWbLV7putg50PBIN3us
	 Dxb7YwGyBaaU50jMHKYJdCoPoEUhtFft9jJcMRqg1Qf1V2Rg2QbdTm2m/ZaR90k+PZMM1
	 sncQ8jLBZIHiYwkeKQME+bSQn9O64AKAgHxv0ztQRBJ55rKDETwW/ks7AoKGjwdhLbozF
	 T/DpjN7FqdV+w0tDgCd2/huRPeOBkx5fiRutQuR2ZyOz3EIBGPCn8AhPYtEsTvO0b6KLO
	 cEu2knsE1AWL0/P68/oU0dmmPupmw9bcgZ7+Emlv3F+UPtbZTmxnHC1k3l87Lg4S4QA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797297198;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=B1X/0xV00ELVE/h9hHdlnUOIE8EvPL4JiySd8E1t2YE=;
	b=I9GL2LpAbf+0ptJgTk45IN0NMpW5rqiD22jxbhk79z3YASWb6uFTsdD6FyD8EFbDHeyn
	 aKz0bJ/hpf0s07Jx58Prx1kZocV2O801bDqFPnOn5HE5LENjOJfk473faS7OAdo6ZcWoJ
	 ckgwyYLuhE4wDyvYzkNiExU8scorPamoJ4OjcV1DDZHf2BVXIFwkfCT6DSj3dHdRjkvps
	 hcZhoARWgy7PypHPvl2ahdzNGBrPws+Gx7aDaRVAqfWxSVF3z/jk6ZFYggtoXvY+rT8Op
	 sjiDms2gZFqnAge9VFx7CfOe2iQh/oU+Dq0Ksn0dPDr5a0b4iSgifuOtSUv6h6W3RHg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6F2861F0156E;
	Tue, 15 Dec 2026 01:13:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797297198;
	bh=B1X/0xV00ELVE/h9hHdlnUOIE8EvPL4JiySd8E1t2YE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EfrhYg5Yt4ipMnj2iK0Be7mi2PDIXqbvB8asIZe7Y5HeVLavnoEysrPAC1cfoV28J
	 GCn5zfg6qLVCxK4My9Mz/TAzb97kpNJRfSxT8V10BBXpEkqPL2Lw8K8IhivIjTFaOD
	 80X6pdlG8hC9HLUqp1m6QyEbLjUXSKMs1Au2tYkGMejs6lAsnSoQgUvhSATsVIUaCA
	 wnccag5OTehZYdURI4QlM/1zw83Xej/TtEqSXHmKQF1ZVbn+SXlzMVyFkZliRwlIM6
	 BhZFLHb1je7s6UePAkYvpxspBMYEvtr4s/pA0fx/UZGSUdM8wvPGElBui4Ohn2c0r8
	 La5tI9AoI59Fg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 83C6053EB8;
	Tue, 15 Dec 2026 01:13:14 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 15 Dec 2026 02:13:18 +0100
Subject: [PATCH v10 12/18] ntfs: do not subtract allocated delalloc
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
Message-Id: <20261215-b4-ntfs-delalloc-fixes-v10-12-0ddc527ea7b8@proton.me>
References: <20261215-b4-ntfs-delalloc-fixes-v10-0-0ddc527ea7b8@proton.me>
In-Reply-To: <20261215-b4-ntfs-delalloc-fixes-v10-0-0ddc527ea7b8@proton.me>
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
 bh=ghpDT/pgGUgjiPB/zn1ZkwKz4bup6Dn4oev5GWBkQoM=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyFKaq932Yt9z+1xXWB9+S0Ry/ufuERPZO47rlsickyD
 maNUmeRjlIWBjEuBlkxRZaO/zdCfEK+fVoWp9UHM4eVCWQIAxenAEykzo7hn3LO5w9W3efeH9zX
 JJQYwuTqI36+UDs4ZkZYNrvtljcH0xn+8LE8VVmiptmhLnxL7X9KSPbp4KXzAw3bNtjen+yc2ri
 NHwA=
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


