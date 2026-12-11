Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796978103;
	b=5iuv4fd3JpypS+VQw7hJrPPdLsgck1jKF/AuMvFL21SFvHLy8GIytqdMvCcxYAGoC/q3
	 stjrfIEhE9Sc0pL/pSq6XoXyq+RgObqsEdTEpME9hqQTg5FIOzRi19B58PUm4DdXCmeN+
	 PD1R3uOnWViW5lrwoSAeEs+KHdvKqvCVW25EnHSjuXIZuyGtQrBCD7jnJHufw7OsyZD8G
	 zHEBQmipuoRunPi0otCLTsPQMRRmvA4tc5m52b26CuP+uzTakpUPB79njKbqTeyp2p1RY
	 BsQms7o3B00ubtmoKEZVru2NjG4fHYZLGKXaZMtYM3tPHE2I0wj4M1cNJlksqAEf8yg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978103;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZFElP1c2tRK5Fh81YRjHryXRgKkfmwMHErY+FlqiW48=;
	b=sRrOCKP+jB39Z5aUt/ZMtnDNM0VVXTsmEkMlml8f9i6XRW+Ocebmc4ViK+R1EAyw1UWz
	 2iSiuT/gKShfLRB+HSEK+UAUfIyAxnhs7PJ5styMAMOIFhGxkhw/gakMBT3Hw9bGWjweF
	 wbn6kOTkSfJ1b2pHdNbGniIALi/dYtQF3PI2lUfACeRKVJokjr+vu+1yRqp2pwmt0o3tn
	 LccgDHbdyJehyegDUOjxkq7+IrOzSwW3C9C8qWuhrJsOPyKenYIz1OHEN677TPp3U7ka6
	 XgsD5P9G5wnXZvbMVR42wqOOO6Ep4uk9mSQH6AD37XvWK37FuWcxehKTLsF7bpyp8GQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n3uhAncQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2E2860A6F6A;
	Fri, 11 Dec 2026 08:35:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n3uhAncQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796978103;
	b=anfkbIJ9jz6/2/m/d/gzeJe5c3ApRAaFdMWE17QpTC5JZ7JUyQ7XRloC8DxXmfSa0UqS
	 SaAvjvpyr1pBx7GDO1ADsTQCZq1vNK1tcvLsqBczgqoCJeCZGwywlHAobpOgzUIS6UVFs
	 eRQj9Vzva3PuNMyF0Ev8i7Nr11xmwbDlfd5wNskH+zTVTi9FTuNn4N7KjK2PxBjbWfYNw
	 FOyFyrMG22ifgtEMUgwo4Cq9ZBDNp0FcAlV8AXbHDyHjTonGYLSKvLQM0K4aoj8CyN/r2
	 bITd9aRn69kQ6JTIi12uTWXXRK0ddBhAMgc6vIii9y66kE4cZVl8H1++Q8xZEym/Kiw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796978103;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZFElP1c2tRK5Fh81YRjHryXRgKkfmwMHErY+FlqiW48=;
	b=m3Ig+9q/5oeGFyIw/u74eoyetSKmI3EFONXS91IHjx8KBDUo4xHrbK37TiSPH5O0VHKM
	 YPOSChOMJIBBU2hCaiGrPhUPGeeJY2z9SxDXWeXAgCo0VsMHQy62QDoSeQQII987B4BGv
	 lYqc+VF1eGo2RDXgfb9duUIsMWpECzalUniV9kBXc9GysnqssZbDTbaaO87mPRK2zNxZc
	 WtaTHOm0kcADpmHZ+Vy/ECxEpdkm4E/xbz7tlPFSJHx74wKXqQq9WUaMuzhw1dQum2W2g
	 nspQKER+8+dUGL250oQGpsqWhWuTy1p5UQyjXc0s4QNHktc+URw8YpcAzn46qIDKmGQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 26BED1F00A2D;
	Fri, 11 Dec 2026 08:34:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796978103;
	bh=ZFElP1c2tRK5Fh81YRjHryXRgKkfmwMHErY+FlqiW48=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=n3uhAncQ5YC6QXNEV3watxrHPS7nKJEsjSEKa0wvk4xN5fe4M6QoNid8ddPfjB9qo
	 GRbQviRMlgKRZWYQje+xLj7KCYYMhlUp+iLLMnGdk/hHBtaSZDTfxB/medoCkyZvJ2
	 +LMj/5UiuVL4ZdITNFE6eM+Mw0mngUudsIxOoKqwoFYV3Q59HYYGYHNkEQSORB1Q9F
	 HuI1QPHO0Rt30nnzBqmigwyW7ZpR/9YE4vPY+JhdWyl9j8hYn/aZDUG4aAdTJlrm0T
	 kiwhw/OJ6TxcEuMRHreGQeZTTAiS2uUZ/QW7Ll3v8moK4HkT7kj79UOsh+hBhXAlD4
	 lHpRUcXzIfqLQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 765CC52714;
	Fri, 11 Dec 2026 08:34:57 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Fri, 11 Dec 2026 09:35:01 +0100
Subject: [PATCH v8 12/18] ntfs: do not subtract allocated delalloc clusters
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
Message-Id: <20261211-b4-ntfs-delalloc-fixes-v8-12-41e2bcd7b099@proton.me>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3800;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=v3uD2txOc7vC0WDQG4iNFyBLt6GhIKoPq8CIn8y0yZY=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzprasfz4nvUeVSmtdX+2Bb46raM9fm8rW5XZt/8u9xv
 azq2WutO0pZGMS4GGTFFFk6/t8I8Qn59mlZnFYfzBxWJpAhDFycAjCR03aMDB82b5VIP1XwOL/Q
 6puKKdOKgnBB/hdK1yV5sna/dK8RWMrw3/FSwJwS+2lfv6+vfGX8N/Td7RVuabuCg2IVD2Qm5W6
 axw0A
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
index b2dd988df69..52a63cd9c5f 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -5749,9 +5749,16 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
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
 
@@ -5773,6 +5780,13 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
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
index 3d5a71416fc..0855d27758e 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -634,10 +634,8 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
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
@@ -675,11 +673,6 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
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


