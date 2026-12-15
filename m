Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297195;
	b=qMs7yAfbe2WiO8QwiqdOrXcAxnWsqK4KsHPMxx5CbyphOF0cYDnRCMo53u6lz/tvCYlC
	 XWJSSVuu4PqRtCTVlMe1Uav6K3VFN7GokUWssbSjBoXO9aSMhCYiBs6UBtT+PtiImxqlF
	 UM9yIJBQVBUFkuAv5NC4LOsmTC2XRxbepB+/56sc99iet8esZw2o0VhQbpbJOhfOek1aH
	 tpbxM0P+ql15VZX09EYWYnFJ8ifX0ex6E/ubfBx6GO+733cWtfvqGtR1FQu2QwqbBnEwt
	 utOi4KagassHqCygpPEbS1wkA8I/uD8HO4jdALgh4RmZSWnWjRmvc0/Sv+DIUPWrnuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297195;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=neVGwe824qE9vZ0T+mfhYhI4PXqpxgLjq/F8VBsHqHs=;
	b=j7MZDEJuKuB9k/MjDvtg17AariEJeFHebdupslHvgtb/FTzbzWIPf112yT8L6mMbnTLn
	 yrvsIMMpykhKJDb78ln5vXUieB3pSE5DJmV+Q01utrpAo30pAPPYGH97qIjdgolQYWbPv
	 BiYZkl/YY7jo1pCFgEuDDPoqs5gen+wPt5ZMLSjZDWSCu7GvokbrubbTX+BxcRV/Edl5/
	 HlMW6jnHT1LuH2DZPZaM5Y8pBmepnd3MCGMDhbkwHuVwMcrwmARFakFs9lxk2ZjsdkOGM
	 yGGtujYDrm8OBTxt0QFrExfRnRyycww5m1Sg30MU908UfYb981eI7/e65DtcefDt9+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UNNlEbUw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3736606A697;
	Tue, 15 Dec 2026 01:13:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UNNlEbUw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797297195;
	b=mIRIhqbB0+ePJZ/6jEBqIIRK1dVOXiU5vpmMM1cOhnxLbkDNZuMOfC0TG+cjWXNTOvh2
	 PII9N0hciwHkTWOv+ysUh5o9+DN6xjyvTw4URDd5xEyhBrm7aCvcRNrQyVSA0QdMjv+qm
	 MImHYspy6brChMmOLvpToTw6S8KJuPaNoXoNRHUZ3+dMCDSlrAl3SbNGLJj9RovQZk/pC
	 KgfBIKLZSLX1LWE5duW02ypeYFCxPFGjKbZd866FzX2HZB7budwCrsLeRwHcdvovecMf9
	 dTUMlUiftsEoV1LwisFrejXF4ITWk+vXrzPQ5ke6bJ3bvKv+pyAK8kB/8f2lUEPIkuQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797297195;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=neVGwe824qE9vZ0T+mfhYhI4PXqpxgLjq/F8VBsHqHs=;
	b=lGVYVP0gxXMJ5Zqm8wbbdAe/YNaXkioFdNqwK7YlFSRcWXs6/JwGw9mHu4RtH12OMZHm
	 fYRHQOybceXEZ6USAiUczVeh2mIAmdXLix/RNqNhYDXtbA1VgykMrI7QbzGLJjpSKqc0f
	 wgeuUmKg2ZWZi6pDYHy2YUYnHPApmUyxB6HOSu0WFdQU5vUrp0ZTAXZVqwcDfC8JC9kOX
	 lnA0fPm6lcY82Aqq1DfHWjMYJE7xUAbn/GcIoL611mLcGXPMjKpScQ3/AP4XVTJtIquSw
	 57/s1KXAhXSDgVH3cUOUuxuQ90uxqgvMC1b8jKWKaX9ql57f17tBMCP8ASPnujRMhWg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C5EB11F0156B;
	Tue, 15 Dec 2026 01:13:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797297195;
	bh=neVGwe824qE9vZ0T+mfhYhI4PXqpxgLjq/F8VBsHqHs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UNNlEbUwQB6XdWgWIntJmgLPZI7amcj01iONcYoox6rp11F86GTSwdSagxi9KWola
	 S6plqVUKtatPFzGjKNAktpBbQ54viiQUMFCRRyqLetuOg+4O2DPO2YJDnmkl1KvfKQ
	 5JfqyEvjNynj0enClHb57zUFrmXd7Q9vEdS17BBufS9a5d7KXtbgMUp6vxog+B2ufP
	 skxOAvHmcfDRYaZIW/biWilWvZro9kXhQvclAKOmXVpMAm2s1ITB/ruoyq1jEFKDqZ
	 a1LfHbmfOjUJI5vCn/5dfHpY2rWmemOHSFA3fIc4Sw76UIoMusW1ndAGhCh8w9h9th
	 y0haBKl5Vw9XA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3DE1053EA2;
	Tue, 15 Dec 2026 01:13:13 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 15 Dec 2026 02:13:12 +0100
Subject: [PATCH v10 06/18] ntfs: release the delalloc reservations of an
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
Message-Id: <20261215-b4-ntfs-delalloc-fixes-v10-6-0ddc527ea7b8@proton.me>
References: <20261215-b4-ntfs-delalloc-fixes-v10-0-0ddc527ea7b8@proton.me>
In-Reply-To: <20261215-b4-ntfs-delalloc-fixes-v10-0-0ddc527ea7b8@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=6006;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=5sNQhDjAgoLGttcp3SzaQJYXBJgIbOTz/rKavIHDIv4=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyFKSp7ZH9otH11l71owJ0/+9/6E082sP2rnW65d2P3R
 W7ZyCvtHaUsDGJcDLJiiiwd/2+E+IR8+7QsTqsPZg4rE8gQBi5OAZjIXGVGhqsn9jb5mNm3xCYf
 W7Iv8Kd+FBffEYnbH1UPHF8Q9C5G6D0jwxGu5es7D+/1OnxoqvlPJU8fT3MlsVsaLxIbch0et3T
 v5QUA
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
 fs/ntfs/attrib.c | 32 +++++++++++++++++++++++++-------
 fs/ntfs/attrib.h |  2 ++
 fs/ntfs/inode.c  |  9 ++++++++-
 3 files changed, 35 insertions(+), 8 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 7ea8ae09c3d..3f42d1cb788 100644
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
 
+void ntfs_release_delalloc_from(struct ntfs_inode *ni, s64 start_vcn)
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
diff --git a/fs/ntfs/attrib.h b/fs/ntfs/attrib.h
index 0415f817dcf..c151345effc 100644
--- a/fs/ntfs/attrib.h
+++ b/fs/ntfs/attrib.h
@@ -110,6 +110,8 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bo
 int ntfs_non_resident_attr_insert_range(struct ntfs_inode *ni, s64 start_vcn, s64 len);
 int ntfs_non_resident_attr_collapse_range(struct ntfs_inode *ni, s64 start_vcn, s64 len);
 int ntfs_non_resident_attr_punch_hole(struct ntfs_inode *ni, s64 start_vcn, s64 len);
+void ntfs_release_delalloc_from(struct ntfs_inode *ni, s64 start_vcn);
+void ntfs_release_delalloc_evicted(struct ntfs_inode *ni);
 int __ntfs_attr_truncate_vfs(struct ntfs_inode *ni, const s64 newsize,
 		const s64 i_size);
 int ntfs_attr_expand(struct ntfs_inode *ni, const s64 newsize, const s64 prealloc_size);
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 9ce6d028ebe..a3a114d8542 100644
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


