Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797841237;
	b=MYAFOlQXxfNmjuqesX+uLQZLHi4CdRZyLTVEue2APt17PAgXSSYPuMY476veSNiWR79W
	 kBQzWlQUbZjbeu4fBHOGShebJnmCySBBJS63JSMMu7v1vkyQPacE/ScRNwBgnsxL6Aw0+
	 s2Ivls6sGzZpB98Cyr4tdmfNFFYP8K40NS2dowMNyslxhBYkXb+kKw73y9kOg28eGDmzJ
	 OxNo+bF8fNqnQrDHHH7GEVDUrkNnJ88e8ARci9Jqy9cyRiTci9HfciAOsstzyBmM0DhO1
	 acxDN/6C2NceC4oePNjopE9HVOKFtQxo8NCxebupn618s1TZyteF2kBTGyWsjk7XlfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841237;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Az8WaJRTB7oEiEuFOnfwDCWfsqQRCSMiVnJQD95Hw6M=;
	b=q4InkV5jqjOiFWNAn/9ev4vUdaF/v5fZi556LW6Jt22MMcRgeIt3AMqnN2YPwaKkRCJA
	 NxXgZ37KSVgZ+GZyMHzRvuI/e8F75NGQH39anKUVlLfYQpkfzrEC0W3KC8gGDBi6Z1fkt
	 R9Y09GPzznXldXRv50M+JOnsbDbjDEYIIfumOGJZHc6U4qdTAoWhTtCrWRyQWUDUKJglT
	 CWtzle7SXmmonWoVv9JFV2TDew9RTIFKcxr/TUBFO7flpPHAJ0QEzJgsqmAmROLpNMxIM
	 JrWo566AzEIwgNGzDpKIWzpbPd7DvcNFrQAaFLbNCXzVionxwTHKrUcGUiSPayy7N+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HtkzrJNW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA0D60A2639;
	Mon, 21 Dec 2026 08:20:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HtkzrJNW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797841237;
	b=a/HRi5AtFMfBT7AkiCgSBce5PFkXhRKk/u2OYChYrEYX7bCRU7IYw7BrsTv6QoT+3yyV
	 SH4S3WLvzEBZ4h5+RL3aCNav5BD89e1PkLx1EDMhmAjawDu0pqYGc48YxPg350Dpmknbq
	 3iRwbhkpuZ7NhT7ro4X4rPi73LvS7HrlTtGn4vmDsTKw83Fe1n72gmj42YKERoawQyiET
	 /Bn/107ULZ8rwpGS1zx+xqor/C9/bvnxEA3LwMuGplEMIb6xioakil3adRSFwMoma2WJP
	 cfXpoeQKC7SeNKcNrQeHD0SXaphAt1tih0tAU509Q/DrjvAMzqQwuONHwf9TLmwkQ2w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797841237;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Az8WaJRTB7oEiEuFOnfwDCWfsqQRCSMiVnJQD95Hw6M=;
	b=K8ynamjaf3/YCvQ0XLPoSwCQhKE1o+XfTFjmTD2Q1Qna1PHG/4kk/93/i548KE4I31DQ
	 Z7VD2470pDCOcR6bzyr7LEd9FS2oIpmklPeCP9b8Yb+kLj202rpBUmxaFrH6K6dNrOi9+
	 RJ7uT4zg71BnPro9vfvTaDVdJQjuAO728ByQDGc6wow0dN39vvhlW/u/ox3KJCCmK91Eb
	 JOXGnEEKjMe+pzcgeOD9Dv6NBztb4iBIfE4XA8NV5uIICoM9tyV8JD7RYbPWmjwiO5BJS
	 EaupG+kAthZD/AFu9EOMPdnirHFkiiFKV0/EgRBXgzRY47dHWk9cjIVNVgEBBG1LiVw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 381671F000D9;
	Mon, 21 Dec 2026 08:20:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797841236;
	bh=Az8WaJRTB7oEiEuFOnfwDCWfsqQRCSMiVnJQD95Hw6M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HtkzrJNWzxK/0rGydHgUS2jpyn5hl7bnJD4QZBWTsBDZJxh0qoiA9xF2Tk/RbSPos
	 GXxmrr6GvO3LhI/cqjoMLSjYs5NVJEJalcKOfxWPMGkvtXFarwJ68pQauMVVFUQBB0
	 9R7FQdyb9aBcP6/DhSyMIIlH7kNC7bRxUXctvsivcJ2jfw0M6EmsGH9NSG35Oxc4d6
	 JrguGGi6F8WVevu2GqI4vsRgzpWeqHx0QeZYNDnOMh7PlKPZN4pvTt6qh6KEWlK4T1
	 3zEXQAdxFRwS2yCXG1+O9YtvCt/85718x14d9vWzh/W6tczRl7vZcFLlEiUNEAXw0a
	 /wErp3AZtohpw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 31989560C8;
	Mon, 21 Dec 2026 08:20:33 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 09:20:33 +0100
Subject: [PATCH v12 07/21] ntfs: do not shift the cluster number of a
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
Message-Id: <20261221-b4-ntfs-delalloc-fixes-v12-7-a08e6c1855ee@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v12-0-a08e6c1855ee@proton.me>
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v12-0-a08e6c1855ee@proton.me>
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
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyNhz6Rybe4VGa0ytVH8jQf//KL42CaW3lO3ObJU/XuP
 Qo2uyjVUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgImY/2Zk2Ckle/Bn11Mt5a4+
 PaH6aTbCld/8ebXErm8yuqW08MQMB0aG09/P+B6cU6ltL9hpuM9ZukrmauesWW9OnRMz011TbLa
 ZDwA=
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


