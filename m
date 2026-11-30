Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043530;
	b=rnKCx8irO19iqK5eKFK/Ofg3oqJVewrODbiEO43eETyqproVkERwGoRfa2d6xP/V8LNL
	 4/64Lkuolkv1aundSmkvB5+6r2Mb8pdOq+GPVxbqHie8fL06tEMkNdIGIYSQhIT6jWES5
	 uM6irziG6KjhhIaMp6VePArSKGJpVy4mlaBXCwQfWSodcoz/Eba6Zu0Io1p/9YEnyU9I3
	 jPC+0N8Me6PnCeecU25T/E8bjtyFoCQE4JjTk+ov6o8i6llc1dZ1e+E6KlFhu205huWpH
	 xFP/8J6lKQ6ezk+M5yBlw9OWXanJUCNCx1aBPh1VRJZlRXs7dxXK4WPyoxzp79VI6zQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043530;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7poKhm6uFCjA3/jk2UIcildTJfQk+Pfcvg1cYUqIvGg=;
	b=J+dEF/+akoFU9N2/35PHilbZLhDZdLTdtSr8K6KeZGihzBOBMos5jZ7TYzZdfUbR34PN
	 wC125l3AVLjtpXpEijRHFU9B+ifyuVY7OA1XT3awCiUJ9G8Y93Ckz1M8zqqcqFyy+Y66x
	 EGTocmy60TO7rGiwIq92BqoWdGVwvBKmr2ln63T+7DaKs5VSstRkp9kqZK6Ov+HsYPUHF
	 M4w9sb6qR4Yf7WnHLTsyWOjMllPt0lsnADgszp6nLfFqzOBfLzL5XScbM0e9qqZ8lLmpo
	 739d/FJ2s7KF9vGjYtCAnQo44cyohyRF5X7HkNEX7f2VVF9tH5V97wpzRafXjNbnz2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CuWzYXTo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C51560A2616;
	Mon, 30 Nov 2026 12:58:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CuWzYXTo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796043529;
	b=YH2MBbEJzdGm+fLry6+LvzXmW8+dwsOgCxAq2RKiwWVXOgL1GKjVsxyvp/4gZRqfukYR
	 Zg3+hJhBnxB1JQDkJXsJbam7+ipZt1f5xG8HARY9rrQrV9SoDgbbSPi+I6380OHX826MG
	 2cxlKbEYSXE5bVAqbhf0fXI/Nr12+3WOsYURubLea3JVDdhZzGYYNp35YqLgYRg5KKTtq
	 WU0jn8u0N3GfFEe+BP2hP6DeMjyAcaXBEwfp+vMdG22Ev/AY2KS6FEoMKQkEzmQIuLuN1
	 8ThMpP9sBKNQCU3EU5rEGp8Ggats2eyBV4zwkONHZnPUqxqWCFcsXtgXZ9vsDXsP25w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796043529;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7poKhm6uFCjA3/jk2UIcildTJfQk+Pfcvg1cYUqIvGg=;
	b=uBQxwNDWBLzX78YoDGHi7IzFcuvs5U5FMIYMtcpZAXes9jLl+qzZaGgdVVB2HrxzHi7n
	 03AvJDBWx/cNDqysNGtxnCpCW0poXUI5hteHzebr2HkcQCrQIzHmfGzl0DupuJUFem1eL
	 V3YMQVsWaJ1VvgcjhaHl4RMFvQI21pHgSyYxMf8uvEupFo19Ok/oSO9D9s4KSPtpRZk06
	 zC7iaHRkbK0aEUSGq8SIjWXabFnTbgJkbd/34G6zo7wIPHwLz81WhwkvutWKOxw3Djq2G
	 AieYwpVo4PVtq5ca2eDoDznt9Z6INk7P7VGYh3fBksgXECH9CPqcQ8kFfmLNRVI+NSA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8A41F1F00896;
	Mon, 30 Nov 2026 12:58:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796043529;
	bh=7poKhm6uFCjA3/jk2UIcildTJfQk+Pfcvg1cYUqIvGg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CuWzYXTouQ+7ATbKsgX5Zn5lDbuVaXm09i/z/uV+0ikkrmPF7CUWYqE1UzKw1wGmF
	 SofN8B+hE9NCdBa8g/47DzxomZ4N6YkWD/ySTyytixgY4sn7ZEok34srccCY+CrdTw
	 WCtAXYxhDTSkChv0kIl5NeTfJ4n2iH+QoOLuCAZQg1uZaXx3B7U32RNi5uI0IpJoKv
	 qYcbb195hVG/XoqdtR3TZNyTJgnmW0Q7XEiCQw9THdS7tyjrWy2fkI1GbHOAg87ML4
	 h8Axo7rHZJGypsKmKVf9akINmNpAHUUp/lmV3sKTg+3Dqq26O4qKe2lzvzsO8837xq
	 rNdtqQOBeFPWg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 78B624E86C;
	Mon, 30 Nov 2026 12:58:27 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 30 Nov 2026 13:58:29 +0100
Subject: [PATCH v3 06/11] ntfs: release the delalloc reservations of an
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
Message-Id: <20261130-b4-ntfs-delalloc-fixes-v3-6-874d34a6f1fe@proton.me>
References: <20261130-b4-ntfs-delalloc-fixes-v3-0-874d34a6f1fe@proton.me>
In-Reply-To: <20261130-b4-ntfs-delalloc-fixes-v3-0-874d34a6f1fe@proton.me>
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
 bh=nn6HBfWq4ViYLp28WeengzHBgnZu08nEY94Yo1mtXVA=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzeog9z9XL9171++noP7wHdq8775KZMrqra8jLG1eO9r
 n/nyn9zO0pZGMS4GGTFFFk6/t8I8Qn59mlZnFYfzBxWJpAhDFycAjCRypcMf3jtjlnvCCmPUC9I
 W7KH2epwwI+Q1ZKSm/Yl7ApaGGSqcpThf+ZJTpn1Va+2yxnPrp6Xobtp7Qr5Xaf0GqPub3piq1e
 lwQ4A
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
index 7711b9df89..f604a42673 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -4390,13 +4390,15 @@ static int ntfs_attr_make_resident(struct ntfs_inode *ni, struct ntfs_attr_searc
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
index 9d6bf03202..faa2dfba3a 100644
--- a/fs/ntfs/attrib.h
+++ b/fs/ntfs/attrib.h
@@ -109,6 +109,7 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bo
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


