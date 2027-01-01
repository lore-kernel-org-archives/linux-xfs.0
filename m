Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798821709;
	b=08CkE0LT3xnZ36MuRSH7POsiJTFXaFWD6mxR4KU+tfvh0m5OKhxf8IJThr9Te64czXcE
	 ASyz3PM0cSu8vq+4dmAxUvPT/p572fVsKVTQwv/iAd/i+KDRqCkk2mXsYyXETeoxQeGi0
	 8ufQG2qIOfcSyqg+hTdf1VHWDCn4UgQX30HLgroTWRy6CcU8NM+3aLQD0x4c44JeouSGP
	 BPXHYDhzYMKgKUVepxspZxZjh22P75HX6oKoXqw7pdNcVdLsSynRH5/fNqeF5dLXKZANv
	 7DzrAa80gUNlOHZVG4ea4AoM6QO/bJxNVPAfWJW5De2rB4Mjw3yLFJmhdD7rQ+vqX9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798821709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xHnhUkzOOkyiZMWN/Ivxsz7wZPdt3rw8vTxJckQ2nj4=;
	b=oVLP/JUjdqUWzfViOxgVljbYhgVEuCzc1PYZJJeemws9ET/Fga5Cc2SK6M3bmVQRSxiy
	 8L6dro9SfY2mnVEYv+I9VCaDMQHiMHHjLNHZT0yX2djHQhJwu5+anN2mMrKyXf5UIz4EI
	 PqOuY5BQNbT+ioAD1OgYHLeZOnZBLAuLWZEkVf0bcccbXIhXbWe+YJeszYavpTEcphQ5+
	 beJZcvhjVn+3SBnzf+kU2wTFkk6U9KKxY1Ve3PJ2idXfGRmkhjZO4cXAEScqXjCY6QIrq
	 JVpVjNHvKmYElGJNvRBUkIuTnwm50kSj14jQKefLq748sV5ZwVrEESzltXOA3eBOmxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BiJgDfDi;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F4B606A684
	for <linux-xfs@vger.kernel.org>; Fri,  1 Jan 2027 16:41:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34F4B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BiJgDfDi
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so74894645e9.2
        for <linux-xfs@vger.kernel.org>; Fri, 01 Jan 2027 08:41:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798821706; x=1799426506; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xHnhUkzOOkyiZMWN/Ivxsz7wZPdt3rw8vTxJckQ2nj4=;
        b=BiJgDfDiqGbMel6NUgPgfv8KS8nx9F4cz25qHOzs4R5ArlMBGIzOFFIRMItYyxKR6j
         x8rKWYWV6Zqhzuo9fztgRIFtMiCLQq2mzcmA4mj0BaTVj3Qqbo7U1A/gB9qtfL7hBSv3
         23XOBR6zO5UAlGFCppWUCC2JbGYmGVWpLhD/vznith0oyO3IMNCgj5NhU/6qhwYyV1/q
         mfyq3N0FSreLUJXsWpESebj+gQSw4TKbdOEhzz/UMq3I5GRFSORU5P93yuP8MQhfKrDc
         D8eWpHu8+Wtt+2cJoypV2O6gcZTd4Kn81mbLHdlRFPYAmBW2BMmtp9SXUP12Smuf55nq
         ry+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798821706; x=1799426506;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xHnhUkzOOkyiZMWN/Ivxsz7wZPdt3rw8vTxJckQ2nj4=;
        b=IhJgtYIGGbc8JYDsRN9ry+2ftIl1MvmsQOtfP/u43oHwhH7pzmqOE6b9w4b1stS6Oe
         g2Vl/oq7Qea69mJwCFy74kcLcpY8fedVMwjEqut7NPRYijwJWg3MUxO3u2wKpH38see0
         Za8OihOblZZDOAZBEE2a1mZdiIkXcd9ncl1INFjGYl5f8juVjSWZOpKVwtnNl8CUgeJR
         DuKqnRWqSD9C0E/QNblYQn47MXuhzS7ogsJx+jsQ5c3KcnRxbXBX9nr2TjsAeHd6QM50
         VF66bxJTEfg3IME8SeWx5wP2d6KH7EQh7D+++rvUzRlv08hsipFtUg14jhkIjqkuUItg
         2Eng==
X-Forwarded-Encrypted: i=1; AL+hErGnjtgGyAIWT11u1as5A83UD9GXRWAMk8ZkwkImdRH1hwmA6QNYxhH5XZy0oCWFMTwOs+9ovvKBPq4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIHJz+pJ5kroUMII0qetmyohnXC0bmOMZ7AA2pdwCDNJXn/FTK
	flMqE4MW4XdrVAc06vh19l4lDH5bDz4ihRbEfPFu0UyAdzGbPvDptrQK
X-Gm-Gg: AZFdTZdQAKA9+Re+5gmdsZKYUf3x27omJR4rpwgyZgAnoAWvxOxviW8AfzxoqzxAfh2
	76sY8ws47ng/pLJZghpJe60+azTTIpDqV8A+w82gMmy/Ll+Kv89srcQX0eBTnJT983XXR1IexIk
	MoItYLdqcC3k0QFmjwyn9A037ACLQAoB+rZSByj8/iL/beS3utiZzOXbDQWZhmWbJX9WnGhFNCE
	SWRlhuMu1WL4zUBpf/f5ubqm7IVQOb7CtO9vLG5fXS4pr0C4kqC7ehZafkjLVgS6NLtAkF53OW2
	fLkvTPZRnJnPbsF1XqVG01qztiaSZZwGRHVYHXDsJWM4kCxDIGwzN+5vfsBxK2cTIrXum8E3Jj1
	Pc+ZBvC0xYjaLfYOdceVwziuBk7Vx5eqc9mNW8cR0WvHrnguGU12ieTif7ljmqHLZXOD8GmT2Jl
	EOBn71/Mxp4dynV3W11/ojhcsl6MuENcXCrue/9/YjOFOmiqR7VSJHnrWqwbLSKk4PZ9Li7znuy
	WUycE+/pHjxKSLX+V2YHvLtyrRyLNk0Jq+ag730S464GKkLZC6ZAcSZy+r9Lr+T4Tcap6hMDWA5
	1CfuNHzMG+MZWpfdE71Y3IQJfm84xpVN7iY9K3gwZJuf7MZ4TTwg2cCCYjDHDm61wpqRaz0TTZ/
	Ivy8B7KbZ
X-Received: by 2002:a05:600c:8b74:b0:4bc:2d6b:66d2 with SMTP id 5b1f17b1804b1-4bdcf8914demr475505995e9.11.1798821706427;
        Fri, 01 Jan 2027 08:41:46 -0800 (PST)
Received: from LENOVO.localdomain ([185.81.140.122])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb3sm128127105e9.1.2027.01.01.08.41.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 08:41:46 -0800 (PST)
From: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>
To: Carlos Maiolino <cem@kernel.org>
Cc: Brian Foster <bfoster@redhat.com>,
	Christoph Hellwig <hch@lst.de>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Jan Kara <jack@suse.cz>,
	linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: [PATCH 2/2] xfs: call pagecache_isize_extended() after a direct write beyond EOF
Date: Fri,  1 Jan 2027 18:41:38 +0200
Message-ID: <20270101164138.472150-1-karimjobeily@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101163252.471705-1-karimjobeily@gmail.com>
References: <20270101163252.471705-1-karimjobeily@gmail.com>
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

With blocksize < PAGE_SIZE, the folio that straddles EOF can be mapped
writable while the blocks beyond EOF in it are holes, as ->page_mkwrite
only reserves blocks up to EOF. When a write moves EOF beyond such
blocks, the folio has to be write-protected after i_size is updated,
so that the next store through the mapping calls ->page_mkwrite again.
pagecache_isize_extended() does that. Buffered writes call it from
iomap and truncate calls it from truncate_setsize(), but a direct
write that starts beyond EOF does not.

xfs_file_write_zero_eof() write-protects the folio before the write.
That is not enough if something is stored through the mapping while
the write is in flight: the store faults, ->page_mkwrite sees the old
i_size, and the folio is writable again. Stores to the blocks beyond
the old EOF after the write do not fault then. No blocks are reserved
for them, writeback skips them, msync() returns 0, and they read back
as zeroes once the folio is evicted:

	pwrite(fd, buf, 1000, 0);		/* 1k blocksize */
	p = mmap(NULL, 4096, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
	io_submit(ctx, 1, &cb);		/* O_DIRECT, 4096 at 8192 */
	p[0] = 1;			/* before the write completes */
	io_getevents(ctx, 1, 1, &ev, NULL);
	memset(p + 1500, 0x44, 2000);
	msync(p, 4096, MS_SYNC);

A write that starts beyond EOF already takes the IOLOCK exclusively
and waits for in-flight direct I/O in xfs_file_write_checks(). If the
block size is smaller than the page size, keep the lock instead of
demoting it, wait for the write (IOMAP_DIO_FORCE_WAIT), and call
pagecache_isize_extended() before the lock is dropped. An unaligned
extending write is exclusive and synchronous for other reasons
already.

The call is not made from ->end_io: an AIO completion runs without the
IOLOCK, so a buffered write could dirty the folio between the i_size
update and the zeroing that pagecache_isize_extended() does for a
dirty folio, and lose its data.

Nothing changes if the block size is the page size.

An AI coding assistant (Claude) was used to write the test program, to
analyse its failures and to prepare this patch.

Fixes: 90a8020278c1 ("vfs: fix data corruption when blocksize < pagesize for mmaped data")
Signed-off-by: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>
---
The sequence above also loses the stores on a8eb41376df9, before the
commit that patch 1 fixes, so this part is not a regression. The
Fixes tag names the commit that introduced pagecache_isize_extended()
for this and left direct writes out; tell me if you want another one
or none.

A write that starts beyond EOF takes the IOLOCK exclusively and drains
direct I/O before it is submitted as it is, so these writes are
serialised against each other today. What changes for blocksize <
PAGE_SIZE is that other I/O on the file waits until the write is done,
and that an AIO write of this kind completes before io_submit()
returns. If that is too much, the alternative I see is to restrict it
further, to the case where pagecache_isize_extended() does something
(the block with the old EOF does not end at a page boundary); I left
that out to not copy its conditions into XFS.

xfs_file_dio_write_zoned() goes through xfs_file_dio_write_aligned()
and so gets the same treatment. Not tested: I have no zoned setup.
The atomic write path is tested only with the COW based fallback.

 fs/xfs/xfs_file.c | 59 +++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 55 insertions(+), 4 deletions(-)

diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
index 6a493d368..d6d4a26f0 100644
--- a/fs/xfs/xfs_file.c
+++ b/fs/xfs/xfs_file.c
@@ -748,6 +748,29 @@ static const struct iomap_dio_ops xfs_dio_zoned_write_ops = {
 	.submit_flags	= IOMAP_SUBMIT_F_IOEND,
 };
 
+/*
+ * With a block size smaller than the page size, the folio that straddles EOF
+ * can be mapped writable while the blocks beyond EOF in it are holes.  A write
+ * that starts beyond EOF moves those blocks inside EOF, and direct I/O does not
+ * touch that folio unless the write starts in it.  pagecache_isize_extended()
+ * then has to write-protect the folio once i_size is updated, so that the next
+ * store through the mapping calls ->page_mkwrite.
+ *
+ * It must be called with the IOLOCK held, and nothing else may move i_size or
+ * dirty that folio before it runs.  So such a write keeps the exclusive IOLOCK
+ * that xfs_file_write_checks() took for it and waits for its completion.
+ */
+static inline bool
+xfs_dio_write_extends_eof_folio(
+	struct xfs_inode	*ip,
+	struct kiocb		*iocb,
+	unsigned int		iolock)
+{
+	return iolock == XFS_IOLOCK_EXCL &&
+	       i_blocksize(VFS_I(ip)) < PAGE_SIZE &&
+	       iocb->ki_pos > i_size_read(VFS_I(ip));
+}
+
 /*
  * Handle block aligned direct I/O writes.
  */
@@ -762,6 +785,8 @@ xfs_file_dio_write_aligned(
 {
 	unsigned int		iolock = XFS_IOLOCK_SHARED;
 	unsigned int		dio_flags = 0;
+	bool			extends_eof_folio = false;
+	loff_t			isize, pos;
 	ssize_t			ret;
 
 	ret = xfs_ilock_iocb_for_write(iocb, &iolock);
@@ -785,9 +810,15 @@ xfs_file_dio_write_aligned(
 	/*
 	 * We don't need to hold the IOLOCK exclusively across the IO, so demote
 	 * the iolock back to shared if we had to take the exclusive lock in
-	 * xfs_file_write_checks() for other reasons.
+	 * xfs_file_write_checks() for other reasons.  The exception is a write
+	 * that is followed by pagecache_isize_extended().
 	 */
-	if (iolock == XFS_IOLOCK_EXCL) {
+	isize = i_size_read(VFS_I(ip));
+	pos = iocb->ki_pos;
+	if (xfs_dio_write_extends_eof_folio(ip, iocb, iolock)) {
+		extends_eof_folio = true;
+		dio_flags |= IOMAP_DIO_FORCE_WAIT;
+	} else if (iolock == XFS_IOLOCK_EXCL) {
 		xfs_ilock_demote(ip, XFS_IOLOCK_EXCL);
 		iolock = XFS_IOLOCK_SHARED;
 	}
@@ -804,6 +835,8 @@ xfs_file_dio_write_aligned(
 		dio_flags |= IOMAP_DIO_BOUNCE;
 	trace_xfs_file_direct_write(iocb, from);
 	ret = iomap_dio_rw(iocb, from, next, dops, dio_flags, ac, 0);
+	if (extends_eof_folio && ret > 0)
+		pagecache_isize_extended(VFS_I(ip), isize, pos);
 out_unlock:
 	if (iolock)
 		xfs_iunlock(ip, iolock);
@@ -851,6 +884,8 @@ xfs_file_dio_write_atomic(
 	unsigned int		iolock = XFS_IOLOCK_SHARED;
 	ssize_t			ret, ocount = iov_iter_count(from);
 	unsigned int		dio_flags = 0;
+	bool			extends_eof_folio;
+	loff_t			isize, pos;
 	iomap_iter_next_fn	next;
 
 	/*
@@ -872,7 +907,12 @@ xfs_file_dio_write_atomic(
 		goto out_unlock;
 
 	/* Demote similar to xfs_file_dio_write_aligned() */
-	if (iolock == XFS_IOLOCK_EXCL) {
+	isize = i_size_read(VFS_I(ip));
+	pos = iocb->ki_pos;
+	extends_eof_folio = xfs_dio_write_extends_eof_folio(ip, iocb, iolock);
+	if (extends_eof_folio) {
+		dio_flags |= IOMAP_DIO_FORCE_WAIT;
+	} else if (iolock == XFS_IOLOCK_EXCL) {
 		xfs_ilock_demote(ip, XFS_IOLOCK_EXCL);
 		iolock = XFS_IOLOCK_SHARED;
 	}
@@ -882,6 +922,8 @@ xfs_file_dio_write_atomic(
 		dio_flags |= IOMAP_DIO_BOUNCE;
 	ret = iomap_dio_rw(iocb, from, next, &xfs_dio_write_ops, dio_flags,
 			NULL, 0);
+	if (extends_eof_folio && ret > 0)
+		pagecache_isize_extended(VFS_I(ip), isize, pos);
 
 	/*
 	 * The retry mechanism is based on the iomap_iter_next_fn callback
@@ -929,6 +971,8 @@ xfs_file_dio_write_unaligned(
 	size_t			count = iov_iter_count(from);
 	unsigned int		iolock = XFS_IOLOCK_SHARED;
 	unsigned int		flags = IOMAP_DIO_OVERWRITE_ONLY;
+	bool			extends_eof_folio = false;
+	loff_t			old_size, pos;
 	ssize_t			ret;
 
 	/*
@@ -970,8 +1014,13 @@ xfs_file_dio_write_unaligned(
 	 * conversions from the AIO end_io handler.  Wait for all other I/O to
 	 * drain first.
 	 */
-	if (flags & IOMAP_DIO_FORCE_WAIT)
+	if (flags & IOMAP_DIO_FORCE_WAIT) {
 		inode_dio_wait(VFS_I(ip));
+		extends_eof_folio =
+			xfs_dio_write_extends_eof_folio(ip, iocb, iolock);
+	}
+	old_size = i_size_read(VFS_I(ip));
+	pos = iocb->ki_pos;
 
 	if (mapping_stable_writes(iocb->ki_filp->f_mapping))
 		flags |= IOMAP_DIO_BOUNCE;
@@ -979,6 +1028,8 @@ xfs_file_dio_write_unaligned(
 	trace_xfs_file_direct_write(iocb, from);
 	ret = iomap_dio_rw(iocb, from, xfs_direct_write_iomap_next,
 			   &xfs_dio_write_ops, flags, NULL, 0);
+	if (extends_eof_folio && ret > 0)
+		pagecache_isize_extended(VFS_I(ip), old_size, pos);
 
 	/*
 	 * Retry unaligned I/O with exclusive blocking semantics if the DIO
-- 
2.43.0

