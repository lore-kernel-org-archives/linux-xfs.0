Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032253;
	b=qUYfrGN/6M1Zl6x/iRH7XdrDNWokFS1TeSlHiFhjifZknTuPQQ422Ax87bva3P8uZ2mY
	 j3TPNvSqfKcnGP3nETDNn+s2oLFvKNOUawDOeE0/eV+c7drTf4MVD5Y6gCWvdX9jfZljo
	 z4GGm8SIUHFRGx9tZnmF6qJmhpM9UjAFeaXPI6IOUneDhTWx+ySBG02GZhpxI1Y7EoGgY
	 LvfblNLbfvnPucPhjNY90CXuJMjDy26IgIOxRUvr+7bGfLUJtmiCY23zHmvttonV0kql+
	 PvemN954ohOiViUEcYKnvHGMXGtfSijvqV2EhuAQ9vx0DWtp9J10Esr97yg5FB6hSxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032253;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hOzCGgJh9azGxfkzgnFmZ9YzFUFtFq8RVw8LVzWciFc=;
	b=bvd280zItX1LAkWdFuoFxxl9GgRYEerVhRQVETVEJOVaqw0uUbU1P4J8PHgGNQId2H4Y
	 0v7mniLzyb0mAcFsJmt+uOcJQEGpuiLJ6CK9oqpY8c01wJ12U0t3s5VB3qSfDC1bwNVAw
	 eowBjGJNr/tzg45S3MUAXYCmV/FEduzeLnqdKBVudKaWobXqdhMaaQyY/S/0khtQG1ul7
	 vdWKqqB0CN0EuV+0BolSLNCePv+n74pw7LknOAVBPPeYfINp908Jv+XJMcCs4OO6Y8IwY
	 j5EFctBXk0gGiOu7bdudRZ5dI/pPsEKbHyYn7H8AKlhf7q4qaC7ZS55xUQZ/zyUjfWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L43pqaOX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4964606A31A;
	Fri, 11 Dec 2026 23:37:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L43pqaOX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2D791F01562;
	Fri, 11 Dec 2026 23:37:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797032252;
	bh=hOzCGgJh9azGxfkzgnFmZ9YzFUFtFq8RVw8LVzWciFc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L43pqaOXCuIcXBe0clnrZRIP6tAIQZ4P5pJhCpXl9Zh+xx8rEDTxEmyj5Uyuy+AA+
	 fjM0i15dZH1TS1UrkUFedXZyyCO7cywtuu4x0Rh/skZThz9d8StHhOtFgQDmcN4CDq
	 TdXAKKAokCaAR3q2iH1vvdDaQyTOD+P9IsMvq1N7TdtAo6IqYvxF7J1YWkcDuoGUEv
	 Doutz8citvkX9s1TqLELZ6y/dBOeyD7Bb24c4QcKgYYnmn0nQwjX6pextbUND/La2Q
	 2w3XkdxpT7d8FxrVkxIuy2DcWoBnTQQoc23dDkbz61/mF3fcjAw8D2bwhZbRNPLL+v
	 taZTwya7n7kAA==
From: Andrey Albershteyn <aalbersh@kernel.org>
To: "fsdevel" <linux-fsdevel@vger.kernel.org>,
	"linux-ext4" <linux-ext4@vger.kernel.org>,
	"linux-btrfs" <linux-btrfs@vger.kernel.org>,
	"linux-f2fs" <linux-f2fs-devel@lists.sourceforge.net>,
	"Eric Biggers" <ebiggers@kernel.org>,
	"Christoph Hellwig" <hch@lst.de>,
	"Carlos Maiolino" <cem@kernel.org>,
	"fsverity" <fsverity@lists.linux.dev>,
	"linux-xfs" <linux-xfs@vger.kernel.org>
Cc: "Christian Brauner" <brauner@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	david@fromorbit.com
Subject: [PATCH v22 04/26] fs,fsverity: add I_VERITY_BUILDING inode state flag
Date: Sat, 12 Dec 2026 00:32:10 +0100
Message-ID: <20261211233232.76047-5-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261211233232.76047-1-aalbersh@kernel.org>
References: <20261211233232.76047-1-aalbersh@kernel.org>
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

Every filesystem that supports fs-verity keeps a private runtime inode
flag meaning Merkle tree is currently being built *_VERITY_IN_PROGRESS.
They all serve the same two purposes: reject a concurrent enable with
-EBUSY and let the write paths recognize the special writes done while
the tree is under construction. Except in BTRFS, which use only the
former.

Hoist this flag into the VFS as a new inode state flag,
I_VERITY_BUILDING, and manage its lifetime in the generic fs-verity
enable path. The flag is set after ->begin_enable_verity() succeeds and
cleared after ->end_enable_verity() returns (both on the success and the
rollback paths). Add the concurrent-enable guard.

A new helper, fsverity_is_building(), is provided for filesystems to
query the flag. No filesystem uses it yet; the per-fs flags are
converted in following patches.

Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
---
 Documentation/filesystems/fsverity.rst |  1 +
 fs/verity/enable.c                     | 21 +++++++++++++++++++--
 include/linux/fs.h                     |  7 +++++++
 include/linux/fsverity.h               | 26 ++++++++++++++++++++++++++
 include/trace/events/writeback.h       |  3 ++-
 5 files changed, 55 insertions(+), 3 deletions(-)

diff --git a/Documentation/filesystems/fsverity.rst b/Documentation/filesystems/fsverity.rst
index 0c6b58f66f38..05dd7b5da14b 100644
--- a/Documentation/filesystems/fsverity.rst
+++ b/Documentation/filesystems/fsverity.rst
@@ -177,6 +177,7 @@ FS_IOC_ENABLE_VERITY can fail with the following errors:
 - ``EACCES``: the process does not have write access to the file
 - ``EBADF``: the file descriptor is not open for reading
 - ``EBADMSG``: the builtin signature is malformed
+- ``EBUSY``: this ioctl is already running on the file
 - ``EEXIST``: the file already has verity enabled
 - ``EFAULT``: the caller provided inaccessible memory
 - ``EFBIG``: the file is too large to enable verity on
diff --git a/fs/verity/enable.c b/fs/verity/enable.c
index 364a1d61bc7a..c30a5e14db8c 100644
--- a/fs/verity/enable.c
+++ b/fs/verity/enable.c
@@ -251,13 +251,19 @@ static int enable_verity(struct file *filp,
 
 	trace_fsverity_enable(inode, &params);
 
+	if (fsverity_is_building(inode)) {
+		err = -EBUSY;
+		goto out;
+	}
+
 	/*
 	 * Hold the inode lock continuously from ->begin_enable_verity() through
 	 * ->end_enable_verity().  This serializes concurrent enables, and it
 	 * excludes operations that deny_write_access() doesn't, i.e. ones that
 	 * take i_rwsem but don't need a writable fd, such as FS_IOC_SETFLAGS.
 	 * It's also required because ->write_merkle_tree_block() may do
-	 * buffered writes to the pagecache.
+	 * buffered writes to the pagecache. Set I_VERITY_BUILDING inode runtime
+	 * flag which will be cleared when enablement succeeded or rolled back.
 	 */
 	err = inode_lock_killable(inode);
 	if (err)
@@ -267,8 +273,13 @@ static int enable_verity(struct file *filp,
 		goto out_unlock;
 	}
 	err = vops->begin_enable_verity(filp);
-	if (err)
+	if (!err) {
+		spin_lock(&inode->i_lock);
+		inode_state_set(inode, I_VERITY_BUILDING);
+		spin_unlock(&inode->i_lock);
+	} else {
 		goto out_unlock;
+	}
 
 	/* Build the Merkle tree. */
 	BUILD_BUG_ON(sizeof(desc->root_hash) < FS_VERITY_MAX_DIGEST_SIZE);
@@ -309,6 +320,9 @@ static int enable_verity(struct file *filp,
 
 	/* Tell the filesystem to finish enabling verity on the file. */
 	err = vops->end_enable_verity(filp, desc, desc_size, params.tree_size);
+	spin_lock(&inode->i_lock);
+	inode_state_clear(inode, I_VERITY_BUILDING);
+	spin_unlock(&inode->i_lock);
 	if (err) {
 		fsverity_err(inode, "%ps() failed with err %d",
 			     vops->end_enable_verity, err);
@@ -336,6 +350,9 @@ static int enable_verity(struct file *filp,
 rollback:
 	(void)vops->end_enable_verity(filp, NULL, 0, params.tree_size);
 out_unlock:
+	spin_lock(&inode->i_lock);
+	inode_state_clear(inode, I_VERITY_BUILDING);
+	spin_unlock(&inode->i_lock);
 	inode_unlock(inode);
 	goto out;
 }
diff --git a/include/linux/fs.h b/include/linux/fs.h
index 75626802bae9..b867804de541 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -710,6 +710,12 @@ is_uncached_acl(struct posix_acl *acl)
  * I_LRU_ISOLATING	Inode is pinned being isolated from LRU without holding
  *			i_count.
  *
+ * I_VERITY_BUILDING	fs-verity is being enabled on the inode: the Merkle
+ *			tree is under construction.  The file is effectively
+ *			read-only to userspace. Most of the writes are merkle
+ *			tree blocks but inode still can have data writeback
+ *			in-flight.
+ *
  * Q: What is the difference between I_WILL_FREE and I_FREEING?
  *
  * __I_{SYNC,NEW,LRU_ISOLATING} are used to derive unique addresses to wait
@@ -744,6 +750,7 @@ enum inode_state_flags_enum {
 	I_SYNC_QUEUED		= (1U << 17),
 	I_PINNING_NETFS_WB	= (1U << 18),
 	I_METADATA_WRITEBACK	= (1U << 19),
+	I_VERITY_BUILDING	= (1U << 20),
 };
 
 #define I_DIRTY_INODE (I_DIRTY_SYNC | I_DIRTY_DATASYNC)
diff --git a/include/linux/fsverity.h b/include/linux/fsverity.h
index 087a9855a64a..6854ec5b1310 100644
--- a/include/linux/fsverity.h
+++ b/include/linux/fsverity.h
@@ -64,6 +64,10 @@ struct fsverity_operations {
 	 * i_rwsem is held for write continuously from ->begin_enable_verity()
 	 * through ->end_enable_verity().
 	 *
+	 * I_VERITY_BUILDING flag is set for the duration of the enablement. The
+	 * flag is set right after ->begin_enable_verity() is done and cleared
+	 * after ->end_enable_verity().
+	 *
 	 * Return: 0 on success, -errno on failure
 	 */
 	int (*end_enable_verity)(struct file *filp, const void *desc,
@@ -163,6 +167,23 @@ static inline bool fsverity_active(const struct inode *inode)
 	return false;
 }
 
+/**
+ * fsverity_is_building() - is fs-verity being enabled on the inode
+ * @inode: inode to check
+ *
+ * This checks whether the inode's Merkle tree is currently being built.
+ * While this is the case the file is read-only to userspace and the only writes
+ * allowed are for the fs-verity metadata, although, inode can still have
+ * in-flight data writeback. This becomes false after ->end_enable_verity() has
+ * completed.
+ *
+ * Return: true if fs-verity is being enabled on the inode
+ */
+static inline bool fsverity_is_building(const struct inode *inode)
+{
+	return inode_state_read_once(inode) & I_VERITY_BUILDING;
+}
+
 struct fsverity_info *__fsverity_get_info(const struct inode *inode);
 /**
  * fsverity_get_info - get fsverity information for an inode
@@ -216,6 +237,11 @@ static inline bool fsverity_active(const struct inode *inode)
 	return false;
 }
 
+static inline bool fsverity_is_building(const struct inode *inode)
+{
+	return false;
+}
+
 static inline struct fsverity_info *fsverity_get_info(const struct inode *inode)
 {
 	return NULL;
diff --git a/include/trace/events/writeback.h b/include/trace/events/writeback.h
index 13ee076ccd16..6d0473d0f270 100644
--- a/include/trace/events/writeback.h
+++ b/include/trace/events/writeback.h
@@ -28,7 +28,8 @@
 		{I_DONTCACHE,		"I_DONTCACHE"},		\
 		{I_SYNC_QUEUED,		"I_SYNC_QUEUED"},	\
 		{I_PINNING_NETFS_WB,	"I_PINNING_NETFS_WB"},	\
-		{I_LRU_ISOLATING,	"I_LRU_ISOLATING"}	\
+		{I_LRU_ISOLATING,	"I_LRU_ISOLATING"},	\
+		{I_VERITY_BUILDING,	"I_VERITY_BUILDING"}	\
 	)
 
 /* enums need to be exported to user space */
-- 
2.54.0

