Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144127;
	b=RYJ/6d2yhlnSALiT2oRkUewHy9mqdh93lRRWaARs3+G5bApM75p9ByP73ur5t7s7pJF5
	 WqbPk1scIdeQxGeHIuFIsZ4izKRJ4jOaL6DovcetNnfZ5LBDY6DbRRD+XbpkIGJ6K6DPq
	 KSFBHa8D55fC1lzJfMrHRkyFnRvUz7gRqSEpLvS/BZoic96BmrsvExhduA0zSs2dI9uwa
	 +R4zmEv9PAJgc5u9+mssE2NqMQ0tX956dtDcuF4qwtJYVfsBYrsfa6akbMOeHFtIAQTlx
	 8WOjufZdYzbG3EbzFq4cFNOzbaOuc91IgfXh9LBSXqoEJ53ijEIxrrYZmWUhigsBeLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144127;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:cpgsPolicy:
	 X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=sZpm6y4QhMdxX9E58sfZmJGtaGD4hs9isEA0xc3/MDI=;
	b=D8Lh13KlOble9xMOHmpp/js1zle4FSFpqJTaGfHlnmepBc/vcmaE0KerD93VIowqtu9q
	 paSuEj+0if4rwsdRGZKv6LZZEyrPxP+skvfNlI3N6robo1x1/mJVzEoieIi4H8NJtNJjM
	 X6rPdwrxAGC9BuS7svQshfcasAFJP3xeAlMg0s0DBLIJJgU6proy+I60HYhYTZfahTZFo
	 tYGjg1wXkhADoTc8mNcLipQYQcC23TgVaKVpqTOLblrwLEqMDSc4c0pP+aJlpAQiE2xRN
	 mRqTzRpJGNMJB6kWvePTcDF8LbwUNT4jVViWfCt8AMfl2TxMGod+wqU7/RYGYQ0dSAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=r3wEAJbG;
	arc=none smtp.remote-ip=203.254.224.34
Received: from mailout4.samsung.com (mailout4.samsung.com [203.254.224.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC30E606A68F;
	Tue,  1 Dec 2026 16:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC30E606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=r3wEAJbG
Received: from epcas5p2.samsung.com (unknown [182.195.41.40])
	by mailout4.samsung.com (KnoxPortal) with ESMTP id 20261201165524epoutp04631ac9715a3bdc95721d315a073cefa6~tL5CYlxi12520125201epoutp04k;
	Tue,  1 Dec 2026 16:55:24 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com 20261201165524epoutp04631ac9715a3bdc95721d315a073cefa6~tL5CYlxi12520125201epoutp04k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796144124;
	bh=sZpm6y4QhMdxX9E58sfZmJGtaGD4hs9isEA0xc3/MDI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=r3wEAJbG4skXiRKCTrCfSeCuvjY1WfK6d/x3+vEiN2Ap+oV9rr6BaeoiSiGVHfY2O
	 u9CYW5l0CT0TuEaeIYlwg+hjtWhDbKmdPlah6iZkQWza3cRwcksa9g+1KyrLeNOxnA
	 qa2UmadUnGPgLSRvLeXYfrJduoortU1ez2vvq66U=
Received: from epsnrtp02.localdomain (unknown [182.195.42.154]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPS id
	20261201165523epcas5p1af0c24ed76e1c5683fbde21487160bf2~tL5B0fifU2536225362epcas5p1T;
	Tue,  1 Dec 2026 16:55:23 +0000 (GMT)
Received: from epcas5p2.samsung.com (unknown [182.195.38.92]) by
	epsnrtp02.localdomain (Postfix) with ESMTP id 4jf6T715PVz2SSKY; Tue,  1 Dec
	2026 16:55:23 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPA id
	20261201160345epcas5p39334498d8a77a3defc4a12ab8962d49a~tLL8ShxYy0377203772epcas5p32;
	Tue,  1 Dec 2026 16:03:45 +0000 (GMT)
Received: from green245.samsungds.net (unknown [107.99.41.245]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261201160340epsmtip124f7cc41561b707a4ab9b1f788c7e590~tLL37B0q50877208772epsmtip1f;
	Tue,  1 Dec 2026 16:03:40 +0000 (GMT)
From: Nitesh Shetty <nj.shetty@samsung.com>
To: Christian Brauner <brauner@kernel.org>, "Darrick J. Wong"
	<djwong@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
	<skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, Jens
	Axboe <axboe@kernel.dk>, Sumit Semwal <sumit.semwal@linaro.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>, Dan Williams
	<djbw@kernel.org>, Matthew Wilcox <willy@infradead.org>, Jan Kara
	<jack@suse.cz>, Alexander Viro <viro@zeniv.linux.org.uk>, "Theodore Ts'o"
	<tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li
	<libaokun@linux.alibaba.com>, Ojaswin Mujoo <ojaswin@linux.ibm.com>, "Ritesh
 Harjani (IBM)" <ritesh.list@gmail.com>, Zhang Yi <yi.zhang@huawei.com>,
	Carlos Maiolino <cem@kernel.org>, Pavel Begunkov <asml.silence@gmail.com>
Cc: gost.dev@samsung.com, nitheshshetty@gmail.com, Mengmeng Zhao
	<zhaomengmeng@kylinos.cn>, Li Wang <liwang@kylinos.cn>, Anuj Gupta
	<anuj20.g@samsung.com>, Nitesh Shetty <nj.shetty@samsung.com>,
	linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org, linux-media@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org,
	nvdimm@lists.linux.dev, linux-ext4@vger.kernel.org, io-uring@vger.kernel.org
Subject: [RFC PATCH v3 13/13] ext4: support dma-buf registered buffers for
 direct I/O
Date: Tue,  1 Dec 2026 21:29:33 +0530
Message-Id: <20261201155938.3028275-14-nj.shetty@samsung.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261201155938.3028275-1-nj.shetty@samsung.com>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261201160345epcas5p39334498d8a77a3defc4a12ab8962d49a
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261201160345epcas5p39334498d8a77a3defc4a12ab8962d49a
References: <20261201155938.3028275-1-nj.shetty@samsung.com>
	<CGME20261201160345epcas5p39334498d8a77a3defc4a12ab8962d49a@epcas5p3.samsung.com>

From: Mengmeng Zhao <zhaomengmeng@kylinos.cn>

Implement init_dma_buf_io_ctx and dma_buf_io_tag for ext4, using s_bdev.
Inodes that can't do direct I/O without the page cache get no tag,
namely DAX, encryption, verity, inline data and data=journal.

Refuse dma-buf iterators in the buffered and DAX paths.
A short direct write is returned as is instead of falling back to
buffered I/O.

Signed-off-by: Mengmeng Zhao <zhaomengmeng@kylinos.cn>
Signed-off-by: Li Wang <liwang@kylinos.cn>
Signed-off-by: Anuj Gupta <anuj20.g@samsung.com>
Signed-off-by: Nitesh Shetty <nj.shetty@samsung.com>
---
 fs/ext4/ext4.h | 10 ++++++++++
 fs/ext4/file.c | 45 ++++++++++++++++++++++++++++++++++++++++++---
 2 files changed, 52 insertions(+), 3 deletions(-)

diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
index dc2c181337a1..5e622175df97 100644
--- a/fs/ext4/ext4.h
+++ b/fs/ext4/ext4.h
@@ -4402,6 +4402,16 @@ static inline bool ext4_inode_can_atomic_write(struct inode *inode)
 		ext4_dio_alignment(inode) != 0;
 }
 
+/*
+ * Encrypted inodes can do direct I/O, but it may go through the blk-crypto
+ * fallback, which copies the data through the CPU.
+ */
+static inline bool ext4_inode_can_dmabuf_io(struct inode *inode)
+{
+	return !IS_DAX(inode) && !IS_ENCRYPTED(inode) &&
+	       ext4_dio_alignment(inode) != 0;
+}
+
 extern int ext4_block_write_begin(handle_t *handle, struct folio *folio,
 				  loff_t pos, unsigned len,
 				  get_block_t *get_block);
diff --git a/fs/ext4/file.c b/fs/ext4/file.c
index cfb22d0d5728..c35ce9eecd39 100644
--- a/fs/ext4/file.c
+++ b/fs/ext4/file.c
@@ -30,6 +30,7 @@
 #include <linux/uio.h>
 #include <linux/mman.h>
 #include <linux/backing-dev.h>
+#include <linux/blkdev.h>
 #include "ext4.h"
 #include "ext4_jbd2.h"
 #include "xattr.h"
@@ -66,6 +67,14 @@ static bool ext4_should_use_dio(struct kiocb *iocb, struct iov_iter *iter)
 	return IS_ALIGNED(iocb->ki_pos | iov_iter_alignment(iter), dio_align);
 }
 
+static ssize_t ext4_buffered_read_iter(struct kiocb *iocb, struct iov_iter *to)
+{
+	if (iov_iter_is_dmabuf_map(to))
+		return -EOPNOTSUPP;
+
+	return generic_file_read_iter(iocb, to);
+}
+
 static ssize_t ext4_dio_read_iter(struct kiocb *iocb, struct iov_iter *to)
 {
 	ssize_t ret;
@@ -88,7 +97,7 @@ static ssize_t ext4_dio_read_iter(struct kiocb *iocb, struct iov_iter *to)
 		 * taken.
 		 */
 		iocb->ki_flags &= ~IOCB_DIRECT;
-		return generic_file_read_iter(iocb, to);
+		return ext4_buffered_read_iter(iocb, to);
 	}
 
 	ret = iomap_dio_read_simple(iocb, to, ext4_iomap_begin);
@@ -119,7 +128,7 @@ static ssize_t ext4_dax_read_iter(struct kiocb *iocb, struct iov_iter *to)
 	if (!IS_DAX(inode)) {
 		inode_unlock_shared(inode);
 		/* Fallback to buffered IO in case we cannot support DAX */
-		return generic_file_read_iter(iocb, to);
+		return ext4_buffered_read_iter(iocb, to);
 	}
 	ret = dax_iomap_rw(iocb, to, ext4_iomap_next);
 	inode_unlock_shared(inode);
@@ -146,7 +155,7 @@ static ssize_t ext4_file_read_iter(struct kiocb *iocb, struct iov_iter *to)
 	if (iocb->ki_flags & IOCB_DIRECT)
 		return ext4_dio_read_iter(iocb, to);
 
-	return generic_file_read_iter(iocb, to);
+	return ext4_buffered_read_iter(iocb, to);
 }
 
 static ssize_t ext4_file_splice_read(struct file *in, loff_t *ppos,
@@ -362,6 +371,9 @@ static ssize_t ext4_buffered_write_iter(struct kiocb *iocb,
 	if (iocb->ki_flags & IOCB_ATOMIC)
 		return -EOPNOTSUPP;
 
+	if (iov_iter_is_dmabuf_map(from))
+		return -EOPNOTSUPP;
+
 	inode_lock(inode);
 
 	/*
@@ -696,6 +708,13 @@ static ssize_t ext4_dio_write_iter(struct kiocb *iocb, struct iov_iter *from)
 		ssize_t err;
 		loff_t endbyte;
 
+		/*
+		 * A dma-buf iterator can't go through the page cache, so return
+		 * the short write instead of falling back to buffered I/O.
+		 */
+		if (iov_iter_is_dmabuf_map(from))
+			return ret;
+
 		/*
 		 * Buffered I/O provides no torn-write protection, so never
 		 * finish an atomic write through the page cache. iomap must
@@ -740,6 +759,9 @@ ext4_dax_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	bool extend = false;
 	struct inode *inode = file_inode(iocb->ki_filp);
 
+	if (iov_iter_is_dmabuf_map(from))
+		return -EOPNOTSUPP;
+
 	if (iocb->ki_flags & IOCB_NOWAIT) {
 		if (!inode_trylock(inode))
 			return -EAGAIN;
@@ -1059,10 +1081,27 @@ loff_t ext4_llseek(struct file *file, loff_t offset, int whence)
 	return vfs_setpos(file, offset, maxbytes);
 }
 
+static u64 ext4_file_dma_buf_io_tag(struct file *file)
+{
+	struct inode *inode = file_inode(file);
+
+	if (!ext4_inode_can_dmabuf_io(inode))
+		return 0;
+	return bdev_dma_buf_io_tag(inode->i_sb->s_bdev);
+}
+
+static int ext4_file_init_dma_buf_io_ctx(struct file *file,
+					 struct dma_buf_io_ctx *ctx)
+{
+	return bdev_init_dma_buf_io_ctx(file_inode(file)->i_sb->s_bdev, ctx);
+}
+
 const struct file_operations ext4_file_operations = {
 	.llseek		= ext4_llseek,
 	.read_iter	= ext4_file_read_iter,
 	.write_iter	= ext4_file_write_iter,
+	.init_dma_buf_io_ctx = ext4_file_init_dma_buf_io_ctx,
+	.dma_buf_io_tag	= ext4_file_dma_buf_io_tag,
 	.iopoll		= iocb_bio_iopoll,
 	.unlocked_ioctl = ext4_ioctl,
 #ifdef CONFIG_COMPAT
-- 
2.47.3

