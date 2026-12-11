Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032259;
	b=vsDDz6PgLjc7HQv1YbNOrNLsCjck1WKqUAZBjt894VAaZZTQysHI+VpyIHnpo2u2Vs7v
	 MZrRdMNdrYFGboYtphAFSYUjBqiD+6J1Ux1Xqdlsa3ZBL6VkJExr1RErG4YqnqluO9goF
	 cGYJMhFPiL60MjJyHCo6iL92Y3yp/FPr24IdBDFLNDQVPweRcc2cD9zfcaTqiSWfDqUy+
	 VioPfvATLSVE0lxJvUjReMrs7ZFkZIX0HwSG+0/EhHigs4Ueg8ViIcZ3iAJ1TRvShGpUc
	 vOASnRjZQwwLe5hvnYEn8Et6vAJLKO8p0479TqYqkRD0OGX64cZ2RQT84Q0i4ys/P8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032259;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lizTcuSYWUIopycLWQe3gYcaIwLecJSICxRsK0lO5ko=;
	b=V5bum7UbJHnb+vx5LNP/dAdWTvtA28cnt+znDbHbzb2EO6gXldRQbhxSBzblPfwAl5sw
	 689sT4ADvA4kTH75Jtq4bKxnhJAYBKKrCLwHiVPzS4TuzTG8/+kmfuKQxmIxwYlH8cNvu
	 aMNpVKBxKStYWeR9IwndVc2lE8qNxQv1gd6Vk9QAhaKlBkn+Gxmz7KrNeQfW/2tDoQaES
	 dflhl1PnhB+sVQVc8W2ojqfubsvTZ/+CBoIWbkFixr/kZqfcENgortuZa16sOQN+YCHpz
	 gwnET+8VVOcKC0712CShUOeaKrNSEiI3jN+1PklAR9W0/4Ef7kGPDHvqIXEBcqywEXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EE8wSvsH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56E9A606A330;
	Fri, 11 Dec 2026 23:37:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EE8wSvsH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 392A71F01562;
	Fri, 11 Dec 2026 23:37:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797032258;
	bh=lizTcuSYWUIopycLWQe3gYcaIwLecJSICxRsK0lO5ko=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EE8wSvsHL6JM6WJDFMQ3KVWtzD8psOwNxXhekeH1qp7jJdRUHi6a545+cQBj4GXHY
	 tUXXPCKlNED3g+2lsLiQO1Ylht+tRvPt3jnVHX6h470Xpj+h85NGlUMp/YJ0xoiy5r
	 NwEfCkg33x/+3G4NZE70iwj2ohRqtEQKzAu5/DxOW90vAzxMRTAjN9Z3LdO93TeqJg
	 dq3Jejv2EYklhZdMVq/zOBlwobq6shHBYkdpFRae2eQk7VnpLaVoEDQGwH4kTNhpbo
	 bwYOeeEs2EoFoPQRnjpe7+5lKd1NUfcTkzBGqo17h0by4NvShLu7VJ6lirsiIVyPTy
	 uLfGHqcQ4G50A==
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
Subject: [PATCH v22 06/26] btrfs: use I_VERITY_BUILDING instead of private flags
Date: Sat, 12 Dec 2026 00:32:12 +0100
Message-ID: <20261211233232.76047-7-aalbersh@kernel.org>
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

Now that the VFS tracks an inode whose Merkle tree is under construction
via I_VERITY_BUILDING and handles the concurrent-enable guard in the
generic fs-verity enable path, drop the inode runtime flags that
duplicated this.

btrfs only used BTRFS_INODE_VERITY_IN_PROGRESS internally, so remove it
outright.

Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
---
 fs/btrfs/btrfs_inode.h |  7 -------
 fs/btrfs/verity.c      | 12 ++----------
 2 files changed, 2 insertions(+), 17 deletions(-)

diff --git a/fs/btrfs/btrfs_inode.h b/fs/btrfs/btrfs_inode.h
index 0782f917fccc..5c752b947b56 100644
--- a/fs/btrfs/btrfs_inode.h
+++ b/fs/btrfs/btrfs_inode.h
@@ -78,13 +78,6 @@ enum {
 	 * the file range, inode's io_tree).
 	 */
 	BTRFS_INODE_NO_DELALLOC_FLUSH,
-	/*
-	 * Set when we are working on enabling verity for a file. Computing and
-	 * writing the whole Merkle tree can take a while so we want to prevent
-	 * races where two separate tasks attempt to simultaneously start verity
-	 * on the same file.
-	 */
-	BTRFS_INODE_VERITY_IN_PROGRESS,
 	/* Set when this inode is a free space inode. */
 	BTRFS_INODE_FREE_SPACE_INODE,
 	/* Set when there are no capabilities in XATTs for the inode. */
diff --git a/fs/btrfs/verity.c b/fs/btrfs/verity.c
index 79ace98714ad..c7eec8886e49 100644
--- a/fs/btrfs/verity.c
+++ b/fs/btrfs/verity.c
@@ -461,7 +461,6 @@ static int rollback_verity(struct btrfs_inode *inode)
 
 	btrfs_assert_inode_locked(inode);
 	truncate_inode_pages(inode->vfs_inode.i_mapping, inode->vfs_inode.i_size);
-	clear_bit(BTRFS_INODE_VERITY_IN_PROGRESS, &inode->runtime_flags);
 	ret = btrfs_drop_verity_items(inode);
 	if (ret) {
 		btrfs_handle_fs_error(root->fs_info, ret,
@@ -513,7 +512,6 @@ static int rollback_verity(struct btrfs_inode *inode)
  * - mark the inode with the verity flag
  * - delete the orphan item
  * - mark the ro compat bit
- * - clear the in progress bit
  *
  * Returns 0 on success, negative error code on failure.
  */
@@ -555,7 +553,6 @@ static int finish_verity(struct btrfs_inode *inode, const void *desc,
 		goto end_trans;
 	/* Now that rollback is no longer possible, set S_VERITY. */
 	btrfs_sync_inode_flags_to_i_flags(inode);
-	clear_bit(BTRFS_INODE_VERITY_IN_PROGRESS, &inode->runtime_flags);
 	btrfs_set_fs_compat_ro(root->fs_info, VERITY);
 end_trans:
 	if (ret)
@@ -570,8 +567,8 @@ static int finish_verity(struct btrfs_inode *inode, const void *desc,
  *
  * @filp:  file to enable verity on
  *
- * Begin enabling fsverity for the file. We drop any existing verity items, add
- * an orphan and set the in progress bit.
+ * Begin enabling fsverity for the file. We drop any existing verity items and
+ * add an orphan.
  *
  * Returns 0 on success, negative error code on failure.
  */
@@ -587,9 +584,6 @@ static int btrfs_begin_enable_verity(struct file *filp)
 	if (IS_ENCRYPTED(&inode->vfs_inode))
 		return -EOPNOTSUPP;
 
-	if (test_bit(BTRFS_INODE_VERITY_IN_PROGRESS, &inode->runtime_flags))
-		return -EBUSY;
-
 	/*
 	 * This should almost never do anything, but theoretically, it's
 	 * possible that we failed to enable verity on a file, then were
@@ -606,8 +600,6 @@ static int btrfs_begin_enable_verity(struct file *filp)
 		return PTR_ERR(trans);
 
 	ret = btrfs_orphan_add(trans, inode);
-	if (!ret)
-		set_bit(BTRFS_INODE_VERITY_IN_PROGRESS, &inode->runtime_flags);
 	btrfs_end_transaction(trans);
 
 	return ret;
-- 
2.54.0

