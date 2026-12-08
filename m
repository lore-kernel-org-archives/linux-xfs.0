Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796756534;
	b=z+fQUhX4+aZKFONdtmVuvw1jkpgZDoJ83QIkrhMFYmxoK7IU7Om9Iv0P6BqZxOypZhAB
	 8GotaxYuiSliRB2Y6aknCA07A41hgeACHyugxxQ72KbU4AUyAMztnPrHRKfAeKt6C7mCe
	 rSjbrtzunJnWT7tQtkrFjPD18X6Ql8q/aqhpP3E4suVe6FZGSGrbGITTrjOxdWKKe/g78
	 Dq8uC+vU3NlklXUWHzDUIYyKHZ40jAnZSIkD/UlOTzOS2FEgbnOQz07idCuTR++YVG0wx
	 b4d7LLV+r2/fCDBUnltuQ0ke8BsYBYd3fVed0L0Z/FCIIr5kCIUYvqFvINpeR1TrAJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756534;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=o/H7b01HV47OW+HplgvWt5swVeWmz51lpMeVSmfqMv4=;
	b=Hpb+/IomBhv5VOeB2uajU4w4tDD0AQjnabWpJbZXimZcvvE/yB7Tt6siTC2yaxLcMtNm
	 zJvdbb6kPWY+Bp+XOZ7YvbPUS77vxnyVLeiBkPHum5dQVdbtxhxvQbjoI6DuJaA31NijA
	 9Sn+jauThbHrFYOkewZbgE5PLnCt4U1S622+Vry9ldCDEcuj3udBQmXZwHxhiG/R+XyUK
	 kGqqfY/E77CdOXq9ak6l9p1wfSnaGCQk1IFFRU1qSuW7mx+TA/p+xwFTJ9m7iU5R0xngR
	 ejPTFwxc2zEDNKxNU6GW7O6mM1zs89KZc0geS2r4ryMt2hbqPgwVuqWCnx04kTypMMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mVPkO+fj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1EB860A3825;
	Tue,  8 Dec 2026 19:02:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mVPkO+fj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796756533;
	b=aKG/qUV7fgmUzbni0C/Ps/BJtTqQPgeWwS573ELYZl4zXvyNZCvyKA5asoajKV5DbOp6
	 oFhXSxJZn0EC72iM+HAIT1IRtCMoumaVRIkhk5S50WkQznsOhbLmzuEmQRbp0Kq3/GsVS
	 TSKoasARkLp8+gVyJ3W1TkvTyITiWudEysemGg01XX8Hg2wFI+g4cE9FgBkvLzOUu03d0
	 JnhgZEB8Ta9QvdSPMzfQGl1JhXxLhknnZzX4auinF7wCsEti6ZASek+dyyw7H6Gx0By15
	 MEaXCxJhMDG4Yy53ZaZyM1mmJ7xB+oIvU4o8xMEIzoJ6P2xhjUIEONnqRtImd2uYgDg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796756533;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=o/H7b01HV47OW+HplgvWt5swVeWmz51lpMeVSmfqMv4=;
	b=EkEb3mocJx+X450g1Yn/n/jB2f2eTT6c6NN3zAasUcBTV/6MV3l31PRlF1FPi96X7HDC
	 Oip7Iz2IwgfQIyyzEmXxw18YbMWeMZs3K1DmG2YoJgSnN+kPA/7diYcdGnUgHvMu+Xs3n
	 3UJxoA9oflliGp6J0C9dj3oFcy9Umx/HumPsTtpe6GUSg8zyMbbVAIE+YlJ0DwRRWyt/J
	 QiDATSpw/vMHInVKnOQFFD6kK6Krugmdb1JAkEDUb+x2MF/EWV3lorA3VBxWgwcUxZTTE
	 u0DjeVidxkuRypWfDpizTo788A/ECQFBamjgADOibqIDNUT3RqkbSTH0svklJhICPZw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2048E1F00A14;
	Tue,  8 Dec 2026 19:02:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756533;
	bh=o/H7b01HV47OW+HplgvWt5swVeWmz51lpMeVSmfqMv4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mVPkO+fjr5nb6Vkk0zRheNdDNIzHD87rGTN6ZDpvGjR3O5CHFDj/MarVARQV+2BRU
	 UGu2GMec/Keb+bBsPvvJgDpx9HbnqZQY4PqAzu/JtaEMr2ofh5q1ku/fA3BLsYc6ZU
	 VWAih33uBE5vK9S331AVG1cZ7uoTT05We3XJALwq/kb0TabFr/NMYnw/MkhYcq7YGv
	 i/2HDfPc64UW3i3pAJDkDcjBA51A9HrPohMuG/Mkcij9DTzsCgLKVy3LD2M9XWcTFa
	 ftMc8z6d1ONxl9AfuZYDpZHGdAQFmRT4hBsM+sJU+qmmZZzUfxbfkDlzl7pAdEPjXZ
	 Esm13zkqce85A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4B770514F1;
	Tue,  8 Dec 2026 19:02:10 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 08 Dec 2026 20:02:19 +0100
Subject: [PATCH v7 17/17] ntfs: zero a partly initialized cluster before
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
Message-Id: <20261208-b4-ntfs-delalloc-fixes-v7-17-10746df5a0fa@proton.me>
References: <20261208-b4-ntfs-delalloc-fixes-v7-0-10746df5a0fa@proton.me>
In-Reply-To: <20261208-b4-ntfs-delalloc-fixes-v7-0-10746df5a0fa@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3214;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=c+TAFkXiliTh5fJ6wd+1sv5KnZgIxP6V2EeKuhFUQ9Y=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyJEN3UZ8//tQiGSPqXZ+X4/Dc4m2642VNLOJ31QFfOj
 n+Me0Q7SlkYxLgYZMUUWTr+3wjxCfn2aVmcVh/MHFYmkCEMXJwCMBHpDQz/jBv57LWXTNhxvkH+
 3wl/jznWyY8bXyd9Mm3dGvhry9IFdgx/ZTetOrP25YSA/qAC3pkla7NZdJ69nH/wtPqextDu3Ow
 mFgA=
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
index 5dabe2854bf..30507907032 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -2609,7 +2609,7 @@ static int __ntfs_extend_initialized_size(struct inode *vi,
 {
 	struct ntfs_inode *ni = NTFS_I(vi);
 	struct ntfs_inode *mrec_ni = ntfs_base_inode(ni);
-	loff_t old_init_size, clear_size;
+	loff_t old_init_size, clear_size, zero_end;
 	unsigned long flags;
 	int err = 0;
 
@@ -2637,9 +2637,19 @@ static int __ntfs_extend_initialized_size(struct inode *vi,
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


