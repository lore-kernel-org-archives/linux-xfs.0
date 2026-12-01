Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144118;
	b=urI+DA7ykmcLMeiFcUq8uNPcrEehuYBO3AYdSLIimc6ump5FGLHoWZrOcp4voz242cmC
	 hV9/feNZyRLC4LLJs3Rb2/3Nv0PCn01pte9wVAX3d1151kyYPhRvWTbnATtgaJ2w7UWbC
	 uqoXAZnFV4D9Brqvz9MGLn6drlDlOTHZ4u5mL05oDnilwW0c8B7Mbiqs0ywaw1uO1MjJO
	 1frH1z4nI7YO7H4W7MxXwnNn77LABDf/2QTgygCbIJ1DRZEJOPZRJe0TuqDJAg5dD5ePz
	 OLhxgdZGeU4tLwenlL3Eo5Lne1mD1GYgHPdyKPZDfZu0EFH0lvUJDMBlhFG32GtR9lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144118;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:cpgsPolicy:
	 X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=ZjHToz9a09Md7ZuG+UAgAlhkVhqv31b759o08RfswwI=;
	b=wTprtZhCszn6ngpDdxf1ZGp2vOxEpLUK9NP1vNxU8DeWm/JEsr1bbqwtzi1qv/kJK0uy
	 PW/6FFP3H5DH1hmJSxODgXXvVxkbh/jMUHOt/OluL+juqlINlZOyS7wd5PIAhjpBYLtXu
	 pudJ43MkcCwUC22/E/K3nkjyJZZKTcu+O0r1zOGIvJJRZENU8WySjaniUKftIdHog0CQc
	 PbPEgTSUPh8cuO/ojX2Og3XobjZnnEg89DAh8u0f2rse4hq9+pUaKAplJ4tflPXajn3WK
	 gblJMCKUkk0nolK+za5c4IoTL9qgO0VJT+N0OwT1HfRLvAOQDZ5DaaI2OP2ENHPkU4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=XLCML00G;
	arc=none smtp.remote-ip=203.254.224.25
Received: from mailout2.samsung.com (mailout2.samsung.com [203.254.224.25])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47122606A331;
	Tue,  1 Dec 2026 16:55:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47122606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=XLCML00G
Received: from epcas5p1.samsung.com (unknown [182.195.41.39])
	by mailout2.samsung.com (KnoxPortal) with ESMTP id 20261201165515epoutp02e4e9adc63b27dea7c8719836b30776ff~tL46CLQ0j2023420234epoutp02c;
	Tue,  1 Dec 2026 16:55:15 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.samsung.com 20261201165515epoutp02e4e9adc63b27dea7c8719836b30776ff~tL46CLQ0j2023420234epoutp02c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796144115;
	bh=ZjHToz9a09Md7ZuG+UAgAlhkVhqv31b759o08RfswwI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=XLCML00GksMop1JayS62sNl32DxalZZXla/qJJHqaYJDQQCpmxRSBOe+/LUvFyVEk
	 1MTegz43/am1q8tqws2+bBlGHAo0BvBJclQfIcC27UIE74qM6ViIX/SK65cnRwGeUS
	 t1pyj7ywRByd2P5NIdNu3Z+k3CrlVBftH2p1xKbs=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPS id
	20261201165514epcas5p20003f74f042167924c704259a364ee11~tL45AVZJb0579505795epcas5p2_;
	Tue,  1 Dec 2026 16:55:14 +0000 (GMT)
Received: from epcas5p1.samsung.com (unknown [182.195.38.91]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jf6Sx4yH3z3hhT4; Tue,  1 Dec
	2026 16:55:13 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPA id
	20261201160335epcas5p4d6a68bcbd6ac6b948793dbe0b4dfd7b1~tLLyewzwV1015210152epcas5p4q;
	Tue,  1 Dec 2026 16:03:35 +0000 (GMT)
Received: from green245.samsungds.net (unknown [107.99.41.245]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261201160330epsmtip19c79b01d5681841f945faaa40cc945ce~tLLuYXmCh0808208082epsmtip13;
	Tue,  1 Dec 2026 16:03:30 +0000 (GMT)
From: Nitesh Shetty <nj.shetty@samsung.com>
To: Christian Brauner <brauner@kernel.org>, "Darrick J. Wong"
	<djwong@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan
	<skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, Jens
	Axboe <axboe@kernel.dk>, Sumit Semwal <sumit.semwal@linaro.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>, Alexander
	Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, Dan Williams
	<djbw@kernel.org>, Matthew Wilcox <willy@infradead.org>, "Theodore Ts'o"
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
Subject: [RFC PATCH v3 12/13] xfs: support dma-buf registered buffers for
 direct I/O
Date: Tue,  1 Dec 2026 21:29:32 +0530
Message-Id: <20261201155938.3028275-13-nj.shetty@samsung.com>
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
X-CMS-MailID: 20261201160335epcas5p4d6a68bcbd6ac6b948793dbe0b4dfd7b1
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261201160335epcas5p4d6a68bcbd6ac6b948793dbe0b4dfd7b1
References: <20261201155938.3028275-1-nj.shetty@samsung.com>
	<CGME20261201160335epcas5p4d6a68bcbd6ac6b948793dbe0b4dfd7b1@epcas5p4.samsung.com>

Implement init_dma_buf_io_ctx and dma_buf_io_tag for XFS, using the
inode's data or realtime device.
DAX inodes get no tag, nor do devices needing stable pages, as their
direct writes bounce through the CPU.
Zoned inodes are not supported yet.

Refuse dma-buf iterators in the buffered and DAX paths.

Signed-off-by: Anuj Gupta <anuj20.g@samsung.com>
Signed-off-by: Nitesh Shetty <nj.shetty@samsung.com>
---
 fs/xfs/xfs_file.c | 40 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
index ad1ce4f99ad8..a8440663d5e9 100644
--- a/fs/xfs/xfs_file.c
+++ b/fs/xfs/xfs_file.c
@@ -252,6 +252,9 @@ xfs_file_buffered_read(
 	struct xfs_inode	*ip = XFS_I(file_inode(iocb->ki_filp));
 	ssize_t			ret;
 
+	if (iov_iter_is_dmabuf_map(to))
+		return -EOPNOTSUPP;
+
 	trace_xfs_file_buffered_read(iocb, to);
 
 	ret = xfs_ilock_iocb(iocb, XFS_IOLOCK_SHARED);
@@ -964,6 +967,9 @@ xfs_file_dax_write(
 	ssize_t			ret, error = 0;
 	loff_t			pos;
 
+	if (iov_iter_is_dmabuf_map(from))
+		return -EOPNOTSUPP;
+
 	ret = xfs_ilock_iocb(iocb, iolock);
 	if (ret)
 		return ret;
@@ -1005,6 +1011,9 @@ xfs_file_buffered_write(
 	bool			cleared_space = false;
 	unsigned int		iolock;
 
+	if (iov_iter_is_dmabuf_map(from))
+		return -EOPNOTSUPP;
+
 write_retry:
 	iolock = XFS_IOLOCK_EXCL;
 	ret = xfs_ilock_iocb(iocb, iolock);
@@ -1071,6 +1080,9 @@ xfs_file_buffered_write_zoned(
 	struct xfs_zone_alloc_ctx ac = { };
 	ssize_t			ret;
 
+	if (iov_iter_is_dmabuf_map(from))
+		return -EOPNOTSUPP;
+
 	ret = xfs_zoned_write_space_reserve(mp, iocb, from, XFS_ZR_GREEDY, &ac);
 	if (ret < 0)
 		return ret;
@@ -2187,10 +2199,38 @@ xfs_file_mmap_prepare(
 	return 0;
 }
 
+/*
+ * Direct I/O to devices that need stable pages bounces through the CPU,
+ * so they can't do dma-buf I/O. Zoned inodes are not supported yet.
+ */
+static u64
+xfs_file_dma_buf_io_tag(
+	struct file		*file)
+{
+	struct xfs_inode	*ip = XFS_I(file_inode(file));
+
+	if (IS_DAX(VFS_I(ip)) || xfs_is_zoned_inode(ip) ||
+	    mapping_stable_writes(file->f_mapping))
+		return 0;
+	return bdev_dma_buf_io_tag(xfs_inode_buftarg(ip)->bt_bdev);
+}
+
+static int
+xfs_file_init_dma_buf_io_ctx(
+	struct file		*file,
+	struct dma_buf_io_ctx	*ctx)
+{
+	struct xfs_inode	*ip = XFS_I(file_inode(file));
+
+	return bdev_init_dma_buf_io_ctx(xfs_inode_buftarg(ip)->bt_bdev, ctx);
+}
+
 const struct file_operations xfs_file_operations = {
 	.llseek		= xfs_file_llseek,
 	.read_iter	= xfs_file_read_iter,
 	.write_iter	= xfs_file_write_iter,
+	.init_dma_buf_io_ctx = xfs_file_init_dma_buf_io_ctx,
+	.dma_buf_io_tag	= xfs_file_dma_buf_io_tag,
 	.splice_read	= xfs_file_splice_read,
 	.splice_write	= iter_file_splice_write,
 	.iopoll		= iocb_bio_iopoll,
-- 
2.47.3

