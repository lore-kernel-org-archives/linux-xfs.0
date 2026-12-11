Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797026571;
	b=04EqgT/OP8CbiumJU4bTLYw1IMAFUZRphIfO2rXIcF4rmxU4LeNclJ9aLgt/PnBqI/Ib
	 dvEG3fKQvsA3HlA1OWPQQ69XwkmeGTq2zvEe5xdJmpP9UW3QR+FekUsRGkzFpOoWP4vc5
	 E/Nwumtpg729X7Olaef2ljmJ10AugkZhT59HyMra5An6w5h1i3liXTmMqaUQHZUJsXJYR
	 QRsXKZHbEtd29CZnonfMWUGK0gDeDK6qizrMCV7Iqj0eh5H49a4tXJFA9KO65BpMmwoVv
	 EI8QxFULG5oZsipGA94c/qtzz+MeJKYUS8P0jqZ9MQHezaTHL1epR30T1160T68REsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026571;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=X6Fjm3hZ3BnX9jwk+y9xJ5WrCtmUocJdoWl0GPJvz18=;
	b=nvFM7jIdqEP7z7vL+gC3B4HRI66nhyx8LPv3GOurUDzXQGAeYEgkl7oryxzwbgTzauzD
	 v/cs+0mBPBcrEa3t9XQLyno24l9sAmPYqShq+4Ae1m1qBqkCfuK3ay7VZV//nJrHS4AXF
	 O7Ua+ghPH6jpyZQxudoxECBMPT3UfW0D3EyPitcRnRQOyzc7ikh+jqdIszyOMte9Np6gr
	 Ey63dzx6CnLoRnT8C74r2P5cbtAyQBE0ipIOLw0DRwBuFd3V/z4M3IyUBbY+pQugl0l6k
	 gaVisyzsN9F0PVNWGlHFwQLMuzoyQPekNZtUdzveDMycb0GuRYHQYrYDtpUF8QZ5olQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f6NwvcW4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B491C60A263A;
	Fri, 11 Dec 2026 22:02:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f6NwvcW4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797026571;
	b=sU2iPjAzCHwp64k1+cSq+KTXjI9qJy6iI/7f1LJA6vnrtR6/XeO8sDFQCfQUoM/qxY7M
	 fe196+vZDH5YPnfnTE6akskyhyR192MsTzCTp7AzrMqm5FsTOomWoRS+Z62lKaejqznQ/
	 TRcRBR3zq1Bx6oSu1hgmPsCpQl6i012kSVYDO8pxY8dUWRWsCgJeNXocgh3Q65q/IQYSB
	 XQLJBGe3BQvkwlgnkJB8xRXHX9Ighvn3BCxKvdA85lSeNN2P/d+c3IHD/V+EbNeyipsDe
	 eNOzDWTIeE9BKuntlAoFhOhGSegCUP9Uivs8lDjpU2icj1NeXrSVhQg6Ybgpk2GCT/Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797026571;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=X6Fjm3hZ3BnX9jwk+y9xJ5WrCtmUocJdoWl0GPJvz18=;
	b=bHqXbfyYNN+KgzuHKcca91+lZazGh/w3RCy5CgY9wBc+TelRDajU+M8yOIJgWDWEBas3
	 4GmDYlOzzUVIFy3XT4oY8Vdj43pHIH28JgB/speX9filKDujppyXrNPn9j2Lo3pM95dv9
	 KQZ37p92q3egPWnkTrIZ6cHrZIShFoL3zCeEJMiMwourzYCf7dN2wRYhWD6vBAcvtU7FB
	 NRgp21E+j1plDUvolpunYvTSke/NMX81gpdfHcmwDaDYcC4onb66BZNwOW8VfUSjS402+
	 bw6facN7dsSE6R6ZpbDB+L37qnPl64k+wxsNqxvvhBbK5yH2/WF8LAt3PmeaXLxs+CA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E44811F01568;
	Fri, 11 Dec 2026 22:02:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797026571;
	bh=X6Fjm3hZ3BnX9jwk+y9xJ5WrCtmUocJdoWl0GPJvz18=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=f6NwvcW4MiGXIkjLMZE2sSoZi3BF0UZpcfv2ydgTrd07LRjK2wig10pNXgjck2iAi
	 7ve4YJxSFKGIEdRJX2qQxenft3RTdLMHxfScjLtoYN83TsbqnkDq2jR3Q8YiDN7lUS
	 hFBFfELoGAwdfivKsMz5GgOXSA3n98e6nkm77S1TJSYOYASbxYZmZFe//xQq+JZevz
	 fH1EYkfn+GcLOxWztoMCn7ohSvZAgJrcLERH73VFm27UTRLvgMjrrUMt5GNKOIRjDJ
	 k9jwu4mgjtLBdMHDLHE694UM/D+rtwqJh7MnPRu3mIP7ZZ3dXcR1wHfSOkpzRZBnG0
	 2XKQiJtEABOqw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 78D0652B28;
	Fri, 11 Dec 2026 22:02:48 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Fri, 11 Dec 2026 23:02:56 +0100
Subject: [PATCH v9 17/18] ntfs: zero a partly initialized cluster before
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
Message-Id: <20261211-b4-ntfs-delalloc-fixes-v9-17-989a44664d2d@proton.me>
References: <20261211-b4-ntfs-delalloc-fixes-v9-0-989a44664d2d@proton.me>
In-Reply-To: <20261211-b4-ntfs-delalloc-fixes-v9-0-989a44664d2d@proton.me>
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
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyZYmYrzv6U0z8ef359rWB7j0rJ3pu18o+e99tufdy8s
 TeR0/NTRykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTACay04uRoWv6+meXnnWJB38y
 TIheuV7CtTTlQNKmX88t4jve7Y9qOs/I8CdbTcXqTLsFm09mnnqLkPO1edfs7P+8Ysh53nz5d7U
 QAwA=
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


