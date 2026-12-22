Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797899171;
	b=e7vgpvWopA2zx22bo35oW2PJCsKOeqCqvX4SMbWUXyF6wEUAjiShkJS3iVRV9IHShIkA
	 c+z4RJxk07ZNNQtzzSzSgmO3xi522AETIhBRSsHgEfBEhq9DhlRkvz1aQL+K9I4UQGVrp
	 DjZipZmhTlC0MLyGiJiWCCKvxQvZd6ceYmwovJ4kxFadgMXfk5MbFyurpGRMC1G2eVWke
	 8j8kbBxn2Zh74zKny4SKBnuNNqJ15bx0gNqpebyNfzw3kHmn9OlnS7eDxT+0PjjqvbkNn
	 Je7uEjnS9AgwD4oHqCsDW1J3H6aMGvMnKjXCp8xYi6WcMaSSU2nRzOyFGnG/EGVBqvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797899171;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8+9iy2C5Z53PsvaZJrrJD2v7o0nBrQFvVrJBYL+aAFI=;
	b=xL6RI2i2ug8mnFuNZOTNOI8gDkW61+83uuK/TfmyX1SP6ALojz9ZsH2ayShA66B4/mOp
	 D8c0h3KyiLqa7WN2JzaV/lie6NgFZwjBn0DevnrpchlyFRNO8YJkNf/HOA8WqrJAvn5Tz
	 KuLEdM2WbgAOktDMddwD/NCwhqDRnvu2g7s5NZJHckO0cAw5GGIbsHyHh1Q8uLvxwoG0d
	 4cvFrSSK+hQ0Elz0XxeExvWk1wHJ6zFNWVDTFB5rlp1sOqHuzBzSMjyAvSS0bOFOgJzxy
	 ps8ri1dgCygbKkZwVPU95jr32b4OuegJ799O4GwNxP3GIeDy3bMf7+4WKyteIaNXrSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MxurQxc5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68186606A6B3;
	Tue, 22 Dec 2026 00:26:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MxurQxc5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797899171;
	b=VumNQEKEymJuENFolfO7yp+ULLZKKlIloS5pwW9rxKB9ShdVxn/xuTI0qBVcmDN4chMK
	 Rp6iN4exZ5YEd+eS2QtSqfFmLqJQDD5FyswiaBLkBZvJiLu94ozIA05lp1mtunVq3cfQ8
	 9ku8vwRdd8fRX7ILx02doAl0oZCMbeGRmTrFc/rA4VKnO7i5dRjsqs6N1IlSfg/vS/JBB
	 WQGKRTGRI0zcdA7XllI5qh4sq46gMrVcaKpzmh8RaIgwk4nrWspHlUXZMQa1pXXXX2N09
	 eNM8NCha47EfLQzFi7Uqk/eKPRjeeEt1m1q/+4yYINhs93XHrJyFaf3xwPkh98/zh5w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797899171;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8+9iy2C5Z53PsvaZJrrJD2v7o0nBrQFvVrJBYL+aAFI=;
	b=MkLH5U10/w8c0BEvdWwfIjgSb6zSH70+Beo/Jr0PjWZ9SOMDA9vtxKU0VofuV+HEau/F
	 QDMpiRTrlR1+ns++6QU5t+CAxTOzDKBiQcisRnZD+2028Y0YAi5PIV0D0JnxYwnuAgrzL
	 yzVoM5sCa5dwobHNrvMsX/YZJAd0Ey5whiRMEGq2Uthj6/q+4FtCBKFxVLNfk3iJuF7+6
	 FOmPPIa7WfzvB0NxLb4S7fm7z+wtUMknvVQ0g9oNlw+Z2D+8/013wz2zs/A9HlYI8WvNe
	 K4nd00ao82W187Xz0eLV157xPzc0lRrLBiNw2rD/42JA6LQp1E46FMRjIChLSTJ45+w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8C4521F00AF5;
	Tue, 22 Dec 2026 00:26:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797899171;
	bh=8+9iy2C5Z53PsvaZJrrJD2v7o0nBrQFvVrJBYL+aAFI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MxurQxc52VEdDpnkJt1wjDd6L5GJ0RIMMlRmFl1/jbjYa/eCimsMP9TVLvG5qY4pc
	 kvG+cEyHc9bAqUuaw8C2D8Yn1TgCaeE2oqqbpAcTlAjrxEj/PF4ghOBhJfB9yuo0Ql
	 puSH39NvnCSEEo59UyUdAHH40UP9PRbKSuJO9cKCrXUlunBJ972W2gYHkjynO/cynG
	 2pXHTiKGvd8fvl6llk2iQpSJ6ccI+1eBJztJ+NXaNPtt+8oYPNVj9bEfZlQqDvmlZN
	 nHGBowNQZaIFLHieeHV1U62hAxgcuzZxML2UW5CKRntKLGA8f5xosmRckaxSl4LN+Y
	 F/RXg9sEodREA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4ED3056595;
	Tue, 22 Dec 2026 00:25:59 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 01:26:06 +0100
Subject: [PATCH v13 17/22] ntfs: zero a partly initialized cluster before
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
Message-Id: <20261222-b4-ntfs-delalloc-fixes-v13-17-6c1c5ef47a43@proton.me>
References: <20261222-b4-ntfs-delalloc-fixes-v13-0-6c1c5ef47a43@proton.me>
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v13-0-6c1c5ef47a43@proton.me>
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
 bh=FHW4cobek0NZ8JLQ7XPd6euSO2VcqZ4Z91zjmC2GGKs=;
 b=kA0DAAoWcwdpo3piFP8ByyZiAGspw5Ghyn/P5ZraRnoAAVk6RiJpgN7vDnJX1Yz7T/Xmlo4/7
 4h1BAAWCgAdFiEEiP/YVExU9vKmXiqOcwdpo3piFP8FAmspw5EACgkQcwdpo3piFP8ffwD/ShB5
 /8J7tkpzmHlTpI6wVCSKHkesJo95cgjna08mHLoBAKicHPw8BEOmXN6eQ/thHrzZH5F4xmEVPqc
 w9z+P6cII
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
index 83c4303f850..ce81db2549a 100644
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


