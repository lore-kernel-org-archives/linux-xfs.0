Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144054;
	b=3jMkeNhl9NJq+xjW35jqf9EUhgOigVUb7y4u9fC/F02Mfrza8uETEtzNrZk9VDl2bG4k
	 QDCCY60ZHIg0P4hzxZPXjJWGfg4R0dEHdKnPJTjUCNxim0JJsg+M/tRzkwp5TuHCmC13c
	 DR0Y3O4uumeaw9qsHL9fff2O7yiAjIm5d903JgrXUqcR4ThsDE9dtHY/S/0CfxOQxw9hA
	 T6W2fYAhA3RUL96+OWjRqJkKDeknga58xciRrQKHB5HBkgmzLN2QSTGKHhtPfvMFZmQq6
	 B7S8aM8c0SkxuxqSgkzDQikNA/GSRqSRjKT0itjwLm/1q2Jplm2ifMx3G8yJ2CVQh5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144054;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:cpgsPolicy:
	 X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=Xu3tmFFNh3/v/oE3ozncavzZ/u7pU4uZPYa4CeyZhKY=;
	b=YwvUSw9qAP5aWgzTtwWXbb10VSDRy4U6uimfOsIHjEuhaeJEUfXqNRHeLijnOxLiyRGa
	 VYtCxOZHnz5sIp5g+VfGRlo2m4dFzbmnHFLo5BLhaUBlDIHOLkxzIKuJ8bUIP9vEjBwtD
	 NTz3z/p2/L5G4n7Z+5cqNH/QG6Uvq2qXCCBPkuVIfnCZfc/o1aKzl533+OruealflKX9G
	 KyjC+ZbH6WDfpRVoWsd80KAJ726ggEF8NX4kSdd46nZK9dsmOp/ai61utEb91LMTzq50u
	 p9YqNT1okk55O6Dh0YjJxE9zsBKBsxSG/A6O/kCboAM5cDy19+m5jwdDgd8czR+8z0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=OF4r2vZb;
	arc=none smtp.remote-ip=203.254.224.24
Received: from mailout1.samsung.com (mailout1.samsung.com [203.254.224.24])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA8C8606A325;
	Tue,  1 Dec 2026 16:54:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA8C8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=OF4r2vZb
Received: from epcas5p2.samsung.com (unknown [182.195.41.40])
	by mailout1.samsung.com (KnoxPortal) with ESMTP id 20261201165410epoutp011ad227949e2d9eb38041e2db43ffadc8~tL39gvmrn1613016130epoutp01Q;
	Tue,  1 Dec 2026 16:54:10 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.samsung.com 20261201165410epoutp011ad227949e2d9eb38041e2db43ffadc8~tL39gvmrn1613016130epoutp01Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796144050;
	bh=Xu3tmFFNh3/v/oE3ozncavzZ/u7pU4uZPYa4CeyZhKY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=OF4r2vZbKsd24twiEnwUjlWbU63R78IuklKjoPRWE8VlOA1xyn/zlQ8mHzETWmLDy
	 Ui8e+zy8fRecsViaCyrn1ylhs+HPzrCB2kfnzvxzKguZSPxUgnSi2QQ85v+pYwvu8j
	 CSsoGcT8SPLI9bAMDmJOgc+VHWBIoRnbczJ0ChHE=
Received: from epsnrtp04.localdomain (unknown [182.195.42.156]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPS id
	20261201165409epcas5p3f73befde4719b834c46c8fc084f8bbcf~tL38omc3x1151611516epcas5p34;
	Tue,  1 Dec 2026 16:54:09 +0000 (GMT)
Received: from epcas5p4.samsung.com (unknown [182.195.38.94]) by
	epsnrtp04.localdomain (Postfix) with ESMTP id 4jf6Rh3lq4z6B9m8; Tue,  1 Dec
	2026 16:54:08 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPA id
	20261201160152epcas5p24d40e70fc224d1dbaacd91f165097c38~tLKTMA4WE0510005100epcas5p2a;
	Tue,  1 Dec 2026 16:01:52 +0000 (GMT)
Received: from green245.samsungds.net (unknown [107.99.41.245]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261201160148epsmtip12c346e0af5f05a9d412b2d5596333603~tLKPG3kTb0808208082epsmtip1g;
	Tue,  1 Dec 2026 16:01:48 +0000 (GMT)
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
Subject: [RFC PATCH v3 02/13] dma-buf-io: add tags to share a context
 between files
Date: Tue,  1 Dec 2026 21:29:22 +0530
Message-Id: <20261201155938.3028275-3-nj.shetty@samsung.com>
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
X-CMS-MailID: 20261201160152epcas5p24d40e70fc224d1dbaacd91f165097c38
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261201160152epcas5p24d40e70fc224d1dbaacd91f165097c38
References: <20261201155938.3028275-1-nj.shetty@samsung.com>
	<CGME20261201160152epcas5p24d40e70fc224d1dbaacd91f165097c38@epcas5p2.samsung.com>

A dma-buf I/O context can only be used with the file it was created on.
File systems need to share it between files on the same device.

Add a dma_buf_io_tag() file operation.
It returns a tag for the device a file does I/O to, or 0 if the file
can't do dma-buf I/O.
The context stores the tag of the creating file and can be used with
any file with the same tag.
A file's tag can change after open, e.g. when O_DIRECT is cleared, so
compare it on every I/O.

Based on a patch by Pavel Begunkov:
https://lore.kernel.org/all/7165ab453cc680276b88f47f9ae89bc4967543cd.1793751001.git.asml.silence@gmail.com/

Signed-off-by: Anuj Gupta <anuj20.g@samsung.com>
Signed-off-by: Nitesh Shetty <nj.shetty@samsung.com>
---
 include/linux/dma-buf-io.h | 19 +++++++++++++++++++
 include/linux/fs.h         |  1 +
 2 files changed, 20 insertions(+)

diff --git a/include/linux/dma-buf-io.h b/include/linux/dma-buf-io.h
index d9f27650a851..0f5d391706cf 100644
--- a/include/linux/dma-buf-io.h
+++ b/include/linux/dma-buf-io.h
@@ -48,10 +48,29 @@ struct dma_buf_io_ctx {
 	enum dma_data_direction			dir;
 	bool					is_dead;
 
+	/* set by the importer, matched against ->dma_buf_io_tag() */
+	u64					importer_tag;
+
 	void					*dev_priv;
 	const struct dma_buf_io_ops		*dev_ops;
 };
 
+/* The tag can change after open, so check it for every I/O. */
+static inline u64 dma_buf_io_file_tag(struct file *file)
+{
+	if (!file->f_op->dma_buf_io_tag || !(file->f_flags & O_DIRECT))
+		return 0;
+	return file->f_op->dma_buf_io_tag(file);
+}
+
+static inline bool dma_buf_io_file_compatible(const struct dma_buf_io_ctx *ctx,
+					      struct file *file)
+{
+	u64 tag = dma_buf_io_file_tag(file);
+
+	return tag && tag == ctx->importer_tag;
+}
+
 int dma_buf_io_ctx_create(struct file *file,
 			   struct dma_buf *dmabuf,
 			   enum dma_data_direction dir,
diff --git a/include/linux/fs.h b/include/linux/fs.h
index 5b3a100aba77..48c1a2c95ba8 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -1965,6 +1965,7 @@ struct file_operations {
 				unsigned int poll_flags);
 	int (*mmap_prepare)(struct vm_area_desc *);
 	int (*init_dma_buf_io_ctx)(struct file *, struct dma_buf_io_ctx *);
+	u64 (*dma_buf_io_tag)(struct file *file);
 } __randomize_layout;
 
 /* Supports async buffered reads */
-- 
2.47.3

