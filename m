Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297196;
	b=dS7+vLgd7TIP4NokrAWGphWMcpTfLKMXSJFD3Rtvw6LWytqWidN+QJhVJGzjLoCuB1F6
	 67pVf2uHd2MdZZ83NNyyqldlirZCCB3Fp7jeDDrjYTGbP1Wrm+KKe6baCPK3ycEiY3gej
	 5N5/PZU2y01eCv68u4CKtb3Y+/Q5ZdbNRTtb1QlT8HY3VMVF23vJleqObjDXXRtZdLyWW
	 7s85WPVOqBPsq50K3iBEs+2ixkKuz8Uc/XFg/Zw71F+8dSZk2I6ortYLMnM7nAMw47M99
	 IILQMoTW54iLE+QWYjYtumS/i3a1N1PgqCNHz79zdc0DFi0DSpGDY672419FT/wAqFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297196;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7gbUUHvCs7TkfJmb3Moe7bhm4W5yHtR6vtW7FZ440eU=;
	b=juANayRsptnS8WOjyuFGof7sABb1+/WnA0hmiUfwIGzVHSKTmEUE/2tqJx1+OT6uJ70h
	 UwV1X45d2MCsNpMwlJvCQvgdaFEoRnI/CqwoQxAedxarLPYyeJKPk5N+WCsIl+wCl6aD7
	 Hq8Q8GfYYsNs59LtA9Y3kD4utjm4EC9IcPmEdkG4YZ21tqBq/EOZshD/nCDwV7hBSDMkL
	 Xe5Z653M1jhe6tZSWEKAXg3kJVmsNrm0LqF3Zavn5+oH5r9pe7shw+DnnIkkGreXx7HO2
	 2zgU6I7vNzXjlsDV+YqWb76mggAWpbhq4T87jxmlX60vdQh1p7iyJF2hvieyWD3tROg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xl7mYBT9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B93606A689;
	Tue, 15 Dec 2026 01:13:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xl7mYBT9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797297196;
	b=THNK1/SrnVMqQOE9W0nEcIsXq6S57DE7VjUttveVER2v5wNR1/SqStlKn7T+1OfX53xn
	 jHeeSpoCvMEl4hpyox5g7Mqq4OKAfTzKKYACEj3eGNj+iLzoFSFVmbjFPU8wSKUSDav1w
	 jvsgXLj14vr9WwpRNa0hFb351ph2PX8T8AqwQS9wFYoGltS5slAwWNTCZygruNNFeAHyB
	 YK7UzOvXOXAs2L0/QzGTwAUTYAXVat8nWCujoj/M5/Yd9G1EM8um+taAbnHWbT2AxKvOa
	 l16pQQrRCKFWWbw54fJFRqa227iKr32QG3cZRU/bnm8j69oaZNkbYzkERIVfy1ZguFQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797297196;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7gbUUHvCs7TkfJmb3Moe7bhm4W5yHtR6vtW7FZ440eU=;
	b=air88hs748zfNYpTkXgYyisieEnSPzzn8Bci6sLSE8NnCrGZFdcWBPLoY6nl+67QlPwH
	 fuN6wjPQx5/iy3kknt0cu7NAfp4tTly2G4aaEKsIf9o1U7bXKFRypDHJHEZMOIeW8Fl5T
	 IzfmTag0m0fMUASJiuR/zf2rAnWagWQfaj3x7vDMcdV3Hu9FRnXfGfVIOUgJZQ4Z16D4d
	 D3R5MRmjhhEjfca92AZoi5AvrjaS/zTaCCNjMoGqc1RHFJVDWEpWFAqMU9LuzBVPgMmI1
	 VscqnYHMUlDWWewVmGQwV8RlN0Z6IhYgkwvkOqWFV1KpzQd6n/BfYeKFOVry8CYi8yg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E3E991F01569;
	Tue, 15 Dec 2026 01:13:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797297196;
	bh=7gbUUHvCs7TkfJmb3Moe7bhm4W5yHtR6vtW7FZ440eU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Xl7mYBT9mQtwMO/1T6/NFnn1JzmGxY6WLEWeA9rbt9Q02bPNxLT7wPpJ5QQ3CGXKp
	 2muj99Jhu58TXe1t1Eu3X69f5tVeSXeSqcnPSG2VXvAMaSkoalIlLZg3TblFKBgmvc
	 Pu1ecyCQ9zedDQu4SeTQP1Y/5HLSaJIAKeArLWE4ZSjFOyTtjFj11ANXEQeEtwN8Ez
	 hrHlbt/eAnIJxUZQchuZ7aOKDc6aam4suSvw86A6PUmfUTrB4RaG6XEYEV92gg8qgm
	 t80KdS3zKWReJtTo28Fe/eDE8M8dBqP5w/a4LIOd7fOvJZ5ZSNUR0Q+P4n24tGTZtU
	 AXIguNa7JgThQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 732DC53EA6;
	Tue, 15 Dec 2026 01:13:13 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 15 Dec 2026 02:13:13 +0100
Subject: [PATCH v10 07/18] ntfs: do not shift the cluster number of a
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
Message-Id: <20261215-b4-ntfs-delalloc-fixes-v10-7-0ddc527ea7b8@proton.me>
References: <20261215-b4-ntfs-delalloc-fixes-v10-0-0ddc527ea7b8@proton.me>
In-Reply-To: <20261215-b4-ntfs-delalloc-fixes-v10-0-0ddc527ea7b8@proton.me>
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
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyFKSpfzvzRkw9v/XNpv2pV0svCGGUdA90z+2evff3p5
 en1S6ae6ChlYRDjYpAVU2Tp+H8jxCfk26dlcVp9MHNYmUCGMHBxCsBEnk1mZLj0YlZfPqfymxUB
 WcapRtcXlej4MO34ram1YZqEScSH5nhGhkdhKVEzO27/459jsGDRGrbsK89NdcUOXmg0d9nkI7s
 9kBcA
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


