Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797957640;
	b=ol7wrHwfHgIfRARIY0+LoZlSzBVrf8Zh6tf+Hgdtdk1sVaJ7kG5usq6Oh5cWV6krriJZ
	 iNAH7MQEDGgsjgIjYldcRuqY+dRoy650P+lxgFX56pxtvWtlj4BtumeAoSKccovpQv06J
	 aO5KDMRHHdvG2TBE0UG1m3DWfWATnHWQN2xiMbx+BH/Y4ydXH87TxKD5k4XlcKaiF2aMK
	 qLE9FVG8AfMTU+B8yCVx+7kD1iVfybeHrHxhSxaZei2UvjGJsQbqKiqc1b2B9495zlLeC
	 Ssuuw9TX5dZoCZqUCEyDpXJMlIMPYDdDvWheFr122OGfLsjYCZjQIL0xNGeaf7yo0wQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957640;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kI4r/BgswX7YHK9H/eGYaDidSs33nCa4cAY+3J7y2rM=;
	b=nAjUviwA11n9Z7LFNRVXv079soYrJwS5KM6TH3R+t/mr/uZXYL4UMsfox6KlqOZyzlT1
	 l8UkAtl7zCaOkmHujZkp0KsWExYDgIxL6bvc2pIImFaYD0JSAAtvxGkf1yD2QpCKMt3dO
	 c8ZbLogWny2QA17rFINrVuRARQmLBlhYJEzq1s3Tb/XxBqkUejlwSbVlDZg0/WU1vQjIb
	 1w7Nsnw11ZlK1dIRQeJOjdJ1tHKXt/ngUVdyxC47S1N2bFlY4+EypS34668yF84nw3sFq
	 mDSEXKVJ7EmkcHZh/zA8S2AaRo7q34+kf3H4Vw/zelUlk4PVM8UauKSTFfrJy6q3GVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hkwZ7gCa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40EBF60A3823;
	Tue, 22 Dec 2026 16:40:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hkwZ7gCa
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797957640;
	b=sf/uGCmO4xABaNG7YfdYV0Tn60ECVsy85N9FsRWrizcP8oqpJc1vldzmkTDryWW+0ZrA
	 FA1wpSsjy188aoH8+vngeixUW/bXXkfa3FHUE8au6kXpSbQ7lDCXdp0X5SUWdtSapSuAI
	 v1cZ0N8FHunyMKYGB2qRH+mciVMZGc7wjkyDWaJDUO8aoEHTwThOWHPqUQDwLKE1FEici
	 YTTG26yB+owO9bZFC1z+WgKn8DlCh3Y1usD0RpNCGvHPN0KI1SwKpfyS9KJ/uAuigRS0d
	 5BWm0FGM5aW4KdGCvlQzPJmRe0rJmUqjxjPyPCNztXiBhPRzugdnQn9+uExMWNJrZnw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797957640;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kI4r/BgswX7YHK9H/eGYaDidSs33nCa4cAY+3J7y2rM=;
	b=A+SllYKKkctAMkNphVNlmvxaa6ELL8lc1smArHPxWSCBYGMiodK2U/inTstK85YzJJhn
	 /WhgmEGJQmCGdaisiZHp8EfTfFvmq0fVARE1SfXqhlX/FM1FYrswCmeJHqZ49hn+tbvlf
	 OkgXcSXDIGKKXK5E9j8CNqLVPXTljh/C1bt73XAfAyYiyHTuFIXzZJ/mWQtEIp+XJA7Bq
	 /mpO9TlS1Q7eDCg69MjPQWCxSMjPlryXW3xS4/EqhJYXC2QRkKd/ESZ25Kljh4UDDlSFJ
	 8CbP5Abvv+f7H3b8oeeXTw9pZluS0nuY4jZQrzy8SWpVwGgAdCNbknCcxAI+YTCInYw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EC7F01F00AF4;
	Tue, 22 Dec 2026 16:40:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957640;
	bh=kI4r/BgswX7YHK9H/eGYaDidSs33nCa4cAY+3J7y2rM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hkwZ7gCa3WMedBRZY/QDMHNKOwSH18/SHC/09zZdQ+nvMOMtWNEgJlr1XA/X2n0bJ
	 u4z40nKplriCswa1PxQDvHXzEyF8g77iJIw0KkeTWwjtlygf+2tbJCEoK6qop4H100
	 0eVEw8D9vqYGJim2kWA3yV1Tf9Rq5X7JDTglHFVsfCmPp9IaAVKCFmQ0T+NHVrHGKr
	 1m2NI0lYdKuZRdhrsFyF/zY7Ru9qOvwpbYXpX8T70f4UI5wXjKFXvL418TG502Nc+h
	 RQ1dI9z+75+0EWMWQABs6mL5jTAUkoEj/176hgKZJWj+m0F2MC2pA2+LGz/v7m1OTt
	 hP1wbIg8qiD/A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6FF4156967;
	Tue, 22 Dec 2026 16:40:34 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 17:40:39 +0100
Subject: [PATCH v14 14/23] ntfs: zero a write fault's new cluster before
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
Message-Id: <20261222-b4-ntfs-delalloc-fixes-v14-14-bd44bfa84fa7@proton.me>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6963;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=lH06Ow8XEEzLu9ypuYeXZrVLf9WIF2hn0rdi9hwocfI=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyt5X8O7Wiw54pavqf58bWcopictxpOT3UE+76u54iW/
 VQXlfO+o5SFQYyLQVZMkaXj/40Qn5Bvn5bFafXBzGFlAhnCwMUpABNh9mP47/Nhl9TmgqnfDH3n
 T+gVOd2/7/FUmb1n9j0qV7o14ckam2cM/yxf1mkGfd0jPynJ/W33qZLWRYl8s2t358x6ln+y1eD
 9e34A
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
 fs/ntfs/iomap.c  | 17 +++++++++++++----
 3 files changed, 40 insertions(+), 8 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 6ae54893b14..c5c5f3daae1 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -5647,7 +5647,7 @@ static void ntfs_map_cluster_rehold(struct ntfs_volume *vol, bool was_delalloc,
 
 int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
 		s64 *lcn_count, s64 max_clu_count, bool *balloc, bool update_mp,
-		bool skip_holes)
+		bool skip_holes, bool zero_new)
 {
 	struct ntfs_inode *base_ni = ntfs_base_inode(ni);
 	struct ntfs_volume *vol = ni->vol;
@@ -5755,6 +5755,26 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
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
@@ -6389,7 +6409,8 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bo
 						NTFS_INODE_MUTEX_NORMAL);
 				down_write(&ni->runlist.lock);
 				err = ntfs_attr_map_cluster(ni, vcn, &lcn, &alloc_cnt,
-							    try_alloc_cnt, &balloc, false, false);
+							    try_alloc_cnt, &balloc, false, false,
+							    false);
 				up_write(&ni->runlist.lock);
 				mutex_unlock(&base_ni->mrec_lock);
 				if (err)
@@ -6422,7 +6443,8 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bo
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
index cdf3cc3eb96..407cc6cbd9f 100644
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
@@ -649,10 +649,20 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
 
 	update_mp = ntfs_iomap_flags & (NTFS_IOMAP_FLAGS_DIO | NTFS_IOMAP_FLAGS_MKWRITE) ||
 			NInoAttr(ni) || ni->mft_no < FILE_first_user;
+	/*
+	 * A write fault into a hole dirties only the faulting folio: the rest
+	 * of a cluster that the folio does not cover has to be zeroed on disk
+	 * before other readers can map the cluster.  Not so if only the end of
+	 * the file cuts @length and the folio has the whole cluster.
+	 */
+	zero_new = ntfs_iomap_flags & NTFS_IOMAP_FLAGS_MKWRITE &&
+		   (offset | length) & vol->cluster_size_mask &&
+		   (vol->cluster_size > PAGE_SIZE ||
+		    offset + length < i_size_read(inode));
 	down_write(&ni->runlist.lock);
 	err = ntfs_attr_map_cluster(ni, vcn, &start_lcn, &lcn_count,
 			max_clu_count, &balloc, update_mp,
-			ntfs_iomap_flags & NTFS_IOMAP_FLAGS_WRITEBACK);
+			ntfs_iomap_flags & NTFS_IOMAP_FLAGS_WRITEBACK, zero_new);
 	up_write(&ni->runlist.lock);
 	mutex_unlock(&mrec_ni->mrec_lock);
 	if (err)
@@ -677,8 +687,7 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
 	iomap->addr = ntfs_cluster_to_bytes(vol, start_lcn) + vcn_ofs;
 
 	if (balloc == true) {
-		if (flags & IOMAP_DIRECT ||
-		    ntfs_iomap_flags & NTFS_IOMAP_FLAGS_MKWRITE) {
+		if (flags & IOMAP_DIRECT) {
 			loff_t end = offset + length;
 
 			if (vcn_ofs || ((vol->cluster_size > iomap->length) &&

-- 
2.56.1


