Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796978099;
	b=CCaAH5zNX+Ek/sbm/uCrzoywRLi8FEZ81GUJ38BSVkWAiYqSth43+TWqd9dLvSJilcEl
	 NdqpNSbaTsOja9JdD7LQFmjrhC50mNctm/wt3sZM8Nd86OrUSYp8t1zdZ0XSnbAP6w+fN
	 2fyuIOjhMVN1/MeitdBntdpKken7PiHA28YkzWdEmbhBm8eIL3D5SGDaIVaBvshrsXS64
	 DlEFukqGOcTxMLxLnByF2mNaN780Eo0WchQlIZA8hVYUwg7flRj0ZW0qTnshQrFGWcuL0
	 wx3STDzqDWYbnUPEwzcplnLAX6jh//9mpn5JfR7PyzxHX/6MK+geJV+VYRL9XLfrj5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978099;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HxEr+q7PqQsgj2OeGhrG/IlSGdE0UVZLoMzm3LLgElQ=;
	b=0+p4p+ScAG1XJD+fOqpz6F2W+Id2LsIkSO/NAuMU/6lCWVNAwEj7vpyyfm20/pr/k+Ct
	 tRd5O5InXANfxOtsdFXVrhEG1PopPaqAQOZyTQn24WIq4Ycgp1Cx9sqkXG3ONaaS2lct7
	 JS+ZMf8PE2AJBfG3vn7Uars/M2fPCoxfBfFzTEiQsy6KMWULza2XOzUrsihj3lZ9nRZc/
	 /gCmP9UE5VFbHdmNn2F+Jddd/0GjI4jsS4x8f4gW++tEbPJ29+OlDDPj3eJU5ZBhFNyN0
	 Q4/2M5Ed6OktryiE/0XnU1t75VYiFFpEO8mJyDv3ah/6geYdTSGBId/iKRXu40/KZ2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZ0xFjEg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7C88606A697;
	Fri, 11 Dec 2026 08:34:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZ0xFjEg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796978099;
	b=pPPPjauwQYP0ud72XtYd0TIwpZfWmIB199t/SlHrTfszdXH7FCWc9zewBfeZXGXyTbBG
	 MCH8xyb9L+Vh8UzJ9EEOVqlr4GNlqmMt1AzDfTwbD1KZvtHd7kuNj0u0IKeI6CiakzMN6
	 EtOqnTNM0sl9D/Ts51OsY6RaS2n/0C1HjpT66b0anb3NzM3CV9mUIw/XGp1nOY8NjY6nc
	 ydzkNcFwQj801EoG3eV/PFTb/s6COoVyNVwxGxxp+A/e7oNEygLuItXIBtONF/QO2vR4U
	 0LgVwT+bMHraDLCesEorcRUSQ0Q175tWE7tcrHjkEQAbtR7hiZseRQvvua/QfQOcmYA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796978099;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HxEr+q7PqQsgj2OeGhrG/IlSGdE0UVZLoMzm3LLgElQ=;
	b=m01GxwRw3mYyr/vtB3maxUU5mPpp+D1apNTYS1J0gIID9w+TpZ1aqFoj+RO2TU8a5tRp
	 rlkgOWLmSzGY4Hs/C/by9ELQbZf4FobNgqa9B9eExb3RIu2xFzd4PwTqwv7VR7Bykrlb2
	 zt0Q/q7CVkHJfvudBg+bh8unfJWt1PZCNe3h0iL8sywVAPEKWVT0AGoWfldwz17q+Z1CG
	 iOaptzAaZSIUMLQzwcaMNYCrul8Y/HawdW7L9J28QIPsKDbdB+7ssjnOYj4AzYwasY+n3
	 5SZyKp9Vr5gJoc6C5tIUzJXeTJ8ZPEWG1Kg0v36GZgeZOr7vLu28ZoQN9ysusAun7Gw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DD1DA1F00A10;
	Fri, 11 Dec 2026 08:34:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796978099;
	bh=HxEr+q7PqQsgj2OeGhrG/IlSGdE0UVZLoMzm3LLgElQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eZ0xFjEg4Rk7NWVMhHCFAXJXIPaimGAb2W/wMo45SbCBQdblSIZrZ8i9NyG2ZA63M
	 G4xRNhxAUlSJ6Oxi53+2ds7CUxkDWtZWA/7EEOlE3UcyFwKbn3XQ9I6gjr+P86m1pj
	 llf6k90kECDXvQrii8daKI+VQ/FattyWk2S4/GPeyHML3wf4CP/Ij9Cp/vbAWm+M0G
	 FjX7mr90EEeRQtHddmwSbImdwaacTj1TMI63O4AxWQc5FIXv8bpfBzv00PTCVh5X3R
	 fOqkvcCOhPbN9H48HgG1OUB3XqRiBm9T5mSnTRyyStVaotXalaJCmXggN+ScOQ3rCY
	 9AnIWdMVNA/Ng==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 659F2526FE;
	Fri, 11 Dec 2026 08:34:56 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Fri, 11 Dec 2026 09:34:55 +0100
Subject: [PATCH v8 06/18] ntfs: release the delalloc reservations of an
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
Message-Id: <20261211-b4-ntfs-delalloc-fixes-v8-6-41e2bcd7b099@proton.me>
References: <20261211-b4-ntfs-delalloc-fixes-v8-0-41e2bcd7b099@proton.me>
In-Reply-To: <20261211-b4-ntfs-delalloc-fixes-v8-0-41e2bcd7b099@proton.me>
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
 bh=t5A5Vv50mPxB1jFn2EesUJD2PP+kg8GAqMypf00C0pw=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzprasmOIgt2yhyI7RNyLFR8F9gqsLq+fvmh4sbTj2vO
 2VBwObTHaUsDGJcDLJiiiwd/2+E+IR8+7QsTqsPZg4rE8gQBi5OAZiI5ExGhm35Br9idJYdaL2x
 +/J3hp0P7k9fzOH1RaKhJNrg42yDb78Y/ud8qP7mk5j8Zxb7hL4mvVOpJYoXDe96nMlcNbl4QlV
 UGCcA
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
index efe90b1ca38..568119733b4 100644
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


