Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796978105;
	b=Wj32isfEbWhfqay3msvSnTu6BkudyzM/CjKvSWXW2TMoH+xlJ9135dz+/RP37CGvqCU7
	 pUnSfobVPoPZeqfQGJ3MekGJ8p8MjX+l6KSg/T/QHCyrokmhzt7DsL0WCLNSU83f/ThNt
	 PR/M60nBXFY1J35iBcgn9sN28YJRSB6tCVSbPdg3EEKf2zfVMluaTdiC1m1IuBXRhAvbV
	 fM3DjEKO9RqjK4bvF3dAZHG78MynRkRvkjf8CQkMiaNOcyKaupC5SeheCwC28UKBLN/3y
	 W5Ol3vsHRj7h2LuWDyEI+h5ZeJs3V/FWbhORJiVPf6+e798aQHZdBfMmv0Jt49bVwOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978105;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zdAVKUWHJt37Fm0hvVhtzD6CPs16PsUQDDxhJmaw3/A=;
	b=KoXxIBILEfFDpLumZOPWxDtfZQtrYOtg+eNpeQXioIUIyRscIQlvBSsyxt/9WPdc92Yg
	 FGBl8FTG4MhJPjHUHIcztFN7/EmD9NSZOpoH0fe2/Rusa89RNYWxMulMW3Wd6pA5Vu3I3
	 fYp2f/Tux0WQ3TjDm60ADoFIJnWtUngvJZthr7fF0DFHHoJ2p3/75LhpHNBtS9aRPxiPd
	 svIGrsqliaFSW1CguaxFLLWLXiGjiK3+ri5ZNxuPq/Ch8anxH9ovPPC7ma8Ndn15hy9YH
	 w1H0PTO754koE4bVsjdHuCwyaioyJB1GB5xxd1gEqwgmJPOdom8cVc2h3cQ8KWyI6tQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N7B7VfhG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4576606B209;
	Fri, 11 Dec 2026 08:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N7B7VfhG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796978105;
	b=nO24DxU7/abiQF+S0EaA7gux/KhQ++yflfxrw18YavcqMnkiTiujHnlo/Q3tYOPKq2Xl
	 JPk+SH3XsH6WfRAZG/eHKYqOSSvORlU58/WeuC6G+8qEDRsjAj5T3EbMUx19yYoXn6kos
	 ZuLEftVI/aefUyioMMC/ZSKsyv0mv1xOckl+bYQAQwscuahsKLvnJp+vjgLadhElSwwiZ
	 54y1BkPeSDFhTnAbesPGCXr29VVs04XlLUIdPEB95eGmt29LItuPWQHEWhATdK+NLJGQz
	 d8lYLhXCRIfnjoJMMTXxNGit9HUfc7BJoW+uzZU6TkQQJAAt5N2vVd+CM2DkYcFwdng==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796978105;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=zdAVKUWHJt37Fm0hvVhtzD6CPs16PsUQDDxhJmaw3/A=;
	b=IDj6h+o6HwZP0sIfXLxSwiUomP8XslgAuixHquDVFggkFYKZCdFJKWQP51vKI39TntGx
	 /E3f6doaqpL/oIRfRJky3CYAmOgON9rs5ROmobJo/43nw2sAKQBLtGKADKMgmWRIq09pn
	 2xNmxRvghVWd4ZEajLf2GtlEdry5ypDtdOkI+MjBfO71QPEYFf4kQYUx21JJEa1JDv7ro
	 NESO01W2Q+tgv4ougQGT3hTM1HvPJh8tUFjc1cj3qVu78B1q5XD0bJPDtK0hAj24RnMWd
	 YlYiy9kPLWUuKWDoo/El+QMATF3LDER1jbUI/S8eOkPsyGt3TF8Acf1YEpmpXnE2VAw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 63FD41F00A18;
	Fri, 11 Dec 2026 08:34:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796978105;
	bh=zdAVKUWHJt37Fm0hvVhtzD6CPs16PsUQDDxhJmaw3/A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=N7B7VfhGjEe1jginBDiDMErgTE6DMe+XJd1qQrBXr4FmWdMWG+roo+Ug+pnB3VO7Q
	 Z0WmEyz2F3aE3hiW9NCoLPipcJGZvx1EiCCYSgow5eBOgxOF0TXlJ7Yy/kkg5T1Q1v
	 M0WnJtJfkZRHdykD98r1DKp8+N/hhy92NR/nN+OrZL0Vp1wdqU5467vco6N2hNYd6h
	 rnNfOL9FNwrcgQ0Ha5QgvW91z+zxR7om/GKwJa2yn/lTR3hvJeuaJ3Qx5fyJe9of3M
	 XyqQx01BitZd7ZYeZ0OZO3aV6OhO4COTf47WHzrDTYKfRx1vwARW0XHqyWVzq0eLSb
	 rLfXW6hj1d/8Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 15BC85271E;
	Fri, 11 Dec 2026 08:34:58 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Fri, 11 Dec 2026 09:35:04 +0100
Subject: [PATCH v8 15/18] ntfs: keep the allocation of a named stream on
 the stream inode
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
Message-Id: <20261211-b4-ntfs-delalloc-fixes-v8-15-41e2bcd7b099@proton.me>
References: <20261211-b4-ntfs-delalloc-fixes-v8-0-41e2bcd7b099@proton.me>
In-Reply-To: <20261211-b4-ntfs-delalloc-fixes-v8-0-41e2bcd7b099@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4129;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=Q4FW/jE6dTsuDPLHTq51TjTip6BmsOzHPInpl+uHj20=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzprWsmvrS4bX+Bb7XCOj7FjPeJPocefnm2o33OnHWvp
 zIvXu69pqOUhUGMi0FWTJGl4/+NEJ+Qb5+WxWn1wcxhZQIZwsDFKQATiZZhZJiVkebwrzL2uNDz
 aQZ/Xdxvaj82VDa3abmwU/+t2JJrKcoM/xPOL9w1c8ucBze3xbWKGZ+/9HTjen/Oqorue7czF7z
 8towVAA==
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

A named stream has an inode of its own, and
ntfs_read_locked_attr_inode() sets its i_blocks from the stream's
allocated (or compressed) size, while the base inode's i_blocks
describes the unnamed data stream. Once the stream's runlist changes,
though, ntfs_attr_update_meta(), ntfs_non_resident_attr_shrink() and
the rollback in ntfs_non_resident_attr_expand() store the stream's size
in the i_blocks of the base inode. st_blocks of the stream then stays
at what it was when the inode was read, and st_blocks of the file shows
the size of its stream, until the inodes are read again.

Reproducer: write 1 MiB into the named stream of an empty file and
fsync it. stat of the stream reports 0 blocks and stat of the file 2048,
and the other way round after a remount.

Set i_blocks on the stream inode for named streams. The other attribute
inodes keep reporting on the base inode, so a directory still shows
the size of its index allocation.

Fixes: 48996054b706 ("ntfs: add named stream ioctls support")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/attrib.c | 39 +++++++++++++++++++++++----------------
 1 file changed, 23 insertions(+), 16 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index d1e1c03d2f3..0d6db57b38d 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -3757,6 +3757,22 @@ int ntfs_attr_record_move_away(struct ntfs_attr_search_ctx *ctx, int extra)
 	return err;
 }
 
+/*
+ * Set i_blocks from the allocation of the attribute @ni.  A named stream
+ * reports its own allocation, like ntfs_read_locked_attr_inode() sets it;
+ * other attribute inodes (the directory index) report on @base_ni.
+ */
+static void ntfs_attr_update_i_blocks(struct ntfs_inode *ni,
+				      struct ntfs_inode *base_ni)
+{
+	struct inode *vi = VFS_I(ntfs_inode_is_named_stream(ni) ? ni : base_ni);
+
+	if (NInoSparse(ni) || NInoCompressed(ni))
+		vi->i_blocks = ni->itype.compressed.size >> 9;
+	else
+		vi->i_blocks = ni->allocated_size >> 9;
+}
+
 /*
  * If we are in the first extent, then set/clean sparse bit,
  * update allocated and compressed size.
@@ -3875,10 +3891,7 @@ static int ntfs_attr_update_meta(struct attr_record *a, struct ntfs_inode *ni,
 		a->data.non_resident.compressed_size = cpu_to_le64(new_compr_size);
 	}
 
-	if (NInoSparse(ni) || NInoCompressed(ni))
-		VFS_I(base_ni)->i_blocks = ni->itype.compressed.size >> 9;
-	else
-		VFS_I(base_ni)->i_blocks = ni->allocated_size >> 9;
+	ntfs_attr_update_i_blocks(ni, base_ni);
 	/*
 	 * Set FILE_NAME dirty flag, to update sparse bit and
 	 * allocated size in the index.
@@ -4699,14 +4712,10 @@ static int ntfs_non_resident_attr_shrink(struct ntfs_inode *ni,
 		/* Prepare to mapping pairs update. */
 		ni->allocated_size = ntfs_cluster_to_bytes(vol, first_free_vcn);
 
-		if (NInoSparse(ni) || NInoCompressed(ni)) {
-			if (nr_freed_clusters) {
-				ni->itype.compressed.size -=
-					ntfs_cluster_to_bytes(vol, nr_freed_clusters);
-				VFS_I(base_ni)->i_blocks = ni->itype.compressed.size >> 9;
-			}
-		} else
-			VFS_I(base_ni)->i_blocks = ni->allocated_size >> 9;
+		if ((NInoSparse(ni) || NInoCompressed(ni)) && nr_freed_clusters)
+			ni->itype.compressed.size -=
+				ntfs_cluster_to_bytes(vol, nr_freed_clusters);
+		ntfs_attr_update_i_blocks(ni, base_ni);
 
 		/* Write mapping pairs for new runlist. */
 		err = ntfs_attr_update_mapping_pairs_locked(ni, 0, ni);
@@ -5076,11 +5085,9 @@ static int ntfs_non_resident_attr_expand(struct ntfs_inode *ni, const s64 newsiz
 		if (__ntfs_attr_update_mapping_pairs(ni, 0, ni, true))
 			ntfs_error(sb, "Failed to restore old mapping pairs");
 
-		if (NInoSparse(ni) || NInoCompressed(ni)) {
+		if (NInoSparse(ni) || NInoCompressed(ni))
 			ni->itype.compressed.size =  org_compressed_size;
-			VFS_I(base_ni)->i_blocks = ni->itype.compressed.size >> 9;
-		} else
-			VFS_I(base_ni)->i_blocks = ni->allocated_size >> 9;
+		ntfs_attr_update_i_blocks(ni, base_ni);
 	}
 	if (!runlist_locked)
 		up_write(&ni->runlist.lock);

-- 
2.56.1


