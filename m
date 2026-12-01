Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144114;
	b=jZdKLG4ENOooMRn10HxaglapO1f83HblAP8MrG6tHTEy4h/jMTke68hnAx9dH3sp0vHw
	 fuH4xI+s0Gf/3sGuT8gNZov0PqQz9yGT/o3Jp9F0QRQk14By0xrDpzdamRpCULEkH09Dj
	 WRO1pHciZIKuZmtWwFVItPy71dk4ijalCm4Fd5IbCB5i9KpnWuU8nOO4xvjxblNCy+k+h
	 o3W9Cd312/C+UXdmg4iiyS8+mIGk2GlzGJapJdEUOfo/7auBzR2OrDsqIu1SAQLrNPlLK
	 YFdXdBUvuR6Y/Mj8nI1dLY70Dq/c1xOCbPAXuKzGLAVyV+7qcDZApz1cKKo4CanRIFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144114;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:cpgsPolicy:
	 X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=5wMpv/GytcUW6BQASF8z64x+qhYIGoPdLeK5GH5smdk=;
	b=nI0ZNYMZxnZA5E3JPaIIgusRo6x2eG7iyZwBRMXrYeBuhoKx7R/6nkprBQxnYpxoqvEj
	 BFxwg+ZiSwst+gCZg0pFQpBZQr8dhrZljN4gCJ0dQIcI7fBGGDD+X432myD/BxfgEVJDN
	 /wThkBAHpnpaS3SjwDD1LN525kf5lRQ36HiaJyXGD4NrKRa3EK2wnJAYp8DE2IRJVo7dM
	 nokPJZq+qLi32nNE0Hm15rTiyLK6LSP9PLdonabRE0LL31167Vn9SH/ueUKMsCLm5lgYQ
	 lj277qHeDBfHYAFZWBYWKEB7UHRD0c1g1/6fRCBsABy0ofDM/x0gpzKihHpQvikTSQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=JkQ2SZKX;
	arc=none smtp.remote-ip=203.254.224.33
Received: from mailout3.samsung.com (mailout3.samsung.com [203.254.224.33])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C5F1606A329;
	Tue,  1 Dec 2026 16:55:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C5F1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=JkQ2SZKX
Received: from epcas5p3.samsung.com (unknown [182.195.41.41])
	by mailout3.samsung.com (KnoxPortal) with ESMTP id 20261201165510epoutp031cf37bc965c95253739fa50eb418c74a~tL41Dblag2506325063epoutp03M;
	Tue,  1 Dec 2026 16:55:10 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout3.samsung.com 20261201165510epoutp031cf37bc965c95253739fa50eb418c74a~tL41Dblag2506325063epoutp03M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796144110;
	bh=5wMpv/GytcUW6BQASF8z64x+qhYIGoPdLeK5GH5smdk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=JkQ2SZKXPhG2wA8aAzrwjjPuUN4beNChmVi5sqMv4X28HhqZqx25e60X33kE6e4Hm
	 fyRaWXNzohpMpj8SYV1CVJKhjqVqOatXKe6VA3vzbgdU42aITQR+RhV/tjgbxd658Q
	 YrWT27bvIK1k4P1mpQKqQZdNQbkPIOUWsbQ7g2dc=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPS id
	20261201165509epcas5p2581fa293f3e0fd0e14f032ca3e93bbcd~tL40pmAy22576325763epcas5p2B;
	Tue,  1 Dec 2026 16:55:09 +0000 (GMT)
Received: from epcas5p2.samsung.com (unknown [182.195.38.92]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jf6Ss087Vz3hhT3; Tue,  1 Dec
	2026 16:55:09 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPA id
	20261201160324epcas5p4b0d74d1f10500817ffd865ccd5d8044d~tLLo_EWOj1015210152epcas5p4f;
	Tue,  1 Dec 2026 16:03:24 +0000 (GMT)
Received: from green245.samsungds.net (unknown [107.99.41.245]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261201160320epsmtip10fd39e657d01da9c201021f4dac4d42a~tLLkqwO2N0876108761epsmtip1P;
	Tue,  1 Dec 2026 16:03:20 +0000 (GMT)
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
Subject: [RFC PATCH v3 11/13] dax: refuse dma-buf iterators in
 dax_iomap_rw()
Date: Tue,  1 Dec 2026 21:29:31 +0530
Message-Id: <20261201155938.3028275-12-nj.shetty@samsung.com>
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
X-CMS-MailID: 20261201160324epcas5p4b0d74d1f10500817ffd865ccd5d8044d
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261201160324epcas5p4b0d74d1f10500817ffd865ccd5d8044d
References: <20261201155938.3028275-1-nj.shetty@samsung.com>
	<CGME20261201160324epcas5p4b0d74d1f10500817ffd865ccd5d8044d@epcas5p4.samsung.com>

From: Mengmeng Zhao <zhaomengmeng@kylinos.cn>

DAX copies data through the CPU, so it can't use a dma-buf iterator.
XFS and ext4 give DAX inodes no tag, so this is a safety net for other
callers.

Signed-off-by: Mengmeng Zhao <zhaomengmeng@kylinos.cn>
Signed-off-by: Li Wang <liwang@kylinos.cn>
Signed-off-by: Anuj Gupta <anuj20.g@samsung.com>
Signed-off-by: Nitesh Shetty <nj.shetty@samsung.com>
---
 fs/dax.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/dax.c b/fs/dax.c
index 9d161d7ef3ef..feea8eae52c1 100644
--- a/fs/dax.c
+++ b/fs/dax.c
@@ -1753,6 +1753,10 @@ dax_iomap_rw(struct kiocb *iocb, struct iov_iter *iter,
 	if (!iomi.len)
 		return 0;
 
+	/* a dma-buf iterator has no CPU-visible pages to copy through */
+	if (iov_iter_is_dmabuf_map(iter))
+		return -EOPNOTSUPP;
+
 	if (iov_iter_rw(iter) == WRITE) {
 		lockdep_assert_held_write(&iomi.inode->i_rwsem);
 		iomi.flags |= IOMAP_WRITE;
-- 
2.47.3

