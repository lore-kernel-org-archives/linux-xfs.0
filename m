Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951210;
	b=OruECFApweGR9aF3+jq10FxWukJKBfQxDyND834cnFXXHsAnd8XkFhs8S2+yY6l07s1y
	 ZizXNp7m/qGCY57A33+3JuheUtV9i9lNYOtAIv5gBwWy/m/gLyUTmi2zgWyD+oR5WVJsC
	 MS8ZBFZWaYwvJN5Nrn4mKWmDVH0mzdtyYacyDYpr284LdjDH3fhAmoIIbcRHFa9yOjDty
	 ZWOyDT8oL6kD1NOs/H2vAuDG+XbliHsQ6aWYJf2P2Iu7IudbPpKeGX8O+UgSrkWYnCG2u
	 o/RyyblEfX+Epiqiv5Ojz2sewMNvy2LKb5TfAU7sADcmOdMpImn3DRKREU80OPmZ62A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LfwvlDNWQe4rrF0jm3z3ragOq9dLr58bhs9TCipNg5s=;
	b=ruYP6yOyJIUjNBgpUJHR1NJ1tYxbwdMdcy5clzRJIzLxPkCmvEs3gE18nPUl3vYvlJEL
	 /aYPzMmF/Y4R4d92rQ7jjTAancgnqrxYy9CKGoDgnrbrYEm+8RD7ueuj2+OfhweDhJJ3W
	 j1O1BBKJO3aLnUj0dtzdCeX14wUUz0nix5xhmfcscLiLNJMYf4Clc+gSXD0KszovSYgcI
	 KZWMpMDF2n9MCTF0gBolbiZAm7FjfA8H5bvIRi6onY1YS612y1xX4CbAWvPEzCFAfvbck
	 5tKgtcZwG/adIeTAWfgVLLXZ8EIL6Rq//m7BWgpQ3xirzGaMP91fre7cEqFBtOryAhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ABS6I3m6;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D2A9606A682
	for <linux-xfs@vger.kernel.org>; Fri, 11 Dec 2026 01:06:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D2A9606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ABS6I3m6
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b4fb5d96b3so1827787b3.1
        for <linux-xfs@vger.kernel.org>; Thu, 10 Dec 2026 17:06:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796951208; x=1797556008; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LfwvlDNWQe4rrF0jm3z3ragOq9dLr58bhs9TCipNg5s=;
        b=ABS6I3m6JDurZN+vyH8XlN7UbABK8uZF+4zow/pSmps4hFoyJ3jf6O1qBnQ9WnH1io
         dvzDAlbgO1t1IzLdGjI+dkjXbBUVBvoBAg3dkdt+bTYMdyRk+TVrHcyug4TUBfGBzj6d
         Jp1YSAw/a3gyCY+awyv5tq+TEG+Euf0S9J2R6Uct4tQ7uGHRpR5M0CAbFGGVx1ZZF02c
         lh5KBGj7SXRTvY1lrrttO6X/BmQiqfQKNxzMum3HSX8Ld6QJlNTCJ8k3Ql/cnZsIytix
         SaRwdBU/fyBBDvzj7XkAvcGyiby7BdBQF7D7WcnQ855Iqqb2/F02HPoxPGknkCL9adDC
         ljPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951208; x=1797556008;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LfwvlDNWQe4rrF0jm3z3ragOq9dLr58bhs9TCipNg5s=;
        b=NwcjZQYqyTAmBOaezC4M0eojcc6F3P4frxBT+SA49cms+RMnY6dAfuPD4KRJIuBL06
         AKiRRjqSEh1PRg85MqbooQnl3kVDbVp+AO/6tR5jI06/dGNA32UuIQqTElwRsm6If+Cv
         h2Fx4/tknYzKeR7N84WfBXyURQyU3xnVw1M1IfKE5YEQ45+bqIzE2fHJ2T7vuuC/svGy
         pnOm1YU9xGxrNQ05+Cc0l+2wWndLCecdlMq/5p9SvczCCjm1ckQ6b12KcRhwTb5UUPou
         BNWvY2XU84pmRAANujfpgtDFGcCbZ0UYbQVFfg7ZMFw6O499HvIaDhsV2XNR4TBN5sr0
         ounA==
X-Forwarded-Encrypted: i=1; AL+hErGBy1PHsyHuGhcndBcrok4hOXsoGkvJSOa7XFTqgxH3EnHX2aqTvlb3xqFkPjnVmGHySQQN7KA2kL0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Lk/yuP/oEgfAb7BIQcTMOwkdRTwWhPdcmd+lK6kRl0HmTx5KL
	mDOD0/BLjV2esk0lzojOA+8pdAndHgeOSHX14eCbfICOc2AjSgqzd/Gdp7wOVQdbDmg=
X-Gm-Gg: AZFdTZcyudkcjdt7Q9iFES2rveQqkRVSG3caXi5U2+wNxjk02h2+3C0E0a94LLY65gB
	GyV2dIKck9gNcRPQJgOWOtax3346wXbY4uedkHcBdxQnCDRRIRvlBk2XFO6Aqz8jV+iY07qQfX7
	yQdF2YdEN7gwvWIqqQv7VWpkoprNHTHTwXAvmwQDmksgBxSOYInL9+2OOuwr+01wsK3+OxI3tMQ
	tcc6VvgarI8jc/nmeo46JLIBOuXrkFCTfzy1eDEjTC6YCn+XsBgSf0vWGHXNdpBbBN8xEYVCIPl
	jQgFcsmyd7FcEE1NRyTbt4yyt4/M89tSHglRVvdw2YQDirjTal8+HWeyBdwig32ERBHY7BF6dTG
	PVN3W3A+RKXsR2W+ifBTbEFio4nvNE2gkszKY1L2ZNiX7lmMQQvMpI9zUtkwS18mFqNbCUad9Z0
	o9XMTuGuoRcr7IA221wGD7iKoflyHCUu+1k4Ib5t5ey4VSmhzXsWsJ2UYmTWu5TycCuYK1Smm4m
	r89pHHYbdU/bhxN0d+Lh0fg/WuqmXgMSr3UAAkMFwsyT6AsajI77vUXGlscEG/qbfzJDCBKW/A/
	tdU3w5IK/e+IaI7uW7cSlcL72s0j+p+YOw8912GOYgveVdzAJBO8+SKojs74vriEdmI3YUoIwn0
	l5Y1OnDeTXjivYQ3FqGJw2kkwQt/SlpwH8TJV0VJ0YcY3ijx6nVzNWv65St5GGtid351h/v8B
X-Received: by 2002:a05:690c:6e8b:b0:8b4:cc06:286b with SMTP id 00721157ae682-8b7626cc8a3mr369457b3.21.1796951208286;
        Thu, 10 Dec 2026 17:06:48 -0800 (PST)
Received: from system76-laptop.attlocal.net ([2600:1700:6476:1430:83bb:3d9c:7968:6970])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ec101cesm3744427b3.40.2026.12.10.17.06.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:06:47 -0800 (PST)
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com,
	hch@lst.de
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vdubeyko@coreweave.com,
	brauner@kernel.org,
	linux-xfs@vger.kernel.org,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	"Darrick J. Wong" <djwong@kernel.org>
Subject: [PATCH v6 02/11] iomap: add iomap_dio_fallback_buffered_write() helper
Date: Thu, 10 Dec 2026 17:06:24 -0800
Message-ID: <20261211010633.502503-3-slava@dubeyko.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211010633.502503-1-slava@dubeyko.com>
References: <20261211010633.502503-1-slava@dubeyko.com>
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

When iomap_dio_rw() returns -ENOTBLK or writes only a part of the
data, several file systems write the rest through the page cache:
they clear IOCB_DIRECT, call iomap_file_buffered_write(), write back
the written range and invalidate it in the page cache again. ext2,
ext4, exfat, ntfs and ntfs3 each carry a copy of this logic.

The copies have to wait for in-flight direct I/O before the page cache
is dirtied. An async direct write can still be running after the inode
lock was dropped, and the page cache invalidation at its completion
fails on the dirty folios of an overlapping fallback write. It reports
a possible data corruption and sets an error on the mapping, so a
later fsync() returns -EIO. This was fixed separately in ext4, in ntfs,
and in exfat.

Add iomap_dio_fallback_buffered_write(), so that file systems share
one implementation of this logic, including the wait for in-flight
direct I/O. It returns -EAGAIN for IOCB_NOWAIT, since the fallback
may block.

The first user will be HFS+. The existing copies can be converted
later.

cc: Christian Brauner <brauner@kernel.org>
cc: Christoph Hellwig <hch@lst.de>
cc: Darrick J. Wong <djwong@kernel.org>
cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
cc: Yangtao Li <frank.li@vivo.com>
cc: linux-xfs@vger.kernel.org
cc: linux-fsdevel@vger.kernel.org
Signed-off-by: Viacheslav Dubeyko <slava@dubeyko.com>
---
 fs/iomap/direct-io.c  | 68 +++++++++++++++++++++++++++++++++++++++++++
 include/linux/iomap.h |  3 ++
 2 files changed, 71 insertions(+)

diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
index 6b8497b47879..1b021c34d502 100644
--- a/fs/iomap/direct-io.c
+++ b/fs/iomap/direct-io.c
@@ -139,6 +139,74 @@ int iomap_dio_end_io(struct kiocb *iocb, ssize_t size, int error,
 }
 EXPORT_SYMBOL_GPL(iomap_dio_end_io);
 
+/**
+ * iomap_dio_fallback_buffered_write - write the rest of a direct write
+ *                                     through the page cache
+ * @iocb: kiocb of the direct write
+ * @from: data that the direct write did not write
+ * @ops: iomap operations for the buffered write
+ * @write_ops: iomap write operations for the buffered write, or NULL
+ * @private: private data passed to iomap_file_buffered_write()
+ *
+ * A file system calls this from its ->write_iter when iomap_dio_rw()
+ * returned -ENOTBLK or wrote only a part of @from.  The rest is written
+ * through the page cache, written back, and the page cache is
+ * invalidated again, so that the write keeps the direct I/O semantics.
+ *
+ * In-flight direct I/O is waited for before the page cache is dirtied.
+ * An async direct write can still be running after the inode lock was
+ * dropped, and the page cache invalidation at its completion would fail
+ * on the dirty folios of an overlapping fallback write, report a
+ * possible data corruption and set an error on the mapping.
+ *
+ * The caller must hold the inode lock, so that no new direct I/O can
+ * be started while waiting. IOCB_DIRECT is cleared in @iocb.
+ *
+ * Return: the number of bytes written, -EAGAIN for IOCB_NOWAIT (the
+ * fallback may block, so the caller should return the bytes already
+ * written by iomap_dio_rw() if there are any), or another negative
+ * error.
+ */
+ssize_t iomap_dio_fallback_buffered_write(struct kiocb *iocb,
+		struct iov_iter *from, const struct iomap_ops *ops,
+		const struct iomap_write_ops *write_ops, void *private)
+{
+	struct inode *inode = file_inode(iocb->ki_filp);
+	struct address_space *mapping = iocb->ki_filp->f_mapping;
+	loff_t pos = iocb->ki_pos;
+	ssize_t written;
+	loff_t end;
+	int ret;
+
+	lockdep_assert_held(&inode->i_rwsem);
+
+	if (iocb->ki_flags & IOCB_NOWAIT)
+		return -EAGAIN;
+
+	iocb->ki_flags &= ~IOCB_DIRECT;
+
+	/*
+	 * Prevent concurrent direct I/O and buffered I/O to the same file
+	 * range. Wait for in-flight DIO to finish before dirtying pages.
+	 */
+	inode_dio_wait(inode);
+
+	written = iomap_file_buffered_write(iocb, from, ops, write_ops,
+					    private);
+	if (written <= 0)
+		return written;
+
+	end = pos + written - 1;
+	ret = filemap_write_and_wait_range(mapping, pos, end);
+	if (ret)
+		return ret;
+
+	invalidate_mapping_pages(mapping, pos >> PAGE_SHIFT, end >> PAGE_SHIFT);
+
+	return written;
+}
+EXPORT_SYMBOL_GPL(iomap_dio_fallback_buffered_write);
+
 ssize_t iomap_dio_complete(struct iomap_dio *dio)
 {
 	const struct iomap_dio_ops *dops = dio->dops;
diff --git a/include/linux/iomap.h b/include/linux/iomap.h
index fd34caf59270..e0a155505f91 100644
--- a/include/linux/iomap.h
+++ b/include/linux/iomap.h
@@ -719,6 +719,9 @@ struct iomap_dio *__iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
 ssize_t iomap_dio_complete(struct iomap_dio *dio);
 int iomap_dio_end_io(struct kiocb *iocb, ssize_t size, int error,
 		     unsigned int flags);
+ssize_t iomap_dio_fallback_buffered_write(struct kiocb *iocb,
+		struct iov_iter *from, const struct iomap_ops *ops,
+		const struct iomap_write_ops *write_ops, void *private);
 void iomap_dio_bio_end_io(struct bio *bio);
 
 /*
-- 
2.53.0

