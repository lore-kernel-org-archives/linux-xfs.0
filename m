Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797957637;
	b=ChUacp0i+npfige7/zVtDonMvHtIC+sx114KRLEvuiVp2e3/M1tR0XxVU7fJ+nL4txCf
	 hZZI32zYAhwpaN5vn/44BP7tQkxxLRVa0Y0KKjkh5kmGydP8pIVU5iupJ+UVc8/VZBza8
	 Zsn7q+bz5feVKTGxXt5SeqbSAqNPH8xUn5U7WioW+cbnsWPfTCihiIv4THNdo17KKPmOf
	 nchw75TgHYGd3snEizThudMfmKlLZOirKR2IF0RH21q4JN5suukSDlCXO0V3s6EClKTpZ
	 eHipnKP0wa/vI1KoHHgDu+FsIegjRoACciShTBeXesymHLuq2HXsLyXGwJNEzY8EbvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957637;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=T97wfQyrpUL22YIDTH+vfmiFm2rS9FMMpAnpZ6LhAJU=;
	b=fPInv39ZY8Yk0ODEZGIAD75CBk8rVJZjeT4deNqGZR+Sdz1fdBWPFfgy/vvC9RHCKbRY
	 +StRKe1nZsyi99P/x3oOZllK+y7S4Kmy9zRbHiHd1wyfUTUJHwZypFKhYfg6B/uRvMxCc
	 IeDcKPpBiCXFyqYKwqZDz8fYoGgeNW6afCZvDzX07Oaev4zT7dIjipUiC9xo6yEJWNmZC
	 B7I/e6SON4d4gqyWjC0gaO71AWck7pY7bte1M2D4mA36Qz4G3rANM/SYXgxH/qSk8/JQd
	 BGcECnwzcuBH2RO4ERuDnk3fu2c4pgYoNLWQrcKEwTGOuskXmO8fFfp5jDO60EiJFCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fbHAdRBY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8699F606A697;
	Tue, 22 Dec 2026 16:40:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fbHAdRBY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797957637;
	b=AgIGFV8UNhfeVceVwBGKNBnfKkPe5HqaVA6RMkvumjZsF6lJyVNptIUxBHyhFNMeonMh
	 nvlmCx7QLiY9BjmuAUd1s3RyQusiaO98tM5k+WoFnEjJUBMQErbo5xl0V5Dkw06rfrOux
	 J+1CPWhne/ePhZIGHf9B5GjYcd7uzKgtEaI/DuA5kVc6+/zHhXJVS1N1uNHjT/5OQtWkZ
	 KUuw4vMtOSkB0+Yu9N6axEyJt4taRtDVr+ma31T8EAF5F5MJRIjs7e3l6Sxe5OheqS4BC
	 sBnea2THoWXOIneJtifzZe3Dh4PwRu6S30XpCThYjGkLDh+ipGBm1Et0wCHdhqiiZBg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797957637;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=T97wfQyrpUL22YIDTH+vfmiFm2rS9FMMpAnpZ6LhAJU=;
	b=ime4N8OQHEtb9c3Nb4gwnwG1QB1w8ajaWt+Jcc6GLixsUpTQBRKos4OmK+a3e54CvlE7
	 mzaIprgAmrjuPXW50BN0fC/QI8kpUbd7otWD4VoypMgCjEVUv4WMdWVsobL2nEskNuKgp
	 tSzPn+5zodKXVHkdegGGN6lgUUOQMcrDUNXyzy6TXzKAbPretUOJDTHG1/csnZt2SJm1M
	 ewSdt/5lbQkhgK+ze1KcdbtobzIcfYoFjMo97wSyWXn+F9lRLpEHa2FJ77HGbLquOfZ5N
	 4ASnf5+cNzgoCAzTIG4wBcLVd/qAVObSW979tPN6cXFgFoMIqSbQ3a91H278ZbbDxyg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0C5C41F00AE8;
	Tue, 22 Dec 2026 16:40:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957637;
	bh=T97wfQyrpUL22YIDTH+vfmiFm2rS9FMMpAnpZ6LhAJU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fbHAdRBYUyL9Ar1+nceR23JyjJqNum9ziGR7deodXTGdZCGXArMrVP39/+cbufQM+
	 W/LuJLGOTzIJZPRh235ukNNaC7UDi2Scw0cRoIpOQwwo0fCfQG9ZLs/dwWMV1FiExC
	 JvSmMj3Zu/aKLeFlPQe+JvrIk4324o1DhSMTba3/busIpXn7sRqZEhsZ1Eh/oz0cqH
	 AGTF56FUdYw2ivIl+g/TojUAbNE86cUwZbuejOl3VV10McwozhzbF9U+A8m+TNxnt+
	 Z4AuBRJfU6e+GvemQr4g+Dr7zN23BsXvdiXuiv3CoGx8qJ75KFgjPH2fekVsTaNN/1
	 4q55QS46LRUSg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7AF6D5695B;
	Tue, 22 Dec 2026 16:40:33 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 17:40:35 +0100
Subject: [PATCH v14 10/23] ntfs: zero new delalloc clusters even when
 writeback allocates them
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
Message-Id: <20261222-b4-ntfs-delalloc-fixes-v14-10-bd44bfa84fa7@proton.me>
References: <20261222-b4-ntfs-delalloc-fixes-v14-0-bd44bfa84fa7@proton.me>
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v14-0-bd44bfa84fa7@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=9878;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=DxQLNGsY4GbLqHoK6lB5Ldn++OJ6zuf5izxB3dGKvoU=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyt5b/f9O72DpxYazG9sSohW+VoZeSf5NX+9xrSE+vv9
 jy5wvO4o5SFQYyLQVZMkaXj/40Qn5Bvn5bFafXBzGFlAhnCwMUpABOZksDIMHeeZ1vZ7PO8gvfN
 tPVbzq69tPvZ7GVNWZPMbDRtnrdMl2BkmNguUfP1YLhS/O6fp+eH3RGY1mH+zMPr6voY9kxJz9V
 SjAA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

When a buffered write starts or ends inside a cluster that is a hole,
ntfs_write_simple_iomap_begin_non_resident() turns the hole into
an LCN_DELALLOC run and then zeroes the part of the first and last
cluster that the write does not cover, in the page cache, so that
writeback writes whole clusters. initialized_size already covers that
part, and the clusters writeback allocates are not zeroed on disk.

The zeroing runs after mrec_lock and the runlist lock are dropped, and
its ->iomap_valid() check, ntfs_iomap_valid(), calls the mapping stale
as soon as the run is no longer delalloc. Writeback that runs meanwhile
(the background flusher, or FIEMAP_FLAG_SYNC and sync_file_range(),
which do not take the inode lock) picks up the folios that were zeroed
first, and ntfs_attr_map_cluster() allocates the whole delalloc run
for them. iomap_zero_range() then stops with -EPERM from
ntfs_zero_read_iomap_end(), which the caller ignores. The rest
of the cluster is neither in the page cache nor on disk, so reads return
what the reallocated clusters held before: data of deleted or truncated
files.

Reproducer: fill a file, fsync, truncate it to 0 and back up, then write
small pieces at unaligned offsets into the holes while other threads
call FIEMAP with FIEMAP_FLAG_SYNC. With 4 KiB and 64 KiB clusters
the old contents show up within seconds, also without the FIEMAP
threads.

The validity check was there to keep the zeroing from overwriting data
that an mmap write put into the new cluster in that window. Hold
the invalidate lock across ->iomap_begin() of a buffered write instead,
which keeps page faults out from the moment the hole becomes delalloc
until it is zeroed, and zero with the plain seek mapping, which zeroes
delalloc and mapped ranges alike, so that writeback allocating the run
no longer matters. The error path of ->iomap_begin() now runs with
the invalidate lock held. A write that fills its clusters zeroes nothing
and does not take the lock.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/iomap.c | 131 +++++++++++++++++++++++++-------------------------------
 1 file changed, 59 insertions(+), 72 deletions(-)

diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
index 6ff4dd09d55..64d952de895 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -302,39 +302,6 @@ static int ntfs_read_iomap_end(struct inode *inode, loff_t pos, loff_t length,
 DEFINE_IOMAP_ITER_NEXT_END(ntfs_read_iomap_next, ntfs_read_iomap_begin,
 		ntfs_read_iomap_end);
 
-/*
- * Check that the cached iomap still matches the NTFS runlist before
- * iomap_zero_range() is called. if the runlist changes while iomap is
- * iterating a cached iomap, iomap_zero_range() may overwrite folios
- * that have been already written with valid data.
- */
-static bool ntfs_iomap_valid(struct inode *inode, const struct iomap *iomap)
-{
-	struct ntfs_inode *ni = NTFS_I(inode);
-	struct runlist_element *rl;
-	s64 vcn, lcn;
-
-	if (!NInoNonResident(ni))
-		return false;
-
-	vcn = iomap->offset >> ni->vol->cluster_size_bits;
-
-	down_read(&ni->runlist.lock);
-	rl = __ntfs_attr_find_vcn_nolock(&ni->runlist, vcn);
-	if (IS_ERR(rl)) {
-		up_read(&ni->runlist.lock);
-		return false;
-	}
-	lcn = ntfs_rl_vcn_to_lcn(rl, vcn);
-	up_read(&ni->runlist.lock);
-	return lcn == LCN_DELALLOC;
-}
-
-static const struct iomap_write_ops ntfs_zero_iomap_folio_ops = {
-	.put_folio = ntfs_iomap_put_folio,
-	.iomap_valid = ntfs_iomap_valid,
-};
-
 static int ntfs_seek_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
 		unsigned int flags, struct iomap *iomap, struct iomap *srcmap)
 {
@@ -342,17 +309,6 @@ static int ntfs_seek_iomap_begin(struct inode *inode, loff_t offset, loff_t leng
 			srcmap, false, false);
 }
 
-static int ntfs_zero_read_iomap_end(struct inode *inode, loff_t pos, loff_t length,
-		ssize_t written, unsigned int flags, struct iomap *iomap)
-{
-	if ((flags & IOMAP_ZERO) && (iomap->flags & IOMAP_F_STALE))
-		return -EPERM;
-	return written;
-}
-
-static DEFINE_IOMAP_ITER_NEXT_END(ntfs_zero_read_iomap_next,
-		ntfs_seek_iomap_begin, ntfs_zero_read_iomap_end);
-
 DEFINE_IOMAP_ITER_NEXT(ntfs_seek_iomap_next, ntfs_seek_iomap_begin);
 
 int ntfs_dio_zero_range(struct inode *inode, loff_t offset, loff_t length)
@@ -367,19 +323,28 @@ int ntfs_dio_zero_range(struct inode *inode, loff_t offset, loff_t length)
 				     BLKDEV_ZERO_NOUNMAP);
 }
 
+/*
+ * Zero the part of a new delalloc cluster that the buffered write does not
+ * cover, in the page cache, so that writeback writes the whole cluster.
+ * Writeback can allocate the delalloc run while this runs (the folios
+ * zeroed first are dirty), so the zeroing must not depend on the mapping
+ * staying delalloc: iomap_zero_range() zeroes delalloc and mapped ranges
+ * alike.  The caller holds the invalidate lock, which keeps page faults
+ * from putting data into the cluster meanwhile.
+ */
 static int ntfs_zero_range(struct inode *inode, loff_t offset, loff_t length)
 {
-	return iomap_zero_range(inode,
-				offset, length,
-				NULL,
-				ntfs_zero_read_iomap_next,
-				&ntfs_zero_iomap_folio_ops,
+	lockdep_assert_held_write(&inode->i_mapping->invalidate_lock);
+
+	return iomap_zero_range(inode, offset, length, NULL,
+				ntfs_seek_iomap_next, &ntfs_iomap_folio_ops,
 				NULL);
 }
 
-static void ntfs_write_delalloc_release(struct inode *inode, loff_t pos,
-					loff_t length, ssize_t written,
-					unsigned int flags, struct iomap *iomap);
+static void __ntfs_write_delalloc_release(struct inode *inode, loff_t pos,
+					  loff_t length, ssize_t written,
+					  unsigned int flags,
+					  struct iomap *iomap);
 
 static int ntfs_write_simple_iomap_begin_non_resident(struct inode *inode, loff_t offset,
 						      loff_t length, struct iomap *iomap)
@@ -540,8 +505,7 @@ static int ntfs_write_simple_iomap_begin_non_resident(struct inode *inode, loff_
 							      z_start,
 							      z_end - z_start);
 			}
-			if ((!err || err == -EPERM) &&
-			    max_clu_count > 1 &&
+			if (!err && max_clu_count > 1 &&
 			    (iomap->length & vol->cluster_size_mask &&
 			     end < ni->initialized_size)) {
 				loff_t z_start, z_end;
@@ -556,16 +520,15 @@ static int ntfs_write_simple_iomap_begin_non_resident(struct inode *inode, loff_
 							      z_end - z_start);
 			}
 
-			if (err == -EPERM)
-				err = 0;
 			if (err) {
 				/*
 				 * Nothing will be copied: drop the delalloc
 				 * clusters that no zeroed folio covers.
 				 */
-				ntfs_write_delalloc_release(inode, offset,
-							    iomap->length, 0,
-							    IOMAP_WRITE, iomap);
+				__ntfs_write_delalloc_release(inode, offset,
+							      iomap->length, 0,
+							      IOMAP_WRITE,
+							      iomap);
 				return err;
 			}
 		}
@@ -777,16 +740,31 @@ static int ntfs_write_iomap_begin_non_resident(struct inode *inode, loff_t offse
 	struct ntfs_inode *mrec_ni = ntfs_inode_is_named_stream(ni) ?
 			ntfs_base_inode(ni) : ni;
 
-	mutex_lock(&mrec_ni->mrec_lock);
+	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_BEGIN) {
+		/* Otherwise, the write fills its clusters and zeroes nothing. */
+		bool lock = (offset | length) & ni->vol->cluster_size_mask;
+		int err;
+
+		/*
+		 * A hole becomes delalloc here and the rest of its partial
+		 * clusters is zeroed after the locks below are dropped: keep
+		 * page faults, which could write into those clusters, out
+		 * until then.
+		 */
+		if (lock)
+			filemap_invalidate_lock(inode->i_mapping);
+		mutex_lock(&mrec_ni->mrec_lock);
+		err = ntfs_write_simple_iomap_begin_non_resident(inode, offset,
+								 length, iomap);
+		if (lock)
+			filemap_invalidate_unlock(inode->i_mapping);
+		return err;
+	}
 
-	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_BEGIN)
-		return  ntfs_write_simple_iomap_begin_non_resident(inode, offset,
-								   length, iomap);
-	else
-		return ntfs_write_da_iomap_begin_non_resident(inode,
-							      offset, length,
-							      flags, iomap,
-							      ntfs_iomap_flags);
+	mutex_lock(&mrec_ni->mrec_lock);
+	return ntfs_write_da_iomap_begin_non_resident(inode, offset, length,
+						      flags, iomap,
+						      ntfs_iomap_flags);
 }
 
 static int __ntfs_write_iomap_begin(struct inode *inode, loff_t offset,
@@ -848,9 +826,10 @@ static void ntfs_write_delalloc_punch(struct inode *inode, loff_t offset,
  * A buffered write that failed or came up short leaves delalloc clusters that
  * no dirty folio covers.  Writeback never allocates them, so punch them out.
  */
-static void ntfs_write_delalloc_release(struct inode *inode, loff_t pos,
-					loff_t length, ssize_t written,
-					unsigned int flags, struct iomap *iomap)
+static void __ntfs_write_delalloc_release(struct inode *inode, loff_t pos,
+					  loff_t length, ssize_t written,
+					  unsigned int flags,
+					  struct iomap *iomap)
 {
 	struct ntfs_volume *vol = NTFS_I(inode)->vol;
 	loff_t start_byte, end_byte;
@@ -867,9 +846,17 @@ static void ntfs_write_delalloc_release(struct inode *inode, loff_t pos,
 	if (start_byte >= end_byte)
 		return;
 
-	filemap_invalidate_lock(inode->i_mapping);
 	iomap_write_delalloc_release(inode, start_byte, end_byte, flags, iomap,
 				     ntfs_write_delalloc_punch);
+}
+
+static void ntfs_write_delalloc_release(struct inode *inode, loff_t pos,
+					loff_t length, ssize_t written,
+					unsigned int flags, struct iomap *iomap)
+{
+	filemap_invalidate_lock(inode->i_mapping);
+	__ntfs_write_delalloc_release(inode, pos, length, written, flags,
+				      iomap);
 	filemap_invalidate_unlock(inode->i_mapping);
 }
 

-- 
2.56.1


