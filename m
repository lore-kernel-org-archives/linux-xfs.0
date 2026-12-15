Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797300346;
	b=wvOMKmznlK86iGyAOUQAmxhtz/e7g3ex+7pR96C90TvNtYzdcfwKnZv4gflxbmPxbM7C
	 qUa++22QYDjniPah5d2PA5OMFypONNAJB+HapUDexAyeBlIHW/no8vFnn+LHl8qerIMFR
	 R9ZIre43zGCZCI5WZVecDopO9AsX86PGkB1VTsCQhv4Cy0m7Q7tJcaIVW2BbBLlNqC354
	 GSS+CmUzks+CpRRhg4jBfLStgXZYGMGx81n+2YPmH83RfsqqveBTlkehVFF6fL+zPk1Im
	 PlNk1Ki6dQVF61O+HDSvrhe0RbIx8ic2HHzuL2y5ZxkjGLq2YYtvLDMrW46FOGyte8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797300346;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=S5ld1j/YWIPy8faqAoA2Tv23DBjhKE52x6Lf9sTuic0=;
	b=lWqdk1o6+QNX674hUo1l8O6WMMatRDKbon7NnoMiOIDsYw/SwWT3N7SzXHKiT7sY1wbo
	 qcvgI3KSUgUCKX8OGKIvxUzhPDtu8pihuaFFk4+irxZqXxfXXvEjVZ0e5I/7bdFYA38T9
	 wWX+FlssXqMvArDpBvEjNJUlYq7nftd+wA6w2Ws3plhpT1e/T2wvU4sVxUrnAZNjxNdvF
	 ZaBF3NIb5wFBu8iy5Ql1UbfmqY3xyp8Zh2E4dTlFYcx3jTCfupMSHR7JM0IaFhb8iuI/g
	 JqKuLSH3ltQoi0h+fy7+PAUBELYNVg7YfnWQnQuKe+v9WSSHrnLCYOi34sRI0It3Uag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I9mWDqLD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED73E606A336;
	Tue, 15 Dec 2026 02:05:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I9mWDqLD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797300345;
	b=AW+AmYZIEbMn+hjTo85W7khfQnOmYpPmcbeln2hTMo1Y81wvKJWwq/wKPXAtX3Qc5kmv
	 Ips7odaR2cv+12Mh8ydSlWhKCNcLn9qmK9YJx9OqTp0DaAoGruL2kwr5boTiW6o/Aq+24
	 KkKZVhR8yXDlLcqr8FV6Xb84Nydh8pYkAEybnRCH68VUqnbZszFEcxkI/neyRXIE9jHG0
	 ecbMDmGbYnpC2xlsm6JsR5ihPK+zhdkYDkbe9CSBOmn+suJm5+WYu2qDq/8hzm+u3Pv/z
	 OXkHomr8TcO8wQKKRP3yvBixz9ZhEsxIWpAc0NCZZO+DpCHcob0vtjoiCHUUGpdEMSQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797300345;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=S5ld1j/YWIPy8faqAoA2Tv23DBjhKE52x6Lf9sTuic0=;
	b=m00xUeaOV2hK/q11UY7Jv/IePZbn5QwABg0R+t6a5IAeygOHhXKFcD9+/hXqgDX3GIUs
	 V7Q9nQp+TWqSo5LiMQp2F6GgLPPkofjNS+HiEjlrT8BIp4/KaFoIhfVtBOR0uAoTzNWtS
	 lxPOjo9PAKSQwVOQDN61Lbg4zODIz8Vr0R7HXTL6FDr2GEkcig6LsMy1DaL7VYHEqaBmU
	 jRbJp0wwHg7UJbmPnkDNZIaR9VxN7ej5oeEP3wwfkSR6aNfEgXlD096zCsxcwbpWLRBh8
	 gRQakbSm7EpbQGwN79Qp00d95wWn2YdSyKV2wM5XG7YrZoE1rpGWnPe5Mi3gI9z2Vbw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E8F261F01564;
	Tue, 15 Dec 2026 02:05:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797300345;
	bh=S5ld1j/YWIPy8faqAoA2Tv23DBjhKE52x6Lf9sTuic0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=I9mWDqLD+VwSrBohkNMGEjbx4Lnj3hhsciveeR37htKKTtNYkTItvUSz5+UUB9DVo
	 2Pu8Rg7fbfJ5X9fZh4SLK+tR5G809r6j0UhwXtEQBrPirpSfCjvSCsUPsTLkJZn8Np
	 KBcuFWqoVNxgyYlN34xeOncfSpCbRRLNU3Z8uVJUsttob/JNra6yHHVp/00MF5N7T5
	 8ivB8UdFAFvlQwq9bMvNGTNqdsvE2/Haj6bTgJ0DQfcwpEScrVZj4pnaSux6bGmEcW
	 HOm8tbQEdfLkWYujrFJrINpukVnlYCIS4iFVR3w+RI2CtTxwQ57GpJUxURS7w+GGs4
	 3xZfzAhY/U88g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7503E53EF6;
	Tue, 15 Dec 2026 02:05:44 +0000 (UTC)
From: Christopher Lusk via B4 Relay <devnull+clusk.northecho.dev@kernel.org>
Date: Mon, 14 Dec 2026 21:05:41 -0500
Subject: [PATCH RFC v5 1/4] iomap: add a flags argument to
 iomap_zero_range()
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
Message-Id: <20261214-b4-ext4-eintr-v5-1-8472d845919d@northecho.dev>
References: <20261214-b4-ext4-eintr-v5-0-8472d845919d@northecho.dev>
In-Reply-To: <20261214-b4-ext4-eintr-v5-0-8472d845919d@northecho.dev>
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
 Christopher Lusk <clusk@northecho.dev>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797300343; l=6855;
 i=clusk@northecho.dev; s=20261128; h=from:subject:message-id;
 bh=K0xZpaZC3kdetczixbuwmH5Itf204ylsRiyaYK7ldxE=;
 b=TITGVXQFoCZNimGcFXrwSkksWDad8b1k8iolot4HFt4MI+Oho/TGDOTeZAgOT7cQykMR+SgJb
 55LHzgz8PjZCi363RbPaid1Nk+LXjzmAj5QdcchHcJzfEyjfhUD8D48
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


