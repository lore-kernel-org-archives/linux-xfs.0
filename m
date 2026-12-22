Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797899159;
	b=hERTw5cS/1cuNMxn8W9LuCi43/dCjeStAfLudjEYwcRTEzBUy4vfvDO8I98vd/XgcHQ0
	 l7r+ZsQ1AFaAyFy9WSmCeezK0elZgN5CRDdIvJQ6BWnzjK9VZIFf+C4IkgOka+J+sg/bC
	 Y9Wuvc6IYIq9UlVoV6Y1RvpCvTag88NEg+hbAqLaTm9faEYUuQlosmR9ECH0y5XSge3XC
	 FunKoPK+r5QsM6v/kNKHHBqgIWjhl2hWuj3i6YR0YlpDGnrVItagUKbRbgJf+ApHSmVDF
	 DKBfoVDgfii/kAHKk3ZB/zUN7fhuLdJdsPbDh+bfnko5Z/evFRJmLvwG4UswdfdihWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797899159;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Az8WaJRTB7oEiEuFOnfwDCWfsqQRCSMiVnJQD95Hw6M=;
	b=LhfihO9P7U3nPGY89FReUfJaJhkUV8dksSJjD5OEQ8sWshx1/pbjb0lNLppc5XuQ6dwV
	 V0WvK34MnsqVPCdvmcbt+UwEn5LKxUj+xLkooyu7ROrvhFg8Jn1qPs1Hzqt3m8Hmh9edP
	 c2jGyqZwJvTvNl64A9cTbLy9jW/6ppmWSq41ACSbCL5X2Wn58mE7Jnr9tOU+vSMeWAe6z
	 jH7qSLPoBLRKVM14K5IdvgLKdOCsbS/JLsygU/AUgx5YPFf3K12eXS78jVfug9BwIrXU2
	 Y/Pjbp+60rUGPcJ6lcC/72uWh7ykPeqDGoI7Y/oKzRjqjeG1ouvSYDP1wjkaLV8zjcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OOcqzqs+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C2E3606A68D;
	Tue, 22 Dec 2026 00:25:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OOcqzqs+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797899159;
	b=YT4Bv2rCOwndahSC2PWHZMsUAOvFygKAvhusojPB54FPNtw/78Ep0VLDheFkHGlPjObM
	 09ujSzzliET2ZeahXS01WCuyHqLBzVhk8FBH45MvcevkiTNP7epHydXSbk5Yxm7l0+Ani
	 5qgEvHfDcmmvOxGYKw+RO+yxstY5GF3eY0gUa5P9WdjxOd3ybnom5qXXjew68ZWwrUwL9
	 +RscGl7jXi1/qh5XhjwMBCN/wUcIDb3goGrN58LOkaCvUZ2SV6FwGJXk3uf8lCRklfgpD
	 D1habClrYsc8BGrcYXIujB3SOvUmkIuWIwDPV6fJo+gY6R+BAgXdN44tXEGwueivstg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797899159;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Az8WaJRTB7oEiEuFOnfwDCWfsqQRCSMiVnJQD95Hw6M=;
	b=mmoJjsyovw9X0hg+kzxvnuGdTTora0hvUKpW015mDcvT/2W/lIaQXAZyLdj04Cqjm8ZM
	 PZz19wOYtCU/yWZA8U5gi1EFzkFeBdqHw0Qy+YqZJssDXMpjXwI4/sBQJVzcE7JjtqjZ6
	 5hq81+mIhKx+FiH7VwMl08+Bnn5Np0NU2RdpR2jPvFPH4RitFHiUdtYGADQREPqzVNb7w
	 dBf+sdp0n+n6y5cbSP5q0YQgACRUqc227rDKBGm/zV1ptRwTXWRXCzAJlQ8XTGzY1qbcO
	 qHOIbrcNXWYGFR5UdaJWnXG+Eip2wrCjZnE2uGpCQ6UGSHly3VPPlp2rP7O1K5wZKDQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6AA2D1F000D9;
	Tue, 22 Dec 2026 00:25:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797899159;
	bh=Az8WaJRTB7oEiEuFOnfwDCWfsqQRCSMiVnJQD95Hw6M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OOcqzqs+nthrxqzR7WJdYTOb6S9IXuYHqnSCmae7Eib1iGm3Pm8Rd/JOo3J3DW3T8
	 oYVp8Jq7IhHovpHQY9N5K5MpO9cd+t75E7iQwwwQC7l23muBDvdKft19RhMshI59l5
	 Mbl/eV/WN7SZlGP4AlxWI7imfOvBTvbt9Bv/Dz5Ww8B9N4kj0RiquQ8A/+rexuO6lQ
	 iUIVcgvWtg1OFFlBwR5jWyV5Um021Pd+1zzeSP06zfHwI9WlUMaLauBRDoww4afBt9
	 n9zCUzzzvD5uIETvmiuv1USyZ63tnwsh8nNlYd1V+pYTnJeaF8auJosH+xMII5peLn
	 aOwneQ0ctSVow==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EDE3C56571;
	Tue, 22 Dec 2026 00:25:56 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 01:25:56 +0100
Subject: [PATCH v13 07/22] ntfs: do not shift the cluster number of a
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
Message-Id: <20261222-b4-ntfs-delalloc-fixes-v13-7-6c1c5ef47a43@proton.me>
References: <20261222-b4-ntfs-delalloc-fixes-v13-0-6c1c5ef47a43@proton.me>
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v13-0-6c1c5ef47a43@proton.me>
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
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzNwxM276u/rHHhj/XHNctXPtJraNK5Oaf3ovGGO3f0+
 H2j7CS4O0pZGMS4GGTFFFk6/t8I8Qn59mlZnFYfzBxWJpAhDFycAjCRx5cZ/imxbq/juq5m99/4
 7ftDC6rzHt3Zd2QK14dytwnLJJcXh7cz/C9lv7j8xNdsi1NbZ73a4y38ReP0uXbtjF9H9nqmeqi
 tUGcFAA==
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


