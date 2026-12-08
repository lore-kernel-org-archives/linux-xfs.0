Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796699553;
	b=IN5RB0FICkgfpVkZcsUbvNWsuBfDIg/CUvG1b6/5cPWU3LbTkddGFY4CFNVPkCwvzIaT
	 HIf7lhl94r2nihhVuKkea67LUGfP6VScY35XNqCArt13WFB5knIPqVrPVu1XJfkyqdUmu
	 HQLa1pEP/vg6I/sMaPBLpHG4dJQ5IZ2WBjEVE8wViiLWEZ9BXapjDg7/O6ojMNa+8RBXa
	 QgIzunbqzD3LmYoUjP+Q0mWoUMBcWMPqi+mQzzQPmsOUTSkewrdUPWhTFYk9MHs+8dQ1W
	 HXXW2mY3rz/ViMrEdUoJt5E0sisGbmWFieuP8JuTiptC35ZD1rFFxDRbolQHqLRLSoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796699553;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Iq6xzbd1uYE8MGo5nI+YmrxWGPy/6I/J6C5aUFhKUzo=;
	b=EHfvikC2oTHmWzSyeEf0w3eD380JcfTPbLdc1jp/FhPZs6HW84X51oJPidltk/n0aNuZ
	 Uf/gg9HfdJ60yMeacr5NvYeeiZzs6tRhdPOvj2debap/CZ9Nry83Ep+kiLH0a35RjUa2n
	 QwCHR7+wMTTvVDJUedN+GjcSQgTH2Ns4O61uivRiVONSoPzd+T7k8pjZNd/J8NFggJK3j
	 Vvy3zSJPn9ve/yMuiMY7MohYtJ9FdK9HztEEKzCTyJ/bXlqckK+l3Xe3Mfr9sQ2CbU1ws
	 yJS29OuT458KaFCNck/BaAKVjl4dPW+eD4MZsZeejvyDsTHKejGPJL73nRJ3LJ5RaMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kBC9WSct;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CC56606A31D;
	Tue,  8 Dec 2026 03:12:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kBC9WSct
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796699552;
	b=z1I9kSlgZAYrnBHuVvnudoYxsyhKXjJLdB/xWy+qspZbnmDZlpb+4/35PytKNiH5TLHt
	 wQbAk3bp6VgT9Jv8SnuFQ79QZrz84UNFLQCjVDpdkDwnlX0XXgcSzfauBE4vp3+0N9PjJ
	 wSfAvNyW3qcwtrWAQytvMcLn8yKX1wwRbwu4uXpYk+qis1xnqEaEPcLddd7k2Z3KOlAVX
	 cKhrI+N7osTJ/1mI1RuIWvBXW+sKJztxZfRnr9FWquzEUinf1O6d6Js74hMlN21wKzXsh
	 Y7PVjWWLZVKk5ubRoe3VVoG3AQ/1MSd6nSOTmN7VL2YNyaJp1hc5e0RAHFlqhsIAmjQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796699552;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Iq6xzbd1uYE8MGo5nI+YmrxWGPy/6I/J6C5aUFhKUzo=;
	b=G7pv0+JC2DNdpxaT8H1wjNnaHcu68ACVCfqiCG6RDLMs5QZFIHqKpYMC9+UcCa9BnqLC
	 5c2FhI6Xv1NZSU5MHZUQsHiM0XQeDtOA0UQCo8ur8aOA99faOurZqareHF0h0Wofv8vfT
	 i8xeWA0sj32u/of0+AKD9CPtNReVHRPW+mE1JDwWKGDC3i6UKiXrYc+mjm6n8teAM4bxV
	 E9xgXpb0n1XZEv8pFim/qeqJ0dz4lbngtJGyvaNPEYM8yEVoyoNImy7qpIiyVPkeiF05o
	 hGnpsxahJabUnH1p7PVDjwHGTophuIbTi91wMHKKJDcW2EED7LfL/jcImoDUHlNBaIw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 32E271F00A04;
	Tue,  8 Dec 2026 03:12:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796699552;
	bh=Iq6xzbd1uYE8MGo5nI+YmrxWGPy/6I/J6C5aUFhKUzo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kBC9WSctHXDCaOk7NQA+ksrV0ZiZ367Qbvaf6QrLpzNGY2Y8S+1+qvNnmEp1vXorL
	 reeJ8stfo7bjA0CSH/HbeoFaP+vtmrGJ8FGER16BVuphk4Sj7hBnb9rIXC6AG+ek01
	 QFgkQGWrD+wkmdPlfrAtWUmpq0sVSuXli+EFpSgKqlGX9DCMPSQrNIOnHacFqKBAqW
	 OoLhw1K/XwOAWyUJepH6PypOkl+IRvBjYt5mqGGWX/orr6Glvx0SrI1ojYK4/b0/2e
	 6yPeDdU4L7zut9UO/Lzr1sTeoP7opOhNr/c/lOlzfHzQbFcvL+UEqHkX4xujgddZ+d
	 G2QVM58GcQ5Uw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B1725510E8;
	Tue,  8 Dec 2026 03:12:31 +0000 (UTC)
From: Christopher Lusk via B4 Relay <devnull+clusk.northecho.dev@kernel.org>
Date: Mon, 07 Dec 2026 22:12:29 -0500
Subject: [PATCH RFC v2 1/2] iomap: add iomap_zero_range_nosigcheck()
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261207-b4-ext4-eintr-v2-1-5131ab55a302@northecho.dev>
References: <20261207-b4-ext4-eintr-v2-0-5131ab55a302@northecho.dev>
In-Reply-To: <20261207-b4-ext4-eintr-v2-0-5131ab55a302@northecho.dev>
To: Christian Brauner <brauner@kernel.org>, Theodore Ts'o <tytso@mit.edu>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Andreas Dilger <adilger.kernel@dilger.ca>, 
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
 Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Zhang Yi <yi.zhang@huawei.com>, linux-ext4@vger.kernel.org, 
 linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 linux-doc@vger.kernel.org, Christopher Lusk <clusk@northecho.dev>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796699551; l=7602;
 i=clusk@northecho.dev; s=20261128; h=from:subject:message-id;
 bh=MVMatSswo9v2a079TsYVwcHU+pxNbus4XveYzxWwNcs=;
 b=sxNKKNJ8AF4I0Ebwn0mSuDPISNldKP9Z6gYu7sZr2lcn67OTgef/9ZiGq8dUWSlm9lr0+IdGz
 Gg0Bz5byBZiALBOOBfTF3+7gVhb6NptSlTPyKdrQkkvqoPvVnHY6AHm
X-Developer-Key: i=clusk@northecho.dev; a=ed25519;
 pk=ZM3GLuxrIQN40dt+s1cLwHjpuFeiMfiEYnQ/qyYhVGo=
X-Endpoint-Received: by B4 Relay for clusk@northecho.dev/20261128 with
 auth_id=1681
X-Original-From: Christopher Lusk <clusk@northecho.dev>
Reply-To: clusk@northecho.dev
Content-Transfer-Encoding: 7bit

From: Christopher Lusk <clusk@northecho.dev>

iomap_write_begin() fails with -EINTR when a fatal signal is pending,
and that includes the writes iomap_zero_range() makes. A filesystem that
zeroes the tail of the EOF block after a truncate has recorded the new
size can't undo the size change at that point, so a pending fatal signal
shouldn't make the zeroing fail with -EINTR. The rest of the truncate
can still fail for other reasons, as before.

Add iomap_zero_range_nosigcheck() for such a caller. It zeroes as
iomap_zero_range() does, but accepts only a range within one block, and
has iomap_write_begin() skip its check for a pending fatal signal. That
is all it changes: ->iomap_begin(), folio allocation, writeback and
reads can still fail the zeroing; a killed task can still wait for the
folio lock, for writeback and for a read of the block, and dirty
throttling still stops waiting for it. The choice is passed down inside
iomap, so filesystems don't see it, and iomap_zero_range() and
iomap_truncate_page() are unchanged.

Signed-off-by: Christopher Lusk <clusk@northecho.dev>
---
 Documentation/filesystems/iomap/operations.rst |  7 +++
 fs/iomap/buffered-io.c                         | 59 +++++++++++++++++++++-----
 include/linux/iomap.h                          |  3 ++
 3 files changed, 59 insertions(+), 10 deletions(-)

diff --git a/Documentation/filesystems/iomap/operations.rst b/Documentation/filesystems/iomap/operations.rst
index a5784dee0850..ed298c2997ee 100644
--- a/Documentation/filesystems/iomap/operations.rst
+++ b/Documentation/filesystems/iomap/operations.rst
@@ -305,6 +305,13 @@ operation.
 everything after the EOF block.
 ``IOMAP_ZERO`` will be passed as the ``flags`` argument to
 ``begin``.
+A filesystem that zeroes the EOF block after it has recorded the new
+size, and so cannot back out if the zeroing fails, can call
+``iomap_zero_range_nosigcheck`` instead, for a range within one
+fsblock: ``iomap_write_begin`` then skips its check for a pending fatal
+signal, and nothing else about the zeroing changes.
+A range that is not within one fsblock is a caller bug: the function
+warns and returns ``-EINVAL``.
 Callers typically hold ``i_rwsem`` and ``invalidate_lock`` in exclusive
 mode before calling this function.
 
diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
index 25915c0f5e1c..c43be7cef800 100644
--- a/fs/iomap/buffered-io.c
+++ b/fs/iomap/buffered-io.c
@@ -1033,7 +1033,7 @@ static int iomap_write_begin_inline(const struct iomap_iter *iter,
  */
 static int iomap_write_begin(struct iomap_iter *iter,
 		const struct iomap_write_ops *write_ops, struct folio **foliop,
-		size_t *poffset, u64 *plen)
+		size_t *poffset, u64 *plen, bool check_signal)
 {
 	const struct iomap *srcmap = iomap_iter_srcmap(iter);
 	loff_t pos;
@@ -1045,7 +1045,7 @@ static int iomap_write_begin(struct iomap_iter *iter,
 	*foliop = NULL;
 	*plen = 0;
 
-	if (fatal_signal_pending(current))
+	if (check_signal && fatal_signal_pending(current))
 		return -EINTR;
 
 	folio = __iomap_get_folio(iter, write_ops, len);
@@ -1231,7 +1231,7 @@ static int iomap_write_iter(struct iomap_iter *iter, struct iov_iter *i,
 		}
 
 		status = iomap_write_begin(iter, write_ops, &folio, &offset,
-				&bytes);
+				&bytes, true);
 		if (unlikely(status)) {
 			iomap_write_failed(iter->inode, iter->pos, bytes);
 			break;
@@ -1616,7 +1616,7 @@ static int iomap_unshare_iter(struct iomap_iter *iter,
 
 		bytes = min_t(u64, SIZE_MAX, bytes);
 		status = iomap_write_begin(iter, write_ops, &folio, &offset,
-				&bytes);
+				&bytes, true);
 		if (unlikely(status))
 			return status;
 		if (iomap->flags & IOMAP_F_STALE)
@@ -1677,7 +1677,7 @@ static inline int iomap_zero_iter_flush_and_stale(struct iomap_iter *i)
 }
 
 static int iomap_zero_iter(struct iomap_iter *iter, bool *did_zero,
-		const struct iomap_write_ops *write_ops)
+		const struct iomap_write_ops *write_ops, bool check_signal)
 {
 	u64 bytes = iomap_length(iter);
 	bool zeroed = false;
@@ -1692,7 +1692,7 @@ static int iomap_zero_iter(struct iomap_iter *iter, bool *did_zero,
 
 		bytes = min_t(u64, SIZE_MAX, bytes);
 		status = iomap_write_begin(iter, write_ops, &folio, &offset,
-				&bytes);
+				&bytes, check_signal);
 		if (status)
 			return status;
 		if (iter->iomap.flags & IOMAP_F_STALE)
@@ -1767,10 +1767,11 @@ iomap_fill_dirty_folios(
 }
 EXPORT_SYMBOL_GPL(iomap_fill_dirty_folios);
 
-int
-iomap_zero_range(struct inode *inode, loff_t pos, loff_t len, bool *did_zero,
+static int
+__iomap_zero_range(struct inode *inode, loff_t pos, loff_t len, bool *did_zero,
 		iomap_iter_next_fn next,
-		const struct iomap_write_ops *write_ops, void *private)
+		const struct iomap_write_ops *write_ops, void *private,
+		bool check_signal)
 {
 	struct folio_batch fbatch;
 	struct iomap_iter iter = {
@@ -1812,12 +1813,50 @@ iomap_zero_range(struct inode *inode, loff_t pos, loff_t len, bool *did_zero,
 			continue;
 		}
 
-		iter.status = iomap_zero_iter(&iter, did_zero, write_ops);
+		iter.status = iomap_zero_iter(&iter, did_zero, write_ops,
+				check_signal);
 	}
 	return ret;
 }
+
+int
+iomap_zero_range(struct inode *inode, loff_t pos, loff_t len, bool *did_zero,
+		iomap_iter_next_fn next,
+		const struct iomap_write_ops *write_ops, void *private)
+{
+	return __iomap_zero_range(inode, pos, len, did_zero, next, write_ops,
+			private, true);
+}
 EXPORT_SYMBOL_GPL(iomap_zero_range);
 
+/*
+ * Zero a range that lies within one fsblock, as iomap_zero_range() does, but
+ * without iomap_write_begin()'s check for a pending fatal signal: for a caller
+ * that can't back out of a partly done operation, such as a truncate zeroing
+ * the tail of the EOF block after it has recorded the new size. A range that
+ * isn't within one fsblock is a caller bug. Only that check is skipped:
+ * ->iomap_begin(), folio allocation, writeback and reads can still fail the
+ * zeroing, a killed task still waits uninterruptibly for the folio lock,
+ * writeback and reads, and dirty throttling still stops waiting for it.
+ */
+int
+iomap_zero_range_nosigcheck(struct inode *inode, loff_t pos, loff_t len,
+		bool *did_zero, iomap_iter_next_fn next,
+		const struct iomap_write_ops *write_ops, void *private)
+{
+	unsigned int blocksize = i_blocksize(inode);
+
+	if (WARN_ON_ONCE(pos < 0 || len < 0 ||
+			 len > blocksize - (pos & (blocksize - 1)) ||
+			 pos > LLONG_MAX - len))
+		return -EINVAL;
+	if (!len)
+		return 0;
+	return __iomap_zero_range(inode, pos, len, did_zero, next, write_ops,
+			private, false);
+}
+EXPORT_SYMBOL_GPL(iomap_zero_range_nosigcheck);
+
 int
 iomap_truncate_page(struct inode *inode, loff_t pos, bool *did_zero,
 		iomap_iter_next_fn next,
diff --git a/include/linux/iomap.h b/include/linux/iomap.h
index 78a1b7603a4f..a780990d95d1 100644
--- a/include/linux/iomap.h
+++ b/include/linux/iomap.h
@@ -454,6 +454,9 @@ unsigned int iomap_fill_dirty_folios(struct iomap_iter *iter, loff_t *start,
 int iomap_zero_range(struct inode *inode, loff_t pos, loff_t len,
 		bool *did_zero, iomap_iter_next_fn next,
 		const struct iomap_write_ops *write_ops, void *private);
+int iomap_zero_range_nosigcheck(struct inode *inode, loff_t pos,
+		loff_t len, bool *did_zero, iomap_iter_next_fn next,
+		const struct iomap_write_ops *write_ops, void *private);
 int iomap_truncate_page(struct inode *inode, loff_t pos, bool *did_zero,
 		iomap_iter_next_fn next,
 		const struct iomap_write_ops *write_ops, void *private);

-- 
2.56.1


