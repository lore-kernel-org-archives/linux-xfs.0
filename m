Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797026571;
	b=1bokxf4OoKk/XEGeoh3oCglOanoCUIs6HDcRDwt1TuyvjcGt/a6xW2tsQ/QBsOrJj0Jc
	 yFoAtK3EIQwIK3BxiRjOecRMeAQggLWPdPJrtfqQ/V7wqw3HKzfZLCG9zXiY//YdLoaKV
	 lo+rdalQtcSoIHsjMovhRP86cdNquxQkJoG3pcDPza4su+9n0PzgYlfvt/2Dvr2G61eL6
	 VPV1wDVYJ9tLRcHD1qlniQhj3XNd8CYLLU5aLJ3fMVkRIS+rJnJC9ngQ4quJ3m5vbAVnu
	 B0rALn/mOYazuPQ93w2/t/+A1oIF8IIFHMPtGKmBxIKRXXbL6TU2ajy9Hnh7hOaEuOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026571;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FAjN9SNYjqt8YjeRDnanIQAhnWa8nOOimCZLMRJrTwM=;
	b=m2yc/Lm+YqsUTDy0MWlp12avgnyXJhPMlN25p+x0pLdI0tH1za3kTw4sy9VbKEtirLA2
	 FDFST0SSsLRu6L3Ib/sOr3QZn1nsH/uMHISP49XpWJllEiZgyeVEXA/f0TsG3ki+yqMeG
	 0igckhzFuR51kzXH4EA9VZnl1GLC6NqD47uLNoAvK12dlDf+TnYbWyZ2xS8ZVlnVXeaNG
	 RYJDEj2mIccHavcjL/qQftPa//gh0XbhEzuOtDWx27fQwNkcj/GP6u5XNQ74kfnH1plQi
	 bYb3x7UIse9/zVSJIOBntZWDW3FEVLeNP4zPOVGr1zFcT+/Am3hYXiJ58+bj6Ro4UbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=koyIklFR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D179360A3807;
	Fri, 11 Dec 2026 22:02:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=koyIklFR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797026571;
	b=Gv/Am1ilyo6onQiVAYNHaiSxJZMlJc4aCdwyCmIGn5D+wezGRTyOylNYnNdk2T94/b21
	 1m9FiVgqeihwwEdrTs34aYJnLesH23cjExQlDG0vRdFVZvX6pOvvPdxcuIpy7LlPX9jRh
	 jAacivyEgl7yRC8/KW3V9KC4DqNkZubymfMuTovMofmYg4lvQIN6ZlXh/+Tngs6pyBesR
	 SytxRteinYUkXrU6LUuPksHTcUF8Hc/AnA2M+PyHfPcptg8b1txF75a2SURHqJN/RUike
	 PFBG9/DS67kLIyK5ZPaRS3suTXXSiAN60tjOkDJ6k0szonP5ym/jWhZ2PrtSnldRGgA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797026571;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FAjN9SNYjqt8YjeRDnanIQAhnWa8nOOimCZLMRJrTwM=;
	b=NjRfxCgJSVaUxmqCq661QL6T4RGVxget5roiXmR+QyY1I2Hy04NCoCviYYA9lZ754RK7
	 1NMMhEUXWS5gxMsbemrl+zl8rcwN2QrJnH2RxiUbWhvECK6mK4H4fiNGtBwVtBji4XGMQ
	 14ROwVqdIsLHXDjGr4DDqDR1wbgq4PJ6cxzSd02R3JGCBztJWAnJuHe2TK0DvqGTbClkC
	 ek02QTSwiiCJFPdXafY3mTPYPQ4s44dO3dbgrCz9NaEea2ihaIoWPcbxkp8FycOXZT0iD
	 hNk6ugdvBhtM6GcGVfOIxkM62A6KFC+mDIDbs4BzRZPYRb31njOZlx4OjSbgeI0gs4w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D3A191F01571;
	Fri, 11 Dec 2026 22:02:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797026571;
	bh=FAjN9SNYjqt8YjeRDnanIQAhnWa8nOOimCZLMRJrTwM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=koyIklFRwwSN/DKUeoMi01HP/1gMPAAULaJvS4lXQRqJG0DPOVs/JMNYZ0WTK22Qx
	 XYgMrwvsGGDsO40quCrCy769KcPnjWLaSz7rrGQTnb+ttv/VPRzZkIb1M2HPgkGkYA
	 1cEuxi/3uAxNCu4xMVQEJ28lIkGq9oiiRk/dyoQWfh0StLPR8voh6xTUjWs+i0i06o
	 +hoWdq46LwEjaL4kwU1FEZOs8H+OulYb8txQbEVot08lg+rg5F1RfZfyZ01jkwEHB9
	 lCyko8CcMc9H7oIPWUWHDwbMQHnO6wnD3ICKm6hDRiChG5XQ4lw0+gSzWIy3bPSDRw
	 XAgNAYEJ2x3kg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 534CB52B14;
	Fri, 11 Dec 2026 22:02:47 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Fri, 11 Dec 2026 23:02:50 +0100
Subject: [PATCH v9 11/18] ntfs: revalidate a buffered write's mapping after
 its clusters were allocated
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
Message-Id: <20261211-b4-ntfs-delalloc-fixes-v9-11-989a44664d2d@proton.me>
References: <20261211-b4-ntfs-delalloc-fixes-v9-0-989a44664d2d@proton.me>
In-Reply-To: <20261211-b4-ntfs-delalloc-fixes-v9-0-989a44664d2d@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=8056;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=5Xuat/HXm27gvHJmXQcPl1gUwz/o/PVwkMHF3JK+vFI=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyZYqaO6uIfN+WOqml191l0LhR59OtKh+mOpbMkYzk/v
 kp11HPpKGVhEONikBVTZOn4fyPEJ+Tbp2VxWn0wc1iZQIYwcHEKwESmTmb4n3N28SbVwxe/MzGY
 nTmeFdPbd3X/tdfta+OKPX9u3nQ4aDHDX3E/iY0zHz/zsNVb8ykwX2VKmPq7XHs97hC/B2m2C/K
 UuAA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

A buffered write turns a hole into an LCN_DELALLOC run
in ->iomap_begin() and copies into the page cache afterwards, with only
the inode lock held. A write fault or writeback does not take that lock
and can allocate the clusters in the meantime. If the folio the write
has not reached yet is then written back and reclaimed,
__iomap_write_begin() still sees IOMAP_DELALLOC and zeroes the parts
of the block that the write does not cover instead of reading them, and
data that a write through a shared mapping put there is lost.

Reproducer: block the copy of a write into a hole on a userfaultfd page
before its second page, store a byte through a shared mapping next
to where the write ends, sync_file_range() the file and drop the page
with POSIX_FADV_DONTNEED, then let the copy go on. The byte reads back
as zero.

Give the delalloc mapping of a buffered write a validity cookie.
ntfs_attr_map_cluster() bumps a per-inode count whenever it allocates
clusters, and ->iomap_valid() calls the mapping stale when the count
moved and its clusters are no longer all delalloc. ->iomap_end() then
releases what was not copied, as for a short write, and the rest
of the write is mapped again. The lookup in ->iomap_valid() runs under
the shared runlist lock, as writeback does,
so __ntfs_attr_find_vcn_nolock() now reads and stores its lookup hint
with READ_ONCE() and WRITE_ONCE().

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/attrib.c | 14 ++++++++++----
 fs/ntfs/inode.c  |  1 +
 fs/ntfs/inode.h  |  3 +++
 fs/ntfs/iomap.c  | 59 ++++++++++++++++++++++++++++++++++++++++++++++++++++++--
 4 files changed, 71 insertions(+), 6 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 6afce8bea8a..305e2f997ab 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -476,7 +476,11 @@ struct runlist_element *__ntfs_attr_find_vcn_nolock(struct runlist *runlist, con
 {
 	size_t lower_idx, upper_idx, idx;
 	struct runlist_element *run;
-	int rh = runlist->rl_hint;
+	/*
+	 * Callers that hold the runlist lock shared can look up at the
+	 * same time, and each may store a new hint.
+	 */
+	int rh = READ_ONCE(runlist->rl_hint);
 
 	if (runlist->count <= 1)
 		return ERR_PTR(-ENOENT);
@@ -493,7 +497,7 @@ struct runlist_element *__ntfs_attr_find_vcn_nolock(struct runlist *runlist, con
 		if (vcn < run->vcn)
 			return ERR_PTR(-ENOENT);
 		else if (vcn < run->vcn + run->length) {
-			runlist->rl_hint = 0;
+			WRITE_ONCE(runlist->rl_hint, 0);
 			return run;
 		}
 
@@ -502,7 +506,7 @@ struct runlist_element *__ntfs_attr_find_vcn_nolock(struct runlist *runlist, con
 
 	run = &runlist->rl[runlist->count - 2];
 	if (vcn >= run->vcn && vcn < run->vcn + run->length) {
-		runlist->rl_hint = runlist->count - 2;
+		WRITE_ONCE(runlist->rl_hint, runlist->count - 2);
 		return run;
 	}
 	if (vcn >= run->vcn + run->length)
@@ -519,7 +523,7 @@ struct runlist_element *__ntfs_attr_find_vcn_nolock(struct runlist *runlist, con
 		else if (vcn >= run->vcn + run->length)
 			lower_idx = idx + 1;
 		else {
-			runlist->rl_hint = idx;
+			WRITE_ONCE(runlist->rl_hint, idx);
 			return run;
 		}
 	}
@@ -5761,6 +5765,8 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
 	}
 	ni->runlist.rl = rl;
 	ni->runlist.count = new_rl_count;
+	/* Delalloc mappings of buffered writes in flight go stale. */
+	WRITE_ONCE(ni->alloc_seq, ni->alloc_seq + 1);
 
 	if (!update_mp) {
 		u64 free = atomic64_read(&vol->free_clusters) * 100;
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index a3a114d8542..60923a72988 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -557,6 +557,7 @@ void __ntfs_init_inode(struct super_block *sb, struct ntfs_inode *ni)
 	ni->target = NULL;
 	ni->linuxflags = 0;
 	ni->i_dealloc_clusters = 0;
+	ni->alloc_seq = 0;
 }
 
 /*
diff --git a/fs/ntfs/inode.h b/fs/ntfs/inode.h
index f8bb9037684..4467726df70 100644
--- a/fs/ntfs/inode.h
+++ b/fs/ntfs/inode.h
@@ -94,6 +94,8 @@ enum ntfs_inode_mutex_lock_class {
  *   record. For fake inodes, the real (base) inode to which the attribute
  *   belongs.
  * @i_dealloc_clusters: delayed allocated clusters.
+ * @alloc_seq: bumped under the runlist lock whenever clusters are allocated
+ *   for a hole or delalloc run; a buffered write's ->iomap_valid() uses it.
  * @target: symlink buffer.
  * @linuxflags: Linux-specific file attributes loaded from the $LINUXFLAGS EA.
  */
@@ -144,6 +146,7 @@ struct ntfs_inode {
 		struct ntfs_inode *base_ntfs_ino;
 	} ext;
 	unsigned int i_dealloc_clusters;
+	unsigned int alloc_seq;
 	__le32 reparse_tag;
 	__le32 reparse_flags;
 	char *target;
diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
index 5c2911d2cb0..a299e617f4b 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -79,8 +79,55 @@ static void ntfs_iomap_put_folio(struct inode *inode, loff_t pos,
 	folio_put(folio);
 }
 
+/* Never 0: a mapping with no cookie is not checked. */
+static u64 ntfs_alloc_cookie(struct ntfs_inode *ni)
+{
+	return (u64)READ_ONCE(ni->alloc_seq) + 1;
+}
+
+/*
+ * A buffered write maps a hole or delalloc run as delalloc and copies into
+ * the page cache afterwards, without the locks a write fault or writeback
+ * takes to allocate the clusters.  If one of them allocates them meanwhile
+ * and the folio is written back and reclaimed, __iomap_write_begin() would
+ * zero the parts of a block that the write does not cover instead of
+ * reading what a write through a mapping put there.  Every allocation
+ * bumps ni->alloc_seq; when it moved since the mapping was made, the
+ * mapping is still good only if its clusters are all still delalloc.
+ * A stale mapping ends like a short write (->iomap_end() releases what was
+ * not copied) and the rest of the write is mapped again.
+ */
+static bool ntfs_iomap_valid(struct inode *inode, const struct iomap *iomap)
+{
+	struct ntfs_inode *ni = NTFS_I(inode);
+	struct ntfs_volume *vol = ni->vol;
+	struct runlist_element *rl;
+	s64 vcn, end;
+	bool valid = true;
+
+	if (!iomap->validity_cookie ||
+	    iomap->validity_cookie == ntfs_alloc_cookie(ni))
+		return true;
+
+	vcn = ntfs_bytes_to_cluster(vol, iomap->offset);
+	end = ntfs_bytes_to_cluster(vol, round_up(iomap->offset + iomap->length,
+						  vol->cluster_size));
+	down_read(&ni->runlist.lock);
+	rl = __ntfs_attr_find_vcn_nolock(&ni->runlist, vcn);
+	if (IS_ERR(rl))
+		valid = false;
+	for (; valid && vcn < end; rl++) {
+		if (!rl->length || rl->lcn != LCN_DELALLOC)
+			valid = false;
+		vcn = rl->vcn + rl->length;
+	}
+	up_read(&ni->runlist.lock);
+	return valid;
+}
+
 const struct iomap_write_ops ntfs_iomap_folio_ops = {
 	.put_folio = ntfs_iomap_put_folio,
+	.iomap_valid = ntfs_iomap_valid,
 };
 
 static int ntfs_read_iomap_begin_resident(struct inode *inode, loff_t offset, loff_t length,
@@ -228,10 +275,17 @@ static int ntfs_read_iomap_begin_non_resident(struct inode *inode, loff_t offset
 	iomap->offset = offset;
 
 	if (lcn <= LCN_DELALLOC) {
-		if (lcn == LCN_DELALLOC)
+		if (lcn == LCN_DELALLOC) {
 			iomap->type = IOMAP_DELALLOC;
-		else
+			/*
+			 * iomap_zero_range() writes through this mapping with
+			 * ntfs_iomap_folio_ops: have ntfs_iomap_valid() catch
+			 * writeback allocating the run meanwhile.
+			 */
+			iomap->validity_cookie = ntfs_alloc_cookie(ni);
+		} else {
 			iomap->type = IOMAP_HOLE;
+		}
 		iomap->addr = IOMAP_NULL_ADDR;
 	} else {
 		if (need_unwritten && offset >= ni->initialized_size)
@@ -471,6 +525,7 @@ static int ntfs_write_simple_iomap_begin_non_resident(struct inode *inode, loff_
 			ni->runlist.count = new_rl_count;
 			ni->i_dealloc_clusters += max_clu_count;
 		}
+		iomap->validity_cookie = ntfs_alloc_cookie(ni);
 		up_write(&ni->runlist.lock);
 		mutex_unlock(&mrec_ni->mrec_lock);
 

-- 
2.56.1


