Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796756530;
	b=3xdfa2c8GXwqmIxwEPmoYj0MzqF9q6RE8uYRMzO8H03KmbVF6Cm+hOYBWV9Ieg/uAqn1
	 v7y85Vu3J8DNY165BXTsjQHAxYST6CI2ObGSXrKEJEl8NzlUV7JHWtE/FbC4974li4Kul
	 BeE+hhTEjUG5JI2LcpJ7yxIPlL7Yd/i7ZU0wxHAfzRM/o+T6vRLnyOT650ny8wAnpSObE
	 FHJ7GgieIHuXe/Rzr8dsANhcFXdmPbOjDD4yzMyylVY8ooEiCmeil0QtJjkxeCznPtNCW
	 iTZvBOPrfg8sv6jvnLej0xF6iTaqsiNb3KazHqYZjjOWCsqNGrQI3sDUzDpalWZlhrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756530;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iOt0VOmxcTPzwk+j4VawHTO04VswKNTho0khP4y40M0=;
	b=j6PhVJnu5nAcA5aPjm4hwWxEVUst85BnIUey0udinmNw2SSB0O0mH/BxzGIDQw30kMAe
	 jlN3NbIWJDTACifoSg7hIFxKYRnUKu3OfJXm6bZEFNlDuYYD/HPaJlWcISSR04ZTgivHB
	 M+XHxFSfbDsjtv5g4gAbOGjkCUQlPIsl4RsR1Bl23NYyAv8+Ch7k5hSLvWfafvCALpsqT
	 hE+IwWQ01/yvGVty+xM/lCjXSLm/nuesRL8fVQx5EZtaxKk2OTxGh2HawKpqv+gbLjGrM
	 9oSmIFM036HKSORR3kKOhoirc/mysJEIyBaSB1D1eumdq6rwCyyDhrsHfDdWEajo8Yg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cQ5fEVt7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0655606A697;
	Tue,  8 Dec 2026 19:02:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cQ5fEVt7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796756529;
	b=vP80PegvyTGuPb/PkolhNtCTZABrbRoSwluvDJCmBODKRpKBWFnD8ropa3B7zOncu19h
	 /GBOH+7B/RTYSCLP90tpBncoD1gedKuA227kETuKzAoXe/46qJWJiQG21zugEA9LpmfxK
	 g1YpX3VhPggPzyCD71oZsWL05tGIa4MKhUCHxpYyXdovSX775fPV5DZW2tSxpnfVCWDrz
	 LLsT/l5/AQg3/L07ayS+KE9YzO0aIUloLpYF5UcBne2Vx4Z31R371CsK5cQ5RpKM86rFA
	 XEByxIve1pLbKrUGl/TqDtiN3okzKT/GnLNtXn87sEZi2AMx+Y0PGVILst8CvDC1P3g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796756529;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iOt0VOmxcTPzwk+j4VawHTO04VswKNTho0khP4y40M0=;
	b=H4BAwqDGlhbfDA+mt7DvNBQSauFDVSD7kI9s2HRd62k6vtMNTUNVQOpfPN/mkqO7amBr
	 pbn1XOneb3NDKcigNvieSwEcHTGE6z5Q+7NE/kip5fnYir5KO6xYOAEgCzWISqAAxAcUh
	 cWqbgWlAtcI+n8sBSCh7ZVt/iXd04fWXUrObkPmjJ549vJRWsxW/yE1hqpuv7R8hpc8DP
	 c7HpEwKFjr5J11iszKwrKcm8nEswQPcojyP4Tfb6OPIHgD+q6lm2uurvl6nBBw85QlWka
	 z714aKaTAmWHWc+ouQVqnlIdKzFFKx+VzuVFx+vtv6ttZeZmSakGaOGEwRzyeQ3IdAQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1229A1F00A15;
	Tue,  8 Dec 2026 19:02:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756529;
	bh=iOt0VOmxcTPzwk+j4VawHTO04VswKNTho0khP4y40M0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cQ5fEVt7ISBueN0UMglPIxjNGY+px02H5Klg9NhnDGjyVIuDBxLfGeUTtpkYlkKib
	 RSyhHz2AND4qZd67CexjVvPOlBV6CMls7qU9qNJRfbFCXWq44hokxt9GSRywXjzB4W
	 UvIk6cxJuPGDXGyWdIxOomeBc3Vd0c6q8d+06c/KM+ioxvvGRvQztESimPci/3LTdo
	 qW8uQD44V0BG2U7PyLjrl3smehrIy3IkbLooLEB2iNTIzn8cUK0n4tvixUtlUaOicW
	 U2mcRFeckwzH1oK8iHDhN4qWKHq4YbP5EEmgcMUM7dtkdMESxXqHh/lMTGXifvgJiX
	 BKgu5NE3cTlrA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 49911514CB;
	Tue,  8 Dec 2026 19:02:08 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 08 Dec 2026 20:02:08 +0100
Subject: [PATCH v7 06/17] ntfs: release the delalloc reservations of an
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
Message-Id: <20261208-b4-ntfs-delalloc-fixes-v7-6-10746df5a0fa@proton.me>
References: <20261208-b4-ntfs-delalloc-fixes-v7-0-10746df5a0fa@proton.me>
In-Reply-To: <20261208-b4-ntfs-delalloc-fixes-v7-0-10746df5a0fa@proton.me>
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
 bh=uzlj9cgv20E5vxJ2SNvsUJiepYQA1yk+qVag1rmpnE8=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyJEJ1dfon8R2ZxPS360FnMX7CKMzHS+mbdru8Tjr08b
 5py6qJ0RykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTACYS85KRYembGI/s2g2aNku3
 dyzdutSmjMV1hgsjp6nwT6e9toyc6xkZ5hZcPvGi3G5CqLdNSeHFRZ7l+2dN/NpkZJx+0I91UbE
 xIwA=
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
index 3944e32764f..b998aa3906c 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -4427,19 +4427,20 @@ static int ntfs_attr_make_resident(struct ntfs_inode *ni, struct ntfs_attr_searc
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
@@ -4451,6 +4452,23 @@ static void ntfs_release_delalloc_from(struct ntfs_inode *ni, s64 start_vcn)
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
index 3aac1d7d310..6da51d5e69a 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -430,7 +430,6 @@ static int ntfs_non_resident_dealloc_clusters(struct ntfs_inode *ni)
 		}
 	}
 
-	ntfs_release_dirty_clusters(ni->vol, ni->i_dealloc_clusters);
 	ntfs_attr_put_search_ctx(actx);
 	return err;
 }
@@ -2470,6 +2469,14 @@ void ntfs_evict_big_inode(struct inode *vi)
 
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


