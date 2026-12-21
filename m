Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797836605;
	b=gZJSdkzu9rqnrcer0jjicAJLY7NXgoPo3BPuujA78W05FJ6jLZqj+zRhFk8UHge3zaBR
	 bAozO67uMmJTPQvxy8ziN/Q5dNIijxLa0Ce/KnOqeYu9L4nNC1DK9koBQSbUat2ZJz6Wy
	 iaXX81zlOFFBJ/1+rKV3QQm+k7ut2ftLLBfuIQB75RHJ5Xuzhw1SWFzSxh/gKmw2ad3QS
	 6NUiUtCu2PgnJS5J2dF6CCgyz5gqTz+nokp/4AwX5rFEr8Wl5CAaHgshHvtfrlBageBSB
	 cREdEDa/KGm6DOASGlxCsLrzf/WP0nKtakxeIbj4DkK3Tbmt0hwCZu5Y2+N/afpDHrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836605;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FgVfvc0FngEvnR9DQ2tD+QUrbcHlAx2ribfVm8zLv/M=;
	b=mDs+1cT4jeA25HRNs91DDXGI2WQQQKpnTXhFvxk+N809PCmVlNrFD5+32oHa2yNig5NY
	 26ya0OYl+sYyYm4g7patWwYsJHDK2DW5dpqqkkbr7RbltbJwutjEZBlJmFuJFlFGo2q5R
	 VBpvPyeG+FkdMLMzCYE3lIuqf/hmXQy1vUfXte+4O631c1kzIgrsvzd6Qbh8lXF031ihW
	 ZT7fqpqJ71DHZYvqrKZGgnZVhn+jN+3eqz8x/m5Q6SxjV2YFgPWz3hTJ0Ge/6t6C7Bu/8
	 6zbMS7kBfipQ4UQ83HjrGoLk0k3tVEbT4HSV9vpPwTHMEIO884DQcIqsKaEIAxNWHcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="opwA/+WY";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A277606A33A;
	Mon, 21 Dec 2026 07:03:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=opwA/+WY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797836605;
	b=fk4z//aC1A1D/TS5jqcibydcEzBAoYT1JLtOQUr6rk9zYYnoONK/vsLBlRx7zq/jyozD
	 aN+1peRZ9WPWAknhx3vLP15FZ3o6gU4zzH7lUzoCx6ADMg5IFuZmRKsAkqqYYVO2noSbG
	 TnrayikTCw02dFzLwcu64dmolRsxFJKtgrj4OduE7/JgBtfFBZA18snfNIhTY57NFM9BB
	 aGmWmnuRUA9RyaaVs3WlGELRY4a3XfV7qZNAvcArKHA+cMzdRHfG5J30dANI9jKyzeLbj
	 PDiT1fYMikak2VgP1BVafrVUNNle0Nt27ZR+9IOlxMWPkovNpsCNUYI8aeg0QSE6R/g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797836605;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FgVfvc0FngEvnR9DQ2tD+QUrbcHlAx2ribfVm8zLv/M=;
	b=qrTr44pNscALmydscmhhwuRyRX9mfWeoUlmtCbhXH777+p4NzL9UbFfD/F6dYaB/MJxd
	 nBUgJqQByF6sPoYvQ9wt5QcF7+l5BeQnXDNQWKyo7CiZ60gj6OtlDTiX8wM5JAySGcNjI
	 kDJDNxVQ6kzvF1pkK1tyvi/D4pOWRSfn2+hRF9h068vpJy9Yz9/skqC/8kHhL2gh7g0np
	 YMbZMt6YzPC5V42CXtXYmU3Pbbw9RLJoc1cDeDgAE5zGpOdzz8iXo3GoYz0njxag/kWjv
	 RLIZNa7kuvLhvdFed2Dzu0gs7nK+IDWdRXV+3P2cUC5QkmERhyd8xMrKKHNBbYBxg3A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D4C091F000E8;
	Mon, 21 Dec 2026 07:03:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797836605;
	bh=FgVfvc0FngEvnR9DQ2tD+QUrbcHlAx2ribfVm8zLv/M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=opwA/+WYS22vXisvkBLxfQBMpqpVsSLhnAz+8MALtQRf/VyDkRY4A6h0Wb74x6LRo
	 fbOfymlnTFXv51ZYfETHt+8bniy0D5vcsDtTC4hDO6vqiT2rNLugw74Vlgv055ofxq
	 vseogkeMaL0Kyem/sL7Zqhbeb2oJdyRN3sEN12ARlo+rdA+/z6SZOmIxVXt4p2KP7I
	 t/0yrjsYu0GKuelc8jScsxBWnYG6EYBIjJtIwzF5rbWQ8Nchl0giiTh2S7vKrk/1mC
	 SUP92F1PF2jnucIqZzuDi4hCyHuL04r8jalpUu2icT22gzwtUC1K+vNY5qy0rfFGtJ
	 Ty0ejjer8Iomw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6609F55F92;
	Mon, 21 Dec 2026 07:03:23 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 08:03:21 +0100
Subject: [PATCH v11 04/20] ntfs: do not consume delalloc reservations when
 filling holes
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
Message-Id: <20261221-b4-ntfs-delalloc-fixes-v11-4-b474fb252ff4@proton.me>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2205;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=sEQn3wD7l9pMCsGbZNqTch1PDpF8A9/GMefRhygiTbI=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN82aiTAaSx7w06lLSZXj3lnoe2/3w7eaaeStcZp7nU
 M0Ol3fvKGVhEONikBVTZOn4fyPEJ+Tbp2VxWn0wc1iZQIYwcHEKwESWxTH8M6thid2y/LGz1EL1
 rP86n3haIvcfey8fxsjB2JT6XcrxIsP/yiWnfkqsm787a7qUiqFSC9c2DwHre/uCRTjv9VUXvf7
 HCgA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_attr_map_cluster() always calls ntfs_cluster_alloc() with
is_dealloc set, which makes the allocator skip the dirty_clusters check
and subtract the allocated clusters from vol->dirty_clusters. That
is right for writeback converting an LCN_DELALLOC run, whose clusters
were reserved by the buffered write, but ntfs_attr_map_cluster() also
fills plain holes for fallocate(), direct I/O and page_mkwrite(), which
never reserved anything. Those allocations release reservations that
belong to dirty data of other files, and can use clusters that
are promised to that data, so writeback of the delayed data can later
run out of space although every earlier check succeeded.

Reproducer: write 1 MiB to file A without syncing (statfs() free space
drops by 256 clusters), then fallocate() 1 MiB on file B: free space
does not drop at all.

Only treat the allocation as consuming a reservation when the run being
filled is a delalloc run. Filling a hole now fails with ENOSPC when
the remaining free clusters are all reserved for delayed data,
so a write fault into a hole of an mmap()ed file gets SIGBUS in that
case, as on other filesystems with delayed allocation.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/attrib.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 61614689d90..7897d20bb4a 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -5620,8 +5620,14 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
 		}
 	}
 
+	/*
+	 * Only a delayed-allocation run holds a reservation in
+	 * vol->dirty_clusters for the allocator to consume.  Holes filled by
+	 * fallocate(), direct I/O or page_mkwrite() have none and must leave
+	 * the reservations of other writers alone.
+	 */
 	rlc = ntfs_cluster_alloc(vol, vcn, clu_count, lcn_seek_from, DATA_ZONE,
-			false, true, true);
+			false, true, lcn == LCN_DELALLOC);
 	if (IS_ERR(rlc)) {
 		err = PTR_ERR(rlc);
 		goto out;

-- 
2.56.1


