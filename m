Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797902565;
	b=32BC2yXwIJZVxCucN+JvmeNWwNwQdQL7YzN26Vx1+/ujWAJY3ae1TGZ8iCqBBxAgTmC2
	 lOHeRjv1RAZ5ARDk5UWDdKAciZ6eJCKzwdnO+2QvtRL/zrgUGqdcTcM+czRZOg8ruOjFE
	 Kq6ft42p6HarBpYiXXQEDeLsilnoBprMGO1GjyP9jc736wBNm6iX9q7Hp/5v04BYNfrtw
	 spo0EVDwU4pdMTXcJYKGnVRPiz1JNmK/GSmPd5gdw0y00QBWqeh39EbBrFs5SycWSUIu8
	 S5jvnTmLYKblG/EWKSg/iV5jTXz+mVVX1mFlIDySpAUBLtVbERy0z2FoeuKnj2Up1rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797902565;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:
	 Content-Type:X-Sendblock-Type:CMS-TYPE:cpgsPolicy:X-CFilter-Loop:
	 X-CMS-RootMailID:References;
	bh=xVVbpKgfG0HNOQQ5hdLqN/mavnLvJALChfgdiwv8bNw=;
	b=q/aeEf85wcaCa4bvo4Mi/rsIRXSYLA9tv645b2W/XuXFNJ5ssLQv8083K0SNqAUaKGfE
	 9/tw2Ce6G6er7k3qkA/tahVziZdJjFzInOYRiZwULsi5w0drTyRX8dZBL9AtuaI7YeZ40
	 xNHHP+Tdk8C7JJIgKeA5L3yzrTC7FmI3d4WpwPMawzGjRVH9x+wd480rVT2eP3Fhl0oEd
	 u6Uqpm2VsnrHtSjvTXFEBbhPkHtvoAV/stU7Bovfho7XNodCxWX65G1dKN9s1s3GLPPXa
	 LKAls+UxJwTB/Tgz0vL3zYD8D2xP4kiwlNaJJGc5zorrKfRjWF6VYMcC6ogVZScki8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=uKqZTU5K;
	arc=none smtp.remote-ip=203.254.224.25
Received: from mailout2.samsung.com (mailout2.samsung.com [203.254.224.25])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53271606A31A
	for <linux-xfs@vger.kernel.org>; Tue, 22 Dec 2026 01:22:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53271606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=uKqZTU5K
Received: from epcas5p4.samsung.com (unknown [182.195.41.42])
	by mailout2.samsung.com (KnoxPortal) with ESMTP id 20261222012242epoutp02d289f0d2daca32c102e56d4ca728145a~zbtrQErtZ2152521525epoutp02K
	for <linux-xfs@vger.kernel.org>; Tue, 22 Dec 2026 01:22:42 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.samsung.com 20261222012242epoutp02d289f0d2daca32c102e56d4ca728145a~zbtrQErtZ2152521525epoutp02K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797902562;
	bh=xVVbpKgfG0HNOQQ5hdLqN/mavnLvJALChfgdiwv8bNw=;
	h=From:To:Cc:Subject:Date:References:From;
	b=uKqZTU5K352WX8pjtik6Qpk1CPKW5z92JRO48nlJWu1r/lH6Pdmccp9HOnsVQ3OXA
	 LCe6CM9XURG8aZmpIGVVK4XdP2YIa2c5aIONN+ylCg3n5pjD5IRt+6hciVDHDPzlHd
	 E8WNJpfFR/BPG+UMb5bhgslcbQLrQ0eLDhr5GgoE=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPS id
	20261222012241epcas5p3281d006b01f4fe62debe662d3cceccbb~zbtqN4IHn0158401584epcas5p34;
	Tue, 22 Dec 2026 01:22:41 +0000 (GMT)
Received: from epcas5p1.samsung.com (unknown [182.195.38.92]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jtcnD2kZxz3hhT9; Tue, 22 Dec
	2026 01:22:40 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPA id
	20261221112452epcas5p2bf2fcc4fed341b24aa28512fb0e2248d~zQSKM3Bge1071810718epcas5p2x;
	Mon, 21 Dec 2026 11:24:52 +0000 (GMT)
Received: from ubuntu-server (unknown [109.105.118.39]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261221112451epsmtip154e7647ef31ca46abee17518f6126fff~zQSI9Qg7C2211022110epsmtip1t;
	Mon, 21 Dec 2026 11:24:51 +0000 (GMT)
From: Xue He <xue01.he@samsung.com>
To: bhelgaas@google.com, logang@deltatee.com, brauner@kernel.org,
	linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org
Cc: Xue He <xue01.he@samsung.com>
Subject: [PATCH] PCI/P2PDMA: Add interface for GPU DIO of sparse file
Date: Mon, 21 Dec 2026 19:24:49 +0800
Message-ID: <20261221112449.1079529-1-xue01.he@samsung.com>
X-Mailer: git-send-email 2.53.0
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
X-CMS-MailID: 20261221112452epcas5p2bf2fcc4fed341b24aa28512fb0e2248d
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-505,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261221112452epcas5p2bf2fcc4fed341b24aa28512fb0e2248d
References: <CGME20261221112452epcas5p2bf2fcc4fed341b24aa28512fb0e2248d@epcas5p2.samsung.com>

When an application performs an O_DIRECT read of a sparse file hole
into a buffer backed by PCI peer-to-peer memory, iomap_dio_hole_iter()
calls iov_iter_zero(), so the host CPU writes zeros across the PCIe
bus into the peer device's memory.  For hole-heavy workloads this
consumes both PCIe bandwidth and CPU time in the read path.

Add an optional per-device ->fill_memory() callback that lets the
device which owns the p2pdma memory zero it locally.

Signed-off-by: Xue He <xue01.he@samsung.com>
---
 drivers/pci/p2pdma.c       | 122 +++++++++++++++++++++++++++++++++++++
 fs/iomap/direct-io.c       |  38 +++++++++++-
 include/linux/pci-p2pdma.h |  24 ++++++++
 3 files changed, 183 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/p2pdma.c b/drivers/pci/p2pdma.c
index 45260423dfb0..8b603a816275 100644
--- a/drivers/pci/p2pdma.c
+++ b/drivers/pci/p2pdma.c
@@ -26,6 +26,8 @@ struct pci_p2pdma {
 	bool p2pmem_published;
 	struct xarray map_types;
 	struct p2pdma_provider mem[PCI_STD_NUM_BARS];
+	/* device-side memory fill operation callback */
+	const struct p2pdma_ops *ops;
 };
 
 struct pci_p2pdma_pagemap {
@@ -38,6 +40,126 @@ static struct pci_p2pdma_pagemap *to_p2p_pgmap(struct dev_pagemap *pgmap)
 	return container_of(pgmap, struct pci_p2pdma_pagemap, pgmap);
 }
 
+int pci_p2pdma_set_ops(struct pci_dev *pdev, const struct p2pdma_ops *ops)
+{
+	struct pci_p2pdma *p2pdma;
+
+	p2pdma = rcu_dereference_protected(pdev->p2pdma, 1);
+	if (!p2pdma)
+		return -ENODEV;
+	p2pdma->ops = ops;
+	return 0;
+}
+EXPORT_SYMBOL_GPL(pci_p2pdma_set_ops);
+
+int p2pdma_fill_memory(struct page *page, unsigned long offset,
+			size_t len, u8 value)
+{
+	struct dev_pagemap *pgmap;
+	struct pci_p2pdma_pagemap *p2p_pgmap;
+	struct pci_p2pdma *p2pdma;
+	struct p2pdma_provider *provider;
+	struct pci_dev *pdev;
+	const struct p2pdma_ops *ops;
+	int ret;
+
+	if (!IS_ENABLED(CONFIG_PCI_P2PDMA))
+		return -EOPNOTSUPP;
+
+	if (len == 0)
+		return 0;
+
+	/* Get dev_pagemap and the owning device */
+	pgmap = page_pgmap(page);
+	p2p_pgmap = to_p2p_pgmap(pgmap);
+	provider = p2p_pgmap->mem;
+	pdev = to_pci_dev(provider->owner);
+	p2pdma = rcu_dereference_protected(pdev->p2pdma, 1);
+	ops = p2pdma->ops;
+
+	ret = ops->fill_memory(provider->owner, page, offset, len, value);
+
+	return ret;
+}
+
+static bool device_could_do_p2pdma(struct page *page)
+{
+	struct dev_pagemap *pgmap;
+	struct pci_p2pdma_pagemap *p2p_pgmap;
+	struct pci_dev *pdev;
+
+	pgmap = page_pgmap(page);
+	p2p_pgmap = to_p2p_pgmap(pgmap);
+	pdev = to_pci_dev(p2p_pgmap->mem->owner);
+
+	if (!pdev->p2pdma->ops || !pdev->p2pdma->ops->fill_memory) {
+		WARN_ONCE(1, "p2pdma: dev %s doesn't support zero-filling, ops=NULL\n",
+					dev_name(&pdev->dev));
+		return false;
+	}
+	return true;
+}
+
+loff_t do_p2pdma_hole_iter(struct iov_iter *iter, loff_t length)
+{
+	bool will_pin = iov_iter_extract_will_pin(iter);
+	size_t offset0, remaining = length;
+	ssize_t extract_ret;
+	loff_t total = 0;
+	int i;
+
+	while (remaining > 0) {
+		struct page **pages = NULL;
+		size_t cumulative = 0;
+
+		extract_ret = iov_iter_extract_pages(iter, &pages, remaining,
+					UIO_MAXIOV, ITER_ALLOW_P2PDMA, &offset0);
+
+		if (extract_ret <= 0) {
+			kfree(pages);
+			break;
+		}
+
+		/* Calculate page count for this batch */
+		int nr_pages = DIV_ROUND_UP(extract_ret + offset0, PAGE_SIZE);
+
+		if (!device_could_do_p2pdma(pages[0])) {
+			if (will_pin)
+				unpin_user_pages(pages, nr_pages);
+			iov_iter_revert(iter, extract_ret);
+			kfree(pages);
+			break;
+		}
+
+		/* Call device fill for each page in the batch */
+		for (i = 0; i < nr_pages; i++) {
+			size_t full_len = (i == 0 && offset0 != 0) ? PAGE_SIZE - offset0 : PAGE_SIZE;
+			size_t this_len = min(full_len, (size_t)extract_ret - cumulative);
+			unsigned long page_off = (i == 0) ? offset0 : 0;
+
+			/* Call P2PDMA device fill API */
+			int rc = p2pdma_fill_memory(pages[i], page_off, this_len, 0);
+
+			if (rc < 0) {
+				if (will_pin)
+					unpin_user_pages(pages, nr_pages);
+				iov_iter_revert(iter, extract_ret);
+				kfree(pages);
+				return total;
+			}
+			cumulative += this_len;
+			remaining -= this_len;
+			total += this_len;
+		}
+		if (will_pin)
+			unpin_user_pages(pages, nr_pages);
+		kfree(pages);
+	}
+
+	return total;
+}
+EXPORT_SYMBOL_GPL(do_p2pdma_hole_iter);
+
 static ssize_t size_show(struct device *dev, struct device_attribute *attr,
 			 char *buf)
 {
diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
index ad041ac3252a..387b4bb6a81c 100644
--- a/fs/iomap/direct-io.c
+++ b/fs/iomap/direct-io.c
@@ -9,6 +9,7 @@
 #include <linux/pagemap.h>
 #include <linux/iomap.h>
 #include <linux/task_io_accounting_ops.h>
+#include <linux/pci-p2pdma.h>
 #include <linux/fserror.h>
 #include <linux/init.h>
 #include "internal.h"
@@ -587,9 +588,44 @@ static int iomap_dio_bio_iter(struct iomap_iter *iter, struct iomap_dio *dio)
 	return ret;
 }
 
+static bool iomap_dio_hole_is_p2pdma(struct iomap_dio *dio, loff_t length)
+{
+	struct iov_iter *iter = dio->submit.iter;
+	struct iov_iter tmp_iter = *iter;
+	struct page **pages = NULL;
+	ssize_t ret;
+	size_t offset0;
+	bool is_p2p = false;
+
+	/* Extract pages, allowing P2PDMA pages */
+	ret = iov_iter_extract_pages(&tmp_iter, &pages, length, 1, ITER_ALLOW_P2PDMA, &offset0);
+	if (ret <= 0)
+		goto out_free_pages;
+
+	if (!is_pci_p2pdma_page(pages[0]))
+		goto out_free_pages;
+
+	is_p2p = true;
+
+out_free_pages:
+	if (pages) {
+		unpin_user_page(pages[0]);
+		kfree(pages);
+	}
+	return is_p2p;
+}
+
 static int iomap_dio_hole_iter(struct iomap_iter *iter, struct iomap_dio *dio)
 {
-	loff_t copied = iov_iter_zero(iomap_length(iter), dio->submit.iter);
+	loff_t length = iomap_length(iter);
+	loff_t copied = 0;
+
+	/* Check if the destination buffer is P2PDMA memory */
+	if (iomap_dio_hole_is_p2pdma(dio, length))
+		/* Use device engine for zero-fill */
+		copied = do_p2pdma_hole_iter(dio->submit.iter, length);
+	if (!copied)
+		copied = iov_iter_zero(length, dio->submit.iter);
 
 	if (dio->flags & IOMAP_DIO_FSBLOCK_ALIGNED) {
 		loff_t aligned_copied = round_down(copied,
diff --git a/include/linux/pci-p2pdma.h b/include/linux/pci-p2pdma.h
index 873de20a2247..f3d6e9fc97cb 100644
--- a/include/linux/pci-p2pdma.h
+++ b/include/linux/pci-p2pdma.h
@@ -28,6 +28,11 @@ struct p2pdma_provider {
 	u64 bus_offset;
 };
 
+struct p2pdma_ops {
+	int (*fill_memory)(struct device *dev, struct page *page,
+				unsigned long offset, size_t len, u8 value);
+};
+
 enum pci_p2pdma_map_type {
 	/*
 	 * PCI_P2PDMA_MAP_UNKNOWN: Used internally as an initial state before
@@ -88,6 +93,11 @@ ssize_t pci_p2pdma_enable_show(char *page, struct pci_dev *p2p_dev,
 			       bool use_p2pdma);
 enum pci_p2pdma_map_type pci_p2pdma_map_type(struct p2pdma_provider *provider,
 					     struct device *dev);
+loff_t do_p2pdma_hole_iter(struct iov_iter *iter, loff_t length);
+int p2pdma_fill_memory(struct page *page, unsigned long offset,
+			size_t len, u8 value);
+int pci_p2pdma_set_ops(struct pci_dev *pdev, const struct p2pdma_ops *ops);
+
 #else /* CONFIG_PCI_P2PDMA */
 static inline int pcim_p2pdma_init(struct pci_dev *pdev)
 {
@@ -154,6 +164,20 @@ pci_p2pdma_map_type(struct p2pdma_provider *provider, struct device *dev)
 {
 	return PCI_P2PDMA_MAP_NOT_SUPPORTED;
 }
+static inline loff_t do_p2pdma_hole_iter(struct iov_iter *iter, loff_t length)
+{
+	return 0;
+}
+static inline int p2pdma_fill_memory(struct page *page, unsigned long offset,
+		size_t len, u8 value)
+{
+	return -EOPNOTSUPP;
+}
+static inline int pci_p2pdma_set_ops(struct pci_dev *pdev,
+		const struct p2pdma_ops *ops)
+{
+	return -EOPNOTSUPP;
+}
 #endif /* CONFIG_PCI_P2PDMA */
 
 
-- 
2.53.0

