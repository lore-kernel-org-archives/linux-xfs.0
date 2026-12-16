Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454216;
	b=G+mJPPORgDiRvv1bbfycwvta+oRGx6AMNcSFiEPfspBN97MAnv6Mnc2QYcOKHu4BW038
	 Y7a2jddKeeHEtddr/RQiheYybQvflWLSkbpuqplvaggY+Rt2wgJem/o3xt/aQGUKvtOYC
	 Ds3E8ttw6jNJ/wq8Oq/9P8w9cN6tFLlWy+gXn5hEWcaZPOlMF2bDqz/spnICKM4JxLU8K
	 YtDJh3lKOBOnog4j2VkEHKjDE6Cc0A68D8K/aQhIv28hPVnLtraJgaiOetMsFFV/675+Y
	 ipPwAyoYHaMQeXg7g8ZamMtU8iyw6lhkgRE8uGFjU+uRHydEk35kWw6qe9yrOPFcuTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454216;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=L6u9tzPTLnlp9+Zpwe0opQue7p3YQ3HRPDGssIAgGhE=;
	b=kjePYc+1Al0nsLWPsTngdGX1K1OafQd2zpqm0btm0SLTknrRgA+o1SoOQPVlA65TUjbL
	 kL7PY5PVSVTM5HjO0zMFJxV5J83izzUvzXxJFv0vGKFtxUwmLYYLXqMMdA/c8Du1LOJSt
	 xQEX+PdV4O3stJ8ohfpIyuBrAHoe7JaJCnp1t3o4thF3/ayHy+xxB5WvdvFrMuY7mmyRX
	 EsfadPowFZskZltVS6KCj+rktYuHVaZVIEf51ykUhdBPWwGijvEzlf1Fh8Qa37m6Ggu9y
	 KXO0yjD6LRKaBgO/wFcigHrC+Xz/dAWYToVoR4o9HZ6Af66kDoS455nMo4hXDyYMj2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5XhvoeP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40821606A33D;
	Wed, 16 Dec 2026 20:50:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5XhvoeP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4B551F01569;
	Wed, 16 Dec 2026 20:50:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454216;
	bh=L6u9tzPTLnlp9+Zpwe0opQue7p3YQ3HRPDGssIAgGhE=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=f5XhvoePlqtwEg58vEXnS5De+cfpuED8Tb3ZD5qXYevONsHHjP7W5jjwLPs51g1Ny
	 LfxSbES2pc+HPT4wiAOf/Tyf6pfoI2i+B4W2L68JkCuM3l09K4Ays8tgAvAwgpE4LA
	 Q8gCYv0DMQxqofu6x80+UqIp3ZOqWvXffojEv15pzXgm0ZMfAYrdw5J9+UwOo36RRK
	 ujOYDhpJ9O+kyzwN+K5YHIvhT/5p5pg9KCoUmYnnsQdoWejCk/ksCskhblJY0XZFir
	 5JiBZq2n1GIkvrs3ev4C4G7ZKzCk80xY72ly/aEkyy1G2zOjjt0X0WrSadUBTosKOT
	 3MIfqEzs53LkA==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 80894780043;
	Wed, 16 Dec 2026 15:50:15 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Wed, 16 Dec 2026 15:50:15 -0500
X-ME-Sender: <xms:h_kia1BFD82ZuLlsfRG9QqNeKdjGQsvJB0O411F5P7b3I42htpNjXg>
    <xme:h_kia-U2FSnjlncfi1YqUEWRJ_TKECJanzI74TmbJy_aNPbN8h0C4tFQKCHoYojs7
    _b5-ZqMDHxs4cAcWTz6zn-zGcYYEyob8zs5ZnUVM28rtVqoVYC0ITE>
X-ME-Proxy-Cause: dmFkZTEAhlxutSLAQIeV/41Dv+d0nQaX5cjM0oXLPtnnt3Uwa1i9weu1lLW720lrlyHwVd
    jZJCEWXGKopoJbWmlvsB1RfsYiVEFv1i0wDK7DqClbrVNbpNY+IvHXpGQrmSm1+yJ7yiFr
    Ju9c53jpWtxdQCVYGnurlGdMk3d7Hctt6oG6MsY7x+yrSou6oZ6QuD4KUR437zn0rQ4dTv
    ++R4Egh3WHevUnbS+eVam+xncq8okaRRnezbw5VOoufexCH8QUmRCO7MQuaUpv03larX6K
    +y3sNHhVgtoLSHMm/Iyr2PHZOMmj3oP4idrhrFR3n25f1WJGPwp3Y8bw0HkIynT68LCorl
    FxT5XY6CPVX1U/1YLo0U8ED8MCWib/qyz9y/iO6RBssjeHMfHSP4JAwjlxqdVbsQjpTxw/
    aqICRa5bHz7rXAwqiPNg/+t5r0avNBan2j+NhuCyX09pq+wJKgKY+2AObmvL+aQMyFoj9Z
    jzi2YhBnAOU3BB+SIba88WwAT7ULAfxnNezVPFY1lNlC3wd6K6W8+whgGpdPIsewwg4qrr
    5BMPQgZgH2+6nFaVRInaO8GqxwHVBn5lnKne6AhytJgOS7QHwMskwk4cmGJg9C9Skgt/vZ
    CqAYJ1+85/O5AopkdYKnRfrqgY/R16w39OaOuLrLfOALMJLQSdFN0m/9adag
X-ME-Proxy: <xmx:h_kia4_6hEDEolrJt1rm9XDiTSdB0_zaWTOWAwq1Yx13PNGwyhXdmA>
    <xmx:h_kia3Gn-UGVG9cPp1-AsNPUJ9YTSz87eoIlrFj9_j9oJCPA4blKNQ>
    <xmx:h_kia6Ty1zrkxbvQSaI4GQfUvLu-sbxY0aLQYbC4qiAuYjGHc004Hg>
    <xmx:h_kia2RHj179Z3_9A01Sn29J5zISr_PL_VP_7hiP8hqMdKwfBIvnPA>
    <xmx:h_kia11IPx7ZONWDyOkjon_Cipkj9uUd2DmhXXK320mc5YTueO_6FlGb>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 5187BF6008E; Wed, 16 Dec 2026 15:50:15 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A3Rb3oC_hpxV
Date: Wed, 16 Dec 2026 15:49:54 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Carlos Maiolino" <cem@kernel.org>, "Christoph Hellwig" <hch@lst.de>,
 linux-xfs@vger.kernel.org
Cc: "Christian Brauner" <brauner@kernel.org>,
 "Darrick J. Wong" <djwong@kernel.org>, "Dave Chinner" <david@fromorbit.com>,
 "John Hubbard" <jhubbard@nvidia.com>, "Namjae Jeon" <linkinjeon@kernel.org>,
 "Sungjong Seo" <sj1557.seo@samsung.com>,
 "Yuezhang Mo" <yuezhang.mo@sony.com>, exfat@lists.linux.dev,
 linux-fsdevel@vger.kernel.org
Message-Id: <20261216185153.1450-3-mason@kernel.org>
In-Reply-To: <20261216185153.1450-1-mason@kernel.org>
References: <20261216185153.1450-1-mason@kernel.org>
Subject: [PATCH v2 2/2] iomap, xfs: don't retry unaligned direct writes on -EAGAIN
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

XFS also overloads -EAGAIN for unaligned direct writes. If a lower layer
fails a blocking one with that errno, XFS corrupts file data, livelocks
or loses the error.

XFS and iomap reject an IOMAP_DIO_OVERWRITE_ONLY write with -EAGAIN to
ask for a retry under the exclusive lock. A stray -EAGAIN causes the
same retry:

    iomap_dio_rw()
      submits part of the data        /* advances the iov_iter */
      returns the stray -EAGAIN
    iomap_dio_rw()                    /* retry at the same ki_pos */
      writes the rest to the wrong offset

If all of the data was submitted, the retry writes nothing and the error
is lost. If none was, XFS can loop for as long as the error repeats,
because the exclusive attempt retries on -EAGAIN too.

The fix used here is to ask for this retry by returning 0 bytes written
as well, so that -EAGAIN goes back to the caller like any other error.

xfs_direct_write_iomap_begin() can't return a byte count, so it asks
with -ENOTBLK. iomap already turns that into a byte count, so XFS
doesn't fall back to buffered I/O. IOCB_NOWAIT writes still get -EAGAIN.

iomap also returns 0 now for a blocking IOMAP_DIO_OVERWRITE_ONLY write
past EOF. Only XFS sets that flag in mainline so far.

Signed-off-by: Chris Mason <mason@kernel.org>
---
 Documentation/filesystems/iomap/operations.rst |  9 ++++++++-
 fs/iomap/direct-io.c                           |  4 ++--
 fs/xfs/xfs_file.c                              |  9 ++++-----
 fs/xfs/xfs_iomap.c                             | 16 ++++++++--------
 include/linux/iomap.h                          |  5 +++--
 5 files changed, 25 insertions(+), 18 deletions(-)

diff --git a/Documentation/filesystems/iomap/operations.rst b/Documentation/filesystems/iomap/operations.rst
index a5784dee08509..d2dfd9aff69c6 100644
--- a/Documentation/filesystems/iomap/operations.rst
+++ b/Documentation/filesystems/iomap/operations.rst
@@ -459,7 +459,10 @@ following values:
    kiocb is not synchronous.
 
  * ``IOMAP_DIO_OVERWRITE_ONLY``: Perform a pure overwrite for this range
-   or fail with ``-EAGAIN``.
+   or reject the write.
+   With ``IOCB_NOWAIT``, a rejected write fails with ``-EAGAIN``.
+   Otherwise it ends without an error, so the caller must check the
+   number of bytes transferred.
    This can be used by filesystems with complex unaligned I/O
    write paths to provide an optimised fast path for unaligned writes.
    If a pure overwrite can be performed, then serialisation against
@@ -519,6 +522,8 @@ Return Values
    cache before issuing the I/O to storage.
    The ``begin`` or ``end`` functions may also return
    this value.
+   In that case ``iomap_dio_rw`` returns the number of
+   bytes transferred instead.
 
  * ``-EIOCBQUEUED``: The asynchronous direct I/O request has been
    queued and will be completed separately.
@@ -560,6 +565,8 @@ IOMAP_WRITE`` with any combination of the following enhancements:
    The file I/O range must be aligned to the filesystem block size
    if the mapping is unwritten and the filesystem cannot handle zeroing
    the unaligned regions without exposing stale contents.
+   To reject the write, return ``-ENOTBLK``, or ``-EAGAIN`` if
+   ``IOMAP_NOWAIT`` is set.
 
  * ``IOMAP_ATOMIC``: This write is being issued with torn-write
    protection.
diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
index 1326cb0af0d32..f12b07e003e8e 100644
--- a/fs/iomap/direct-io.c
+++ b/fs/iomap/direct-io.c
@@ -754,7 +754,7 @@ __iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
 		dio->flags |= IOMAP_DIO_WRITE;
 
 		if (dio_flags & IOMAP_DIO_OVERWRITE_ONLY) {
-			ret = -EAGAIN;
+			ret = (iocb->ki_flags & IOCB_NOWAIT) ? -EAGAIN : 0;
 			if (iomi.pos >= dio->i_size ||
 			    iomi.pos + iomi.len > dio->i_size)
 				goto out_free_dio;
@@ -847,7 +847,7 @@ __iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
 		ret = 0;
 	}
 
-	/* magic error code to fall back to buffered I/O */
+	/* magic error code to fall back to a slower path, e.g. buffered I/O */
 	if (ret == -ENOTBLK) {
 		wait_for_completion = true;
 		ret = 0;
diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
index 44a5133d1c3c5..0b48c10a0cb67 100644
--- a/fs/xfs/xfs_file.c
+++ b/fs/xfs/xfs_file.c
@@ -859,7 +859,7 @@ xfs_file_dio_write_atomic(
  * sub-block dios to the same block successfully.
  *
  * Optimistically submit the I/O using the shared lock first, but use the
- * IOMAP_DIO_OVERWRITE_ONLY flag to tell the lower layers to return -EAGAIN
+ * IOMAP_DIO_OVERWRITE_ONLY flag to tell the lower layers to reject the I/O
  * if block allocation or partial block zeroing would be required.  In that case
  * we try again with the exclusive lock.
  */
@@ -926,11 +926,10 @@ xfs_file_dio_write_unaligned(
 
 	/*
 	 * Retry unaligned I/O with exclusive blocking semantics if the DIO
-	 * layer rejected it for mapping or locking reasons. If we are doing
-	 * nonblocking user I/O, propagate the error.
+	 * layer rejected it without writing anything.  Nonblocking user I/O
+	 * fails with -EAGAIN instead.
 	 */
-	if (ret == -EAGAIN && !(iocb->ki_flags & IOCB_NOWAIT)) {
-		ASSERT(flags & IOMAP_DIO_OVERWRITE_ONLY);
+	if (!ret && (flags & IOMAP_DIO_OVERWRITE_ONLY)) {
 		xfs_iunlock(ip, iolock);
 		goto retry_exclusive;
 	}
diff --git a/fs/xfs/xfs_iomap.c b/fs/xfs/xfs_iomap.c
index 50eae7ff61453..1c7ff4c00a98b 100644
--- a/fs/xfs/xfs_iomap.c
+++ b/fs/xfs/xfs_iomap.c
@@ -981,26 +981,24 @@ xfs_direct_write_iomap_begin(
 	/*
 	 * NOWAIT and OVERWRITE I/O needs to span the entire requested I/O with
 	 * a single map so that we avoid partial IO failures due to the rest of
-	 * the I/O range not covered by this map triggering an EAGAIN condition
+	 * the I/O range not covered by this map triggering a rejection
 	 * when it is subsequently mapped and aborting the I/O.
 	 */
 	if (flags & (IOMAP_NOWAIT | IOMAP_OVERWRITE_ONLY)) {
-		error = -EAGAIN;
 		if (!imap_spans_range(&imap, offset_fsb, end_fsb))
-			goto out_unlock;
+			goto out_reject;
 	}
 
 	/*
 	 * For overwrite only I/O, we cannot convert unwritten extents without
 	 * requiring sub-block zeroing.  This can only be done under an
-	 * exclusive IOLOCK, hence return -EAGAIN if this is not a written
+	 * exclusive IOLOCK, hence reject the I/O if this is not a written
 	 * extent to tell the caller to try again.
 	 */
 	if (flags & IOMAP_OVERWRITE_ONLY) {
-		error = -EAGAIN;
 		if (imap.br_state != XFS_EXT_NORM &&
 	            ((offset | length) & mp->m_blockmask))
-			goto out_unlock;
+			goto out_reject;
 	}
 
 	seq = xfs_iomap_inode_sequence(ip, iomap_flags);
@@ -1009,9 +1007,8 @@ xfs_direct_write_iomap_begin(
 	return xfs_bmbt_to_iomap(ip, iomap, &imap, flags, iomap_flags, seq);
 
 allocate_blocks:
-	error = -EAGAIN;
 	if (flags & (IOMAP_NOWAIT | IOMAP_OVERWRITE_ONLY))
-		goto out_unlock;
+		goto out_reject;
 
 	/*
 	 * We cap the maximum length we map to a sane size  to keep the chunks
@@ -1053,6 +1050,9 @@ xfs_direct_write_iomap_begin(
 	xfs_iunlock(ip, lockmode);
 	return xfs_bmbt_to_iomap(ip, iomap, &cmap, flags, IOMAP_F_SHARED, seq);
 
+out_reject:
+	/* On -ENOTBLK, iomap ends the write without an error. */
+	error = (flags & IOMAP_NOWAIT) ? -EAGAIN : -ENOTBLK;
 out_unlock:
 	if (lockmode)
 		xfs_iunlock(ip, lockmode);
diff --git a/include/linux/iomap.h b/include/linux/iomap.h
index 78a1b7603a4f2..8625a753ea8df 100644
--- a/include/linux/iomap.h
+++ b/include/linux/iomap.h
@@ -682,8 +682,9 @@ struct iomap_dio_ops {
 
 /*
  * Do not allocate blocks or zero partial blocks, but instead fall back to
- * the caller by returning -EAGAIN.  Used to optimize direct I/O writes that
- * are not aligned to the file system block size.
+ * the caller by ending the write early without an error, or with -EAGAIN for
+ * IOCB_NOWAIT.  Used to optimize direct I/O writes that are not aligned to the
+ * file system block size.
   */
 #define IOMAP_DIO_OVERWRITE_ONLY	(1 << 1)
 
