Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043536;
	b=UBAeZ2qS1kZQWVqX66wEBzbuObgUD71f+xxlzJNznc5dUilv5Cx0ZPmDNUGeatSENLu8
	 8u9eqqZ5iNW9wayrJP2WXk4xF0BYXHCxFvr4kxvweSjPRCiEQ7yqecK44LoRhPh9hMdTG
	 5zJS8V2nrX7ddVpADHiEXvI62xiFTEm8gGPUX9++Lyb7fxo36vmT29LgQ3rZtc+Xw6vo6
	 chdxPttL9f6V7QPJVNMKf+1dKjtci2gjpsSW0n0+9hxH5T9gF4vK3lNJZlyZ0QKc1Mp06
	 6CBiDzJdBGurZJ77flTwCm/pUgwXCV9Vow4movWRMOSseCYbWbPoSZrfrc9lRK3obdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043536;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RI4kRWxl4XYAMairOnQShzPIXYese8AvwwdfRR+uYTw=;
	b=WSRiqgcJrMXHgmjXtWHtY63bO6rBzCiOprXgYLqcTueR8lFOss4q0Ow+/CI1z9pkNvwc
	 4ZEDvYjT/n4dRtDjUyPsd7fviR/jpE3KdNY2YOZI+6zWz7SfrGbKhs83h/ES3HuqjCXMQ
	 Wrls3m3Hvn3BiHBmYuixbAMOct2BzK1JOgXHjtA+7maT6JvLkY9Ruypq6e5czK3iT9KHW
	 yyOMxn001nfAeRUGihxpXqbdr63aeI29Po+lLGErTGxTz04ln6smd62LaKf7Wlmk7Wv7Z
	 ARGZoc1dmN4qEPsgdeHsNthVk0d+FkBKmco4cWf+ZG+pIX5JXm956jM3CMdXKMXAXDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cw2h1Dfe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E94C1606A698;
	Mon, 30 Nov 2026 12:58:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cw2h1Dfe
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796043535;
	b=GbWrVsat0ecRgu4zl81QXfdsj2y3RMyEp6zNECVef1yorRpdAMe+N69DcV0wMLVkVALX
	 RfYQi5wesHVJ6lNf+UpTKON8EkD/c9fVPN3vlkJ4KZCn4mVVkGcYt60cLPGgSSkoUrPbs
	 2bHaysQRiOzk556gpMr///eb3GOgHDArTaPXBEGape2WbJGoW6f/nmRNBtKzSyaFjmNui
	 wZLjxIi5pTF5FmgVO5WHARoxxP7/isuQIejQ6fZYUsWds5dWxEirwpUjsR4b5i4vXMH6N
	 qyz8AoRWxZs5xEDYS/euQHk+BGEMpA//JLgQdNfSw+Fq9f66/4K4wY0lDeEEoSHPJtQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796043535;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RI4kRWxl4XYAMairOnQShzPIXYese8AvwwdfRR+uYTw=;
	b=CZpkMW9Q+3B/yEftoDc2S8zDc6eJF72VHWI7WQpwDTqfuPnhEYRxSaxfBI28n5GU6Tm3
	 RjQRefMOCEofrA+agv9+viw9rVwLwS3WIZuEy6AwcI5Wor11/kWx0efKdsb3d5J85Z5hg
	 mOJoKqa/+/Ws4d+SD8mSLXNlX00omlItQuVMnvAQCPAS5NHtGEOPzO+D2NLLaBfNHZ91T
	 wpvZOlo+oWGUYXOAgdQrok96MHYfwXgZDGtJyPJ1X51XXOVCU3s0UHa9E+daIlnMCbl3+
	 aw17BoCJA9xXTwDTxazn6V5oKcQlnhuUGwWBIr5IOWxL+yoOIspuGG1JuPNPw8qL45w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7626A1F00898;
	Mon, 30 Nov 2026 12:58:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796043535;
	bh=RI4kRWxl4XYAMairOnQShzPIXYese8AvwwdfRR+uYTw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cw2h1DfeQhCHCYfdB5gLJ91rLyaEqtu82PFMt3AzxfLrTKy1qOe/lcRSSjQNFwT/g
	 7r06CTEvU//bOsxKkNvM9EzLl4PgAeyEAcTP4qH08kSkM2oXKA1H8FqKudyBNu+LVU
	 Uig2p3Os1QTfhwcjwXQaZTswj/Rga1dcL04oGL/IdGPbCBp6KwTjm5ClS8UQFBRqBc
	 xKTuAldXso2o2w8lyAhoazSalwfVYWzuFwwOHp7LhX/diSuyTF88aj2qsZDi6RUEPt
	 qQcS18mqsUgBD2q6YqNfs6cNNKMFkBqAB7gnbY701mpwWrRu9wsKNCpgWQg3etnkMz
	 zYe7elA2fJlEw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9AB6B4E870;
	Mon, 30 Nov 2026 12:58:27 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 30 Nov 2026 13:58:30 +0100
Subject: [PATCH v3 07/11] ntfs: do not shift the cluster number of a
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
Message-Id: <20261130-b4-ntfs-delalloc-fixes-v3-7-874d34a6f1fe@proton.me>
References: <20261130-b4-ntfs-delalloc-fixes-v3-0-874d34a6f1fe@proton.me>
In-Reply-To: <20261130-b4-ntfs-delalloc-fixes-v3-0-874d34a6f1fe@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3638;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=QYrY3PPRwc1pxE1XgYFpRxvEIryQYj/9Bk2ICaRmWlw=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzeog8XSifrh5yrKbRvsJLVSyqa6c5yfyffgedB9zibb
 ocYuP3vKGVhEONikBVTZOn4fyPEJ+Tbp2VxWn0wc1iZQIYwcHEKwERWZzAynJKI5Jro3LQiWnJ2
 YZ1VY4K1S32+drZe+XEuzTxbrndVDP9LpVsMStUSZ7NoNHEEn7Ccvq3ii0vm8cYdieFFM6YHvWQ
 CAA==
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_rl_punch_hole() and ntfs_rl_collapse_range() advance the lcn of a
run they split with "if (lcn > LCN_HOLE) lcn += n".  LCN_DELALLOC (-1)
is greater than LCN_HOLE (-2), so splitting a delalloc run turns its
tail into a run of real clusters starting at n - 1.
ntfs_rl_insert_range() advances it unconditionally; its callers insert
holes, so only a hole split for a non-hole source and a split delalloc
run are affected.  ntfs_rle_lcn_contiguous() has the same problem and
can merge a delalloc run with a following real run.

The punched-out part then goes to ntfs_cluster_free_from_rl(), which
frees clusters that belong to other files or to metadata, and the part
left in the runlist maps the file onto them.  Delalloc runs normally do
not survive the writeback that fallocate() does first, but a buffered
write that fails after ->iomap_begin() leaves one without dirty folios
(fixed by the next patch); FALLOC_FL_PUNCH_HOLE or COLLAPSE_RANGE
through it then corrupts the volume (ntfsck: "Found 1 inconsistent
bitmap block(s)").

Only shift the lcn of runs that have real clusters.

Fixes: 11ccc9107dc4 ("ntfs: update runlist handling and cluster allocator")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/runlist.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/fs/ntfs/runlist.c b/fs/ntfs/runlist.c
index 76ba6ab72b..1e87db35ce 100644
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


