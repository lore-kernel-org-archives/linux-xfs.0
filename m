Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297200;
	b=c6mmsB3l7J9paoNGrGbj1GKxCXQ56Xym/L10MsRnMNibwyLyOaMTo8LwNK2ENAwD0wUi
	 nxrN3/+yshWfcF98F1rKJ3YCAcOYTQOpR94Tg89v3l0prOs2JiGToUL+UMo2fygzec0LB
	 OzROcLvWXDXr88tLG6tPn3xjRf2pLWJ3Y+sGSdqMgVY2GCGQUZHnenJQH9xITdNZb995b
	 tl3g0UW2q8P9j/V0FykHixseimFFfdHYuIMqgDtF430luAFvddwskg5QQ+AeHtthkS2v9
	 M+iOzQRugDshom73yWblEnHCsMjAXIMABS7OS3yCvbNtcomUB5GmvTKgiGfpFVhI/qA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297200;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=X6Fjm3hZ3BnX9jwk+y9xJ5WrCtmUocJdoWl0GPJvz18=;
	b=zTMDyNGBvvvVu3S+i9hObRuesDl1ZkarZyicOz8abYIFEMWLbiykLCBs6JDn9PJaykb5
	 mCeT+8l32Hy8Pz9D3WwIkkUVDBhlT6OGhokjn3LMqA+PXeuNBh7PpozLhpTgzFPhkwO0q
	 h58Cfd8EgYct1TMC6ST0qft7pcjHoYe4ndDbROI0jNhqWpvMsRBnii56SxI1fa6vUq17p
	 IwBjEfRmmth13NkQfNilZ7KnGn/hzwtJam5NEXg6au5LFKATXTPCxvUo6/4BTw8zyCV0W
	 8aKsJptWPmj3jkHCDBvED3vZYne3x8Er7StQDfP5KI/Uq38cPaF9Qe1z5hXZ6QkNnvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cyQqrYjm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92C2360A2638;
	Tue, 15 Dec 2026 01:13:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cyQqrYjm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797297200;
	b=1Rb41zgKGOWCZX4Miyi+Uc9481cUZrvvmhaPLHnwqcfNQqiHgU0UTPuaqrUWCz6yP77H
	 ZzIphM1c76RkTJbyFCGaYHlqB+3LWV0AzeZl5b5cYjc7zQk9lXYqLCQbNsTRNzlK0EIai
	 Bd57gN5ILZCRBFkjWTGrcY/ysRexW1Gci0SQ0exdlFg6ilSlM0U+HxkkYwNpuoPqhHWA8
	 PExUN7S1gNfj739T5nDcoIeOf5aGh+NTT0O0lOEaivows3xb4m0E7uC6W+zLVCBTWjXrg
	 hYmiKAB5nrzx5cRqBkogL1KsQUt6TapmyX+9/L7JrCyWH30IitFJtGn9AsUIBTJi4ww==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797297200;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=X6Fjm3hZ3BnX9jwk+y9xJ5WrCtmUocJdoWl0GPJvz18=;
	b=K9n6zObEwu23dn/sI22MIRwVvKbcVdlRHAIeRQStc/yFMd8Bi2BZTejEPmOv7oezQOfp
	 hKnxx2IDjWzLavJldjWBTlCb/AHD45ERoIeX4VyDLoje3xIlz/9YPwTsO0vR2tx8DdE4Q
	 F4LrvwzaB1ty74xDz5/HZG6uUxiSkpGoVVv+HuSeN6ONOZBmBU10/eaBbn22oO/Flx2gH
	 4zskQyxQ8R+e9IE+hDyePC4JLkfOLT7oUxNEDhBRNAM1OhiazLBZjd/cL5dT6JPNY1Fi5
	 Ek16IZQhwhdItUXTnDZdoptiwA1Y700JyvuvJ8z6af5dTmq3jkeeNBtmlwdxcll3Gbw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6E6C91F0180C;
	Tue, 15 Dec 2026 01:13:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797297200;
	bh=X6Fjm3hZ3BnX9jwk+y9xJ5WrCtmUocJdoWl0GPJvz18=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cyQqrYjmaujmV5+mD3I+Ydw/K5gchdMg6eZHL00lCGk5ukzt9G3ea4WuD89RPDKlK
	 9EyVPY/9K7S4X7D7PngUpEe9XtM0IyUOSBeR2eeRqSlPA2umBjfNcA2yDSn8LjmMGK
	 ZuI+ZBWSFYRKZ+NNtT1cBv17FxrYo+peGc5Kr5Q6AhFxtQsdTvXEamS6b9hLIF/jq3
	 B2aF8CZtjyJh6vcD7V6pCD3PWeMPnS2PrUzm5PVw7z+k0q8/9XDJeJTMmmYyFlw8ZO
	 yn5URlNx1/Z+yTo8Xh9WTTuwONTEHSTfNWtBpbxunk8mjrmyCRvhX39Sv0mxhjgwit
	 MNXFeAuP+5k/Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9BD4353EC9;
	Tue, 15 Dec 2026 01:13:15 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 15 Dec 2026 02:13:23 +0100
Subject: [PATCH v10 17/18] ntfs: zero a partly initialized cluster before
 raising initialized_size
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
Message-Id: <20261215-b4-ntfs-delalloc-fixes-v10-17-0ddc527ea7b8@proton.me>
References: <20261215-b4-ntfs-delalloc-fixes-v10-0-0ddc527ea7b8@proton.me>
In-Reply-To: <20261215-b4-ntfs-delalloc-fixes-v10-0-0ddc527ea7b8@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3242;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=21fgrqp9ZeBJqRAMMQQDo4OgbNT/ZD6Wu7/wIOGMvNw=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyFKWo/Zs4T3WX0hSVSJCLiMPMF9yNLJh5rLH+vyHtqd
 qnjOudZHaUsDGJcDLJiiiwd/2+E+IR8+7QsTqsPZg4rE8gQBi5OAZiI0S+GvyI/7MJ1xIqnPsn7
 W3IoOrP5RO3F2Bedn18o9pdUiJ3ddYLhf6Dg3Fu/RZcr8p18cOR0bcEk5im/Fxl99/1b5+77mv3
 qP34A
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

A buffered write that ends past the initialized size raises
initialized_size before it copies its data, and
__ntfs_extend_initialized_size() zeroes from the old initialized size
only up to the start of the write. When the write starts at or below
the old initialized size, the rest of the cluster that contains the old
initialized size is left untouched: its blocks in the page cache stay
clean, and on disk the cluster still holds old data. Writeback that runs
during the copy (the flusher, sync_file_range(), fadvise(DONTNEED))
writes only the dirty blocks of the cluster. If writeback allocates
the cluster, page faults and splice(), which do not wait for the inode
lock, can read the rest of the cluster from the disk. That range is now
below initialized_size, so they see data of deleted files.

Reproducer: fill the free space with a pattern and delete that data.
Write one block of a 1 to 4 KiB cluster, and then write the whole
cluster from a buffer that faults through userfaultfd. While the copy
waits, write the file back with sync_file_range(), drop the page, and
read the cluster through a shared mapping: the rest of the cluster shows
the pattern.

To fix this, also zero from the old initialized size to the end
of the cluster that contains it, but not past the new size, so that
those blocks are dirty and writeback writes them. This zeroes at most
one cluster for each write that extends a partly initialized cluster,
and the copy then overwrites the zeroed range.

Fixes: af0db57d4293 ("ntfs: update inode operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/inode.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 9d44817ec0a..ecda69bdff3 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -2622,7 +2622,7 @@ int __ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
 {
 	struct ntfs_inode *ni = NTFS_I(vi);
 	struct ntfs_inode *mrec_ni = ntfs_base_inode(ni);
-	loff_t old_init_size, clear_size;
+	loff_t old_init_size, clear_size, zero_end;
 	unsigned long flags;
 	int err = 0;
 
@@ -2650,9 +2650,19 @@ int __ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
 		clear_size = max_t(loff_t, i_size_read(vi), new_size);
 		truncate_pagecache_range(vi, old_init_size, clear_size - 1);
 
-		if (old_init_size < offset) {
+		/*
+		 * Zero up to the write, and the rest of the cluster that holds
+		 * the old initialized size even where the write will copy
+		 * into it: the new size is set before the copy, and writeback
+		 * that allocates the cluster meanwhile writes only its dirty
+		 * blocks, so its other blocks below the new size would read
+		 * what the disk held there before.
+		 */
+		zero_end = round_up(old_init_size, ni->vol->cluster_size);
+		zero_end = max(offset, min(new_size, zero_end));
+		if (old_init_size < zero_end) {
 			err = iomap_zero_range(vi, old_init_size,
-					       offset - old_init_size,
+					       zero_end - old_init_size,
 					       NULL, ntfs_seek_iomap_next,
 					       &ntfs_iomap_folio_ops, NULL);
 			if (err)

-- 
2.56.1


