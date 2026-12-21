Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875224;
	b=G7m0o8H9Hf5mJ2pz8KEJQ0TiugHrTK0xIyU/ap5r06UhwoTIczZ6pV9yKtjDBxvOoFzx
	 bM7/aUS0EaEJvYkgpWiUaom9jelDBWrS9lWl1sSLrWhbm8CXQGJ0lNiwR3YGVIGyXtbF+
	 dYOzZcgqHetaxVY2UnIBKXGCLYAAeK9YQWsDGqsirTwuPPY1lenxn0VqVnLFDmVI+ydgQ
	 q0bdGHsBdTSQEc80/vby+d91fYswv2/RhdWDqels25NFlvPVr/LbnyRUhVMGCPLDw3hfY
	 yaaax9BJEb8K+lTcjlm5iIKr1y0rjQjshYpUbbdoUDEtztXJkQfUReNcz6lAdUQGOpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875224;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wVVm8EfuEJ/w0Q/omdpxfcL1yZ0XuAGbIXTgwJdTPLE=;
	b=wh4OB+EcRiV3sdS8/FoBob3iDy5qu5DPgbNJfAFEmlBcx67t+xJOJn6SdEexNbVPML3C
	 WSWirLs+4T0U2RFV/BgnM0Jhas6l4IzXDM3vnxDtK1SEfDJQxr2jOxs40Tbaoe+klLz8M
	 ONRTn4TinE7Wjeppz0Wf4/Uv9pZLiG1CdisTFI6How+XuMAEd61hGZ2lJMt3NW0VYd6IE
	 T4AWDU7CU9TuePGJVZdvmss92E0T2tNibND4eYAlRoOncaIs4LxK7yzB6kFY2szKOxEV2
	 Jcb5lsDMIfvEDOOxYYCmhEzZV6i/Rzpa7IjN435CRKPJO58h35Eo86Q8J07UN0jDK8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oIJh73Uw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DF18608C0ED;
	Mon, 21 Dec 2026 17:47:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oIJh73Uw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 495791F000DD;
	Mon, 21 Dec 2026 17:47:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875223;
	bh=wVVm8EfuEJ/w0Q/omdpxfcL1yZ0XuAGbIXTgwJdTPLE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oIJh73Uw0HSowTSdbnIuE2DhfVi4NVH1obQpc0vXrI3ElFystbLiapgqwoWToH/4L
	 JJhpV8WVeJQ4gUAzgnxQA/JRXILhSADD4M+u+Enl/wBLX5D/PI5jgmbauiOYaHMkLs
	 9wFEkKPwJwlDqv01mZhDUKo8hZLjA0f6sbj+VhJcW/D5AxlODwls0NruLbTvEucwWU
	 Pf/b5nOVWU8oKdOi089vUi6djsQ+QXnEh9O2flyfYDKU1HiC7r3Pqf9/OpMQsowPor
	 eojkjQ/Xbb+AurqVr69SckosCuq4tiE3P5AYQuyW3dpij3VN76j7h6j78j0EHNjs2E
	 6I2PKFUfHeHPg==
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
Subject: [PATCH v23 03/27] fs,fsverity: add I_VERITY_BUILDING inode state flag
Date: Mon, 21 Dec 2026 18:46:21 +0100
Message-ID: <20261221174645.47242-4-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261221174645.47242-1-aalbersh@kernel.org>
References: <20261221174645.47242-1-aalbersh@kernel.org>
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
flag, *_VERITY_IN_PROGRESS, meaning that the Merkle tree is currently
being built.  ext4 and f2fs use it to let the write paths recognize the
special writes done while the tree is under construction.  All of them
also used it to reject a concurrent enable with -EBUSY. From recently,
those checks are unreachable: a concurrent enable now waits on the inode
lock for the whole Merkle tree build, and then fails with -EEXIST if the
first one succeeded.

Hoist this flag into the VFS as a new inode state flag,
I_VERITY_BUILDING, and manage its lifetime in the generic fs-verity
enable path. The flag is set after ->begin_enable_verity() succeeds and
cleared after ->end_enable_verity() returns (both on the success and the
rollback paths). Add the concurrent-enable guard.

Use the new flag to restore the -EBUSY behavior FS_IOC_ENABLE_VERITY
has had. Fail with -EBUSY if verity is already being enabled.  The check
is racy, so an enable that races still waits and then fail with -EEXIST.

A new helper, fsverity_is_building(), is provided for filesystems to
query the flag. No filesystem uses it yet; the per-fs flags are
converted in following patches.

Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
---
 Documentation/filesystems/fsverity.rst | 10 ++++++----
 fs/verity/enable.c                     | 25 ++++++++++++++++++++++++-
 include/linux/fs.h                     |  7 +++++++
 include/linux/fsverity.h               | 26 ++++++++++++++++++++++++++
 include/trace/events/writeback.h       |  3 ++-
 5 files changed, 65 insertions(+), 6 deletions(-)

diff --git a/Documentation/filesystems/fsverity.rst b/Documentation/filesystems/fsverity.rst
index 0c6b58f66f38..c4fec635d081 100644
--- a/Documentation/filesystems/fsverity.rst
+++ b/Documentation/filesystems/fsverity.rst
@@ -155,10 +155,11 @@ with the file, then mark the file as a verity file.  This ioctl may
 take a long time to execute on large files, and it is interruptible by
 fatal signals.  The inode lock is held for the duration, so other
 operations on the file that need it (e.g. chmod, chown, unlink, and
-direct I/O reads) will wait until the ioctl finishes.  This includes a
-concurrent FS_IOC_ENABLE_VERITY on the same file, which waits and then
-fails with EEXIST if the first one succeeded.  (Older kernels instead
-fail immediately with EBUSY in this case.)
+direct I/O reads) will wait until the ioctl finishes.  A concurrent
+FS_IOC_ENABLE_VERITY on the same file usually fails immediately with
+EBUSY.  However, if it races with the start or end of the first one,
+it can instead wait and then fail with EEXIST if the first one
+succeeded.  Callers should be prepared to handle either error.
 
 FS_IOC_ENABLE_VERITY checks for write access to the inode.  However,
 it must be executed on an O_RDONLY file descriptor and no processes
@@ -177,6 +178,7 @@ FS_IOC_ENABLE_VERITY can fail with the following errors:
 - ``EACCES``: the process does not have write access to the file
 - ``EBADF``: the file descriptor is not open for reading
 - ``EBADMSG``: the builtin signature is malformed
+- ``EBUSY``: this ioctl is already running on the file
 - ``EEXIST``: the file already has verity enabled
 - ``EFAULT``: the caller provided inaccessible memory
 - ``EFBIG``: the file is too large to enable verity on
diff --git a/fs/verity/enable.c b/fs/verity/enable.c
index 364a1d61bc7a..4f6bc8a2b57e 100644
--- a/fs/verity/enable.c
+++ b/fs/verity/enable.c
@@ -251,13 +251,26 @@ static int enable_verity(struct file *filp,
 
 	trace_fsverity_enable(inode, &params);
 
+	/*
+	 * Fail fast with -EBUSY if verity is already being enabled, instead of
+	 * blocking on the inode lock for the whole Merkle tree build.  This
+	 * check is racy, but that's fine: an enable that gets past it just
+	 * waits for the inode lock, then fails with -EEXIST if the other one
+	 * succeeded, or proceeds if it failed.
+	 */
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
@@ -270,6 +283,10 @@ static int enable_verity(struct file *filp,
 	if (err)
 		goto out_unlock;
 
+	spin_lock(&inode->i_lock);
+	inode_state_set(inode, I_VERITY_BUILDING);
+	spin_unlock(&inode->i_lock);
+
 	/* Build the Merkle tree. */
 	BUILD_BUG_ON(sizeof(desc->root_hash) < FS_VERITY_MAX_DIGEST_SIZE);
 	err = build_merkle_tree(filp, &params, desc->root_hash);
@@ -309,6 +326,9 @@ static int enable_verity(struct file *filp,
 
 	/* Tell the filesystem to finish enabling verity on the file. */
 	err = vops->end_enable_verity(filp, desc, desc_size, params.tree_size);
+	spin_lock(&inode->i_lock);
+	inode_state_clear(inode, I_VERITY_BUILDING);
+	spin_unlock(&inode->i_lock);
 	if (err) {
 		fsverity_err(inode, "%ps() failed with err %d",
 			     vops->end_enable_verity, err);
@@ -336,6 +356,9 @@ static int enable_verity(struct file *filp,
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

