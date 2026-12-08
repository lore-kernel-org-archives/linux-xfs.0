Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796692965;
	b=3Ue2m9XBoTjwqvjUYtiorN740UGfcb1TBwxxTK2ZPChd2X4xvR35OozZvAlbee5c1LbQ
	 iWhlyud5SZ0npBPGzrmTJXh0IzWIc0D3+KucsgziUcpRb/Yl60N5yY7P5jr811RaciSYc
	 EGyTH9/wwwf2CikrNYRdg1JxIAbjx7pzBAt1hSvRMwSn6cQUv6QiYPDHz4CeymK52SiWp
	 9Yw9SBR2eH0XlVr+GijOZnfgYsvkfsiizCE/Go6gpOvcpm31I0fuMvpU8Jkm1GzowfmRV
	 X27WfZCSJt3WR853PZIuUrTiUZd/aVxl6kgm/wvJtkeMf9Yvep98Jj/bnIB8uw612Fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692965;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=phDiAylBmhAV7dHa2sYT3XBW5q9Kk7GeDLOCajlhAJU=;
	b=IEz0W1AH95yjufLN2RBigxFEtafpmZyuSbEXfZmtttqICu8W4gUmol4ZBrb1/1ty6XzW
	 +0DsHXAZCgkdNpaPucKCsoiZy5ARdqv8HuJnFS7Hjz9HhO0Bk4HnsX8Ce9NlpaV54Ij6W
	 krOxxHNqhCsMuBiKMN8QFlGRLvQP8hHXPrhhwUuL6MWzuhw5BXyLdPnvwfyHRsznqvHfz
	 2BV7Fgo6M1/CZh7UfQWBPIc/FGlls/1ihhSTSnOBwXiO25Bc6zfD+aJrBkwSJ++y7mhhT
	 IbJTOLAo2PMkLauUpw3ojD9RSw6HEOrXt89qYWEWGL2LrorqK340+3zTE1J9yATbs2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NAZiP32X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0869560A3829;
	Tue,  8 Dec 2026 01:22:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NAZiP32X
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796692964;
	b=Y+pSoejKa8AB1ULlOT0ab0TCXkDwedbsiEINlVTnf3euHOv0bpqDtE5IrVLCuvdAEcW7
	 ET9vfRxQWGMx9IlR6CAR6dyOGpR0litrNqFE+L4yIik1ZSpXJpQsdl9cTT7RNV92V9IP2
	 ucLx3G3T9o8rOtRwGY1QWu8lfjAz9+L6r5L7SkdhhVLIdk0Mv6v6Yj0am1RxjwnpGWq3M
	 yN9KQcyhAOJiH6DFmkcE5enBeDuTx+8DmKUBFJtOLASpWqtPsw6J8h1jLdPqpwpKOmWNQ
	 LVphfhKpOqYSVOIcLkXSypLlQn3xHOjoYbuJ1/NsaRSyUIna7HlgBkF8I0WnO9T8Xpw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796692964;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=phDiAylBmhAV7dHa2sYT3XBW5q9Kk7GeDLOCajlhAJU=;
	b=UghafD/VFxz/bwpwi2Di1Vl4OYbP4SaQfSWUMHNemoWcYvQEE+nlYFUyFlvDwM+dR/KD
	 x7r2l0WKF/b6dBo4AHJ5m9G+V7D0oRsW3+FnyHCWMfamPh2RgsPm+Lgw/qtYLdEx/Nxj4
	 bFzlUaIP5zfoLWJhejYirxW0KVjlm1s+Mw1z1lPHuaFOXi+CGLfvIMzwR6B1lTWGCR4qV
	 TuInqBRTBOkkaHQI/WixSb2DbB79nDvi02RG0ZfISsrfa+KcQ+iSazr6dZTXxlHEU0+/L
	 ds1CiIDHsRMS4+0seqRKwxD68CQ6N5RueeoclULJhkPKXIi9tEc5mEZzBPgrc/g8nug==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E7F321F00A11;
	Tue,  8 Dec 2026 01:22:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796692964;
	bh=phDiAylBmhAV7dHa2sYT3XBW5q9Kk7GeDLOCajlhAJU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NAZiP32XSIpHWWu75+aMPLXIDfF+cTMN3dKBe8YFc/htys5pe7XgEfG8b25y469ux
	 XsNoabtN4VeQiZ5wUCzdpGy2mbDJNly+JQiN65eMfWan9S8T4jF5EudnKODtYEGrbr
	 VoTyVIb/LLFNjkmpT7TnXv0orHlFfx4isaAk8MrV/j3PJZf9pa00ZjRDQkuCAueayQ
	 +iNngutqLXr3sNh3Rppg2HR62CAmk0VotXP5XOabRz9NYxaRfTZv87ieql0nysSZ+q
	 p74Ab67qoAi/XTCew0sXXKykAGOkEL9+nUN0V7JZzLIs5whddUBd74uWq6tK+Ewvf7
	 M2VBNhsybSg+w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5148A5103A;
	Tue,  8 Dec 2026 01:22:41 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 08 Dec 2026 02:22:46 +0100
Subject: [PATCH v6 12/16] ntfs: do not subtract allocated delalloc clusters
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
Message-Id: <20261208-b4-ntfs-delalloc-fixes-v6-12-90dd30989711@proton.me>
References: <20261208-b4-ntfs-delalloc-fixes-v6-0-90dd30989711@proton.me>
In-Reply-To: <20261208-b4-ntfs-delalloc-fixes-v6-0-90dd30989711@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3136;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=GTdByJvcfSGcRqyO2S3HM4BEURSUDw3KvDirjXV3e6g=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzx6LuxYRwhh6cJX/NMafkvuuT/mU/y1w0Y9wlo//ROL
 0jYeNa0o5SFQYyLQVZMkaXj/40Qn5Bvn5bFafXBzGFlAhnCwMUpABO5v5/hv8Nt/5x0iTup0ata
 PPrKzkzM436fIMnPxSppH2X5bJKxK8M/e4GZ7X3BHPYCa0NYfptM3+gebFR4mDXJOIP3muffZx7
 8AA==
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

i_dealloc_clusters counts the delalloc clusters of an inode, and getattr
adds it to st_blocks.  When writeback allocates a delalloc run,
ntfs_write_da_iomap_begin_non_resident() calls ntfs_attr_map_cluster()
and then subtracts the allocated clusters from i_dealloc_clusters.  But
when ntfs_attr_map_cluster() rewrites the mapping pairs right away,
__ntfs_attr_update_mapping_pairs() has already recounted
i_dealloc_clusters from the runlist.  That happens for named streams,
system files, and any file once the volume has 5% or less free space
(update_mp).  The run is then subtracted a second time, and st_blocks
drops by the size of the run while the rest of the delayed data is still
not allocated.  Also, when the allocation fails,
ntfs_write_da_iomap_begin_non_resident() sets i_dealloc_clusters to 0,
although every delalloc run of the inode is still there.

Reproducer: on a volume with 3% free space, write 1 MiB at offset 0 and
1 MiB at offset 2 MiB of a new file, then call sync_file_range() on the
first MiB.  st_blocks drops from 4096 to 2048.  It is 4096 again once
the second run is written, and stays 4096 after a remount.

Move the subtraction into ntfs_attr_map_cluster(), on the path that does
not recount, and leave i_dealloc_clusters unchanged when the allocation
fails.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/attrib.c | 7 +++++++
 fs/ntfs/iomap.c  | 9 +--------
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 5a226be44d9..1eebf467b20 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -5743,6 +5743,13 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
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
index 6f15b503c60..e6432795aa6 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -627,10 +627,8 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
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
@@ -668,11 +666,6 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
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


