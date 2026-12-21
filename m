Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797836608;
	b=HhSEpqbvyNQdRmENa3H+IQ7Uan7v4ofuzOH/pHkSpEnM26f+b6ANClt7ZaSsKcGhM7a+
	 jHQP2F0+ggiooSMjvUI6HhiHruoIep+p+VS+KfeeixiXvaUUY/q6oSXCRESsJPzqQtaCM
	 Mipbyh/Lil6gX8n41nT+TemvutXxX0UNQZbsQdZqgYmk2U4BA88VGHnIpFH/Qmc6y//5v
	 52Z4EzG16aEI0JUlqhK8H5OjCu8x+lr6633Htlbj7Pq8R3rH8k1IE2+eiHu9TkzcUdVEa
	 JEridWiSWo4T4jO7brgm4+8OU84BQxHQrEug01m2NxnVWHy7l0LGiOzDJ3yqJW/j1Gw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836608;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=a/9BFDVWHVtna5coNYOVZM/rWe4L5ecmaxFVg2mAvhI=;
	b=culfrE8MXb/ap9VHoARkD9nYhi9z74lCeBmTLqlgF3jsqc5vPa+mGEC2duZI15WJ0fIN
	 DxPI8bSHvfxS0ZoXTdWSuPvQX6MuBWfJRg0tNI//xvjtJxxpl458Nb6LCOqGPHiBdE9EB
	 A/LZLqPDwh1V1ncfkJeTnvREYQm3wwem0ZFMdmcQLvmjxdWH2oj4A2AXxite4S/6v60fx
	 VNZmjT0QhHyEo95r/Ipp8gF0mw8srZBULW8ipwuowp4Y1E5ycmZkD8tXzHFg1CkJsNL0t
	 m8VoGXpVQOHqr3kwVliMEw1NTdqITDqnxIlp27+HFqzuXP6yx3E3GEx7XFaYhCkp4jg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cht04gSN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93695606A69A;
	Mon, 21 Dec 2026 07:03:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cht04gSN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797836608;
	b=iMSJYngzhiDMU5amr1ubi20ZTx/sPGUJbJ3a/Ja+75j9+lLYCTQgVOggBDT8gnebg2Qc
	 ekVHDKjt31XANFMfaOFZLL/yPsaRvJsf4oQPa0R/LhFTNeehEARaD4W6SKS3e9GkAcCNJ
	 KyuMcFJo5imFQhlkbKby7h4R/om6i0hp8bdqbozJ0w3VfulgFdRqywdAsca6WkASYL5Y5
	 P8niH47c04aL6u3WEPrSxnoaLgVHzKxDDHluwZvD4235RzLzITdANTW969zbgH4RXkcwM
	 6SpIJFj92X6Xp4QGQvzT7w+8h4/6IU2emRvXTVSCiw9CPhBGxWhsiDxN3ea2EXbEnPA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797836608;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=a/9BFDVWHVtna5coNYOVZM/rWe4L5ecmaxFVg2mAvhI=;
	b=uwAhC210Br9YKwWztXpMmaTXuoDT+FV0xRgUscTP8ghSXdKHuxsSDXAkjm6LIm8WTJ+4
	 Q4dd41lWILLGflqPAuLI7DJgZolOEg45Uv7lLWkJkngy5eI9z4Ocd5+L7GWJ3yMD7h4SK
	 U8Ijy8HCV35EaIdMt8WnbaZqHlxJqiO0OdQS+HBs2XzBBA6XXs20tlblckkNh8k0Y6VSQ
	 +MXT8ztUksUo447L+ZhAF6JX/FmfLFydupjTqeZC7PHbXJKm3Binc6qOHtGw7fhc02Sqx
	 gGFewIEn5zsMCKEht9ib2gA1gvTW+ox4TR/jb5GhSLt89eUrD8at9G8ZRSDBI+LP83A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7B4301F000DD;
	Mon, 21 Dec 2026 07:03:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797836608;
	bh=a/9BFDVWHVtna5coNYOVZM/rWe4L5ecmaxFVg2mAvhI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cht04gSNRm9oMdVaEaWyChla9IMwW/0aTtVCRKC8v7IBw0sBp9S3bpAP7LrfRukYC
	 ttFtSvAjLOgpgrVIOlKdutn5n0+iVOdr67n7zZMmB3xjezs2CnS9UbeBJwtiHOZkjP
	 QRUooL2VmuSDLdNYN4KC6nV4db5IKhS61hDB3TaS9LAY2R7uoDLtL6GhQoaB7QvGUU
	 O6Wjki9JHO4tfJHiwtDJ3cArfuC9sXZLJRVLSTPkQOkAt+chdQzoIG+8rD4G9Nia1X
	 NY0Y+Grb/KTRyRGWLdv0hg48wBna9G7eqm/tGehi/u4c3Beix1PilhYFYsQXvDtB7U
	 s90JAQnjq9gcg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D23A655F9A;
	Mon, 21 Dec 2026 07:03:23 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 08:03:23 +0100
Subject: [PATCH v11 06/20] ntfs: release the delalloc reservations of an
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
Message-Id: <20261221-b4-ntfs-delalloc-fixes-v11-6-b474fb252ff4@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v11-0-b474fb252ff4@proton.me>
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v11-0-b474fb252ff4@proton.me>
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
 bh=1CmEUk7fDJOvHpW7COd9o4YajJoadHrcC8kJFJwLGjc=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN8+Z7FI4HpU3eKnQ/pf/NttI9Vy33r3vyo3zHqxedB
 5dp8jzX7ChlYRDjYpAVU2Tp+H8jxCfk26dlcVp9MHNYmUCGMHBxCsBEvpUyMiw/2nq67LyugMGE
 SdciSxdkufZsORW+0OTos9MVwtFJvx4xMhzhYrb8LqfyKuv8raVCrKvWLEmVslrS1xKzqloxzO3
 VJRYA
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
index 583e3cb4ef6..32361ab9b5b 100644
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


