Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144054;
	b=UHo8kL4tZWmkmL0+HmMeTlTvsj2hFdtr2EJ1hJW4jZU5v9pBOhRXvOqzelSMpkWx9QTp
	 qN4uHauy2gqjW3Hq/rg6XyTvciP6pQJeIi1c5VfprNpvh/YngxE5qwq2yrEvi4GREmO6J
	 02nPSeVurByBsU/DQ/P13QzOB0DDj5XfqSeFaEE86TEWRcZLrSBW+fuBc22Czifn7+3N+
	 xXmLdpgMLw9HTrMZGRFgac0y/W0eRpVhQfe7CyOERxWwEfoBxvwWNSOMuLr7WXvjn/Xwb
	 fS/EhpuD8vx4iqXOZmk5kDMI4Lyu+CMpEbQ8Pkn+Sc7x9n0/6bTsbkqSM/mYPopm34g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144054;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:cpgsPolicy:
	 X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=ktPtYfAJpuiyNC4wEaL4wdfUH0OydyO3jY9f4MiARNE=;
	b=yJQ0bYQjew9b7ris07yMHo7XKw9z3nQ1Led1rh55vYGqdd2i0GyyRLVzHRvRlUSqSsB9
	 kffk7NXPyePt/TyRnrnaFUSh06TsGYaFmRVvvlnzP6yxLe13qYDLA4GKESUPdQRL4m5cv
	 dSzXhWjRO/HDwCJrkXdxZGoB+noyAB8vvT9IgFyK88t4KKKXAfiOzIcVaHDSQ5he6LEk6
	 RHViyeozqhYtLDYEdhZLn4thFou8nMCSeiCHW+7+4uEZTPhTbq9T6TQFOWTI2AKQlgVxO
	 RZ+pOrJDcOlPj+EHlUxV1FxwQfz8nMRQVL3wP79qmq0cY2PsQoCXAmt7mezgDmMOROg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=dJHTopUo;
	arc=none smtp.remote-ip=203.254.224.24
Received: from mailout1.samsung.com (mailout1.samsung.com [203.254.224.24])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA7A4606A31A;
	Tue,  1 Dec 2026 16:54:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA7A4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=dJHTopUo
Received: from epcas5p3.samsung.com (unknown [182.195.41.41])
	by mailout1.samsung.com (KnoxPortal) with ESMTP id 20261201165405epoutp01a8d233a898fcf445686289911d365eea~tL34k-pUP1656516565epoutp01S;
	Tue,  1 Dec 2026 16:54:05 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.samsung.com 20261201165405epoutp01a8d233a898fcf445686289911d365eea~tL34k-pUP1656516565epoutp01S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796144045;
	bh=ktPtYfAJpuiyNC4wEaL4wdfUH0OydyO3jY9f4MiARNE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=dJHTopUojTeKQTZw5ciBxtzQP9bJTrR856ZViNSgQRR8HwuWsm3T8yS01CCzsIE//
	 n9qkYjnfx8bdQX0fUykcw01Gqxjam/Ujw7GS+PrXly0ymf+/0AhNVwf4n3jUy1lkM1
	 vAMlLxX4mr0B34N6faT2soQQiMnOJPnUa7MMWP1E=
Received: from epsnrtp01.localdomain (unknown [182.195.42.153]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPS id
	20261201165404epcas5p34aafe17dbcabd6cb7edbdde90cdba1b6~tL335QdZN0251802518epcas5p3F;
	Tue,  1 Dec 2026 16:54:04 +0000 (GMT)
Received: from epcas5p1.samsung.com (unknown [182.195.38.88]) by
	epsnrtp01.localdomain (Postfix) with ESMTP id 4jf6Rb3dx5z6B9m7; Tue,  1 Dec
	2026 16:54:03 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPA id
	20261201160142epcas5p10150066a5b109f8f642abf92be8cf1e3~tLKJwnmZV0246502465epcas5p1L;
	Tue,  1 Dec 2026 16:01:42 +0000 (GMT)
Received: from green245.samsungds.net (unknown [107.99.41.245]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261201160138epsmtip15f7732c00a3dc9ba4df1128a7ada28d5~tLKFqfrPF0808308083epsmtip1Y;
	Tue,  1 Dec 2026 16:01:38 +0000 (GMT)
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
Cc: gost.dev@samsung.com, nitheshshetty@gmail.com, Nitesh Shetty
	<nj.shetty@samsung.com>, Anuj Gupta <anuj20.g@samsung.com>,
	linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org, linux-media@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org,
	nvdimm@lists.linux.dev, linux-ext4@vger.kernel.org, io-uring@vger.kernel.org
Subject: [RFC PATCH v3 01/13] block: factor out bdev_init_dma_buf_io_ctx()
Date: Tue,  1 Dec 2026 21:29:21 +0530
Message-Id: <20261201155938.3028275-2-nj.shetty@samsung.com>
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
X-CMS-MailID: 20261201160142epcas5p10150066a5b109f8f642abf92be8cf1e3
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261201160142epcas5p10150066a5b109f8f642abf92be8cf1e3
References: <20261201155938.3028275-1-nj.shetty@samsung.com>
	<CGME20261201160142epcas5p10150066a5b109f8f642abf92be8cf1e3@epcas5p1.samsung.com>

Move the block device setup into bdev_init_dma_buf_io_ctx(), so file
systems can use it for the device backing a file.

Signed-off-by: Anuj Gupta <anuj20.g@samsung.com>
Signed-off-by: Nitesh Shetty <nj.shetty@samsung.com>
---
 block/bdev.c           | 24 ++++++++++++++++++++++++
 block/fops.c           | 10 +---------
 include/linux/blkdev.h |  3 +++
 3 files changed, 28 insertions(+), 9 deletions(-)

diff --git a/block/bdev.c b/block/bdev.c
index f20f91b3176e..a949b3d0d97e 100644
--- a/block/bdev.c
+++ b/block/bdev.c
@@ -17,6 +17,7 @@
 #include <linux/blkpg.h>
 #include <linux/magic.h>
 #include <linux/buffer_head.h>
+#include <linux/dma-buf-io.h>
 #include <linux/swap.h>
 #include <linux/writeback.h>
 #include <linux/mount.h>
@@ -60,6 +61,29 @@ struct block_device *file_bdev(struct file *bdev_file)
 }
 EXPORT_SYMBOL(file_bdev);
 
+/**
+ * bdev_init_dma_buf_io_ctx - set up a dma-buf I/O context for a block device
+ * @bdev:	block device the context is set up for
+ * @ctx:	context to initialise
+ *
+ * Used by block device files, and by file systems for the device holding
+ * a file's data.
+ *
+ * Return: On success zero is returned, negative error code on failure.
+ */
+int bdev_init_dma_buf_io_ctx(struct block_device *bdev,
+			     struct dma_buf_io_ctx *ctx)
+{
+	struct gendisk *disk = bdev->bd_disk;
+
+	if (ctx->dmabuf->size > UINT_MAX)
+		return -EINVAL;
+	if (!disk->fops->init_dma_buf_io_ctx)
+		return -EOPNOTSUPP;
+	return disk->fops->init_dma_buf_io_ctx(bdev, ctx);
+}
+EXPORT_SYMBOL_GPL(bdev_init_dma_buf_io_ctx);
+
 static void bdev_write_inode(struct block_device *bdev)
 {
 	struct inode *inode = BD_INODE(bdev);
diff --git a/block/fops.c b/block/fops.c
index 084379778413..f017bd1e01b2 100644
--- a/block/fops.c
+++ b/block/fops.c
@@ -19,7 +19,6 @@
 #include <linux/iomap.h>
 #include <linux/module.h>
 #include <linux/io_uring/cmd.h>
-#include <linux/dma-buf-io.h>
 #include "blk.h"
 
 static inline struct inode *bdev_file_inode(struct file *file)
@@ -1005,16 +1004,9 @@ static int blkdev_mmap_prepare(struct vm_area_desc *desc)
 static int blkdev_init_dma_buf_io_ctx(struct file *file,
 				      struct dma_buf_io_ctx *ctx)
 {
-	struct block_device *bdev = file_bdev(file);
-	struct gendisk *disk = bdev->bd_disk;
-
 	if (!(file->f_flags & O_DIRECT))
 		return -EINVAL;
-	if (ctx->dmabuf->size > UINT_MAX)
-		return -EINVAL;
-	if (!disk->fops->init_dma_buf_io_ctx)
-		return -EOPNOTSUPP;
-	return disk->fops->init_dma_buf_io_ctx(bdev, ctx);
+	return bdev_init_dma_buf_io_ctx(file_bdev(file), ctx);
 }
 
 const struct file_operations def_blk_fops = {
diff --git a/include/linux/blkdev.h b/include/linux/blkdev.h
index 63c6e43ecdda..8b69a66b67df 100644
--- a/include/linux/blkdev.h
+++ b/include/linux/blkdev.h
@@ -1674,6 +1674,9 @@ struct block_device_operations {
 	int (*alternative_gpt_sector)(struct gendisk *disk, sector_t *sector);
 };
 
+int bdev_init_dma_buf_io_ctx(struct block_device *bdev,
+			     struct dma_buf_io_ctx *ctx);
+
 #ifdef CONFIG_COMPAT
 extern int blkdev_compat_ptr_ioctl(struct block_device *, blk_mode_t,
 				      unsigned int, unsigned long);
-- 
2.47.3

