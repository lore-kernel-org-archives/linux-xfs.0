Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797300346;
	b=ZYGDSAzXc1pmF0i1/UkXGD1XdLZb9mCMFoHE3Ra+LfrNa7iLr8rwCKoE6dB9JPAc4WKQ
	 wMuqyHGYP4durAcDsvOUXTocw/AndTDwagTmKRabdK5msojslev0Od8p52htFgIy2Kuxi
	 W83eYUnCmPkRPUr2RDMYJi2sXAhHxYCcFQPqptcW5R+DFdyUdltjKou+QjiLTbO2K8Dq+
	 jLex8JmfijV178g25u/tawyCe0+6wobpdtfHkOodx5VWp32bc5z8hah4BzKb6Rxx3B33o
	 K7rk2EE7pLREySpStybixujEcxf9rwnZCOxhreEs4F3Jat2tRGP34hqAGvj5KQbVrtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797300346;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XUbWCo56SWbdhDbwGkbrCXi/J27KpA8xTDHB24yM4uY=;
	b=Ef2BhKwnrB0r1kuCWyCLjMNntJapkazztFI0+X1D1hurYpHXpGog0tLPpHq5POPbXKGt
	 lUE6dA0UzRKGV9SdYCgAig3P3pSAman/xyzD/e59BOTNQeDsS/he//LxqH3Cy9rcrNZuZ
	 46I9A4XxP5ncB3iW9OTkb9XjHIs9X0do516JOwiMj82GZj4NoUXjBGYArsP1IGujP1v+f
	 urgaAOVl2JC9P2XYlnFAbYBngagvVJATrfuWuFJK/ucb6ZWV/CTCyhyVKY9rKzZY397+I
	 JsulFQJLHhUAmIDFisfiLGHR6/YMdKDsrqLX4w72SNHWwj0Gsn9A/QbJE5+blQLXOaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f+bzyMQp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F19606A680;
	Tue, 15 Dec 2026 02:05:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f+bzyMQp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797300346;
	b=oNAHgJuWgRynNuDk7W211c52+GUzO8Jm8xxBqjQj42BCzcUor/6APFzqhICOPfYgAYJC
	 5pqMsRJaA9lBvdK9VC994RHdzeSYWJMmIMH/NLxitcEB0CQ31DHqyfha6931C43ULMsNf
	 XT4uCPysDXerlv8aui9M786l8sujTuWrvfggVQR856TuOtfCjcU0ZNnjA3K+BWeAl5vNb
	 1wvWzHo5nKXmzQF8NU/qPZjHlw8bfnu7qKlXPxWJmJB0FdqdjZQHh1JyrYXunKrf9Ry56
	 v0dXgQilxRjiLrR/hnZ9rm+U8RlenZu+N93XVcPzBd8Qqmhi88lNHHiMM/kiLM3N8hQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797300346;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XUbWCo56SWbdhDbwGkbrCXi/J27KpA8xTDHB24yM4uY=;
	b=lA8QAUwgCC53tRGPkPj1doh+uDs7FrzSnXMcysh+azcnM521Eobjfh325u/nsTHVHib7
	 qtZvMyov+FvuXGLI2hrFCN+VGczF9FDYbpO26Z9BDEn53rt5gY4HxVWdMXVCyxgC4viQC
	 aUsY3DUo7Y5WNx62B1jDRabxTxMziG+xXVUedNgokUvmMGKf2rEjNegHQA3FeSOoXVJAr
	 6t4gKENbw6yUW8McoY1QA3GiORgyLOlB0lQuFlhP0bB4shH4nshIMSlDhG19YSADYZSfP
	 9JE0azlNfiBYHrmkp5z1zY/rje/sTRB6RuYsu875WF/EQ7fZzjzjbR4Vde0slgTTL2g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2E3811F01565;
	Tue, 15 Dec 2026 02:05:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797300345;
	bh=XUbWCo56SWbdhDbwGkbrCXi/J27KpA8xTDHB24yM4uY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=f+bzyMQpZR64KSj2NwKgNIfqdqk5/aGjt/DCYpvRK5YzcKdRHIScQWptdoWhKcUzA
	 +RJhflInzhiUuRdDovcFpLLJnLEMLadPr+uFCDudWqE+ktpAizCvKs95gN8QC+t0Wi
	 tNITVJTh+XWI5QrLEd3bJ7J3Wgv6B5tDFzGZE74bzRpGxXaWgTgS9KX/zoW6GVy+tB
	 t/pent/0DN5UPKe9szauEuIohZR0PEMHsiE3xAR8caWjx5kLY4rB5Vu3FXFM9z/I+0
	 zOla/MkdJzXVt4hBO6Zot4S/nKoEkVmvpF7mYQek2IROackPZFcNxakIVVp2f/2kyV
	 oe0nCRpHqiOGA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AF0C153F04;
	Tue, 15 Dec 2026 02:05:44 +0000 (UTC)
From: Christopher Lusk via B4 Relay <devnull+clusk.northecho.dev@kernel.org>
Date: Mon, 14 Dec 2026 21:05:42 -0500
Subject: [PATCH RFC v5 2/4] iomap: add IOMAP_KILLABLE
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
Message-Id: <20261214-b4-ext4-eintr-v5-2-8472d845919d@northecho.dev>
References: <20261214-b4-ext4-eintr-v5-0-8472d845919d@northecho.dev>
In-Reply-To: <20261214-b4-ext4-eintr-v5-0-8472d845919d@northecho.dev>
To: Christian Brauner <brauner@kernel.org>, Theodore Ts'o <tytso@mit.edu>, 
 Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: Christoph Hellwig <hch@infradead.org>, Michal Hocko <mhocko@suse.com>, 
 Andreas Dilger <adilger.kernel@dilger.ca>, 
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
 Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Zhang Yi <yi.zhang@huawei.com>, Carlos Maiolino <cem@kernel.org>, 
 Andreas Gruenbacher <agruenba@redhat.com>, 
 Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, 
 Zhan Xusheng <zhanxusheng1024@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
 linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
 linux-doc@vger.kernel.org, gfs2@lists.linux.dev, ntfs3@lists.linux.dev, 
 ntfs@lists.linux.dev, exfat@lists.linux.dev, 
 Christopher Lusk <clusk@northecho.dev>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797300343; l=5307;
 i=clusk@northecho.dev; s=20261128; h=from:subject:message-id;
 bh=xcCl9NAc4DpTDI1CW3wVgeQ1EoIltDluT0Xbo4D9oNY=;
 b=xT5dYs8hBm4DejHoIfFdeyYrqX5hys/ztVt8a9IxlIYqeK87AOt+k1gcJqZanU8bxyvgRrR6Q
 FIrKH/PRl03C1KLGhIkt8IYSUC+AGL04Je8JSGIM4Rgo1CgC6PL4Q3B
X-Developer-Key: i=clusk@northecho.dev; a=ed25519;
 pk=ZM3GLuxrIQN40dt+s1cLwHjpuFeiMfiEYnQ/qyYhVGo=
X-Endpoint-Received: by B4 Relay for clusk@northecho.dev/20261128 with
 auth_id=1681
X-Original-From: Christopher Lusk <clusk@northecho.dev>
Reply-To: clusk@northecho.dev
Content-Transfer-Encoding: 7bit

From: Christopher Lusk <clusk@northecho.dev>

Add an iter flag for operations that stop when a fatal signal is
pending. Set it for buffered writes and unshares, and let callers of
iomap_zero_range() pass it.

No change in behaviour yet: iomap_write_begin() still stops all three
for a fatal signal.

Suggested-by: Christoph Hellwig <hch@infradead.org>
Signed-off-by: Christopher Lusk <clusk@northecho.dev>
---
 Documentation/filesystems/iomap/design.rst     |  6 ++++++
 Documentation/filesystems/iomap/operations.rst | 10 +++++-----
 fs/iomap/buffered-io.c                         |  6 +++---
 fs/iomap/trace.h                               |  3 ++-
 include/linux/iomap.h                          |  1 +
 5 files changed, 17 insertions(+), 9 deletions(-)

diff --git a/Documentation/filesystems/iomap/design.rst b/Documentation/filesystems/iomap/design.rst
index 508e63ce205c..d720d6f74288 100644
--- a/Documentation/filesystems/iomap/design.rst
+++ b/Documentation/filesystems/iomap/design.rst
@@ -440,6 +440,12 @@ operations:
    after the I/O completes, if it isn't already being used by another
    thread.
 
+ * ``IOMAP_KILLABLE`` is set when a buffered operation may stop with
+   ``-EINTR`` if a fatal signal is pending.
+   ``iomap_file_buffered_write`` and ``iomap_file_unshare`` always set
+   it.
+   Zeroing sets it only if the caller passes it to ``iomap_zero_range``.
+
 If it is necessary to read existing file contents from a `different
 <https://lore.kernel.org/all/20191008071527.29304-9-hch@lst.de/>`_
 device or address range on a device, the filesystem should return that
diff --git a/Documentation/filesystems/iomap/operations.rst b/Documentation/filesystems/iomap/operations.rst
index a5784dee0850..b46c82fc70c2 100644
--- a/Documentation/filesystems/iomap/operations.rst
+++ b/Documentation/filesystems/iomap/operations.rst
@@ -236,8 +236,8 @@ Buffered Writes
 
 The ``iomap_file_buffered_write`` function writes an ``iocb`` to the
 pagecache.
-``IOMAP_WRITE`` or ``IOMAP_WRITE`` | ``IOMAP_NOWAIT`` will be passed as
-the ``flags`` argument to ``begin``.
+``IOMAP_WRITE | IOMAP_KILLABLE`` or ``IOMAP_WRITE | IOMAP_KILLABLE |
+IOMAP_NOWAIT`` will be passed as the ``flags`` argument to ``begin``.
 Callers commonly take ``i_rwsem`` in either shared or exclusive mode
 before calling this function.
 
@@ -280,7 +280,7 @@ Filesystems can call ``iomap_zero_range`` to perform zeroing of the
 pagecache for non-truncation file operations that are not aligned to
 the fsblock size.
 ``IOMAP_ZERO`` will be passed as the ``flags`` argument to
-``begin``.
+``begin``, with ``IOMAP_KILLABLE`` if the caller passes it.
 Callers typically hold ``i_rwsem`` and ``invalidate_lock`` in exclusive
 mode before calling this function.
 
@@ -290,8 +290,8 @@ Unsharing Reflinked File Data
 Filesystems can call ``iomap_file_unshare`` to force a file sharing
 storage with another file to preemptively copy the shared data to newly
 allocate storage.
-``IOMAP_WRITE | IOMAP_UNSHARE`` will be passed as the ``flags`` argument
-to ``begin``.
+``IOMAP_WRITE | IOMAP_UNSHARE | IOMAP_KILLABLE`` will be passed as the
+``flags`` argument to ``begin``.
 Callers typically hold ``i_rwsem`` and ``invalidate_lock`` in exclusive
 mode before calling this function.
 
diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
index 06d64417b18c..c736777d7ce2 100644
--- a/fs/iomap/buffered-io.c
+++ b/fs/iomap/buffered-io.c
@@ -1300,7 +1300,7 @@ iomap_file_buffered_write(struct kiocb *iocb, struct iov_iter *i,
 		.inode		= iocb->ki_filp->f_mapping->host,
 		.pos		= iocb->ki_pos,
 		.len		= iov_iter_count(i),
-		.flags		= IOMAP_WRITE,
+		.flags		= IOMAP_WRITE | IOMAP_KILLABLE,
 		.private	= private,
 	};
 	ssize_t ret;
@@ -1647,7 +1647,7 @@ iomap_file_unshare(struct inode *inode, loff_t pos, loff_t len,
 	struct iomap_iter iter = {
 		.inode		= inode,
 		.pos		= pos,
-		.flags		= IOMAP_WRITE | IOMAP_UNSHARE,
+		.flags		= IOMAP_WRITE | IOMAP_UNSHARE | IOMAP_KILLABLE,
 	};
 	loff_t size = i_size_read(inode);
 	int ret;
@@ -1786,7 +1786,7 @@ iomap_zero_range(struct inode *inode, loff_t pos, loff_t len, bool *did_zero,
 	int ret;
 	bool range_dirty;
 
-	if (WARN_ON_ONCE(flags))
+	if (WARN_ON_ONCE(flags & ~IOMAP_KILLABLE))
 		return -EINVAL;
 
 	folio_batch_init(&fbatch);
diff --git a/fs/iomap/trace.h b/fs/iomap/trace.h
index d36a77b854aa..9b7f8a8255bb 100644
--- a/fs/iomap/trace.h
+++ b/fs/iomap/trace.h
@@ -104,7 +104,8 @@ DEFINE_RANGE_EVENT(iomap_zero_iter);
 	{ IOMAP_UNSHARE,	"UNSHARE" }, \
 	{ IOMAP_DAX,		"DAX" }, \
 	{ IOMAP_ATOMIC,		"ATOMIC" }, \
-	{ IOMAP_DONTCACHE,	"DONTCACHE" }
+	{ IOMAP_DONTCACHE,	"DONTCACHE" }, \
+	{ IOMAP_KILLABLE,	"KILLABLE" }
 
 #define IOMAP_F_FLAGS_STRINGS \
 	{ IOMAP_F_NEW,		"NEW" }, \
diff --git a/include/linux/iomap.h b/include/linux/iomap.h
index 6d1146890911..bea9cfd54b3a 100644
--- a/include/linux/iomap.h
+++ b/include/linux/iomap.h
@@ -212,6 +212,7 @@ struct iomap_write_ops {
 #endif /* CONFIG_FS_DAX */
 #define IOMAP_ATOMIC		(1 << 9) /* torn-write protection */
 #define IOMAP_DONTCACHE		(1 << 10)
+#define IOMAP_KILLABLE		(1 << 11) /* stop for a fatal signal */
 
 /*
  * Return the existing mapping at pos, or reserve space starting at pos for up

-- 
2.56.1


