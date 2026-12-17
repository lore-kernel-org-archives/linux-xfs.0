Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797514507;
	b=JV6X+eMSkf029nGgilzUxRzXKe8MucPHUKufaWYXxUy73CMTjczrmvPjcqiunhzmlzRe
	 /CY5in5XKlXrBN8qbj62utLjmeHsnyaCvDzVWiHNtgP52dC8wxE74GF353BlNROFU6ifE
	 /gmXp+aGoagkDrYpWPQgnrjtswdGUfj+Iz8et0ZtIsiC0arKo8jQUDK2IhMp0crIJnnaC
	 SFWKJkYPetxRWI0bFnfoGTxas+4nOXOoHel2BZaW8pcUgpN/RA6W8gbKQ6rUf4hsD3p1+
	 FmynjjiCpzJP8SkrEEcuwzcQoETN3OH7Lw2DdpRI4qT9F7HtyaONzAGvPRCOvxLQ3zQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514507;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4PUvMGglw77E8a/QZfvtxdWxlaCy/KEyh1GJ4965Ib8=;
	b=DJ2cw82soLsV4wWvODTgWRdYkVxjJZW8gr8NUWaImZ91Q2mr++BmcV2mog0plWexwfC2
	 QsePIprHb7foHK3ueVzwPedvqCH9oprVrDKxq+JRlBT8XdlG0zlwHGguVQ/g/QoUUQZgV
	 B3tSQX6eX9WYszyZ3RBO+IEocUXxHcYOGSo5ywvTTr/Hnhgq4KrwbICavrpzoMd/LTrUm
	 Mr7Jj4ngpEx/yOGFdg2I0leFua0fDhl96YKf6A3V09XSBA5CU+Afj4WH6YOm8LKZ15UbW
	 fG7oJxcnGrwjAnZrFueO9EUf1vyTorHeNxUVcWKmylFyIDbtzZriD+P+ozK51+q2TiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iSVhmRI+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16C83606A688;
	Thu, 17 Dec 2026 13:35:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iSVhmRI+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797514506;
	b=zEKZoMCUVzj8dDTrqKdFJGy9jkHRXxSkJls/XXLeIE7dwsXwkvoUIPYXhBt7CYRHXFWk
	 qbICT4vjw4/keZyck5P4wFLGMVx/VaNviWf3TdqXR80bckxvakjRmrRNv+gyCZdK6xQaJ
	 V1zJYjNV3vzp+jtTIRD4a2F0s4V5+tyUNHq8vMDXxFYtJDPDC8q/Ybgw5H8q/EiDKKXKB
	 6n6Gdlp42GdrF7xJRqB2cMohLUb0tBEmdrXvIQj+M5TNNgObzyggjgN1YjMNS74oDobuU
	 JYe1/ZqmuerfK9GXLUG4fXaFB7VtTnL3FfJGx8XaSarN29Kdwev6W7Tf4mtUZnaFaFQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514506;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4PUvMGglw77E8a/QZfvtxdWxlaCy/KEyh1GJ4965Ib8=;
	b=eWR+8WMRYY72arnR6F0WqGdKCQQZZWv4AyPR6xTscMhRV3JL4WTOZoiVsmW2OhdehEU1
	 Jt/SFeMMXH0y+AeMcfJQqJUJZHV0SmSEb3cEpIgJaW2KphMqeszMhxRAWRapENkbB1H8s
	 gJ9V+QoKEL13xzo6urR3QYBcVVmihTaCC1MvJYuucmTBasdI2vQWtBdQHkDD1+OF5MTMZ
	 g8Yto0sw6gABlReXTin1OVco2xIhW1Z6Jt+0pzdnnnyvGbcqazrGC2D/91KeAT/xeEE0y
	 tDq0inTWPJDdZAVpELp096aoPlXjs5Rs1Re+XvOo17j/4ND2ada3XgKI0ANLKOpyY/A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5D5FC1F01565;
	Thu, 17 Dec 2026 13:35:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514506;
	bh=4PUvMGglw77E8a/QZfvtxdWxlaCy/KEyh1GJ4965Ib8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iSVhmRI+ii3q0z6hIGib1hU0DF6hwpz2k+LqkqoUsVGLvSw4gO41BmQ6b7kZeKLlk
	 a5Ce0425cyAKeeTfOsL98VdLmFr9buveTOfnoh5SAzMk0+gPYoXi37KV2G9ZxPKW5d
	 j7O3IF5TxZt8vSeMjxLl/5isWJqtbWpG1bXu/M597F6GFBX947qYv72v0i4xDqWC6y
	 CfIq9fuKExDc32VHZUJCllXu+5UEMZ5IkQ7E3wgcghj8GKE3sLtsCG/sbpRo7RCt0A
	 FOkhZ6NobsFLWgY/QKiWPU6bW1lIglTQugSDkSN5hJYKhkgLiyRoHMUVYVetCOZyzn
	 eLsHDAjoB+Ukw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DA35D54CC2;
	Thu, 17 Dec 2026 13:35:04 +0000 (UTC)
From: Christopher Lusk via B4 Relay <devnull+clusk.northecho.dev@kernel.org>
Date: Thu, 17 Dec 2026 08:34:55 -0500
Subject: [PATCH v6 1/4] iomap: add a flags argument to iomap_zero_range()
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
Message-Id: <20261217-b4-ext4-eintr-v6-1-f54730d2cbb5@northecho.dev>
References: <20261217-b4-ext4-eintr-v6-0-f54730d2cbb5@northecho.dev>
In-Reply-To: <20261217-b4-ext4-eintr-v6-0-f54730d2cbb5@northecho.dev>
To: Christian Brauner <brauner@kernel.org>, Theodore Ts'o <tytso@mit.edu>, 
 Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Christoph Hellwig <hch@infradead.org>, Michal Hocko <mhocko@suse.com>, 
 Andreas Dilger <adilger.kernel@dilger.ca>, 
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
 Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Zhang Yi <yi.zhang@huawei.com>, Carlos Maiolino <cem@kernel.org>, 
 Andreas Gruenbacher <agruenba@redhat.com>, 
 Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, 
 Zhan Xusheng <zhanxusheng1024@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
 linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
 linux-doc@vger.kernel.org, gfs2@lists.linux.dev, ntfs3@lists.linux.dev, 
 ntfs@lists.linux.dev, exfat@lists.linux.dev, 
 Christopher Lusk <clusk@northecho.dev>, Christoph Hellwig <hch@lst.de>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797514504; l=6900;
 i=clusk@northecho.dev; s=20261128; h=from:subject:message-id;
 bh=gqhbR80Cgw2PeioFAyO5yzHzyskPUAlhzkSqksfhxJ4=;
 b=Pry4eFu/0vwA5vHVHujvR8w122Zj81+9B9IW9X9Fgw8JLAUQ3wKz1rRETsscIN97oKDlJRUH2
 bKoMmhylsYCA1rQHe4fLdTj5Hps9Rqnff+j2lWqC2SEQJvFnmeptnhU
X-Developer-Key: i=clusk@northecho.dev; a=ed25519;
 pk=ZM3GLuxrIQN40dt+s1cLwHjpuFeiMfiEYnQ/qyYhVGo=
X-Endpoint-Received: by B4 Relay for clusk@northecho.dev/20261128 with
 auth_id=1681
X-Original-From: Christopher Lusk <clusk@northecho.dev>
Reply-To: clusk@northecho.dev
Content-Transfer-Encoding: 7bit

From: Christopher Lusk <clusk@northecho.dev>

Add a flags argument that is ORed into the iter flags. All callers pass
0, and any other value is rejected for now.

No functional change.

Suggested-by: Christoph Hellwig <hch@infradead.org>
Signed-off-by: Christopher Lusk <clusk@northecho.dev>
Reviewed-by: Christoph Hellwig <hch@lst.de>
---
 fs/ext4/inode.c        |  2 +-
 fs/gfs2/bmap.c         |  2 +-
 fs/iomap/buffered-io.c | 10 +++++++---
 fs/ntfs/file.c         |  4 ++--
 fs/ntfs/inode.c        |  2 +-
 fs/ntfs/iomap.c        |  2 +-
 fs/ntfs3/file.c        |  7 ++++---
 fs/xfs/xfs_iomap.c     |  2 +-
 include/linux/iomap.h  |  3 ++-
 9 files changed, 20 insertions(+), 14 deletions(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 07a62d8569d3..109eebfe87d3 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -4906,7 +4906,7 @@ static int ext4_block_iomap_zero_range(struct inode *inode, loff_t from,
 
 	ret = iomap_zero_range(inode, from, length, did_zero,
 			       ext4_iomap_zero_next, &ext4_iomap_write_ops,
-			       NULL);
+			       NULL, 0);
 	if (ret)
 		return ret;
 
diff --git a/fs/gfs2/bmap.c b/fs/gfs2/bmap.c
index 09884f698d91..b233e6eb3745 100644
--- a/fs/gfs2/bmap.c
+++ b/fs/gfs2/bmap.c
@@ -1321,7 +1321,7 @@ static int gfs2_block_zero_range(struct inode *inode, loff_t from, loff_t length
 		return 0;
 	length = min(length, inode->i_size - from);
 	return iomap_zero_range(inode, from, length, NULL, gfs2_iomap_next,
-			&gfs2_iomap_write_ops, NULL);
+			&gfs2_iomap_write_ops, NULL, 0);
 }
 
 int gfs2_clear_beyond_eof(struct inode *inode, loff_t end)
diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
index 25915c0f5e1c..06d64417b18c 100644
--- a/fs/iomap/buffered-io.c
+++ b/fs/iomap/buffered-io.c
@@ -1770,14 +1770,15 @@ EXPORT_SYMBOL_GPL(iomap_fill_dirty_folios);
 int
 iomap_zero_range(struct inode *inode, loff_t pos, loff_t len, bool *did_zero,
 		iomap_iter_next_fn next,
-		const struct iomap_write_ops *write_ops, void *private)
+		const struct iomap_write_ops *write_ops, void *private,
+		unsigned int flags)
 {
 	struct folio_batch fbatch;
 	struct iomap_iter iter = {
 		.inode		= inode,
 		.pos		= pos,
 		.len		= len,
-		.flags		= IOMAP_ZERO,
+		.flags		= IOMAP_ZERO | flags,
 		.private	= private,
 		.fbatch		= &fbatch,
 	};
@@ -1785,6 +1786,9 @@ iomap_zero_range(struct inode *inode, loff_t pos, loff_t len, bool *did_zero,
 	int ret;
 	bool range_dirty;
 
+	if (WARN_ON_ONCE(flags))
+		return -EINVAL;
+
 	folio_batch_init(&fbatch);
 
 	/*
@@ -1830,7 +1834,7 @@ iomap_truncate_page(struct inode *inode, loff_t pos, bool *did_zero,
 	if (!off)
 		return 0;
 	return iomap_zero_range(inode, pos, blocksize - off, did_zero, next,
-			write_ops, private);
+			write_ops, private, 0);
 }
 EXPORT_SYMBOL_GPL(iomap_truncate_page);
 
diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 1861d0f07fef..7f7f4ca8ac52 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -1323,7 +1323,7 @@ static int ntfs_punch_hole(struct ntfs_inode *ni, int mode, loff_t offset,
 				   end_offset);
 			err = iomap_zero_range(vi, offset, to - offset,
 					       NULL, ntfs_seek_iomap_next,
-					       &ntfs_iomap_folio_ops, NULL);
+					       &ntfs_iomap_folio_ops, NULL, 0);
 			if (err < 0)
 				goto out;
 		}
@@ -1339,7 +1339,7 @@ static int ntfs_punch_hole(struct ntfs_inode *ni, int mode, loff_t offset,
 		if (from < ni->initialized_size) {
 			err = iomap_zero_range(vi, from, end_offset - from,
 					       NULL, ntfs_seek_iomap_next,
-					       &ntfs_iomap_folio_ops, NULL);
+					       &ntfs_iomap_folio_ops, NULL, 0);
 			if (err < 0)
 				goto out;
 		}
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index b799e6668a69..6a12ea170280 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -2597,7 +2597,7 @@ static int __ntfs_extend_initialized_size(struct inode *vi,
 			err = iomap_zero_range(vi, old_init_size,
 					       offset - old_init_size,
 					       NULL, ntfs_seek_iomap_next,
-					       &ntfs_iomap_folio_ops, NULL);
+					       &ntfs_iomap_folio_ops, NULL, 0);
 			if (err)
 				goto out;
 		}
diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
index b459d3e6e5fa..8b4941c10339 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -368,7 +368,7 @@ static int ntfs_zero_range(struct inode *inode, loff_t offset, loff_t length)
 				NULL,
 				ntfs_zero_read_iomap_next,
 				&ntfs_zero_iomap_folio_ops,
-				NULL);
+				NULL, 0);
 }
 
 static int ntfs_write_simple_iomap_begin_non_resident(struct inode *inode, loff_t offset,
diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index 6c84a3e1c7fe..91c7ebd40378 100644
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -319,7 +319,8 @@ static int ntfs_extend_initialized_size(struct file *file,
 	}
 
 	err = iomap_zero_range(inode, valid, new_valid - valid, NULL,
-			       ntfs_iomap_next, &ntfs_iomap_folio_ops, NULL);
+			       ntfs_iomap_next, &ntfs_iomap_folio_ops, NULL,
+			       0);
 	if (err) {
 		ni->i_valid = valid;
 		ntfs_inode_warn(inode,
@@ -559,7 +560,7 @@ static long ntfs_fallocate(struct file *file, int mode, loff_t vbo, loff_t len)
 		if (tmp > from) {
 			err = iomap_zero_range(inode, from, tmp - from, NULL,
 					       ntfs_iomap_next,
-					       &ntfs_iomap_folio_ops, NULL);
+					       &ntfs_iomap_folio_ops, NULL, 0);
 			if (err)
 				goto out;
 		}
@@ -577,7 +578,7 @@ static long ntfs_fallocate(struct file *file, int mode, loff_t vbo, loff_t len)
 		if (vbo < end_a && end_a < end) {
 			err = iomap_zero_range(inode, end_a, end - end_a, NULL,
 					       ntfs_iomap_next,
-					       &ntfs_iomap_folio_ops, NULL);
+					       &ntfs_iomap_folio_ops, NULL, 0);
 			if (err)
 				goto out;
 		}
diff --git a/fs/xfs/xfs_iomap.c b/fs/xfs/xfs_iomap.c
index 50eae7ff6145..5e334cb6df18 100644
--- a/fs/xfs/xfs_iomap.c
+++ b/fs/xfs/xfs_iomap.c
@@ -2392,7 +2392,7 @@ xfs_zero_range(
 				      xfs_dax_write_iomap_next);
 	return iomap_zero_range(inode, pos, len, did_zero,
 			xfs_buffered_write_iomap_next, &xfs_iomap_write_ops,
-			ac);
+			ac, 0);
 }
 
 int
diff --git a/include/linux/iomap.h b/include/linux/iomap.h
index 78a1b7603a4f..6d1146890911 100644
--- a/include/linux/iomap.h
+++ b/include/linux/iomap.h
@@ -453,7 +453,8 @@ unsigned int iomap_fill_dirty_folios(struct iomap_iter *iter, loff_t *start,
 		loff_t end, unsigned int *iomap_flags);
 int iomap_zero_range(struct inode *inode, loff_t pos, loff_t len,
 		bool *did_zero, iomap_iter_next_fn next,
-		const struct iomap_write_ops *write_ops, void *private);
+		const struct iomap_write_ops *write_ops, void *private,
+		unsigned int flags);
 int iomap_truncate_page(struct inode *inode, loff_t pos, bool *did_zero,
 		iomap_iter_next_fn next,
 		const struct iomap_write_ops *write_ops, void *private);

-- 
2.56.1


