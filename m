Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797899161;
	b=Mwq8G+GXne7t6lz/s8YSzGuZKuPiZ/uAFMQF1AXl1ZOs4fbDlJSFlkyKgmDGat4GCG8U
	 bifLpkf8N+sM9J/5/dj0QLCdIjh+8BX9KcNZlE/DAqVPW8fc41rLwxzotu0PJBldlMiFk
	 uk24qMV2z59qj1oSaGSygX2u6I3S2QLngo9nUGqqsSKBtB/AlGGqvB90MEcO0ktHyQwfr
	 YSyNOX7MuIK/fLUcmTcCQC0KEpYpEoYAZSmN+uqnM+qxhchbdmus9R8gALc3zJynLOVhF
	 wNg1e1W2RYTRKV+BauQHv+kODXGKaIkYQAvokHABlk7x7uE5Zu4HOPsP649+P0PByig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797899161;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pl9P8jfimermTDcgkyxwP6tpZhNQXkPIf1GMML8MpY8=;
	b=0dGWuNRUod8hci2WNDIjS3JP3M47x7Tzu2JqHa6U+9WIvEC03myG0rmf/41CNZUJ91Bp
	 p2qKgIW+FwZZ4VMFDa7jc0tZFYnWvazQfU02tkiW3r6WgPAfNE/fzT+7QOMU0iCriYNQr
	 zVN3NVpol+qKkquJBX5mYLNl7xfU4aeANP3QdNHtqULM2AoL1ETXTD2ENLFpGZVeW5BTL
	 pnBfcqNgNRKIi3uRiR3KNQcLxONGdbH+M6YKfKfuxIzp+eRyPcd/BxY/HAlWjSM1Ht7iL
	 HOKTwCxQbL3tRGPogZcQ1b4QMnENqrJWZj/tOn3ETYUNLr5f+gDkW7RdhGKD0NoqKWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y3QzGlXt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C63E5606A68A;
	Tue, 22 Dec 2026 00:26:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y3QzGlXt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797899161;
	b=zkF7F/L8gutF2tQWpn/7n9Ws1JF7z0e5f2QwfIjBocKF24LnhXKtrKeqeiRThASQEwqa
	 OceCLOcuDyRecvJkwDWXxEtQ7rLZ39fqu9rf4xGYD+hu66E7KAXm8+DtPa99Np14rjB0T
	 Kwe8HxjQe7fzNQi5fdKJGIlBvmehtTxUNRepV2enR4JWLAA/gnSUPkCdiLzYbOhkEaO1e
	 dFqn5l8AlQVu0x3lrf+UxwBN86QFlRO7TgbQ/Hnv/9DN+0s5yUOtEgNaf3lW2K0yvuvwD
	 90nEPHxCHxaWWaPEog7rpRUNzHv9vKhFSGrKxmDVXznseKdMsRuNngAMR6AaVafZNdQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797899161;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pl9P8jfimermTDcgkyxwP6tpZhNQXkPIf1GMML8MpY8=;
	b=Xg05dmBxyjorctkVW5Qqe8gqrB5nopH8rt27dz9S0BAVR8MD89BN5pcdwqPMqjsdlQKf
	 7Rw0Wb2ZOFfov8/1nmBRQ6VJDD0YSdolhVNPktb6clfE5cCccZKgAHD9jxQ/LffiG6AKC
	 QPK6v5WeruNLBc00PFoqZ0QLUHBo3+LzIZu7GfWSExy69B9w6Pm9dZvKSl9nJmQfeBwZJ
	 fpBINGegRib7f3x6Cs8PLvLtpzUIYbylQDaUsnn9O86HQb8vSYC/rPgraGDC7WOlTdcZh
	 3cnVI/QUsECJHymcbeWtJNp3lPEqvsTH6yoRuqx5Z3K+UxBDvj18zWDuCRL/y7QpBTw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 96E3E1F000DD;
	Tue, 22 Dec 2026 00:25:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797899161;
	bh=pl9P8jfimermTDcgkyxwP6tpZhNQXkPIf1GMML8MpY8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Y3QzGlXtAzr43y742plq+9j4OS5VUAWGOXPhanQW4TsYlcnpWp00M2KAPMCwpgJVF
	 yFW43NuXtbXTrI/ov23uw9J09r+yM4hBwe73z2BKRC4V4fW8/CydirlRsXIChkInj6
	 q4S42virnR7RXTY6Tjvf+MGcvU8jkeJ2yrVRmlNi4N+4C1UCyJA59Q/3Fk7/ouH1FG
	 vHzDBEm8WHUaUSKyo/uQRN8+hhwleNpJOIE3ferE2hRFpBXwO4TDEt8+XlGLpLOVYD
	 TMXMeKaXNC75qaK8btvV0QfQoMVlAK4+k/LbIhbbdbTvtBO+ygrXmKMYyZ7GZJIu4C
	 Ilm+ne5oYAQbw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1D6B056582;
	Tue, 22 Dec 2026 00:25:58 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 01:26:01 +0100
Subject: [PATCH v13 12/22] ntfs: do not subtract allocated delalloc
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
Message-Id: <20261222-b4-ntfs-delalloc-fixes-v13-12-6c1c5ef47a43@proton.me>
References: <20261222-b4-ntfs-delalloc-fixes-v13-0-6c1c5ef47a43@proton.me>
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v13-0-6c1c5ef47a43@proton.me>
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
 bh=/Dm21fTMudTQM988fNsyPMn6BArUOGKPwJ65y0t1mQI=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzNwxMydvre+Olzr9E5qFbd5qjKXe+ZCjGXL4hGB817m
 Bcgv+tERykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTACby+BYjQ5Oh2oKuz1715m78
 1gumTfYLuuT0bAN71t2Fsxe38HPXmzMyHDcQ75FV1pv7MXKy5rSD1qJOr414peVcOM6YLv7orxD
 FBgA=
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
index e045e433e98..33ee49eb107 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -5796,9 +5796,16 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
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
 
@@ -5820,6 +5827,13 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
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


