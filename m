Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199674;
	b=nZiCL2EhW2hYny4R7mTZOd8to3geazx5kcO20OTKD8+PjpjaRninsCuMbCaOYSGvTZ4T
	 5PpFuUzG87hXsQiRxykyBqK3Iu0/gicOAWrAV0vIq7g7w6PUrzpk9lOFWjPU40cyEd+Mp
	 p57bZLcEP8hKcsSwbMdbNPoevTV3haBwkVD6oDajo8baQCqKM79yQPdSb+CsDuFGBqm86
	 NDuTHrUs+4Z5wjo94UkRB3BEvy5VQ3ztP5MzGWCmONVQrb/ZbiIMu0i0U+ZdKv6GjL8UT
	 QyCDEvoKk6bcU0JwOzAdRgXmrW2FQ+TOyfOhY8gj0j3HHeUsCo035x/75U+ADO9MYcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199674;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-SRS-Rewrite;
	bh=GdSvRGeDEWj8Iwz+VmfKcc/s9ayWDTrsKOH9szeqPRE=;
	b=DBKGOJdHBJyVHJrFiNzxQ4u9Vo0qyZZDUzRvlScAL/mUBtgKkm57594Zt6vhm2n0t9xX
	 EfnAF0gOPfdfN6nBFfldRTpn0P2cE5QOxI6fax0YHU2UiE7z8V+P1TyOd9ahGWgWtowVx
	 Lj9N6HnCNU4m2q+7FF+9HtS342FVE0NSuJRXZouplXtHPk5rERXmwvLkPNylSlKB4Otq2
	 m3EAmpMkVlxQmTiBHwoDM93QEt2eRDK0rVrD+dOWrwtlnR4wOecswDC7VNIeLGKxT+6vR
	 g6Br78Otk3cH9aoAL3/AlxcwXmcNtbQL9kRsdOOG3F96m/EG89o6nbFaSyjybc2L+0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=lst.de;
	spf=none smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MA0rGuw2;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2DC6606A31A;
	Wed,  2 Dec 2026 08:21:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2DC6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MA0rGuw2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
	Content-ID:Content-Description:In-Reply-To:References;
	bh=GdSvRGeDEWj8Iwz+VmfKcc/s9ayWDTrsKOH9szeqPRE=; b=MA0rGuw2UBxrJL/lo9Sco+pHjB
	la7ueufHJt82k8M3Qs7SxCpf1P3qYOY/zwb6gGljSkPoQbBgrUv3MGZNCmHj+0oStyStoxl0MHC3S
	g3EPzyIDXKtxdmdpVW4ERjQ9PnC2zQ1sobZJVJxbau5RNahy1JBX+hTbJSkCe3rIisl5sUonwqHeC
	0zcWb+/YtS4kISk7CsnDCOUkHhKXK7sWfcLqogevaupxoEEIZiOsixM6mqxZvOE+JM4jL9C5RrIA+
	WCP19j+JhP6XyBu6SdAARutHC1NkOulDOSByIitrKs7XuKXjaAqyBeSqxr9qNwoeursTMStmvc7cT
	jsAH9Niw==;
Received: from 2a02-8389-2301-9f00-1d8d-b225-bb4b-bd8f.cable.dynamic.v6.surfer.at ([2a02:8389:2301:9f00:1d8d:b225:bb4b:bd8f] helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYfaL-0000000Adnk-0Aw1;
	Wed, 02 Dec 2026 08:21:05 +0000
From: Christoph Hellwig <hch@lst.de>
To: brauner@kernel.org
Cc: linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	changfengnan@bytedance.com
Subject: [PATCH] iomap: don't call sb_init_dio_done_wq from the simple dio read path
Date: Wed,  2 Dec 2026 09:20:58 +0100
Message-ID: <20261202082058.1799710-1-hch@lst.de>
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
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

Since commit bcb0d867a601 ("iomap: use bio_complete_in_task for
buffered simple dio read failures"), the simple read path doesn't
ever use the per-sb dio aio workqueue, so don't initialize it.

Signed-off-by: Christoph Hellwig <hch@lst.de>
---
 fs/iomap/direct-io.c | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
index f00b0841fdd0..0d6ce1a30b2c 100644
--- a/fs/iomap/direct-io.c
+++ b/fs/iomap/direct-io.c
@@ -1001,13 +1001,6 @@ ssize_t __iomap_dio_read_simple(struct kiocb *iocb, struct iov_iter *iter,
 		goto out_dio_end;
 	}
 
-	if (unlikely(!iomi->inode->i_sb->s_dio_done_wq &&
-			!is_sync_kiocb(iocb))) {
-		ret = sb_init_dio_done_wq(iomi->inode->i_sb);
-		if (ret < 0)
-			goto out_dio_end;
-	}
-
 	trace_iomap_dio_rw_begin(iocb, iter, 0, 0);
 
 	bio = bio_alloc_bioset(iomi->iomap.bdev,
-- 
2.53.0

