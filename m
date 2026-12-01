Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144041;
	b=MZO1vx89y6+slmWHRx8O3yY9W9CshuvDjkoUjxkmBdWDqo9lOmehf2NssnDGrh6739X9
	 RCS1QOO1nDBKDrRprnJLuwxNp7OpXbEtPABj/at7kVCdFv02pnH22PqbSCRL5gi7QknMW
	 lJazmoaituMmNC7C8yAR99thS1uF1iKOv3amcOUQOMh/Md2ll1PTqz2Ma3I1jOtlyu8mN
	 zAcX+WXQOAZFJiWaSH9AOMeASTGrPJaCH9PaybDHdHJKuWtENVviGe1MNtAUXiJR5w+sZ
	 1RU9Mi4H/jzqeFPDBpFIrSfOjNtsqqvS0V+KG3+sANKnPdyDRooAahb/JveALn5ppkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144041;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:
	 Content-Type:X-Sendblock-Type:CMS-TYPE:cpgsPolicy:X-CFilter-Loop:
	 X-CMS-RootMailID:References;
	bh=oyhhSpZmJz7wVQVYLorLUka4dm3swAvBNM6pIQUwD8I=;
	b=QiwjKkn2EGLtiyHVzeoCEsVOslMO1jsGxf5OThd95e8MBzHPc2NDYt6NoTyOw9jTmcIB
	 0Waie4ngxSRub537Os9ktnddJwaPrg6mHBM5pFRrueLcT7X7i6Yzan4APNx+1HzKzsY34
	 +f+Ovc9NS28xKO0+EzDYUNhlz2uuXVrvJUsvk5kAcNisgS9vbn2GELaZ02G151fJyJE5G
	 xpWRKZ5EZa1OewW2x5OxoLnkUk+MQmtl6eFkuHsSrlZw8nlEF1SfaaOebOxCOfrwJPztO
	 RYsCzg86Gk/g1gfJtgyNJpdeCIhvwGWIHhoRxxzlbpLdUV89hOyS/95fHlNJUFYSFew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b="htLZ/ffE";
	arc=none smtp.remote-ip=203.254.224.34
Received: from mailout4.samsung.com (mailout4.samsung.com [203.254.224.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFFE7606A329;
	Tue,  1 Dec 2026 16:53:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFFE7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=htLZ/ffE
Received: from epcas5p1.samsung.com (unknown [182.195.41.39])
	by mailout4.samsung.com (KnoxPortal) with ESMTP id 20261201165351epoutp04c74a823f14cb1350cf38ed9f9f7efd0b~tL3sC8J332520125201epoutp04K;
	Tue,  1 Dec 2026 16:53:51 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com 20261201165351epoutp04c74a823f14cb1350cf38ed9f9f7efd0b~tL3sC8J332520125201epoutp04K
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796144031;
	bh=oyhhSpZmJz7wVQVYLorLUka4dm3swAvBNM6pIQUwD8I=;
	h=From:To:Cc:Subject:Date:References:From;
	b=htLZ/ffElFMDXHfiDUo8m3TCuyxx1H1bAtAW0Ksy68nL2Slc3ejVSX+xnRdX8yOR4
	 eJTF6ti5Fvz4a1wNSEbmLIJZVeOwYBdo2K19cxJVcJ/vyc2HNTxjWkmwJmONR5IzIB
	 x+jOwHycBsrYFgZ0lsjoPqaKF6CCZt88LSgEs464=
Received: from epsnrtp04.localdomain (unknown [182.195.42.156]) by
	epcas5p3.samsung.com (KnoxPortal) with ESMTPS id
	20261201165350epcas5p3d6da7dfba381a1b889e1198c2e11cfb6~tL3q9SIQQ2010620106epcas5p3f;
	Tue,  1 Dec 2026 16:53:50 +0000 (GMT)
Received: from epcas5p4.samsung.com (unknown [182.195.38.94]) by
	epsnrtp04.localdomain (Postfix) with ESMTP id 4jf6RK66pKz6B9m5; Tue,  1 Dec
	2026 16:53:49 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPA id
	20261201160117epcas5p2ec8720e93d2041c09b70d41eed40efd1~tLJyIklpg0902409024epcas5p2E;
	Tue,  1 Dec 2026 16:01:17 +0000 (GMT)
Received: from green245.samsungds.net (unknown [107.99.41.245]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261201160112epsmtip17358ed1035e877bc7b340b9a380cb16a~tLJuKPjkx0935309353epsmtip17;
	Tue,  1 Dec 2026 16:01:12 +0000 (GMT)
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
	<nj.shetty@samsung.com>, linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-block@vger.kernel.org,
	linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org,
	linaro-mm-sig@lists.linaro.org, nvdimm@lists.linux.dev,
	linux-ext4@vger.kernel.org, io-uring@vger.kernel.org
Subject: [RFC PATCH v3 00/13] fs: dma-buf direct I/O for XFS and ext4
Date: Tue,  1 Dec 2026 21:29:20 +0530
Message-Id: <20261201155938.3028275-1-nj.shetty@samsung.com>
X-Mailer: git-send-email 2.39.5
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
X-CMS-MailID: 20261201160117epcas5p2ec8720e93d2041c09b70d41eed40efd1
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261201160117epcas5p2ec8720e93d2041c09b70d41eed40efd1
References: <CGME20261201160117epcas5p2ec8720e93d2041c09b70d41eed40efd1@epcas5p2.samsung.com>

This series extends io_uring dma-buf registered buffers from block
devices to direct I/O on XFS and ext4 files.
It combines the XFS [1] and ext4 [3] series and builds on Pavel's work
to share a registration across files [2].

A new dma_buf_io_tag() file operation returns a tag for the device a
file does I/O to, or 0 if it can't do dma-buf I/O.
One registration serves all files with the same tag.
Block devices use the disk sequence number.
ext4 and XFS use the tag of the device holding the file's data, namely
s_bdev for ext4, and the data or realtime device for XFS.

Paths that copy data through the CPU refuse dma-buf iterators, namely
buffered fallbacks, DAX, holes inside the file, inline data, bounce
buffers, the blk-crypto fallback and integrity metadata.

Changes since [1], [2] and [3]:
- Merge the XFS and ext4 series.
- Replace the struct file field of [2] and FMODE_CAN_DMABUF_IO of [3]
  with a dma_buf_io_tag() file operation.
- Refuse I/O to another device with the tag, instead of one context
  per device.
- Use the disk sequence number as the block device tag instead of the
  gendisk pointer.
- Step over holes past EOF in iomap (Yun Wang).

[1] https://lore.kernel.org/linux-xfs/20261016091919.971295-1-anuj1072538@gmail.com/
[2] https://lore.kernel.org/all/7165ab453cc680276b88f47f9ae89bc4967543cd.1793751001.git.asml.silence@gmail.com/
[3] https://lore.kernel.org/all/20261113070621.273953-1-mengmeng.zhao@linux.dev/

Mengmeng Zhao (4):
  iomap: don't ask for a buffered fallback for dma-buf iterators
  blk-crypto: refuse dma-buf bios in the fallback path
  dax: refuse dma-buf iterators in dax_iomap_rw()
  ext4: support dma-buf registered buffers for direct I/O

Nitesh Shetty (6):
  block: factor out bdev_init_dma_buf_io_ctx()
  dma-buf-io: add tags to share a context between files
  block: set dma-buf-io tag for block files
  dma-buf-io: require O_DIRECT and a tag in dma_buf_io_ctx_create()
  iomap: add dma-buf direct I/O guards
  xfs: support dma-buf registered buffers for direct I/O

Pavel Begunkov (3):
  io_uring: add data to dma-buf conversion helpers
  io_uring/dma-buf: switch to tag file filtering
  io_uring/dma-buf: get rid of struct io_buf_dma

 .../filesystems/iomap/operations.rst          |  3 ++
 block/bdev.c                                  | 28 +++++++++++
 block/blk-crypto.c                            |  8 +++
 block/fops.c                                  | 16 +++---
 drivers/dma-buf/dma-buf-io.c                  | 16 ++++--
 fs/dax.c                                      |  4 ++
 fs/ext4/ext4.h                                | 10 ++++
 fs/ext4/file.c                                | 45 +++++++++++++++--
 fs/iomap/direct-io.c                          | 49 +++++++++++++++++--
 fs/xfs/xfs_file.c                             | 40 +++++++++++++++
 include/linux/blkdev.h                        | 18 +++++++
 include/linux/dma-buf-io.h                    | 19 +++++++
 include/linux/fs.h                            |  1 +
 io_uring/dma-buf.c                            | 19 ++-----
 io_uring/dma-buf.h                            | 24 +++++----
 15 files changed, 257 insertions(+), 43 deletions(-)


base-commit: 71da94f340e4edf35a3995f38d47bc754aeb6819
-- 
2.47.3

