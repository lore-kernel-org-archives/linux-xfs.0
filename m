Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797957635;
	b=WXp1D2N8HWce9jwtNWEtbqThYurZI9Fv94X+yRpwRxgvGKFI2UAP6EkIVH5eFgnovAVX
	 Pa6MtaJ+JkEp8Yl2Lv5erC0+zh4TuLdvkrp377KzqnBCgRrgV9JI4mU8jyuHXc8mnh85j
	 n+6TYt1Ob5rFZfGKql7MGZ3buavbwqbk8ABg2VZPje4g3Ml5NLNYclS2KGP/d2R7j0EyF
	 UQ6YWrshfCg1b8InYJ/CdbvCNKnehNdhFd+mDo+zX4CB/lR+zfy+Ib2T3+5RfWaNcHLia
	 mjBs+WJGm1t4GT4xeSBMBS37fzizp7X3lPM2YQ2826Tvc5kA1hPTqnESoel1tIFhdRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957635;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=knJI+D3yLVi7vLGn0ENHpmOyhJ4EweNK9X1C3+O6Tts=;
	b=10wDq9XBfAY+PGDEcVxjDfxqtf3VdhQG1zPUB64a2grIB086/JQxNtnNJh1o99jYrg+h
	 jyS7i7egjLcjOrAvMICnqbqtELVYPfZLCzz3C0QqFr2XeolJZbsh/BYYT+4+FePKexhfP
	 lU3+esaIezULugIQ2ll6w0IVht1IFYfontfChsL917J+jtvtcdp4UhiUf0y8j6yjs85lR
	 RLETMJAqhtAF5DGYr29m8+29dH/BFrDGJuzPSLHNqKbJwpgA+WrcDqNCeEKus8cImi/no
	 qdipxS+eNdxbhLpJkU0kSOj7wiwbwEKX7aM4dcQb2VTt5gHGeY/dRNbeJbC2HJto/Tw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IVaAHD7Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5115B606A681;
	Tue, 22 Dec 2026 16:40:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IVaAHD7Y
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797957635;
	b=Mvkba2unNd6TGwPpWCZaoamLRf1C36uErx9NhpRwRdynYFf72xdsm3f4dNMl35WW3NOb
	 dh5WF7d6X1fer0VkDEX61dPImoyGHZhvtpKrWsz+88zD7fUrPLOY0C5vb+RwRL/ZGge3s
	 iq6Sy/0U/6jFu9sCTDvExODhAOqQ7kaL020jyDUKMDfHoaxF5hnAalBs54MHV4PId1ekt
	 1ovQFhpqlSgw81R6HFoIpturB/5HHhdBceJAzSIWzANn85G75l4Xr0bUc7F0Q8hQYWMhU
	 Wcvksd6DDh01yUBeVzAbdxC2VXM0VLfHOLytAIzx6vyenSR/HgKj5qMzalvKHNgsklg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797957635;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=knJI+D3yLVi7vLGn0ENHpmOyhJ4EweNK9X1C3+O6Tts=;
	b=rJqCgc0u/LYSG7A1tPrXnlmlRV6eY1ujOu0AzfZbifS3axwrH2zL6cRNVyCrwkSFyf+a
	 9gmGgRNr6MC53Ismsil0zyQLkMwnNrCu2gXNB4CLLz6+YJj+Wd2Q94ghgoSZZaN/uSX1p
	 pGMZSOJIxaKVvL8T6TFJUGAsn2t7wyzH9MNy5zc0e+iTTIFgAbSHuTXAQ16GiSixDcgkD
	 puxZieHHng+Q4+N/hnFLPO6zmUXBOYRVdj8vVhL2Ilkn3fYMLH/JBO5Cf946BK7cYTgDE
	 J5RcYiG2qXCL4h20lyY/rIAF1fZG/cR8rEL+Nu+3HDc1r/Wkq1Olv4N0z+nszLn9RhA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 772C01F000E8;
	Tue, 22 Dec 2026 16:40:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957635;
	bh=knJI+D3yLVi7vLGn0ENHpmOyhJ4EweNK9X1C3+O6Tts=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IVaAHD7YDatmkb28hq+mgkvoGlPqNCJ4q+NO7SAgoyHiMBJuQ5nU5cwp6FYpi27MT
	 Pbkrn0mwniEaWggV/VkXjdX7fTn+EyhLt6paBwkTuXDMOIoV0tk3L6CHgcKPJxyLkf
	 xqKIwQaRsE61Lg3zaXecv9E6yUA5CdZHlVTvVL67o9bDZ5cJeE92J5BvGlKbfzOMch
	 0zAtGMVeEEdabrj1BVNmh9APZSj+wCEn85LGlMDQ+Eqq/pnCloFaNRV3FabRwjD/Tl
	 doN99EzeUWbl1NWmyadTPXkVy8Tm6gcbA0enj8uHcDZkrPcRBNqpef2SM+WWHNowBs
	 Gyp+cQBzN9PvA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 016AD56954;
	Tue, 22 Dec 2026 16:40:33 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 17:40:33 +0100
Subject: [PATCH v14 08/23] ntfs: do not shift the cluster number of a
 delalloc run on split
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
Message-Id: <20261222-b4-ntfs-delalloc-fixes-v14-8-bd44bfa84fa7@proton.me>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3371;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=6fPqmJ+vQdbzE6BcIdO29ur5ApewvGacc5hZw9yY5Y8=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyt5b+nZpo9i76iPiuBI7r3RGnvMo06tRcfTCZI+3hLn
 ryraKPXUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgImsFGRkeHZ9avQfI8fPX1XS
 f1wJijmpbKtxyKBj+f09Ef3P+c30rRkZplYZseY1Ou3OET+TVNvo2S96oasqSjDP4ePPvf8untZ
 iBgA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_rl_punch_hole() and ntfs_rl_collapse_range() advance the lcn
of a run they split with "if (lcn > LCN_HOLE) lcn += n". LCN_DELALLOC
(-1) is greater than LCN_HOLE (-2), so splitting a delalloc run turns
its tail into a run of real clusters starting at n - 1.
ntfs_rle_lcn_contiguous() has the same problem and can merge a delalloc
run with a following real run.

The punched-out part then goes to ntfs_cluster_free_from_rl(), which
frees clusters that belong to other files or to metadata, and the part
left in the runlist maps the file onto them. Delalloc runs normally
do not survive the writeback that fallocate() does first, but a buffered
write that fails after ->iomap_begin() leaves one without dirty folios
(fixed by the next patch); FALLOC_FL_PUNCH_HOLE or COLLAPSE_RANGE
through it then corrupts the volume (ntfsck: "Found 1 inconsistent
bitmap block(s)").

Only shift the lcn of runs that have real clusters. Two delalloc runs
that a collapse brings together are contiguous, like two holes, so merge
them.

Fixes: 11ccc9107dc4 ("ntfs: update runlist handling and cluster allocator")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/runlist.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/fs/ntfs/runlist.c b/fs/ntfs/runlist.c
index 485f7d6146c..d14a27c5db7 100644
--- a/fs/ntfs/runlist.c
+++ b/fs/ntfs/runlist.c
@@ -1781,10 +1781,11 @@ s64 ntfs_rl_get_compressed_size(struct ntfs_volume *vol, struct runlist_element
 static inline bool ntfs_rle_lcn_contiguous(struct runlist_element *left_rle,
 					   struct runlist_element *right_rle)
 {
-	if (left_rle->lcn > LCN_HOLE &&
+	if (left_rle->lcn >= 0 &&
 	    left_rle->lcn + left_rle->length == right_rle->lcn)
 		return true;
-	else if (left_rle->lcn == LCN_HOLE && right_rle->lcn == LCN_HOLE)
+	else if ((left_rle->lcn == LCN_HOLE || left_rle->lcn == LCN_DELALLOC) &&
+		 left_rle->lcn == right_rle->lcn)
 		return true;
 	else
 		return false;
@@ -1949,7 +1950,7 @@ struct runlist_element *ntfs_rl_punch_hole(struct runlist_element *dst_rl, int d
 
 		(*punch_rl)[0].vcn = start_vcn;
 		(*punch_rl)[0].length -= first_cnt;
-		if ((*punch_rl)[0].lcn > LCN_HOLE)
+		if ((*punch_rl)[0].lcn >= 0)
 			(*punch_rl)[0].lcn += first_cnt;
 	}
 
@@ -1969,7 +1970,7 @@ struct runlist_element *ntfs_rl_punch_hole(struct runlist_element *dst_rl, int d
 
 		new_rl[new_1st_cnt + 1].vcn = end_vcn + 1;
 		new_rl[new_1st_cnt + 1].length -= first_cnt;
-		if (new_rl[new_1st_cnt + 1].lcn > LCN_HOLE)
+		if (new_rl[new_1st_cnt + 1].lcn >= 0)
 			new_rl[new_1st_cnt + 1].lcn += first_cnt;
 
 		if (one_split_3)
@@ -2097,7 +2098,7 @@ struct runlist_element *ntfs_rl_collapse_range(struct runlist_element *dst_rl, i
 
 		(*punch_rl)[0].vcn = start_vcn;
 		(*punch_rl)[0].length -= first_cnt;
-		if ((*punch_rl)[0].lcn > LCN_HOLE)
+		if ((*punch_rl)[0].lcn >= 0)
 			(*punch_rl)[0].lcn += first_cnt;
 	}
 
@@ -2111,7 +2112,7 @@ struct runlist_element *ntfs_rl_collapse_range(struct runlist_element *dst_rl, i
 
 		new_rl[new_1st_cnt].vcn = end_vcn + 1;
 		new_rl[new_1st_cnt].length -= first_cnt;
-		if (new_rl[new_1st_cnt].lcn > LCN_HOLE)
+		if (new_rl[new_1st_cnt].lcn >= 0)
 			new_rl[new_1st_cnt].lcn += first_cnt;
 
 		if (one_split_3)

-- 
2.56.1


