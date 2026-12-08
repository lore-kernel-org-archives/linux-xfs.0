Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796692962;
	b=nH+mOSSyg1CMcWBSBW8x1s+MEJFU1AndSDiD7RhO3n6K0+EWX0kWiK4zAV9HNMJHXH5z
	 i0UX8NHczM0ZNSVPl4BTBwLjPUTWoUbbJeD6KADDXC9klOrj/zBAB9dlZqbf+28tLaViy
	 pCaQC56+n5OgX1TCHCu2gqaMiCfBQaKdPL3a3HkQQTYXLR/pV1vwv2BKsXEa1PVzeeiej
	 44VmCE/jWYGhIGqGwcxaSR4rItSP4hlhGj4xuglLuCZp7pTgAvXiM65LGwmrZdJgSo5eA
	 Yemwu7Yjmc7Uv/YSUUv1m/2i0s4Ypc75AbzupClG8TS+0VYNdpdvPiVKX3jxzqjI90Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692962;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=C3bYFcJWDrmZVIXLr9OUPye3EceinG7x6VApL+rtXVY=;
	b=Fiog7UjrsPXxiJBDP2p4twt5YNBG8uyWnUIFMAv0jy4ynlA9kpIo/gwUETPkp9m4USuZ
	 DDxV+fkJWMEu+OMgBZEpK3SRp8krgRm8Gs6hkVLs/15tXj7Y6ksPG3QuEK9GJkZUUVwif
	 JLeeaItQgfNyY4Cgsbsgj/0GXKyBJIUfy7/Ok/apY81v6FgDytLIoFVrCZv87rVZUm4+2
	 lrnRCyarh50l9zuAK3AwEK9Jz8kYaM8mP5eUuKgxFlQ4Y24c5SXoYGyfGkA3XsVBS0/XZ
	 fTBHvjSTK1tn9on9hpCGGMfRigd6sacKsC7iEUQ88gHkHnrpTipELb6brPzJhQ8ZTiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFRRVuDE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97B50606A33E;
	Tue,  8 Dec 2026 01:22:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFRRVuDE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796692962;
	b=tzNZ4INWN6Ta8HQvQGN0bhF28OR0g7XQz3ZvVJffgpKJpOHR8dRkYMzENlsc3+zUET+F
	 uJt2exL0ttBLynF76I9dZE+Ev9GqNjCSYnvKpzVGo91NaVtqLCfb+sFHgxvxNfBVNn/q6
	 D6+X3y99OSIcikb4LRjsEEscmkEmMzlT3gAhe1Bo2GrPKP+eDzAxbqxrufB5OcBAyuOdd
	 hx+CwL91HjYdGhnNxZBV/vGm4QFWDIeu0yOoJNbF9SV7daEyCwM+LU/TK5XVxOaA8hXz6
	 3BLlK2aeqONj4Peg2qhj/H2c3frZUrEjDOcXWddxv752y75wp2BVkGsAmQbTcI0ugPA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796692962;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=C3bYFcJWDrmZVIXLr9OUPye3EceinG7x6VApL+rtXVY=;
	b=L4KK/saiEyud+iEo7iqfG5ac02C9IPzslZ9fKpQiKYATI7HzR8N8pZliriKWY80G7Aha
	 LVx/9NFrbiVWoBYpNbSktazuXAGetPGCinxHNjH0W18JEODy9yNmR6WYXNwZVDiGZ+58b
	 bO7duRbAfeX1bvTkGHFpi+G4FiRVWPMSAPykz/B9rF2SyE+kKnR+g2zR1r/aLdjVQHMbk
	 UDHVcw17mIWeivH0jmbnbxdyJtx19OtRuaM/VwAckXVeovSnhojm1+xSq4JIQRFOMESj/
	 ed9OZVLsTeGAB9/UOTxgC1pbLN+2uEJWrtNR+sRCGWRkxuk0znu3ec5Zq3E6n/ny8tQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F2F151F00A14;
	Tue,  8 Dec 2026 01:22:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796692962;
	bh=C3bYFcJWDrmZVIXLr9OUPye3EceinG7x6VApL+rtXVY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dFRRVuDEO3dbZXdmhkZR1yLD6zjVJ1iaY6gGqqZcrXMHNmQZlIk1LIC60v/zXoF3s
	 F5TAT6W6cJLsDRjDWEJSnwmIAeHZExRBMKAONa/g0iHh1TOa3446OkteBH2+NpUywu
	 HLkUDV+1NohCVjpSGX+8nXWFTMoPvocRz3tZ7ctMO95sLfD4tDRO+uIVnX5RWqHk0q
	 S/Z9PODq9kJ7aQpq8JMPrTWmdjJyTNsSe9edxkLTlK8365rM6B8Z9iOkvTA9aLa1JO
	 38u8jKAywl5Wc0d4sFYcVr2bmRYN1PrsuQn1yNTkWaC/H68t/pKytfVtXv8gHkes2t
	 j93Kcfcs944Tg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3B60C51024;
	Tue,  8 Dec 2026 01:22:40 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 08 Dec 2026 02:22:40 +0100
Subject: [PATCH v6 06/16] ntfs: release the delalloc reservations of an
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
Message-Id: <20261208-b4-ntfs-delalloc-fixes-v6-6-90dd30989711@proton.me>
References: <20261208-b4-ntfs-delalloc-fixes-v6-0-90dd30989711@proton.me>
In-Reply-To: <20261208-b4-ntfs-delalloc-fixes-v6-0-90dd30989711@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=6009;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=y/bFgChI1bhkFAKbc1IQ9h0DtsvKuwdISXLvhvX3YJc=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzx6DsXfy5L6Nzl3PFwX47pV11bpqUTY4O4nHXS5+wPP
 C54OfxORykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTAC4yn+F/4murvUuDFAq5viSG
 73ui1bYph810x5p7RnVXU6pXOs6TZ2TYJFXEHLlTpiM76Z7i/NTgGmcHgdV+sofU711a8zL/kTE
 bAA==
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
reserved for them in vol->dirty_clusters are never given back.  Only the
deletion of a base inode released anything, using the per-inode
i_dealloc_clusters counter.  This leaks free space until unmount when a
named stream with delayed data is removed (ntfs_stream_finish_remove()
truncates the page cache and ntfs_attr_rm() frees only real clusters),
when a file is unlinked while one of its named streams has delayed data
(ntfs_cleanup_deleted_inode() drops the stream inode, whose reservation
is not covered by the base inode's counter), and when an inode that
keeps a delalloc run no dirty folio covers (see the next patches) is
evicted.

Reproducer: mount with streams_interface=windows, write 1 MiB to f:s,
rm f:s (or rm f), sync: statfs() reports 256 (4 KiB) clusters less free
space than after a remount.

Release the reservations of whatever delalloc runs are left in the
runlist when any ntfs inode is evicted, and drop the counter-based
release from the deletion path, which would release them twice.

No other thread can reach the inode during eviction, so this release
does not take the runlist lock.  Eviction can run from memory reclaim,
and mapping a runlist under that lock can allocate memory.  Taking the
lock here would make lockdep report a circular dependency.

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


