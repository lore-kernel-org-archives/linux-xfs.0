Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797899161;
	b=CMLGZaxPd8uX6sKLr/uChlG0CZzaJecH5nSmMNG6G1sokK4SOlkNTmlJOYmtZc3p4C+m
	 F4LruKPgah+iVyGZ1FT6WxKtlTRhWBkaX1LBVZM1pstGMx8wOwyvURlwcrslplbclpJnW
	 d873QKk4ywwGq/il8IrMfdoqD5pGXwSZkaE8mySiNiTEw2gmOARRC8auHrlrEqGezpTd+
	 i2+tPJwNjkWNFcS9d6Qime/7KZ20OAFCI4CeWlXlTBpp6yNgBigVshK9jyNNJYKokmmwQ
	 Jndq9NVq7dVYyQ90gOTT02Gk3g8M4Oryc73wJT75EucNDfiA81akv3M6ynUuFZ1hxzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797899161;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d/BD3LN2X0B98A9v2ZjaSJEQ8cVue21Wz8dH/ozA9mc=;
	b=jk+41EeWOxq/30/E+Qemvzfk9O3tqD5MxvMxMZz739RpQYE783fCGEDhopBm0hYgvbQN
	 h8fnezTvazfVm9dfTxO/Z6PL6mqSAhZ2EQ/SEu59TNdEkhd9Lin3DHy5XeD4UPut3E4qp
	 qzCbYf4qPTap1Bs2amgL+8iN6qsu+MKYLZwhw+ukvvgZhXQmUFOvFhpakCcDnavVtGLgW
	 vEUBeej+ufqIQ/l3puVqkZtX25y6jkhYDk4xnsxz19J8pxHqC+Du3/vtfs/2LZbB5eJHG
	 MijatE4M60m9+ACT7sVTC44cxQVZorzPfrVerh9yY9YHcgAQjGJihy6rd7Hp0tsrGkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ac8ptpr3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03E25606A6A2;
	Tue, 22 Dec 2026 00:26:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ac8ptpr3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797899160;
	b=P8VYLfF5wPmPogZF0ZXSX+poQTjAXnEU6i3E3WN26n64GF8UKHSC53BrZI6HM3KMIYTs
	 dku2xsdoR7/Tff4UPLxw4yw3EI/f7cmTQmHLU3uj3xpi5sZ9HJDdb2xz1uJNMFPwMTZoo
	 CkL5R0DMjtOL5L1q97PvRwrEpoKZxsrBchAnwhVKvec/h8BU31wqqW4b/Pvs2yWNUqgX7
	 CXY9VYweX/yzi+ZIP/YYyaiPryg6pB58cjpLeudEfLP5zZJzAz/jqvYQjsAYJiMq8xKGl
	 wP15LU8tCf/2g2XJLo5EPb09tTifPLp5JpsSuo+NjCHUyPY1+fFFlxL3mILRYVPswAw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797899160;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=d/BD3LN2X0B98A9v2ZjaSJEQ8cVue21Wz8dH/ozA9mc=;
	b=NyABa5M4rmwCmHrnF6x23y88pa3/B+1cxwZr06qA5z/0JTvLHDoqXgyoL57Fo/69Cm7G
	 MIZJt1dIvHGrSsj4sqZK+CXUnFB4OdvdvwI/o1dLtT/Q40/E8+Hb7fZ/qFuXcW+JJxJVi
	 qAM8/JgarDTSt6Nw5hN9IYuSpvx7FWUbEb/KldGJU/HfUqFrxsN2u+520YocMZ49Di9pB
	 2Aq0TE0i/A9pfJoXRmdE2V2hZ7rbDeEces5Fr+JcbqYUv0WjL4qCh4FAoy7d6Mq20JaWu
	 +/Ec8X62cvvcfHctXQjMlcuVSJApC/6HgR9UkD+ywbGb8Xh3cOI8Y6tqou3Qd6f5A2g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3143B1F000E7;
	Tue, 22 Dec 2026 00:25:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797899160;
	bh=d/BD3LN2X0B98A9v2ZjaSJEQ8cVue21Wz8dH/ozA9mc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ac8ptpr3XfDsHFgBkfThXHQdmH4CwiJCmjmnU+t9o7LG8nc49Z13r5bsnCtUNuISu
	 vW1E6w+Ac478jxnwHbppMSuX3tWVxZLp3fzOJg+BRzbI4Cbu+xvIoNsezR5y/VaeuK
	 xFvRz8sIn2I2uNLIoyRgOrm5mQv6Ic09TExDGl/T42LcwG4Xcu59EkgISEU529U+rw
	 HRcecpe5nUVkEmupzmk6OWaosdEivoQdtrReud3qRtcOG/MZyV8Z7KMzxHwlpR/tt8
	 f1tDAOjttM+jeOnM98+3i/odgfDIM/lMjsK6nLF1rWdhCNHY9rPQLFx4CJkTbGEYPD
	 Zf90+kHwACC/Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B5C7A5656E;
	Tue, 22 Dec 2026 00:25:56 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 01:25:55 +0100
Subject: [PATCH v13 06/22] ntfs: release the delalloc reservations of an
 evicted inode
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
Message-Id: <20261222-b4-ntfs-delalloc-fixes-v13-6-6c1c5ef47a43@proton.me>
References: <20261222-b4-ntfs-delalloc-fixes-v13-0-6c1c5ef47a43@proton.me>
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v13-0-6c1c5ef47a43@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=6589;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=j1eKrjRfOG5nOiGNmy9bBysCFEPRpzKE9Fwsc8pfTyM=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzNw/3pK1qOP5k27+IOPf1Fv8+rLn8RZrxfXM9I0mppe
 FXf7fYtHaUsDGJcDLJiiiwd/2+E+IR8+7QsTqsPZg4rE8gQBi5OAZiI6SeGfxoHlfRtnPU63qf+
 UXxnJybrEiM2MdWVbW+w5AV2YdVrGgz/3WVS+8XkvLM2WPQlVkgWZJZe6T+zcP2DaYt2G3i+23+
 MGwA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

When an inode is evicted with LCN_DELALLOC runs left in its runlist,
truncate_inode_pages_final() drops their dirty folios and the clusters
reserved for them in vol->dirty_clusters are never given back. Only
the deletion of a base inode released anything, using the per-inode
i_dealloc_clusters counter. This leaks free space until unmount when
a named stream with delayed data is removed (ntfs_stream_finish_remove()
truncates the page cache and ntfs_attr_rm() frees only real clusters),
when a file is unlinked while one of its named streams has delayed data
(ntfs_cleanup_deleted_inode() drops the stream inode, whose reservation
is not covered by the base inode's counter), and when an inode that
keeps a delalloc run no dirty folio covers (see the next patches)
is evicted.

Reproducer: mount with streams_interface=windows, write 1 MiB to f:s,
rm f:s (or rm f), sync: statfs() reports 256 (4 KiB) clusters less free
space than after a remount.

Release the reservations of whatever delalloc runs are left
in the runlist when any ntfs inode is evicted, and drop
the counter-based release from the deletion path, which would release
them twice.

No other thread can reach the inode during eviction, so this release
does not take the runlist lock. Eviction can run from memory reclaim,
and mapping a runlist under that lock can allocate memory. Taking
the lock here would make lockdep report a circular dependency.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/attrib.c | 38 ++++++++++++++++++++++++++++++--------
 fs/ntfs/attrib.h |  1 +
 fs/ntfs/inode.c  |  9 ++++++++-
 3 files changed, 39 insertions(+), 9 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 583e3cb4ef6..23963b75abd 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -4460,19 +4460,20 @@ static int ntfs_attr_make_resident(struct ntfs_inode *ni, struct ntfs_attr_searc
  *
  * Delayed allocation reserves vol->dirty_clusters for every LCN_DELALLOC
  * cluster when the buffered write is done and only gives it back when
- * writeback allocates the clusters.  Runs cut off by a truncate never reach
- * writeback (their dirty folios are dropped from the page cache), so their
- * reservation has to be released here or it is lost until unmount.
+ * writeback allocates the clusters.  Runs cut off by a truncate, or left in
+ * the runlist of an inode that is evicted, never reach writeback (their dirty
+ * folios are dropped from the page cache), so their reservation has to be
+ * released here or it is lost until unmount.
  *
- * The runlist must be mapped completely and locked for writing.
+ * The runlist must be locked for writing, except at eviction (see
+ * ntfs_release_delalloc_evicted()).  It need not be mapped completely:
+ * delalloc runs only exist in fragments of the runlist that are mapped.
  */
-static void ntfs_release_delalloc_from(struct ntfs_inode *ni, s64 start_vcn)
+static void __ntfs_release_delalloc_from(struct ntfs_inode *ni, s64 start_vcn)
 {
 	struct runlist_element *rl = ni->runlist.rl;
 	s64 nr = 0;
 
-	lockdep_assert_held_write(&ni->runlist.lock);
-
 	for (; rl && rl->length; rl++) {
 		if (rl->lcn != LCN_DELALLOC || rl->vcn + rl->length <= start_vcn)
 			continue;
@@ -4484,6 +4485,23 @@ static void ntfs_release_delalloc_from(struct ntfs_inode *ni, s64 start_vcn)
 	ni->i_dealloc_clusters -= min_t(s64, nr, ni->i_dealloc_clusters);
 }
 
+static void ntfs_release_delalloc_from(struct ntfs_inode *ni, s64 start_vcn)
+{
+	lockdep_assert_held_write(&ni->runlist.lock);
+	__ntfs_release_delalloc_from(ni, start_vcn);
+}
+
+/*
+ * The inode is being evicted, so nobody else can reach its runlist.  Release
+ * without the runlist lock: eviction runs from memory reclaim, and taking the
+ * lock there would make lockdep see reclaim -> runlist lock, while runlist
+ * mapping under the lock can allocate memory.
+ */
+void ntfs_release_delalloc_evicted(struct ntfs_inode *ni)
+{
+	__ntfs_release_delalloc_from(ni, 0);
+}
+
 /*
  * ntfs_non_resident_attr_shrink - shrink a non-resident, open ntfs attribute
  * @ni:		non-resident ntfs attribute to shrink
@@ -4639,8 +4657,12 @@ static int ntfs_non_resident_attr_shrink(struct ntfs_inode *ni,
 		if (ntfs_rl_truncate_nolock(vol, &ni->runlist, first_free_vcn)) {
 			/*
 			 * Failed to truncate the runlist, so just throw it
-			 * away, it will be mapped afresh on next use.
+			 * away, it will be mapped afresh on next use.  Its
+			 * delalloc runs go with it: give back what is still
+			 * reserved for them.
 			 */
+			ntfs_release_dirty_clusters(vol, ni->i_dealloc_clusters);
+			ni->i_dealloc_clusters = 0;
 			kvfree(ni->runlist.rl);
 			ni->runlist.rl = NULL;
 			ntfs_error(vol->sb, "Eeek! Run list truncation failed.\n");
diff --git a/fs/ntfs/attrib.h b/fs/ntfs/attrib.h
index 0415f817dcf..e894ee50340 100644
--- a/fs/ntfs/attrib.h
+++ b/fs/ntfs/attrib.h
@@ -110,6 +110,7 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bo
 int ntfs_non_resident_attr_insert_range(struct ntfs_inode *ni, s64 start_vcn, s64 len);
 int ntfs_non_resident_attr_collapse_range(struct ntfs_inode *ni, s64 start_vcn, s64 len);
 int ntfs_non_resident_attr_punch_hole(struct ntfs_inode *ni, s64 start_vcn, s64 len);
+void ntfs_release_delalloc_evicted(struct ntfs_inode *ni);
 int __ntfs_attr_truncate_vfs(struct ntfs_inode *ni, const s64 newsize,
 		const s64 i_size);
 int ntfs_attr_expand(struct ntfs_inode *ni, const s64 newsize, const s64 prealloc_size);
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index e2618ef8426..c198780502c 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -430,7 +430,6 @@ static int ntfs_non_resident_dealloc_clusters(struct ntfs_inode *ni)
 		}
 	}
 
-	ntfs_release_dirty_clusters(ni->vol, ni->i_dealloc_clusters);
 	ntfs_attr_put_search_ctx(actx);
 	return err;
 }
@@ -2484,6 +2483,14 @@ void ntfs_evict_big_inode(struct inode *vi)
 
 	truncate_inode_pages_final(&vi->i_data);
 
+	/*
+	 * The dirty folios dropped above never reach writeback.  Give back
+	 * the reservations of the delalloc runs they had, for named streams
+	 * and attribute inodes as well as for base inodes.
+	 */
+	if (NInoNonResident(ni) && ni->runlist.rl)
+		ntfs_release_delalloc_evicted(ni);
+
 	if (!vi->i_nlink) {
 		if (!NInoAttr(ni)) {
 			/* Never called with extent inodes */

-- 
2.56.1


