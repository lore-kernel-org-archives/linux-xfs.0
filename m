Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797957642;
	b=tCzBH8d9PriWkSGGz73KPEkS6ccSrGVr+n8r42emhfuI2LelXMGd9ih90fRKql31vxIR
	 BppQ0il1jVJSpsK6+ZBmKOO4dXGQulm35NizLEvwl1TzxQqKNTDZsqjYsEeMmyay+jriR
	 ViicWyLSDEhLm/UucqwZyvuU3fYoB/KgsJQANkHdFO0y5+Al5dqVtQYTM0BKWxw0p5wGh
	 MxQfMcGQrClG0Mld+/1P4O275jGBSMPZOz6dy9K5wZf9A8XE09DfYsy4s0JS5WqSR0QQB
	 QYcMMrKvYdjgEuOocYq0ka9aUImvi190rXt/EwS3JvjvpzOfkOCUkdW0A7q+C0LWhAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957642;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lQGSzUPUUpL4mR5mQiM29Q/bnshZ1Boqdr+n068gxw0=;
	b=XTlGt/VuAjKWlI1ab2CNs2qyyO4x0kGzVbZoCSKMHfTkLIK/u7xccmxrBMVVYh0V7tdh
	 hZP6ykhwODn0lP/34lTrOqLSulbUBQevaMVrtMMPPq87gUESHKaVyyqsiRry5UzvArLgH
	 xq0FApcfnFyorD32gDxmVzQhIVQne4wSImlXLftTEh+pkgzSRBhZZZIFy8Yg/ars8cKrj
	 83EmYRE+Ww8g/c3OfgBwZnIT0Iprd68AwzNEAQ2dbgd2uoCHd8rQQ9jlMdPNYWK2/Z17b
	 L/5L3aqjBN/Ri6JUFxRQED1gsmqS1YhmNb4B7OBJt6E8SsTX+bqgBVmieTAAr0kIZ2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cj+OEN0W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7923160A6F78;
	Tue, 22 Dec 2026 16:40:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cj+OEN0W
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797957642;
	b=HgulB9Xe/lRg12OOEFF3M2nigaUS2T07HDSp9bzneE6FTtp+0o7b2zvvMBFkQR6GyoMO
	 F74pSeCsn+GyerYiLRs6v/3NrQoRz4D1p+wEZfQ5GelabvVz9lRH5eC7KtLeoWF3HfMMd
	 G5raLNk6HTBwQtU+zk+o8gkDSplkSE/GBrKBb6vqSXNLSoVXrETW3X150QxuTbWQHRb5C
	 T3oXAkdPmCzFIZXuGYPFwAGDzJEuplk3uOZQzljcrxA9oO2oAATtoSuulM3sTQQjfmxen
	 ogxQARRNKD8Uux4nrHyl90H7iAFlsMqxoGqAV4lToKcj84+k8VkT1lboOr1++GpR3Kg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797957642;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lQGSzUPUUpL4mR5mQiM29Q/bnshZ1Boqdr+n068gxw0=;
	b=0Yptxdz8MFooS05vokQ1iYxnBQ+/pPsoNFI71yROFb4eannbmWErQ6SdJy0Vlit65a/A
	 JcLyMIw+JC+FynwhP4DHT7CuVFw5+VueIQvQaBpe2DaMxZ+3YUxbjqGyywOyGMIaFRBYw
	 wdxV67fCDvmJr0FBPbwkxG2xx6PUYRwQwC1GvKXdVIDQ+Hvrjr81JYlFPGW05FFT8ccuM
	 7+dUXWOqgo8CJwgk2mYUrju49iWq/YuYobaVDM9snSHrU5bzU/9gqjJZNTBAwtURHhSlQ
	 d2lTOiNrN0xsGyvQmgXeINrhznGhb6+jFPz6yPnvcsT1z7BBF8iN9WB0VrtvDtP1nww==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 667E11F0154D;
	Tue, 22 Dec 2026 16:40:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957642;
	bh=lQGSzUPUUpL4mR5mQiM29Q/bnshZ1Boqdr+n068gxw0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cj+OEN0W6+PKJZx50JyGIYFuj5So4i3FgXuAgITOkE75w1yyHqPd+dwbkbcr8TgSc
	 WMNQTydyfHZqqx00vsO4hlNjwIqGoMLjAVaH38rS1bqYJimmg4vnqS1MRTN3fMOlmb
	 CcOh72P4PUeL9cgJXOmsGBBwakEoHkT6EbQwCJFi4KOfn2aTlZb+Yw5mTFDlfRU+fl
	 +gPjKsuMH1ZnHWK4w+ZfN4990T580EBpeIPhb4MYpGzVRPD/E0QO3wKGVi2BuB8gM0
	 rvS3uZwGU1hRtdPcHvPny27+J6ptELnE9uYM/oE/z6zYcosO0vjmCuHBXJ7Lv9dZsQ
	 j5zTaHGwASsqQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DBDB95697D;
	Tue, 22 Dec 2026 16:40:35 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 17:40:45 +0100
Subject: [PATCH v14 20/23] ntfs: count the delalloc clusters of every
 attribute extent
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
Message-Id: <20261222-b4-ntfs-delalloc-fixes-v14-20-bd44bfa84fa7@proton.me>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2914;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=plft1SibLBfH0hufM7Ri75o6A4hflmdXyN6ADWvfPfI=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyt5X+Zpis9X9Fy6vQ3XdvA5Jt31WR+3N3ipDm5uqaLi
 2kmV/+hjlIWBjEuBlkxRZaO/zdCfEK+fVoWp9UHM4eVCWQIAxenAEzE2ouR4U+aQsrR7X9KP3qf
 3S720lXC9O+3p37mYYdX7OUWU4zNqWP4p6u87k+J4NTO2/YBeXYFFRG8cXtTth5rZ23V37c77sB
 JZgA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

When the runlist does not fit in one MFT record,
ntfs_mapping_pairs_build() returns -ENOSPC for every extent but
the last, without the number of delalloc clusters in them.
__ntfs_attr_update_mapping_pairs() then sets i_dealloc_clusters too low,
and st_blocks is too low until the clusters are written back. The next
patch also needs the right count, because it takes 0 to mean that
no delalloc cluster is left.

Return the count with -ENOSPC too, and start it again on a retry. Count
a run only once it is stored, because one that does not fit is stored
in the next extent.

Also count a delalloc run that the array starts in the middle of, and
those on volumes of NTFS 1.2 and older, which were left out.

Fixes: 11ccc9107dc4 ("ntfs: update runlist handling and cluster allocator")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/attrib.c  |  3 ++-
 fs/ntfs/runlist.c | 14 ++++++++------
 2 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 8686e1323b7..e7d45ef4033 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -3974,9 +3974,10 @@ static int __ntfs_attr_update_mapping_pairs(struct ntfs_inode *ni,
 	bool first_updated = false;
 	struct super_block *sb;
 	struct runlist_element *start_rl;
-	unsigned int de_cluster_count = 0;
+	unsigned int de_cluster_count;
 
 retry:
+	de_cluster_count = 0;
 	if (!ni || !ni->runlist.rl)
 		return -EINVAL;
 
diff --git a/fs/ntfs/runlist.c b/fs/ntfs/runlist.c
index b2fa1793821..b1e83c41f71 100644
--- a/fs/ntfs/runlist.c
+++ b/fs/ntfs/runlist.c
@@ -1523,6 +1523,8 @@ int ntfs_mapping_pairs_build(const struct ntfs_volume *vol, s8 *dst,
 		dst_next = dst + len_len + lcn_len + 1;
 		if (unlikely(dst_next > dst_max))
 			goto size_err;
+		if (rl->lcn == LCN_DELALLOC)
+			de_cnt += length - delta;
 		/* Update header byte. */
 		*dst = lcn_len << 4 | len_len;
 		/* Position at next mapping pairs array element. */
@@ -1566,24 +1568,24 @@ int ntfs_mapping_pairs_build(const struct ntfs_volume *vol, s8 *dst,
 			if (unlikely(lcn_len < 0))
 				goto size_err;
 			prev_lcn = ntfs_rl_disk_lcn(rl);
-		} else {
-			if (rl->lcn == LCN_DELALLOC)
-				de_cnt += rl->length;
+		} else
 			lcn_len = 0;
-		}
 		dst_next = dst + len_len + lcn_len + 1;
 		if (unlikely(dst_next > dst_max))
 			goto size_err;
+		if (rl->lcn == LCN_DELALLOC)
+			de_cnt += length;
 		/* Update header byte. */
 		*dst = lcn_len << 4 | len_len;
 		/* Position at next mapping pairs array element. */
 		dst = dst_next;
 	}
 	/* Success. */
-	if (de_cluster_count)
-		*de_cluster_count = de_cnt;
 	err = 0;
 size_err:
+	/* On -ENOSPC, count the runs that were stored. */
+	if (de_cluster_count)
+		*de_cluster_count = de_cnt;
 	/* Set stop vcn. */
 	if (stop_vcn)
 		*stop_vcn = rl->vcn;

-- 
2.56.1


