Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797899171;
	b=W5zTMaaFu0cLiNr44VhaGHlypL2tGTU2opmRz3cSraW6c7tn/YBn34THhRox+y72EWn/
	 0YzSoI7Ztn2SgmN/AEP2fHLGnON5CiWN957LTK3UH2BUPBK8IWuWXYOB6sIu0J0/euznq
	 1N2uEpWYeG05rgXvDnfzTavWaSZ/TJjivnTicUB0UgUEbgeJhZOb9tyns3pcOF6in+9Ao
	 1O9iZlAnFDW8n5E9TW6hMRa3ZkFYjdsKhIiDQMA/M6K7UHV1TMg9D6CV4mTXOPOExsmY9
	 dbRIKq9crlmvxBmSmdU32wCFQOX3+SVX8XaKRXsePbAiCLumukAwy9XvJQhKO5ooPIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797899171;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hv+YDVY6U28syY2CuEW3FLUczlS4xaAkUMT7XqxsZmA=;
	b=zRO1+PhGcPsW9ltbcWi8o50NkulBX0dlSS019Tq3RNE1iTSWuaR/eh1I6zCDqQ9Kk0YX
	 57Zp+Usb1OMCNJQ0uR/FWTY1CByMpPgSpVq3S3jvcMD2bxkZ3W3BEE+iie4t52EHqUNFY
	 LK0++snUUxQAsKVpK0jslztHTa2Mw0Z6PSvMgsSDbUHk2TD5mW7J9o/+r0swGZ/bjRbO1
	 4sRdL2nlRfhIuadjRgVY4IP0vEIfFg2Tid2WQ4DZc7oCvCCSsojbrKZbqH5DQ2b+NvkyH
	 +4cg+jYYNe9PojZQW2tfyCn60G3q3wNX808snxHzysCvR3xsuYP0WZMDshgZPrDNCKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JqKJtQbL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BCAF60A5BFD;
	Tue, 22 Dec 2026 00:26:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JqKJtQbL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797899170;
	b=Zm+oGZDjLZ3IYUoXMqKONW0lfpifGtEjJKWvdtCqmQiKEwJnqZRPOmojytIp1kBhuQ4K
	 hPQHL71iHcmUT8lvyHaBs0vWnjU+5Aybw7zGAoMLkIHvkaGAX72/4Ms+NXMQLAoaQtuNs
	 kRnB14lO0+2GEHBiIct/cT7iV2sWfs/KFjv+ifw98yxB7bZkBJa1As/ChmRMmWcV3ODdJ
	 PK9gLR369zIplwd3xG143rjVC+AEbUtYimoWMJj++v0POkA5UoB/vYWD2AOqLBqjtb405
	 9jBqxnBHWnp4u/CPqBI/V0PJLnvzZlh0U6ziX/4SrclhhhoVOkita/xnTWeYPpMp5Vg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797899170;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hv+YDVY6U28syY2CuEW3FLUczlS4xaAkUMT7XqxsZmA=;
	b=b6h685gGYkCXZut6NYXsGrxsDH3tkBKo2uAplP+pYGny/30xbyjYuB/AbOlLXkI7OCfS
	 e96seKU5bSk3YfDT2gqZ7E/oFAcbtc6zCsx0hrGhAut9RDAT23XN4KR3I0HCQNKisKQGX
	 mIsgW7DpVkafm6+E0BaFRu7BwlEM1Jdi8fn86rDMyoIrDWRVAeRmLmo9unl6B8TcLWZAR
	 YE9Zi81GpUz83/IgMGhgaFnNnne5+q/jfAEcD0sffxr5s9P1x1CfPjPumfjZ15xK10D1C
	 CGhThgD7OOStKoHo81ryyKZDizl7TUlDYPaR8O8F89g6cN+HoDsQ62W9MFFPLPRnW6g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E4E9C1F00AF6;
	Tue, 22 Dec 2026 00:25:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797899170;
	bh=hv+YDVY6U28syY2CuEW3FLUczlS4xaAkUMT7XqxsZmA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JqKJtQbLh8BNsm7XCDszH+noWnDFHEvfrEu3aOuH2Zd0C/87CQ6ZxOet7GjsP1ArI
	 L663iTwnXXM+s4XZG+EACCUWvHB7BenzymOuzN23PrKNXQ/q4gKlSDXHp3zcmi/yKN
	 4tmGsr1vj7uUIa4gcbw31VxA5y6xHtkl0Hf9MwIcKwYBMp8W8d/oyTEhNv+3qOzH8V
	 5TXr75E2VDUiGrTReUOAgWkerzqZaolV8pnG93WisjtQwxQ9mLMTY2a3wzW/U4MH3q
	 mYtI3DDNtnuqFVQVjlh7P4kQa7GLnoOvgmY+fpFq44Ws2yO53zzjsmdo8O6y+XIjVw
	 kuVcepjzrVjhw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5491D56585;
	Tue, 22 Dec 2026 00:25:58 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 01:26:02 +0100
Subject: [PATCH v13 13/22] ntfs: zero a write fault's new cluster before
 the runlist shows it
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
Message-Id: <20261222-b4-ntfs-delalloc-fixes-v13-13-6c1c5ef47a43@proton.me>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6778;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=t8hnvW0R16g4eaBDudJLEw2NJtlp8rLuHnh+btn40CE=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzNwxM++Ltb1EXM+GJpOtVTR3XLFS0940++PVJGRewRP
 Vqzjod0lLIwiHExyIopsnT8vxHiE/Lt07I4rT6YOaxMIEMYuDgFYCJrTRj+u099cLOdOXtNos1H
 3bc8vJN0rmYKlX2r2GXMKDaNr2JHIiPDS3freVtU4z5FTqriKl+U6LB6r4b8+f/6JXu+HD9rZvO
 PCwA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

A write fault into a hole of a file mapped with mmap() allocates
clusters in ntfs_write_da_iomap_begin_non_resident(). It calls
ntfs_attr_map_cluster(), which puts the new cluster numbers into
the runlist and drops the runlist lock and mrec_lock. Only after that
does ntfs_write_da_iomap_begin_non_resident() zero the clusters on disk
with ntfs_dio_zero_range(). The faulting folio is in the page cache, but
when a cluster is larger than the folio, the rest of the cluster is not.
Until the zeroing is done, a read of that rest through read(), another
mapping or splice() finds the new cluster in the runlist and reads
its old contents, such as data of a deleted file. The page cache keeps
that stale copy after the zeroing, so the old data stays visible until
those folios are dropped.

Reproducer: on a volume with 64 KiB clusters, fill the free space with a
file of a marker pattern and delete it. Create a sparse file and store
single bytes into its holes through a shared mapping. Meanwhile, other
processes drop the range being faulted in from the page cache with
fadvise(DONTNEED) and read it through new mappings and splice().
The marker shows up within seconds.

When the faulting range does not cover whole clusters, zero the new
clusters in ntfs_attr_map_cluster() before they are merged into
the runlist. Direct I/O and fallocate() still zero after the mapping;
later patches change them.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/attrib.c | 28 +++++++++++++++++++++++++---
 fs/ntfs/attrib.h |  3 ++-
 fs/ntfs/iomap.c  | 14 ++++++++++----
 3 files changed, 37 insertions(+), 8 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 33ee49eb107..73f0790beb4 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -5638,7 +5638,7 @@ static void ntfs_map_cluster_rehold(struct ntfs_volume *vol, bool was_delalloc,
 
 int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
 		s64 *lcn_count, s64 max_clu_count, bool *balloc, bool update_mp,
-		bool skip_holes)
+		bool skip_holes, bool zero_new)
 {
 	struct ntfs_inode *base_ni = ntfs_base_inode(ni);
 	struct ntfs_volume *vol = ni->vol;
@@ -5746,6 +5746,26 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
 	WARN_ON(rlc->vcn != vcn);
 	lcn = rlc->lcn;
 	clu_count = rlc->length;
+	/*
+	 * Zero the clusters before the runlist shows them: from then on
+	 * readers map them, and they must not see what the clusters held
+	 * before.
+	 */
+	if (zero_new) {
+		err = ntfs_dio_zero_range(VFS_I(ni),
+					  ntfs_cluster_to_bytes(vol, lcn),
+					  ntfs_cluster_to_bytes(vol, clu_count));
+		if (err) {
+			ntfs_map_cluster_rehold(vol, was_delalloc, clu_count);
+			if (ntfs_cluster_free_from_rl(vol, rlc)) {
+				ntfs_error(vol->sb,
+					   "Failed to free clusters that could not be zeroed.");
+				NVolSetErrors(vol);
+			}
+			kvfree(rlc);
+			goto out;
+		}
+	}
 	old_rl_count = ni->runlist.count;
 	old_rl = kmemdup(ni->runlist.rl,
 			 old_rl_count * sizeof(*old_rl), GFP_NOFS);
@@ -6380,7 +6400,8 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bo
 						NTFS_INODE_MUTEX_NORMAL);
 				down_write(&ni->runlist.lock);
 				err = ntfs_attr_map_cluster(ni, vcn, &lcn, &alloc_cnt,
-							    try_alloc_cnt, &balloc, false, false);
+							    try_alloc_cnt, &balloc, false, false,
+							    false);
 				up_write(&ni->runlist.lock);
 				mutex_unlock(&base_ni->mrec_lock);
 				if (err)
@@ -6413,7 +6434,8 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bo
 		mutex_lock_nested(&base_ni->mrec_lock, NTFS_INODE_MUTEX_NORMAL);
 		down_write(&ni->runlist.lock);
 		err = ntfs_attr_map_cluster(ni, vcn, &lcn, &alloc_cnt,
-					    try_alloc_cnt, &balloc, false, false);
+					    try_alloc_cnt, &balloc, false, false,
+					    false);
 		up_write(&ni->runlist.lock);
 		mutex_unlock(&base_ni->mrec_lock);
 		if (err || fatal_signal_pending(current))
diff --git a/fs/ntfs/attrib.h b/fs/ntfs/attrib.h
index b89fbea5771..dac3a1c8f88 100644
--- a/fs/ntfs/attrib.h
+++ b/fs/ntfs/attrib.h
@@ -94,7 +94,8 @@ int ntfs_attr_size_bounds_check(const struct ntfs_volume *vol,
 int ntfs_attr_can_be_resident(const struct ntfs_volume *vol,
 		const __le32 type);
 int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
-		s64 *lcn_count, s64 max_clu_count, bool *balloc, bool update_mp, bool skip_holes);
+		s64 *lcn_count, s64 max_clu_count, bool *balloc, bool update_mp,
+		bool skip_holes, bool zero_new);
 int ntfs_attr_record_resize(struct mft_record *m, struct attr_record *a, u32 new_size);
 int ntfs_resident_attr_value_resize(struct mft_record *m, struct attr_record *a,
 		const u32 new_size);
diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
index 693c275f6d3..95806b76316 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -639,7 +639,7 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
 	struct ntfs_volume *vol = ni->vol;
 	loff_t vcn_ofs, rl_length;
 	s64 vcn, start_lcn, lcn_count;
-	bool balloc = false, update_mp;
+	bool balloc = false, update_mp, zero_new;
 	int err;
 	s64 max_clu_count =
 		ntfs_bytes_to_cluster(vol, round_up(length, vol->cluster_size));
@@ -649,10 +649,17 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
 
 	update_mp = ntfs_iomap_flags & (NTFS_IOMAP_FLAGS_DIO | NTFS_IOMAP_FLAGS_MKWRITE) ||
 			NInoAttr(ni) || ni->mft_no < FILE_first_user;
+	/*
+	 * A write fault into a hole dirties only the faulting folio: the rest
+	 * of a cluster that the folio does not cover has to be zeroed on disk
+	 * before other readers can map the cluster.
+	 */
+	zero_new = ntfs_iomap_flags & NTFS_IOMAP_FLAGS_MKWRITE &&
+		   (offset | length) & vol->cluster_size_mask;
 	down_write(&ni->runlist.lock);
 	err = ntfs_attr_map_cluster(ni, vcn, &start_lcn, &lcn_count,
 			max_clu_count, &balloc, update_mp,
-			ntfs_iomap_flags & NTFS_IOMAP_FLAGS_WRITEBACK);
+			ntfs_iomap_flags & NTFS_IOMAP_FLAGS_WRITEBACK, zero_new);
 	up_write(&ni->runlist.lock);
 	mutex_unlock(&mrec_ni->mrec_lock);
 	if (err)
@@ -677,8 +684,7 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
 	iomap->addr = ntfs_cluster_to_bytes(vol, start_lcn) + vcn_ofs;
 
 	if (balloc == true) {
-		if (flags & IOMAP_DIRECT ||
-		    ntfs_iomap_flags & NTFS_IOMAP_FLAGS_MKWRITE) {
+		if (flags & IOMAP_DIRECT) {
 			loff_t end = offset + length;
 
 			if (vcn_ofs || ((vol->cluster_size > iomap->length) &&

-- 
2.56.1


