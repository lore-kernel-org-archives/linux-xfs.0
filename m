Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796146987;
	b=UO8UL7wseGmcA4nMuMN42w3ps8XId2+llVXMb05xV4g97smiLMLs+F3bFJW9xbB3L63Y
	 TWc27eA5JwbklblsQlSR0tnrzACBD+KxVZXbIImDgdFaepvcySmiA05G/+mVZz0kZsRu7
	 A1UTsCi+5HJz36dO/eeyRNCXNR1AUHEp+ybIqANdSHRufTOyaq+2rRu//HuRFhcvCwxgv
	 JHGzYvsVP/+apnTcDPsyuTWEONKROEUin+h8z3iRiYJrS9svv4fRyu2y7B8zNVBJgOr2J
	 Sovl1MXxUnbzvs9qmjWNzbmO9BhLKwms5+kn7z1UhDV5krkgYFyOrMHnSbbQk7Rw9lA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146987;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Tt+XLQuC2+g+HCcCgMaNrtAsuT2ZeHvou5EuUrKnfos=;
	b=rNCzZ0tFlLhKUMoaVgO8NSn8IRTkjhVABuFAtbWPdTZ/Sy4NvT8xKIqxmfr6xf699EuU
	 H/6+ygvQjSJ4d7byYNx9Ql+xuB7DCIBtHfjIlbPJDbdamjQIFJ+90vppcDt3K7+N+05ny
	 xgJiJZcM7oxkL5HmPPcd6GT91MJ1eEv3D0dW1fhwMm5rjDxL48l06eUmgk/+bXHZ/l3XJ
	 HUEU6d3h5FuvmnETp6T8AXUwStOH8VOI8a+Ws313+hv2H07IWT5OshLUHhlfJw3IfD4xy
	 H4Vd3VF0WVmEGnSwsRCWG4w8DbgfGZBLV9SUSN7EgJAy/1Y5QQuc9j53iUYidKgvvUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lAosvffE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D6C7606A322;
	Tue,  1 Dec 2026 17:43:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lAosvffE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796146986;
	b=rz3TjGsRXqoi6l3RngffLJxq8lCShz7E4nRQVMnwEaM8UlmkeuJxJFEXhM3ng0k7YsSK
	 UPuw+tLARTswnvL/1i84mTHK6mG7hfE4t/Hz1D2sm+jfqZrmyXv8gPrFX8HaL5XJbFB46
	 36QRaVrXVkRJ6OK2X0h4fCvWVp1fk5fbtWUEBayozJYS1U6KUjvVuYeaBqnz8j2xNYKqU
	 BBWAc5D3kQGLn9VR89qIGVRxkkeXXYp54sShvlv9w/htsmdYn0a1LBE7cd221t8DqCJZk
	 CaKSAJgJdiSyXdxczs1V/O3rFLbDYxEQJci1zyp9pHeJjKLpYoCrkgdAhXqUBNulJRA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796146986;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Tt+XLQuC2+g+HCcCgMaNrtAsuT2ZeHvou5EuUrKnfos=;
	b=qDMWTf5GaMumXhneGuwrNKyOAtWgNa3f8lnEmFvfE1yHho6kSZeXkbJbh4eUeHm64urd
	 Wnl6kTumu+7GP0ouIr8Zu/i78JZiX4X8NIUkuBhffEb5iFemhpmrC/edlGOzLc8/hIHvs
	 2T3Oldwu7T9/Ag4KES3OX++EPKBIZtu80k71Y49twt6TxrPUNYwlDn2DsChAKpXX9h6dC
	 H1EKoSnXMyssUbHSUdFczOs5WCMgJHBWmt1FCoeOgF4TddfyGQxa+W/oVS4r+meO3+HtP
	 GRGbR5HRg/wiqmIDcdv3f5b/L7tP0vrdVS8ZqIVl8ziU3zb9mFvhl0CpabIcRTSgtLQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3477F1F00919;
	Tue,  1 Dec 2026 17:42:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796146986;
	bh=Tt+XLQuC2+g+HCcCgMaNrtAsuT2ZeHvou5EuUrKnfos=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lAosvffEZTr87WAwZZ9oMd9nDdynh3War4zQvc82U0KMndtmtjmzNxINoQ8pOp0sp
	 rfnZxV5Lmo6EJaG2ehr7yzbJ/yTnCMTLW+VgBFI0KDdDpWJ7W28VYb6u8KYtIlZ0Wt
	 vU1uQKypKlHMQDzgbxfXEPWATR7zryQ2kNg0bWOTlblVu9VVS3sYeLpl0nAwXDPXKI
	 SF96tiERMdo37LkuYHBAW8DwYi/5NhSjvHY0kUUbafsYnZANbOh1kocDFtX/4NT+TG
	 NzIBCI2KwJJLeLrmCeFn2I/6zg3Vq89lgjkGs03A9c0qYM+3GapDyVkZCVq8z/33zl
	 H3Ef4bwsMIgrA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 25DE94EF23;
	Tue,  1 Dec 2026 17:42:39 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 01 Dec 2026 18:42:41 +0100
Subject: [PATCH v4 06/11] ntfs: release the delalloc reservations of an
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
Message-Id: <20261201-b4-ntfs-delalloc-fixes-v4-6-e5dd6f77016a@proton.me>
References: <20261201-b4-ntfs-delalloc-fixes-v4-0-e5dd6f77016a@proton.me>
In-Reply-To: <20261201-b4-ntfs-delalloc-fixes-v4-0-e5dd6f77016a@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4574;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=+vND1mlG916arfvB+5AGpikm0iH9g3YpfqqpMk/+mfo=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmx+dh799wdmO56P2tvhcnORa9PtAIcJB3kV5nKE97w/3
 BcuEeHRUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgIm8qmJkeJ2bqxugvkhE3n+9
 bl3gnzv+5yReOb/T3PJSeubrF1Xb/jP8s+19N3vBqynd7MffdDfaXk3WuaPV/Ewlm8uMd066dIE
 nLwA=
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

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/attrib.c | 12 +++++++-----
 fs/ntfs/attrib.h |  1 +
 fs/ntfs/inode.c  | 12 +++++++++++-
 3 files changed, 19 insertions(+), 6 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 3944e32764..71fc4ca006 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -4427,13 +4427,15 @@ static int ntfs_attr_make_resident(struct ntfs_inode *ni, struct ntfs_attr_searc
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
+ * The runlist must be locked for writing.  It need not be mapped completely:
+ * delalloc runs only exist in fragments of the runlist that are mapped.
  */
-static void ntfs_release_delalloc_from(struct ntfs_inode *ni, s64 start_vcn)
+void ntfs_release_delalloc_from(struct ntfs_inode *ni, s64 start_vcn)
 {
 	struct runlist_element *rl = ni->runlist.rl;
 	s64 nr = 0;
diff --git a/fs/ntfs/attrib.h b/fs/ntfs/attrib.h
index 0415f817dc..8d72e9180c 100644
--- a/fs/ntfs/attrib.h
+++ b/fs/ntfs/attrib.h
@@ -110,6 +110,7 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bo
 int ntfs_non_resident_attr_insert_range(struct ntfs_inode *ni, s64 start_vcn, s64 len);
 int ntfs_non_resident_attr_collapse_range(struct ntfs_inode *ni, s64 start_vcn, s64 len);
 int ntfs_non_resident_attr_punch_hole(struct ntfs_inode *ni, s64 start_vcn, s64 len);
+void ntfs_release_delalloc_from(struct ntfs_inode *ni, s64 start_vcn);
 int __ntfs_attr_truncate_vfs(struct ntfs_inode *ni, const s64 newsize,
 		const s64 i_size);
 int ntfs_attr_expand(struct ntfs_inode *ni, const s64 newsize, const s64 prealloc_size);
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 3aac1d7d31..651427c31f 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -430,7 +430,6 @@ static int ntfs_non_resident_dealloc_clusters(struct ntfs_inode *ni)
 		}
 	}
 
-	ntfs_release_dirty_clusters(ni->vol, ni->i_dealloc_clusters);
 	ntfs_attr_put_search_ctx(actx);
 	return err;
 }
@@ -2470,6 +2469,17 @@ void ntfs_evict_big_inode(struct inode *vi)
 
 	truncate_inode_pages_final(&vi->i_data);
 
+	/*
+	 * The dirty folios dropped above never reach writeback.  Give back
+	 * the reservations of the delalloc runs they had, for named streams
+	 * and attribute inodes as well as for base inodes.
+	 */
+	if (NInoNonResident(ni) && ni->runlist.rl) {
+		down_write(&ni->runlist.lock);
+		ntfs_release_delalloc_from(ni, 0);
+		up_write(&ni->runlist.lock);
+	}
+
 	if (!vi->i_nlink) {
 		if (!NInoAttr(ni)) {
 			/* Never called with extent inodes */

-- 
2.56.1


