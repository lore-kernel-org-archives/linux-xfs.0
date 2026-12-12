Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079923;
	b=uh2DjFCA/y+9vxWn8jzfxKFEx5ZMfFTaq2VN4eMk2oAVCBst2AMVncSbEvHiwHLMH7ji
	 haVHxZwChhAHrj9vtZandRhXnjcLZKBgRvGx0KXIkzumEFeHnA1mQ59ANH96RxE2wX6vy
	 vAaZ82vFByQFoP+ujvtxG7GqHkn3LqpumJcW96/4keW228FOOcBNZ/Is1AlJ7keTO2A9I
	 m9Z0F2svUtHEGs88GUoK0BMC8auBciI+bIwpoHn2yWTrj+pFMHLDT08uWzRC4Bbn02fDX
	 VwuDhiEKzbKXwkswliKzYJPkykVROXLlJPtgKw8zP59ltQ+2ic9rm9QqNp9IMGPJl9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079923;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=ydPYI7EjPGH5WIdu75T2ZrfJ8y+zqnsLdgmsMLFCX1Y=;
	b=PqrLdWMYgCH5s1pvrSnDvR9CE+UPzD5wIVbpxiEYBedv0VCmSr1Pzc4nz1w0PJyaDwEm
	 2EqFQIUgG1YtNaHE+78PScmdA6xhJvPDkd4bVMH4LegRgFA7kwUT9V9IsPaIy71DTK/zU
	 DfujieMGPtL/NTSjNT5z3pk/QN9zLtjNi5Tg204plV8mCRbAYDDUXIECByqVGzvVyXD2x
	 Lf0eBTa52Pcr5bd7Tf3kb2/2RpLqM6uHlXZY6mK6BKW7+y/7zduzaICBeCiR2nzAP6EWH
	 YF/gg/fcVuSskWMWMf9hKjEt0Rfu0AJ9W7R7PMuSh0WcuDliUkYa1ZX7CCZMS2zfHOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=jWeNki5W;
	arc=none smtp.remote-ip=117.135.210.6
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF0D6606A31A;
	Sat, 12 Dec 2026 12:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF0D6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=jWeNki5W
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=yd
	PYI7EjPGH5WIdu75T2ZrfJ8y+zqnsLdgmsMLFCX1Y=; b=jWeNki5WKjGJuzYvHH
	bAOtIn7bQ7h5ZW8Qdbhw27WLMqoyp0R+idhKBM0vaMSOUUSz25jS4evf1YyGDfEf
	UyWrSg7P+gtWNR9bJUK25QF/tEkpmd+Z9ZGnbMmqDnAqyQzh31elzPAqsxNQrc2y
	O7ri1+5aC6jYQZRVcWtoh2DUY=
Received: from pbo.. (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3t_FVQx1rSE+yFA--.55805S2;
	Sat, 12 Dec 2026 20:51:34 +0800 (CST)
From: Zizhen Liu <pointerliu@126.com>
To: Christian Brauner <brauner@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>,
	"Darrick J . Wong" <djwong@kernel.org>,
	linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zizhen Liu <pointerliu@126.com>
Subject: [PATCH] iomap: don't read iocb->ki_pos after queueing a simple direct read
Date: Sat, 12 Dec 2026 20:51:31 +0800
Message-Id: <20261212125131.1483327-1-pointerliu@126.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wD3t_FVQx1rSE+yFA--.55805S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WFWUArW5CrWkAw4xAFW5ZFb_yoW8Zr1DpF
	4qkF9xKw4xJrWxuwnrXF4kC34Iya4DZrW5Gr18uay3Arn8Cr13WF10kF9Yva15ArsrJ3y2
	qr4kKa4rtr4YvrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0ziGXdUUUUUU=
X-CM-SenderInfo: hsrl035huox3a6rslhhfrp/xtbBlhYIj2sdQ1YGZgAA3E

__iomap_dio_read_simple() should not access iocb after calling submit_bio()
on an asynchronous direct read because the simple direct I/O path holds no
submitter reference on the kiocb.

Currently, __iomap_dio_read_simple() calls submit_bio(bio) and then reads
iocb->ki_pos for trace_iomap_dio_rw_queued(), introduced by
commit 335d4b6201ac ("iomap: decouple simple direct I/O reads from
iomap_dio_rw") replacing iomi->pos with iocb->ki_pos. Once submit_bio()
is called, iomap_dio_simple_end_io() owns the kiocb and invokes
iocb->ki_complete(), where asynchronous in-kernel callers such as the LIO
fileio backend free the object embedding iocb, resulting in a slab
use-after-free read when the tracepoint is enabled. This is the same
bug class fixed in commit a63f17c4caca ("ext4: don't use the kiocb
after a direct read was queued").

Pass iomi->pos instead of iocb->ki_pos to trace_iomap_dio_rw_queued() so
iocb is not touched after submit_bio().

Discovered by an LLM-driven Linux kernel vulnerability discovery tool
developed for academic research, and verified in QEMU on mainline v7.4-rc6.

Fixes: 335d4b6201ac ("iomap: decouple simple direct I/O reads from iomap_dio_rw")
Cc: stable@vger.kernel.org
Signed-off-by: Zizhen Liu <pointerliu@126.com>
---
 fs/iomap/direct-io.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
index 1326cb0af0d3..813da51f194f 100644
--- a/fs/iomap/direct-io.c
+++ b/fs/iomap/direct-io.c
@@ -1059,7 +1059,7 @@ ssize_t __iomap_dio_read_simple(struct kiocb *iocb, struct iov_iter *iter,
 	}
 	bio->bi_end_io = iomap_dio_simple_end_io;
 	submit_bio(bio);
-	trace_iomap_dio_rw_queued(iomi->inode, iocb->ki_pos, iomi->len);
+	trace_iomap_dio_rw_queued(iomi->inode, iomi->pos, iomi->len);
 	return -EIOCBQUEUED;
 
 out_bio_release_pages:
-- 
2.43.0

