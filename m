Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797836613;
	b=gdq4MDXxkz8Lo+S+9vZ4H/ewwzPTKb40ygkoeQciQXHunpbjyxIfC69PjBjX/ygkb+f+
	 iG9c70KHQd4mKily6YMVN2nflR+lqemS45mNUWJpjbNSd4pc9s84PKsYKOCAorva/OtRd
	 HzfjR5wBkRgC2gOsOj7TpSWvwim1FhZSbaOXlsgrq6gHdKulUjcwVg/rzuAqy+PBcGrod
	 ktFK7pJ5XLu3WbI/UPwwu707MbZTiVxRyKc/Yz8SJWUiDIeHmAVnyQ4/HCyTytV8/9BCQ
	 ep7d6hN+8PJBF/YyNadS99KpGu/5g5iu6iHxwaQfJpdNcU9kez0a2b0muuuS9npizSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836613;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8+9iy2C5Z53PsvaZJrrJD2v7o0nBrQFvVrJBYL+aAFI=;
	b=u76Q/yJ9xTwCf2c9GBqcdTIy6X5pxTjTaP0wsU5/GVSeJzyseWrk7/F65LKJkueEvXZ7
	 nq81APcnY5r8pwDys6IwjsZVGc46s9lZDRcXPv30TowJ99Uqy2zeYSQRfhiPDks0IVqsJ
	 J2T4UdfjHp0qlzh+DR5M7Tw7gE18g7mWd8snKhRbH21uINPE3YA/T39hFhS0asmzDBHhG
	 n4N5N9zR7KPX8sjM5KuCNzy/wypbqHnZaaylgG0LR9Rk9GS/CTLOEUF6xYLmJu35wFAjx
	 ZqzIv10zAEbOqQ8scnmu1VV6dxT1aRcSrIck5QOQvWMLhvb1bb0778+JM0GvRTXqOyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kO10pvAq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4210960A5BC1;
	Mon, 21 Dec 2026 07:03:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kO10pvAq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797836613;
	b=DgOf+DwTKUskCjAYrl7et8WYZ7aJvyD+4q+a+5rIXc3eUlTgMJI3tRltcmD9JBpTXwbn
	 R0TBBtdrr4r5w1QT5xMrO9v49b9OzPsYaiz78wRCZF76hPm5rjq+gNL6VaqqxOitLmpn0
	 Cz7HXhwaOZtg+Fi7wxoS31vqEkDWKdt1XiyfTgxE93Y84kpPNV7Pb9HWakr87OrqfPv78
	 jWqHK3uS00b93HNWwRz80inbftXQDAO5JDxUzVni59sMTWWtas+ePru/NYhkXaGIIRMjF
	 2l6aokoS7B3afW+bcO0Fug/xTCgQ+2c6qk9aT3Afy7B/KkNv1bP7R4c7zSLAkbKGyog==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797836613;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8+9iy2C5Z53PsvaZJrrJD2v7o0nBrQFvVrJBYL+aAFI=;
	b=hKF4lL5SwP3hl/hQWdb0LcTfN/96uTLpT/oT3wsp7UX57TOemK31RFlCv0b5rgRNYnFU
	 UHHf3j+0DbonqU5eNFApZ1y0R9Z2dPNyjtsgjdJjx61TG33W+uByizLhA9iSaOQ0qrQbI
	 SbA73QOpAylGIILUnRGZ/03FURcCS+eaKneXKCsl2WEaFCGDYNjwtN5wCK1332aojIIzk
	 Bi9bP+IXOYav2RZkbBvh6t2S+MFSIjBbgDKZsRHbT2ss+wgqsFZglPQJBilujie2oKIpk
	 dZKjL6v+mQ8ZP6gkSsyq0FnPhGxEVJoZcK/DwBPWNGmJPZRmsCLfcf5HijgniDjkZfw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AFC231F00AF1;
	Mon, 21 Dec 2026 07:03:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797836613;
	bh=8+9iy2C5Z53PsvaZJrrJD2v7o0nBrQFvVrJBYL+aAFI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kO10pvAqmqPq56teLEnHaOIlP/2XPJ/9TuOf5mPygvlrZqfjW2CzguhltXUmwQomw
	 DSAsMPG18A7KbJ+jJurrf2DHsHefN0Yue5g3hKkU39sVdecFLlnzfFxZMm890DpX5x
	 XrllcQSSYTqNQabg9OPLa92/xe4mmS9MT96C5Xm+Gbr42AwPOmQtFn+K+lys2kWmBO
	 YG3iVfRQluBgz5Be/aqVkMP+GbvlModXU1DUorVHZss6pNbLW2C9vNSPQ3AdUQjWJ9
	 iIG9OY1aW6O3aPmQIdeI4zPhR4iabw6G1cnwE2JW4NvVwYy6iSEIpKWkislg1XEDJq
	 jOlFEgF64I88A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 713B655FC1;
	Mon, 21 Dec 2026 07:03:26 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 08:03:34 +0100
Subject: [PATCH v11 17/20] ntfs: zero a partly initialized cluster before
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
Message-Id: <20261221-b4-ntfs-delalloc-fixes-v11-17-b474fb252ff4@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v11-0-b474fb252ff4@proton.me>
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v11-0-b474fb252ff4@proton.me>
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
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN8xa/JIsYSrK2X7EpvlB9LeCmlGCcmmJdxmrfOS/73
 ZYXCnV1lLIwiHExyIopsnT8vxHiE/Lt07I4rT6YOaxMIEMYuDgFYCI/FjAyPJ+x9JTFSvNyj0Vf
 XpyZt/1I+tnCLXGTis7v2/OBd03axqMMfyU573XPdtFUOd7fHlu7tPj6VN1XR+3Y5t2O/7r0aVD
 cKmYA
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


