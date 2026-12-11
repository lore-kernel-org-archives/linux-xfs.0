Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796978105;
	b=DzC/8Hjmc0IjnkFzC5rZQz/0y1oTSqK4u//IRTt+Y8nkwsmfULrjeTe//tjJOeUIhhBG
	 GEqHQcK0T5jFDYyIa1BVnh9mIqLmVz/Lz0d5coPVcKW8L2rlrsI/aGr65py6MTgoW6XPR
	 hEvEySAfd0+FuCDlKSaYNO/pwy0Ra2ZANMlKhm43bMkWAtEqW6mhgZbrELSQtk/kAvJir
	 pIZXtz6Lj+ssHC94QWFFBJeRZzBJ0j9ZD7zNVMSHc89a9q4hCmS8cSxETlLfbnJ7QSsmG
	 IEmdeHM5v3F4/vjPZzHkr1vnx73N4ECSBvtgHdy6ZF/DUVHouR4CpRPJwTvgh2aps+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978105;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=o/H7b01HV47OW+HplgvWt5swVeWmz51lpMeVSmfqMv4=;
	b=SV/sFlvGW15EB88IQorqoni1JMGscsvm+13G4PHplINQYvNz7DWVXD2hRQ3DpFMHdvyZ
	 y2R5cuQcbSpjoTWPpYWcIO8cXVRJu0PA5TeuUfQEwHmJP0Vb71R74lXV8EiwI5qgFEghg
	 MfQkJ0RvX2lH0rTgfg6rmjWfKKEik265mIxMghbpVzkV05pXwsBLDt43KbzJknX64oEXu
	 RkOatK/ZKVly2x2mBj/d5xUnqM+IJdfJ7jBVZwBJO7OPvxwjYqq+IL3gDK81ScnvbQ/eR
	 duOMhECNHaazwZOhmkqq9sV4IU37T/gtEME66BWst4iB8l14AYt6YEMkK6VP96YcXJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cIBAIA0q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54123606A693;
	Fri, 11 Dec 2026 08:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cIBAIA0q
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796978105;
	b=21aAE/4sG4TSzeedE5zypgNpSTCI8+42+qrpqbTtnzCUD00SGyzl3iJBs31bUybO87td
	 /Bu36gSdCmbgDAbV5JvDFsTaE7qgFD3JOo5QvHCFo5uhUBqvRhJ3BGwBocnSUIWlBwo2b
	 +0YVajS9JaPXF/WaEjXCXn3gxNeKY02aBf3beF4d8+GPUrpADNkCrICw7p7szE1pAecX1
	 INDoaiHcltb5A8XNVW8KsxO0BLCxzQsPrQqwpumyNyhPD7Za/64MiOzy7J8kQowWfcER+
	 xpumfG9LO8tzKCMuMUnxGciPGPY2/u6y28WBPEtavLmaSaK0f7sdnkGYkbT4iCKd16w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796978105;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=o/H7b01HV47OW+HplgvWt5swVeWmz51lpMeVSmfqMv4=;
	b=pmZnnrN/B839hhW7aoFOvXCEUN98/f0oUbP09E70GWCi2Cn7ZPfxXmffGo628XzU3NjJ
	 2Y4O1wVOixqj8V4OUfdjScEJSjheE9t6bejVhjm1z8O8SQYrUcIjGR6qcrzFA+FlOZ4sa
	 B33dbbcM/uFS2T3sBNBcKiPCpCberPtPfA7+RO1vybypWO8ZFTiwt8545M7xUCzapIfxt
	 4IjZqj5CyLWw5cn8MutnmLFnX3WQaqPt0WTdQjO0Z40gfQzh3NES+RJ1jzP+Rg5PqplG2
	 uANY4/GoAJXQcPzG8smBLHd4I4IRWk3j6jER0eNwdn8VO9a1kJ4e/iP03Zgs+GDnTgA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 31C491F00A10;
	Fri, 11 Dec 2026 08:35:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796978105;
	bh=o/H7b01HV47OW+HplgvWt5swVeWmz51lpMeVSmfqMv4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cIBAIA0q5xRTvwb7by/vGmFOlAA0u7f+jkP/b765wj1zlaaf2b0Q3g/K5l5rK+TWv
	 skP3GZ+Ho+z/S8zvt9iP1L6gbCgoZ6UTirXllSOn+c6lE0EatlufowypRV3FQkfAU+
	 CPR0P7D663anM6jNwJT8kUdzK+RrpKg7gYgdA0jcGFjz+8g3WsuZ5GUBHwQvVnO+Ru
	 yAwXwyWCtUT8Q0v36OB/qrV/uVgtODxf1ciDc+JeHEUqzDQnRnklSzZU23m31qHtxz
	 xO1Eq2ANqigR3mgytDN8KvVuCtmZz86gFQMjBNg+ULvPJHxmJ+dhBp9ABKRXmDfnke
	 1DwQH7me4JR9A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7591952726;
	Fri, 11 Dec 2026 08:34:58 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Fri, 11 Dec 2026 09:35:06 +0100
Subject: [PATCH v8 17/18] ntfs: zero a partly initialized cluster before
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
Message-Id: <20261211-b4-ntfs-delalloc-fixes-v8-17-41e2bcd7b099@proton.me>
References: <20261211-b4-ntfs-delalloc-fixes-v8-0-41e2bcd7b099@proton.me>
In-Reply-To: <20261211-b4-ntfs-delalloc-fixes-v8-0-41e2bcd7b099@proton.me>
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
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzprWvO7DrJuWOX9aE7/kYCK7P0tSqepTkbfjrJfSZKR
 Dgsyut1RykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTACZSfIThf9zDz59q+RznG7lO
 3lKzwH5poYTLhAy7gPOP9ao2ZM+pk2ZkuJK67lHDvPzfTz64Gc3Z+Y654mFp3PqyFl2+qccERWs
 WcgIA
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


