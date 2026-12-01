Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144103;
	b=TYKLFXkrccpAUOo14JNZNlPk7dZSHjXa6tV10LGSTBwEX0qJ1a04yNe/5P6N/a9KiUuG
	 jVGEWh1mMMCpByfVjghmV2JTZtewS345AtzTqXxej1i0VCd6A2Z/nP19h6rXXhHo0RXJg
	 hZv/X+xM1gO0Wq+/ZH/Kg14Ti0YVpP9HQn6W7tRAuXyPP5IgeuECbEW2Uz1L1QHadtUmb
	 Dzhws/D/fQR8loff90H485l99uWR+xeErlNG5sMWk3EuZmJ4No3/MNeDFeUI90RGTvFsw
	 ZHVA8Yw59WCvEYo5Cz7kRJ6xJFj/KwjQ5e7ivA20UMJUl1EeGdCI3krUCJtXHeNQWvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144103;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:cpgsPolicy:
	 X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=XvTF/C8f7kD81skB9dDeCkfmbJdME/CwPRlEC6vbgbU=;
	b=svezGtiwGKB5aXcyTpDzoyeHDD4hL5f5whoTeZFkUd6BDVsBm5o0+sajVpuksNFgdc7X
	 U1OPkvE9ACIQ8Zm9ywPTvX43xfqNoeD7yMq8HcNr6g9sxHGII4Bg2TeAOmzj4AtsrKUBw
	 URAhgf8QJ+s7BpRoxJqNHG3RLW8hzlMMMU/nxRqiNg0V0yJl5WXuqVlZmnGjiBe67iy0v
	 rWQLRESNFmDSPcxIZNZP4U5nPpBMOk+EZIjdv0hGm98fvMs1m5Pp0aK0hrqsNlLMXnC3Q
	 jzeMq2cjSnU9gRuvNQIIg7D4G8LXSTm7n1CXAzrnJpLQRqrQONlW5iEo6saBJPzxM/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=NZ4yO5km;
	arc=none smtp.remote-ip=203.254.224.24
Received: from mailout1.samsung.com (mailout1.samsung.com [203.254.224.24])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEDCE606A32F;
	Tue,  1 Dec 2026 16:55:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEDCE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=NZ4yO5km
Received: from epcas5p3.samsung.com (unknown [182.195.41.41])
	by mailout1.samsung.com (KnoxPortal) with ESMTP id 20261201165500epoutp01dd1aec88e2ad36a2febc8ab1a5071002~tL4sae5ak1656516565epoutp01e;
	Tue,  1 Dec 2026 16:55:00 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.samsung.com 20261201165500epoutp01dd1aec88e2ad36a2febc8ab1a5071002~tL4sae5ak1656516565epoutp01e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796144100;
	bh=XvTF/C8f7kD81skB9dDeCkfmbJdME/CwPRlEC6vbgbU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=NZ4yO5kmqDohD0uos/1OEcrNI2hQioZ3f9hkkHj/hLfTAHEgQZl5YZnB0hzgmFKKo
	 ARwVk8+HS8OkY/ElPLMpiAfmi4N/7hDR9wI641pTjNNUZJassCsJjy3KqaKkQmWbJN
	 IWf8Ac47FAyO9E3qlmyiLVZGhQi+E8/23GtA4XbY=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPS id
	20261201165500epcas5p19b68fd98ae1c834398381b273c27778a~tL4sJcIDB0679406794epcas5p1s;
	Tue,  1 Dec 2026 16:55:00 +0000 (GMT)
Received: from epcas5p2.samsung.com (unknown [182.195.38.93]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jf6Sg4MTrz3hhT3; Tue,  1 Dec
	2026 16:54:59 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPA id
	20261201160304epcas5p2520289c43ce1b624d18948f74f14a601~tLLVyVHh_0735107351epcas5p2l;
	Tue,  1 Dec 2026 16:03:04 +0000 (GMT)
Received: from green245.samsungds.net (unknown [107.99.41.245]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261201160259epsmtip13ab3dbc0cdc03e988e7c2acb5d034ac0~tLLRea_sw0764207642epsmtip1j;
	Tue,  1 Dec 2026 16:02:59 +0000 (GMT)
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
Cc: gost.dev@samsung.com, nitheshshetty@gmail.com, Mengmeng Zhao
	<zhaomengmeng@kylinos.cn>, Li Wang <liwang@kylinos.cn>, Anuj Gupta
	<anuj20.g@samsung.com>, Nitesh Shetty <nj.shetty@samsung.com>,
	linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org, linux-media@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org,
	nvdimm@lists.linux.dev, linux-ext4@vger.kernel.org, io-uring@vger.kernel.org
Subject: [RFC PATCH v3 09/13] iomap: don't ask for a buffered fallback for
 dma-buf iterators
Date: Tue,  1 Dec 2026 21:29:29 +0530
Message-Id: <20261201155938.3028275-10-nj.shetty@samsung.com>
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
X-CMS-MailID: 20261201160304epcas5p2520289c43ce1b624d18948f74f14a601
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261201160304epcas5p2520289c43ce1b624d18948f74f14a601
References: <20261201155938.3028275-1-nj.shetty@samsung.com>
	<CGME20261201160304epcas5p2520289c43ce1b624d18948f74f14a601@epcas5p2.samsung.com>

From: Mengmeng Zhao <zhaomengmeng@kylinos.cn>

-ENOTBLK tells the file system to retry the write as buffered I/O.
A dma-buf iterator has no pages, so it can't, and the write would end
as a zero-byte success.

Return a real error instead. A busy folio becomes -EAGAIN.
Other invalidation errors are returned as is.
-ENOTBLK from the file system's iomap_iter_next_fn callback becomes
-EOPNOTSUPP if nothing was transferred, while a partial transfer still
returns its progress.

Only files with a dma-buf I/O tag reach these branches.
XFS and ext4 add the tag in the last two patches.

Signed-off-by: Mengmeng Zhao <zhaomengmeng@kylinos.cn>
Signed-off-by: Li Wang <liwang@kylinos.cn>
Signed-off-by: Anuj Gupta <anuj20.g@samsung.com>
Signed-off-by: Nitesh Shetty <nj.shetty@samsung.com>
---
 Documentation/filesystems/iomap/operations.rst |  3 +++
 fs/iomap/direct-io.c                           | 16 ++++++++++++++--
 2 files changed, 17 insertions(+), 2 deletions(-)

diff --git a/Documentation/filesystems/iomap/operations.rst b/Documentation/filesystems/iomap/operations.rst
index a5784dee0850..1760021183e1 100644
--- a/Documentation/filesystems/iomap/operations.rst
+++ b/Documentation/filesystems/iomap/operations.rst
@@ -519,6 +519,9 @@ Return Values
    cache before issuing the I/O to storage.
    The ``begin`` or ``end`` functions may also return
    this value.
+   A dma-buf iterator cannot fall back to buffered I/O, so it gets
+   ``-EAGAIN`` when the failure is retryable and ``-EOPNOTSUPP`` when no
+   data could be transferred.
 
  * ``-EIOCBQUEUED``: The asynchronous direct I/O request has been
    queued and will be completed separately.
diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
index 1cd907204501..be7f3ef57d8a 100644
--- a/fs/iomap/direct-io.c
+++ b/fs/iomap/direct-io.c
@@ -718,7 +718,9 @@ static int iomap_dio_iter(struct iomap_iter *iter, struct iomap_dio *dio)
  * completing partial requests asynchronously.
  *
  * Returns -ENOTBLK In case of a page invalidation invalidation failure for
- * writes.  The callers needs to fall back to buffered I/O in this case.
+ * writes.  The callers needs to fall back to buffered I/O in this case.  A
+ * dma-buf iterator cannot use that fallback, so it gets -EAGAIN when the
+ * failure is retryable and -EOPNOTSUPP when nothing was transferred.
  */
 struct iomap_dio *
 __iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
@@ -818,7 +820,7 @@ __iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
 		/*
 		 * Try to invalidate cache pages for the range we are writing.
 		 * If this invalidation fails, let the caller fall back to
-		 * buffered I/O.
+		 * buffered I/O unless the iterator cannot be handled there.
 		 */
 		ret = kiocb_invalidate_pages(iocb, iomi.len);
 		if (ret) {
@@ -832,6 +834,13 @@ __iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
 					 * the caller tries again.
 					 */
 					ret = -EAGAIN;
+				} else if (iov_iter_is_dmabuf_map(iter)) {
+					/*
+					 * a busy folio is transient, let the
+					 * caller retry the direct write
+					 */
+					if (ret == -EBUSY)
+						ret = -EAGAIN;
 				} else {
 					/* fall back to buffered write */
 					ret = -ENOTBLK;
@@ -879,6 +888,9 @@ __iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
 	if (ret == -ENOTBLK) {
 		wait_for_completion = true;
 		ret = 0;
+		/* a partial transfer is still reported as a short I/O */
+		if (!dio->size && iov_iter_is_dmabuf_map(iter))
+			ret = -EOPNOTSUPP;
 	}
 	if (ret < 0)
 		iomap_dio_set_error(dio, ret);
-- 
2.47.3

