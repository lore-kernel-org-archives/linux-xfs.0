Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797026571;
	b=2G//ID/0DFkimG4J8D9bunVyuNSetgO5MtlcNOzg2KMdmyjmZG5iJTnVOQK7ESw6YNg+
	 Q+wgG/RbChoEvHAVuB6eZHWv0tc1ywjHfUtYAbeq/BtP2ddlZ25jcn+pL15rxqeZSKYQI
	 j6bLM2Rk144eeoyf/9G+0CVFR5RG2q1Tdun4HH9DRLCnmTnATsGwkYuIuy0SiIlESiGTP
	 EmNjpy28doCIxYqXozKJdimeC0z2m4/VHw03aD+4JNK635MiWJkWeAql+lw/t186bW8mH
	 nO1LPagQ6pnu9PsbixIbpfwVFhEFSbDQ8FeYEkZ0LtYIEHkN2eBnNoxduJbvfwLc/MA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026571;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=q9x330uHjM/emKFqi3nq67Ove/vIRqiBiYSuym0H4Sw=;
	b=4WbzO8t3sHihmvTza2SFHA5myKI35PIk07YsZXX/k3JNt2M7iiW64DW5DT1amHxQP2Ww
	 osHfNVhEAWT0J/ja7bw+J8coxltrXwoNfOdZGnJHSgjCkyDY+0lNLKteJBvf9OD2yCs3O
	 VdLzzOeW7oTEX9/e9G00zoPWACptrnT/4m31gO1/t/dZbMztjJhaX4oxn82OICzGk3Zrh
	 bxLOGADbtlyJcOviyuyC8YewGVqP24D9x6nYFJabpdTgS39oncvgpIU3AWGtYTSsBKgGy
	 eCJB6hB/EqldwsWHA/ayT3GgtUVC/He1VnaCKVH8gUKD8BD30js/R3Ml1ZLXice3FMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N6TvlXYM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E35BB60A2629;
	Fri, 11 Dec 2026 22:02:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N6TvlXYM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797026570;
	b=l3rUowZLHYNTiM1fwpPyrQcIUB9sk6L3WaQH438S2vvNRishUTAP8JcgULqpQ2mi9r4a
	 VcAT0YRXmr71nZyE3n3fBNvtoh14Iq7BvakAB8I91tk/H4ONLnC8GaQD332nOalfnCxm2
	 iOT/xRli2Hw+eYjahadqgRI4MXoxGKH7Vw7Nn47W120t+kOKKSHoNzTesD4wPBpqMONG/
	 VAr/+htjSZQlx9PZUUxzONgiMA4MWgpn0UDe7J0v9se8/D0LMn65p7Qv9grx9sT5nUBHp
	 8aOuFdVWYGaXLYkUQJfMuT7hA9XJPzJ9WPuKYGYccoi3GcSdpAqpVch1rG4bz4PMTfg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797026570;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=q9x330uHjM/emKFqi3nq67Ove/vIRqiBiYSuym0H4Sw=;
	b=t9d8AJK+lsmu7YHaGsAG0IG3Qa8tQI56NEhdWTawg15Jtpoiy9Lg/0S4Oe/7sdEepLgj
	 RSgTGVfk5o/Hy9b5ugdL9Hofu6h6f0PA5cNxOxYhKcuFxZLTeiutIBbArtMorXHWfmrl8
	 DfVMKnMHgiDDhXfUG74Q6YUmYaZUyV2isXLkOlpiJBz+hPagAbNpB3YLxGs/7gKT4oUkR
	 6tmhca/hLcpM6kwXKt8S2S6ZT5tEEEacl3B/s8NN3nau0vKbxLPZU7AT+tmH3KTEF5BtQ
	 Y29mjSOKkNiJUihzimT9ly8bHJZ4ljmFrYh0NI7PS8SZ1FhOzqV6flficUvsbv5o5/Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3196C1F01566;
	Fri, 11 Dec 2026 22:02:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797026570;
	bh=q9x330uHjM/emKFqi3nq67Ove/vIRqiBiYSuym0H4Sw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=N6TvlXYMxfU9Q58vws0GE071zIoftMa3FF8gq1iTuZ3Df/K7pT2NFg/h1qLRr1oth
	 UlsiTIUKjT4IyoqzFI62nzOBCmj+jqaSjY4dyjnGWeHnmevqf5UT05QVGfzGkkui1O
	 5b3mktUO5P0s0lDeLBmc/ilUYb03CBrZm2i99fGU5JvqQer5XSvRJ2nDg7TsdDUgLN
	 tYAAer8NVYqcemtOKx5Q0NQoCqSpmgsZDeVkjwQq30DEVZEZXVlS1xl1Y5kWrpJY4w
	 M++sHEXz5d2PqqhWAdrR9C4fgLhArf6DEd5dXJ3qEq8e6r8uBrMVU+hPd8T2+zdodE
	 LEiDwfP0eRgBA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B30FF52B1A;
	Fri, 11 Dec 2026 22:02:47 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Fri, 11 Dec 2026 23:02:52 +0100
Subject: [PATCH v9 13/18] ntfs: zero a write fault's new cluster before the
 runlist shows it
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
Message-Id: <20261211-b4-ntfs-delalloc-fixes-v9-13-989a44664d2d@proton.me>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6741;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=EzKyRODCAxbyZeqpKHMs1xWsJit7wb/Wfw4I5FeE8Hk=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyZYqa+izqPVux+ynyY8bCCIovwb8PZJ2vNF8sUfGWfc
 27+RpY/HaUsDGJcDLJiiiwd/2+E+IR8+7QsTqsPZg4rE8gQBi5OAZjI6peMDHv2Pph7yv534JE9
 F53KTjdkq6x/W7X1/JMn3IuYEzWPs2xh+O9kMue/rOaf889mB5wr6H1Xo/3Kc3Ze3nL9UGX5TSY
 m8lwA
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
the runlist. Only direct I/O still zeroes after the mapping.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/attrib.c | 28 +++++++++++++++++++++++++---
 fs/ntfs/attrib.h |  3 ++-
 fs/ntfs/iomap.c  | 14 ++++++++++----
 3 files changed, 37 insertions(+), 8 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 6bcb35c52b2..60fe4a7d4e8 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -5630,7 +5630,7 @@ static void ntfs_map_cluster_rehold(struct ntfs_volume *vol, bool was_delalloc,
 
 int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
 		s64 *lcn_count, s64 max_clu_count, bool *balloc, bool update_mp,
-		bool skip_holes)
+		bool skip_holes, bool zero_new)
 {
 	struct ntfs_inode *base_ni = ntfs_base_inode(ni);
 	struct ntfs_volume *vol = ni->vol;
@@ -5738,6 +5738,26 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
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
@@ -6400,7 +6420,8 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bo
 						NTFS_INODE_MUTEX_NORMAL);
 				down_write(&ni->runlist.lock);
 				err = ntfs_attr_map_cluster(ni, vcn, &lcn, &alloc_cnt,
-							    try_alloc_cnt, &balloc, false, false);
+							    try_alloc_cnt, &balloc, false, false,
+							    false);
 				up_write(&ni->runlist.lock);
 				mutex_unlock(&base_ni->mrec_lock);
 				if (err)
@@ -6433,7 +6454,8 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bo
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
index f7bb397b5b1..acd8ac87b5e 100644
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
index b89349ae33b..9bfb0c1b182 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -634,7 +634,7 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
 	struct ntfs_volume *vol = ni->vol;
 	loff_t vcn_ofs, rl_length;
 	s64 vcn, start_lcn, lcn_count;
-	bool balloc = false, update_mp;
+	bool balloc = false, update_mp, zero_new;
 	int err;
 	s64 max_clu_count =
 		ntfs_bytes_to_cluster(vol, round_up(length, vol->cluster_size));
@@ -644,10 +644,17 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
 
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
@@ -672,8 +679,7 @@ static int ntfs_write_da_iomap_begin_non_resident(struct inode *inode,
 	iomap->addr = ntfs_cluster_to_bytes(vol, start_lcn) + vcn_ofs;
 
 	if (balloc == true) {
-		if (flags & IOMAP_DIRECT ||
-		    ntfs_iomap_flags & NTFS_IOMAP_FLAGS_MKWRITE) {
+		if (flags & IOMAP_DIRECT) {
 			loff_t end = offset + length;
 
 			if (vcn_ofs || ((vol->cluster_size > iomap->length) &&

-- 
2.56.1


