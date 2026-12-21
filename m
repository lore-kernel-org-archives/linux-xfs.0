Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797836609;
	b=H8z1wRYNPy2/WMJaieK5JtLct0oWNOPtS7N9QDiqpMWAeA7awZAUCKyysTzO8JYmCHQz
	 eOcvbii9+kkzQhnLSP3CT/RSMy4iz1kMnfgNy44raonVdgvg9IuzqiHJvB/xjABZeooDE
	 5ZBLY7mFkGmiInFlo2tIdUgu0g+W6hMiWtHLD5cm5lCRXvzDQF+/DZ4qtvsQjoGrmjcUv
	 aV/eQE46cevPknXFlTtqSC/f2hl6DQGqcnlUFXi2KbxiOEHlAIeI5s2NG4PdVLfFBCye0
	 U7+/s4KMohv9CeGEleMRQFKRuMQHT+mumlSATgzg79Gn9Cd+W3IF3fCP4U9cso3TdfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836609;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Az8WaJRTB7oEiEuFOnfwDCWfsqQRCSMiVnJQD95Hw6M=;
	b=bi+1piYP52qVBg0z4Uo90V8ePdhRj7H+9a9MPKIPIsU59cQ5mgMNeBxMHBHp+q4CVXhT
	 WJFxacY1Q7G+Ps7KP824Q9bXhghafCr4OZqbAufsx0tgke6ZKCvUaxGQ685beqMpggl7/
	 aE3qhprZNyV20VJuYZ4VDVcN0iLun6N3LK2TO2vTyG7+ccyXUU48EPUsXsAyzeHtp586S
	 JQGLxHpZGPokEImsx47jq3v0ODwjQ46Qa7cdRBQBS6RVJbE9i6xrUsdhqzZgvAF2DJ/lz
	 6nphOXN+ddbSR3josdhAO7t21NnTV8yMslvq+2bsFwmqq2fp5zFgTsstEgdq1SyEuFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YT1kfG+4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55D7C60A2604;
	Mon, 21 Dec 2026 07:03:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YT1kfG+4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797836609;
	b=aGUIIbmD4+938xogEaQNJiQE1uI8Q11ayROL7swSayAQCwViUflMgXk05ZQo1Nje1XZ7
	 aOYNgNcEDYklGFTHhn4BuEnGJCUUt9KkF2AARw09uevQic5NX6E2Xv2AS6uHBTn0v0kJw
	 z2kpc9roOYYyrX/0BPcGKU2q4wxKMGrzmapjtmrlJ5apEo+ynQVefne9ZXWmH+m2Qn8cm
	 zifurpmo6fKslrHQBu3TMTvVCMnlgitfKPpRGjgO4eNFVxmkUjQfr7pv31mKRP0npO8Sk
	 tQd89wsGmwv/LnQi/6n6u4X497vw3FYMBDL9QhKJULcU5R722vowKFJSWwxeQ59QlVA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797836609;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Az8WaJRTB7oEiEuFOnfwDCWfsqQRCSMiVnJQD95Hw6M=;
	b=yMFp2k+6Oytfsvv/r3jlt4LqX1KoygK9E0pshFlNhtAKELs13GKzrvLhWyMe4S53TfxK
	 WJqZh+cWqjEp68YqqDtryzBnhnSy6jOqW8hf+Kjb2FZS4pqbJTSrwGlliy6vxseGCmhs2
	 Mis1zgCRaBp5EUK4aXlL+ouYH85Yq5y3Faf9Ywy8zmjxRpxcjGPpxgrnmTKGycwoeAh1F
	 LF7FXHPqnN8g9kYgLWJJ65RHNED5iH91BtE1BJtJBwNq11pxFXzlpuWyEGKur3qaipd2d
	 c0z0EMD6taAV3srFRj95Ina2yhW8vPOcRmSoiZ1SE1joloKxXn73+Hh+0S5zt6uJMiA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8B5151F000D9;
	Mon, 21 Dec 2026 07:03:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797836609;
	bh=Az8WaJRTB7oEiEuFOnfwDCWfsqQRCSMiVnJQD95Hw6M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YT1kfG+4IROplQ81lSFe8aZw1+12bl3unZoAjTPMBwO3qSpdpcF+dh6niGfmJBWgf
	 OZUgxVEAXM/TpgejJqGnNTET+1DyyR66QIPw5kRyY0xWOx2V8i+SHL/fgCokK7Jq3Z
	 P2ViZRREEJNvA1CBq0vK1aRL4ZrjGrH/bMqyEylDGNPVQR6rQpCfkEA0vaRSadinzr
	 q0E1ost3A7EgKiZGimVcpeY+2btM+jGeJPWcHRAptDlndJjnf+06cWxKCqFZOSieHU
	 qA2IS0oe8EaHIeoMJtLg6lFqwUq2cK9vA59tGsT/Mj+cFOOsgiQV4eCXXazmxCav9X
	 hEy6+BNw9npzQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1380355F9E;
	Mon, 21 Dec 2026 07:03:24 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 08:03:24 +0100
Subject: [PATCH v11 07/20] ntfs: do not shift the cluster number of a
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
Message-Id: <20261221-b4-ntfs-delalloc-fixes-v11-7-b474fb252ff4@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v11-0-b474fb252ff4@proton.me>
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v11-0-b474fb252ff4@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Baolin Liu <liubaolin@kylinos.cn>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3158;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=PG0onis/nEzuRa0Z3bXniKGNCq+dlq6ifEWosxzWzpU=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN8+ZBJeFRm589WP0q1qFnhZ1gXlwqv+F73p/978UOS
 GbnZRl0lLIwiHExyIopsnT8vxHiE/Lt07I4rT6YOaxMIEMYuDgFYCJsCxn+pySf394ys/UoeyL3
 lEcB6+/t36opp/06+ou+eNn2hVZPnzEyfPsscv+hdKdDxY68iduWKoTy3+pRu/n3iGpAzDeeqza
 rGQA=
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

Only shift the lcn of runs that have real clusters.

Fixes: 11ccc9107dc4 ("ntfs: update runlist handling and cluster allocator")
Cc: stable@vger.kernel.org
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/runlist.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/fs/ntfs/runlist.c b/fs/ntfs/runlist.c
index 2399f4b0853..c94a3696e82 100644
--- a/fs/ntfs/runlist.c
+++ b/fs/ntfs/runlist.c
@@ -1770,7 +1770,7 @@ s64 ntfs_rl_get_compressed_size(struct ntfs_volume *vol, struct runlist_element
 static inline bool ntfs_rle_lcn_contiguous(struct runlist_element *left_rle,
 					   struct runlist_element *right_rle)
 {
-	if (left_rle->lcn > LCN_HOLE &&
+	if (left_rle->lcn >= 0 &&
 	    left_rle->lcn + left_rle->length == right_rle->lcn)
 		return true;
 	else if (left_rle->lcn == LCN_HOLE && right_rle->lcn == LCN_HOLE)
@@ -1938,7 +1938,7 @@ struct runlist_element *ntfs_rl_punch_hole(struct runlist_element *dst_rl, int d
 
 		(*punch_rl)[0].vcn = start_vcn;
 		(*punch_rl)[0].length -= first_cnt;
-		if ((*punch_rl)[0].lcn > LCN_HOLE)
+		if ((*punch_rl)[0].lcn >= 0)
 			(*punch_rl)[0].lcn += first_cnt;
 	}
 
@@ -1958,7 +1958,7 @@ struct runlist_element *ntfs_rl_punch_hole(struct runlist_element *dst_rl, int d
 
 		new_rl[new_1st_cnt + 1].vcn = end_vcn + 1;
 		new_rl[new_1st_cnt + 1].length -= first_cnt;
-		if (new_rl[new_1st_cnt + 1].lcn > LCN_HOLE)
+		if (new_rl[new_1st_cnt + 1].lcn >= 0)
 			new_rl[new_1st_cnt + 1].lcn += first_cnt;
 
 		if (one_split_3)
@@ -2086,7 +2086,7 @@ struct runlist_element *ntfs_rl_collapse_range(struct runlist_element *dst_rl, i
 
 		(*punch_rl)[0].vcn = start_vcn;
 		(*punch_rl)[0].length -= first_cnt;
-		if ((*punch_rl)[0].lcn > LCN_HOLE)
+		if ((*punch_rl)[0].lcn >= 0)
 			(*punch_rl)[0].lcn += first_cnt;
 	}
 
@@ -2100,7 +2100,7 @@ struct runlist_element *ntfs_rl_collapse_range(struct runlist_element *dst_rl, i
 
 		new_rl[new_1st_cnt].vcn = end_vcn + 1;
 		new_rl[new_1st_cnt].length -= first_cnt;
-		if (new_rl[new_1st_cnt].lcn > LCN_HOLE)
+		if (new_rl[new_1st_cnt].lcn >= 0)
 			new_rl[new_1st_cnt].lcn += first_cnt;
 
 		if (one_split_3)

-- 
2.56.1


