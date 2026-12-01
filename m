Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144079;
	b=oP9QguPB0nKqyAJsimgc05KaJGNgMhPvVDDA3tbAOX4qaNSyjNDrfoDxSt3j8CLgxOQy
	 BZLJHBotejoojt1J/OJkGBbGr4/Q7BzPACYvVHcQmroGiQeyy5HeJd1g40b8OjRKwPa8t
	 Pad0mBuvDBgqQkSDkjprJ0pONm0bSQC8NjFxKLLoOY3z0gJ6s2Kn0XKVT2AihAIIqloer
	 jo9GNch9f/ICRmAkyi+w9ec5V5MdF9N5rY6lrht0k8h6Qf7S88vCEnGYMhsS0z9Y/VAeQ
	 zRt7/0Xzf5P8+mVMvP/rK1+wxFKXByNvGlZk9Q07A+Hkc3x9nUrdnwe3Famlqd2Pm7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144079;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:cpgsPolicy:
	 X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=e6RZqTgvBg+KbYi74rjSkUIh5486jPHXtSqkoB+KyXI=;
	b=Zhlf2HnYO3hACvw2ujS3vR79B7NGZewOH0CN497uo718W/DHR/5QILfchqTA2yURqQ2m
	 epp101F4LxdRUyE3nmMwtqMQb6iwZM0nJitDIPKoToFcmAZAmBHYdkeDy1BPBMNxWVRTA
	 TAEQTj7DdR3924VjzNLkgFfJjGzOvoTrt8+S/9xWk29hYPydp9HrlTS+olFITdUCfgVA8
	 CKeiSQnzU7DCaDrQTOsnTpfk+D+i2aUtwQ9f3GSpkcOsYdSuTqodAb2WbX8Bg8LhAjFmg
	 99hDj4Hbw8NNE6tdfENMQr6+oGqU/+2/m6HBOh1Wy6LQuIJn3ys3JC9EYVYfT6tUy5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=FE7OD2dP;
	arc=none smtp.remote-ip=203.254.224.34
Received: from mailout4.samsung.com (mailout4.samsung.com [203.254.224.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A7C8606A338;
	Tue,  1 Dec 2026 16:54:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A7C8606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=FE7OD2dP
Received: from epcas5p4.samsung.com (unknown [182.195.41.42])
	by mailout4.samsung.com (KnoxPortal) with ESMTP id 20261201165436epoutp044d0bb4135c8042c3bb91530297287a6c~tL4WAgcPy2702227022epoutp04o;
	Tue,  1 Dec 2026 16:54:36 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com 20261201165436epoutp044d0bb4135c8042c3bb91530297287a6c~tL4WAgcPy2702227022epoutp04o
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796144076;
	bh=e6RZqTgvBg+KbYi74rjSkUIh5486jPHXtSqkoB+KyXI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=FE7OD2dPAIDJ6oRTTkxIuYmJqByi0oeowWJjNrlLZdiiIPv/wA5jA6hNwGvAAn2eS
	 37FBX0NgZNPwlwjrhPmIbC1HsCTGHcml2AmaIkEmx/Ptt7E22G6VyBQRQJWnTnw8ku
	 INiutJFaY99ynwtE3hWnvhAog8cJp27JEJXH1rRw=
Received: from epsnrtp02.localdomain (unknown [182.195.42.154]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPS id
	20261201165436epcas5p40a6fa1ee96b6e9e65537d0e270efdbd9~tL4VQb-sK2600226002epcas5p4R;
	Tue,  1 Dec 2026 16:54:36 +0000 (GMT)
Received: from epcas5p3.samsung.com (unknown [182.195.38.95]) by
	epsnrtp02.localdomain (Postfix) with ESMTP id 4jf6SC29Ysz2SSKY; Tue,  1 Dec
	2026 16:54:35 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPA id
	20261201160223epcas5p417b0331f9b59fd4e50f236215ea91064~tLKvavfyf1015210152epcas5p4T;
	Tue,  1 Dec 2026 16:02:23 +0000 (GMT)
Received: from green245.samsungds.net (unknown [107.99.41.245]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261201160218epsmtip1eae608006ea98afad8d07c4e1c18185e~tLKrVjh6U1078510785epsmtip1Y;
	Tue,  1 Dec 2026 16:02:18 +0000 (GMT)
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
Cc: gost.dev@samsung.com, nitheshshetty@gmail.com, Anuj Gupta
	<anuj20.g@samsung.com>, Nitesh Shetty <nj.shetty@samsung.com>,
	linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org, linux-media@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org,
	nvdimm@lists.linux.dev, linux-ext4@vger.kernel.org, io-uring@vger.kernel.org
Subject: [RFC PATCH v3 05/13] io_uring/dma-buf: switch to tag file filtering
Date: Tue,  1 Dec 2026 21:29:25 +0530
Message-Id: <20261201155938.3028275-6-nj.shetty@samsung.com>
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
X-CMS-MailID: 20261201160223epcas5p417b0331f9b59fd4e50f236215ea91064
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261201160223epcas5p417b0331f9b59fd4e50f236215ea91064
References: <20261201155938.3028275-1-nj.shetty@samsung.com>
	<CGME20261201160223epcas5p417b0331f9b59fd4e50f236215ea91064@epcas5p4.samsung.com>

From: Pavel Begunkov <asml.silence@gmail.com>

Instead of enforcing that a dma-buf-io context is used only with the
registered file, allow sharing it between files with the same tag.
Drop the reference to that file, so it can be closed while the buffer
stays registered.

Signed-off-by: Pavel Begunkov <asml.silence@gmail.com>
Signed-off-by: Anuj Gupta <anuj20.g@samsung.com>
Signed-off-by: Nitesh Shetty <nj.shetty@samsung.com>
---
 io_uring/dma-buf.c | 3 +--
 io_uring/dma-buf.h | 6 ++----
 2 files changed, 3 insertions(+), 6 deletions(-)

diff --git a/io_uring/dma-buf.c b/io_uring/dma-buf.c
index fd9b8769818a..fe735a8773b7 100644
--- a/io_uring/dma-buf.c
+++ b/io_uring/dma-buf.c
@@ -4,7 +4,6 @@ static inline void io_release_dmabuf(void *priv)
 {
 	struct io_buf_dma *bd = io_priv_to_dmabuf(priv);
 
-	fput(bd->target_file);
 	dma_buf_io_ctx_release(bd->ctx);
 	kfree(bd);
 }
@@ -52,13 +51,13 @@ int __io_register_dmabuf(struct io_ring_ctx *ctx,
 	if (ret)
 		goto err;
 
-	bd->target_file = target_file;
 	imu->len = dmabuf->size;
 	imu->release = io_release_dmabuf;
 	imu->priv = bd;
 	imu->flags = IO_REGBUF_F_DMABUF;
 	imu->dir = IO_BUF_DEST | IO_BUF_SOURCE;
 	dma_buf_put(dmabuf);
+	fput(target_file);
 	return 0;
 err:
 	kfree(bd);
diff --git a/io_uring/dma-buf.h b/io_uring/dma-buf.h
index 051483991090..eb4ce2348be2 100644
--- a/io_uring/dma-buf.h
+++ b/io_uring/dma-buf.h
@@ -9,7 +9,6 @@
 
 struct io_buf_dma {
 	struct dma_buf_io_ctx		*ctx;
-	struct file			*target_file;
 };
 
 static inline struct io_buf_dma *io_priv_to_dmabuf(void *data)
@@ -63,11 +62,10 @@ static inline int io_import_dmabuf_map(struct io_kiocb *req,
 				struct io_mapped_ubuf *imu,
 				size_t len, size_t offset)
 {
-	struct io_buf_dma *bd = io_buf_to_dmabuf(imu);
-
 	if (!IS_ENABLED(CONFIG_DMA_SHARED_BUFFER))
 		return -EOPNOTSUPP;
-	if (req->file != bd->target_file)
+	if (unlikely(!dma_buf_io_file_compatible(io_buf_to_dmabuf(imu)->ctx,
+						 req->file)))
 		return -EBADF;
 	io_req_set_flags(req, REQ_F_DMABUF);
 	iov_iter_dmabuf_map(iter, ddir, NULL, offset, len);
-- 
2.47.3

