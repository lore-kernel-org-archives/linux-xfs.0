Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797841243;
	b=OP92PMg9/Z6jaK1AXPkvqWOBFhbr5K/k+NHlPDHDNVymTkjRf8wXDf1qDt3ZnuXQzzCi
	 zEV34xOaQ9IOsZsbz8vgxvAnYDLcHdnySnyAOm01zs9hMP1blmI8Q+Qx6P7NmZh/W0gIe
	 QFPzO40ZntNaWlVRlV45pC4JK20GV1sg/Bc/pFYyiqHmE9acozB24UA00cC82u0rCZ8vX
	 ZflQ7guWypYmZfoiOhQZEn1CSzBiW078FyJ0r5SWxvTppCVuFUPn4jZPTX3kmbPdctATh
	 2eEq+KPt7JMGPyFf90v6J/iSRIHKVue8XdK8Nf1R3tpjplPPCfD6FVti5FpOZXzWHQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841243;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8+9iy2C5Z53PsvaZJrrJD2v7o0nBrQFvVrJBYL+aAFI=;
	b=dFQRYDXjoijjGx/oQHbSRf4W4dglG16jSv+HK0+977SPBT+IHEEcB1bzWVhvgi0kAggc
	 gdZZcg4T954eNI04BZUfwWs3lh/vBcPXnGgeUpWDHF6wHXGinQ4oF1nvvdUCvb5ZfvlDi
	 a2hzoU42/kO1dx2aIUJgwZY5m2Np+4MSpLk7N3OSDXVY5veDHVbatPCYcEXQPVt2bfGjq
	 HbI/ZGy0DAQn3RMrs2xKliuSsuBvScWMSC/7/k/Z0LIv5pozXStnh5mUF9egr1CZFoq1F
	 V3H8GsbP+xlUCgfedRsW5BunGc7jaPssU6jLoQXjOBX9gkxi6e/sUgurwKQEnHzE9YA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kSp3pfTO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 699BB60A6F75;
	Mon, 21 Dec 2026 08:20:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kSp3pfTO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797841243;
	b=OMqlLP55IR2ECSfsrgjHFAYxt38GCJ7nitq+pr7UbtYkGz0RYeMEGPnMbHF7/U7nGZTU
	 37/wYGMU3MTe5fzWZIyWcfk8V21Js9pkmUEfLyQb7YlBGB6Bvs3jS6JZbNU0Wc0xGd9RA
	 PB5FAP83xjshjG8w89kVMwfOY40eR3uuVFLjdiCXOeUDnSse4weoNI+CEJYAxXflyyIvi
	 t3r8ZXD6pMHao7reATKmbgbBclJlYtPhEVF19FLH2IvK9PD0mXfxAirhYJRmeNx05Yeiv
	 Yw4eDuNUSwf8Yoy37/EsQ9qZjLGFIzt4QPZwDDthHn4WFBU31oM31MSnM70pUL3Jobg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797841243;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8+9iy2C5Z53PsvaZJrrJD2v7o0nBrQFvVrJBYL+aAFI=;
	b=DagOK6+y7dYKJcAtrCItFqw0inCE9uPdUBuQRayzYA8njLiJt95YdKmkw8PpPBt2t4Iw
	 6j1+sCqCrAVnhv69sBjCJcdLxR8/Z8lTYBxd4Ba1nxjwUJppmGJQ8Yov0DXDWabWVJrho
	 D6qP5VbnIGmUqZ6O0cZpJ/+TX46QE9LWOjSp9Fzfv7Tga9/ux1cuPwVMk+RA5zkmNAak3
	 x1kMIXU83HG4FxQl5Bpmz4DsGSR+qa+Eq3iRKvuvIQ9zGImgUPz/5tbIGxW5mdRXA8GDp
	 0p1Ygjzjp7IckpIbbIUFNKQaN/NWN8SWwX+uB5rqbAY+w+jwi4UCtNOkrizj5VkljtQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AD6A51F01541;
	Mon, 21 Dec 2026 08:20:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797841242;
	bh=8+9iy2C5Z53PsvaZJrrJD2v7o0nBrQFvVrJBYL+aAFI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kSp3pfTOWfp019VhykvUJPPx7rPoOHONwpxh4rr9USMNRtgOOmgE5H7Eg5HeIt3x4
	 jfQk5FFYiNW+oaxPwZbMPIXyD5i7uzFfpudTb384oyP74+dylONYm1cSMdE0rnyahl
	 o/AYYwGBN6qaDxGu+03VF1r1wjVbgDO22q5Xqr9zdqel+/8axDb7wF29FKjgF722No
	 xpIrGjnEhserT8qCmXyWjHJe0e2lbi1hSTIazxHkiZ6TmBj+2O2Blo9fGSucyTsKVe
	 Ldub5uS6AX8VLkN92aIzmfzaPQ1A4O1Zc3VLppIzyXjXpeTA6XAY6RVu00QqqD5HTy
	 ZVXvxekBrTEVA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7547B560EB;
	Mon, 21 Dec 2026 08:20:35 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 09:20:43 +0100
Subject: [PATCH v12 17/21] ntfs: zero a partly initialized cluster before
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
Message-Id: <20261221-b4-ntfs-delalloc-fixes-v12-17-a08e6c1855ee@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v12-0-a08e6c1855ee@proton.me>
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v12-0-a08e6c1855ee@proton.me>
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
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyNh77yF7ou/knLiZpbqzH9skqWd7d6/qwfJ74aT5nfn
 3Dvy2ytjlIWBjEuBlkxRZaO/zdCfEK+fVoWp9UHM4eVCWQIAxenAEzEbwnDf7dv17RnfTsTJHVR
 ontiV7n2ebmpfotmKi3m63y9UbB8qRLDP0MJHjuPAD7HVxbr/Zgrbs1u/8nOxGt5O+x7Mud1s7L
 tnAA=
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


