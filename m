Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796978100;
	b=xYw5yvz+fFwtFkCZ7hQWlnmcR5XD0vG/f37frz22e8xl2rwvnRSGDRfsqsfHrVLjaYdH
	 e+LJzaK7+VTzFZeK5sOFRUDCEiEpC3Pzxrr/aqXcDSdBEiTKJMamlCevnUbOY1JEGiCfL
	 vVYP4BwXBz+D2v3RaBEAYQm0UutACvxJtXQRhSnEYHFQlzCoZCKgW7r9NxBkMVagmewxP
	 b/qlhzDUFifVXPOG98DhzzocZnEdMJs/IHkLkP71XOg7MQiS20P+ydQ2henJBvm/VBm3Z
	 a4nM/EwuS/NsJ+kLc6LKJWUgABqxuGAkN2C/+xhAk8Xxvn9OIgn/DgwV+K6WdEDOHDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978100;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7gbUUHvCs7TkfJmb3Moe7bhm4W5yHtR6vtW7FZ440eU=;
	b=L8VmNgSiAhf2/YsqGaaekrv1dP7TRC6VMCBc/Ray/RIqd9wi/zAlnRuDMGYXgFyGfuDX
	 a8D2QA+vnUGFyoznO4QPp5e5dNTl1WRGt2Wwq+oFuYN+BSkqcZ8FIdtVYDBvQlzlMov7N
	 Mkz/yytC8B3GkPONkGxi035o+vk2NNztt4JoiQTjEbuz/Ts0/tWpubnAyzdajFks7zOYv
	 8UbTmeY46+lwVOn4Y4neOqECcYdpKDl2Uy8z/5MFV76uH9n1rbhuPk9TwVOPL9fIwF3Xb
	 maHTXU26j/vLtCEjQPlxPYblGP7esbspPyDcbJWphG12/4X57rGdUJ56SC91aEgvZcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AWkJ+Ll+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FC2E60A2604;
	Fri, 11 Dec 2026 08:35:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AWkJ+Ll+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796978100;
	b=ltvytjFEPDr1Xtp5oKvf36DNZDsZee5/aNrUdCeiuVTzg3wmS4b9MuzRQ49ehqIuFmg9
	 27vimLH5wJoafE1uvx4WI8B+1qP8JtMK/Oo2H/oogizl7rn5ewd65tZ1i2naYIZFGhUT6
	 a031xkhhcbaJ4d4IRO+CdEAamSW8jZHzwTLT55FCUMslqp+kvA75vK4LrqXBolLmWK4KQ
	 6rRLFN9eYBu5SAg6yMMswiV5dwd7zQZHwF+6Ti2iONasjh3tIcFlNt+te8joTIip5Qtyn
	 9VNb3aUnpMlKx+Fb1koG1kyD61JTtUjs0c7btt5tgO3hnbqFv+f/V03MsVm+pd3ubwQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796978100;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7gbUUHvCs7TkfJmb3Moe7bhm4W5yHtR6vtW7FZ440eU=;
	b=V9T1llBFYUY8S0gOIM75QwVBuxVLBnuRrxIp8g8Ba4447LrTwQieGEuc7EmNFpDbpMlS
	 v7Bh43dFV62f6MkJEvUWg/9fxKtPFH+dR17Ba2PJyXtGVt8HNDOroIcsH6MgRiNyPIIPf
	 F9Wsp18qzuAIblhDT5dSy34QmSsMg7EsGZ6Xl1sw7biR90Qhps78kB6jIwyYvR5VgtM4f
	 KhLGQQIrrYDc1iRpPQQhpBjqLRj0holLlEL1HnzaE0Vv5tQAG1XnYY8LQzMYrJjm254/W
	 V1ZUYEeM6hg89knO5FxcojnZ4AS5E6h7uzVp10UkMoWQYmFmmOFyDJcHTROhiadVREA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 416F31F00A1F;
	Fri, 11 Dec 2026 08:34:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796978100;
	bh=7gbUUHvCs7TkfJmb3Moe7bhm4W5yHtR6vtW7FZ440eU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AWkJ+Ll+Y07cMXy3PSE6EXqdi3s1QCjZzP1a1xd5aWV6Jl6jUuKwgwp//8AVxp1/c
	 cFezjSrRtpmk++ge9x2d+IC5zxBRtZwgRDqNST+JEc37h0MlQfvN6SWpfu1tic6Qq6
	 jm4lO29ng3YJFT1AOGucQnXKkYTnEK75BLdhHtvP2YS0YqncD0haBZzul2qkKxhlYD
	 AyL4SPvZLXt4lEEnJlBQ0QajaFuzSiDGZ25BMsbU/oY38rpmJIChaYoNVOy9pi0TbX
	 qBfMKLPTZtgJY36N0mbEGivbGG3DFkzMeqNoEy5UX810HC+pyxIFh+5BOlcwqV4TWA
	 XoEeF7raUUb1Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9451052702;
	Fri, 11 Dec 2026 08:34:56 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Fri, 11 Dec 2026 09:34:56 +0100
Subject: [PATCH v8 07/18] ntfs: do not shift the cluster number of a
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
Message-Id: <20261211-b4-ntfs-delalloc-fixes-v8-7-41e2bcd7b099@proton.me>
References: <20261211-b4-ntfs-delalloc-fixes-v8-0-41e2bcd7b099@proton.me>
In-Reply-To: <20261211-b4-ntfs-delalloc-fixes-v8-0-41e2bcd7b099@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Baolin Liu <liubaolin@kylinos.cn>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3685;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=lVScH6hpLBQl0h49oKmvrgTCXMV2BIIrfScnKrPoMj0=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzpraumBonfzuz9fW/zXZ6r7rsUuJ82Cn34IidxccnzY
 +8sT95631HKwiDGxSArpsjS8f9GiE/It0/L4rT6YOawMoEMYeDiFICJvA1lZFgy43bmdXm/nXs7
 1YxmTb/SffF/+/an4kb1l6y+hD+Mav8LVFFU/+pj+Y1ry/5cVJBz3M5uLOY6L6FoptOOxylrqhV
 XsQAA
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
ntfs_rl_insert_range() advances it unconditionally; its callers insert
holes, so only a hole split for a non-hole source and a split delalloc
run are affected. ntfs_rle_lcn_contiguous() has the same problem and can
merge a delalloc run with a following real run.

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
 fs/ntfs/runlist.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/fs/ntfs/runlist.c b/fs/ntfs/runlist.c
index 76ba6ab72b8..1e87db35ce6 100644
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
@@ -1832,7 +1832,8 @@ struct runlist_element *ntfs_rl_insert_range(struct runlist_element *dst_rl, int
 
 		i_rl[0].vcn = start_vcn;
 		i_rl[0].length -= dst_rl_split.length;
-		i_rl[0].lcn += dst_rl_split.length;
+		if (i_rl[0].lcn >= 0)
+			i_rl[0].lcn += dst_rl_split.length;
 	} else {
 		struct runlist_element *dst_rle, *src_rle;
 merge_src_rle:
@@ -1988,7 +1989,7 @@ struct runlist_element *ntfs_rl_punch_hole(struct runlist_element *dst_rl, int d
 
 		(*punch_rl)[0].vcn = start_vcn;
 		(*punch_rl)[0].length -= first_cnt;
-		if ((*punch_rl)[0].lcn > LCN_HOLE)
+		if ((*punch_rl)[0].lcn >= 0)
 			(*punch_rl)[0].lcn += first_cnt;
 	}
 
@@ -2008,7 +2009,7 @@ struct runlist_element *ntfs_rl_punch_hole(struct runlist_element *dst_rl, int d
 
 		new_rl[new_1st_cnt + 1].vcn = end_vcn + 1;
 		new_rl[new_1st_cnt + 1].length -= first_cnt;
-		if (new_rl[new_1st_cnt + 1].lcn > LCN_HOLE)
+		if (new_rl[new_1st_cnt + 1].lcn >= 0)
 			new_rl[new_1st_cnt + 1].lcn += first_cnt;
 
 		if (one_split_3)
@@ -2136,7 +2137,7 @@ struct runlist_element *ntfs_rl_collapse_range(struct runlist_element *dst_rl, i
 
 		(*punch_rl)[0].vcn = start_vcn;
 		(*punch_rl)[0].length -= first_cnt;
-		if ((*punch_rl)[0].lcn > LCN_HOLE)
+		if ((*punch_rl)[0].lcn >= 0)
 			(*punch_rl)[0].lcn += first_cnt;
 	}
 
@@ -2150,7 +2151,7 @@ struct runlist_element *ntfs_rl_collapse_range(struct runlist_element *dst_rl, i
 
 		new_rl[new_1st_cnt].vcn = end_vcn + 1;
 		new_rl[new_1st_cnt].length -= first_cnt;
-		if (new_rl[new_1st_cnt].lcn > LCN_HOLE)
+		if (new_rl[new_1st_cnt].lcn >= 0)
 			new_rl[new_1st_cnt].lcn += first_cnt;
 
 		if (one_split_3)

-- 
2.56.1


