Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797899171;
	b=0yny7V9xOIfz6ypTvhyadQVY1JoVgDwG++H4e6zSUHtO3wVUJW1vg3EGo6F93Vav3H2G
	 whUt5o1w/a9F/IFlg1byQY3eGRN2ZjEBazXuzyA6h/R6M7t5PqF8zk0/M4q+nE+hu+Y/g
	 dEY9rIjIzdVPztlHcO9SQEJcJBY/tGB3EHovXgX2veM2fFpa88qe6KPP1rZCgxxwAlm1P
	 B3jH5+trDdH+Jmt1JdpW75QvvEtupG26rb5IDfQPQ9xk9+dnw8TRE5/cgluUbEhk4qt/r
	 658NF8J3TQXPR8tb00+I//6Kio5QPAPa3Oq09D3qQwVaul+SSxMbiOrnoptrGXZycEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797899171;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/3wD2JBUmCrFYRKmqtyokmBBVeCvuBPfhaZFG/Xv9a4=;
	b=cK0cRJsAxiMCbxyK+hi/0Z9rNg3C4eZspkUxs4XUOoe4CIBF/M0Tvf9HU2cFGeJKWA5q
	 vquGjkTY4L22TA542+lP4+IJ5byaBt86Bv9bi6+ykYo2QW6HGdROoZi1aaKHqvkggHTic
	 LMcLN45wRGScYEIkw8feLbTrTvts9zq2HfgAuadGFr430z72ZfGMRbjiBreSXDcg3glCs
	 s1miCIKa0lDs7U/ThMHu2CCnHllWD8dE0F2YTQfO55qVO3ZS3Ugb6/9NbF+PqWx+e3PfY
	 85xfESns6WuRQW21pylkvac8Uw+mb3fwl6xI1hF06p/gshRcaojjKGx6wpkVxH7D4Xw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jIHOE4wR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5984760A6F46;
	Tue, 22 Dec 2026 00:26:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jIHOE4wR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797899171;
	b=AUO7YJU/VVkKjA7N5B5hDbgqrEyQEaT2odzRyJNdWgT2XtE0Fa2G9K7V+TERXl64mbvf
	 oErS3weI5f8oZoZ1PPgnhS509JZD2Nph/6GmYqwn2JFRKe75OInGnxY6RTQRR6KyuQAL0
	 KpMP663qWllYAvYiKrqoMeO7Pri3IOr6TN/g2FFtWv93FTqVtzYjcC4LPnkPb0EPUlrGk
	 WMUd/O/uYa0a+QV09E8X7icHwqXOyMzh+nr5cgRh31jpWdgCAXc/ELVBD23uEZrZIlZFL
	 M0X6mtj4ARk0ae+VyAkufwBZ3LgHC/57KBjbYvdyfdudmt6bHVx8/2MNNCcZs7vslqQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797899171;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=/3wD2JBUmCrFYRKmqtyokmBBVeCvuBPfhaZFG/Xv9a4=;
	b=aOZDyDRHyywCxp0vuooGNOQvwXbgzIe7IFkegtYWyutX91ZjfnEaGij0p5Lk+mtuTppr
	 9YLgcWSRgeG/yIH+Nxbk3iW+zsCdfg8iHqCDM/IdxJ5Kwpof9kHx3I1kODkLuVTDPdLaG
	 CTX/y0QfgCyAiMpq2KndIMo1abi2wzcKwrAg0ANOfBTEwAQGSBvOm9kaoOMDRWBFZ+sU1
	 2NDnj9IsuxK+GH8nGWjq85uJCsPgWeom2JSukPDrkB0LP79wG7VxqROhjmLzAmrzLSwRC
	 uGm9u5nuS5YytAsu/s+sRYmzEK1Htmp6iNgYh2+O4PrXUYMsFK+cqfXVdKO89dhbQVA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ECFAF1F000DD;
	Tue, 22 Dec 2026 00:26:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797899171;
	bh=/3wD2JBUmCrFYRKmqtyokmBBVeCvuBPfhaZFG/Xv9a4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jIHOE4wRuqUPNIEdfcDfhPEU2sAVqSKlm78fWt99WiYP+8i17vRnmkKGQ1oND9wZo
	 RrFR24aTHobnkE5fxvc4qxQKqo5RSyC4f9UMci8AFnHN45hZbK1Av9ORxL/L1dIQ2N
	 Rt1ytHEtPU/Tkcpokd5ajmOK9VT+2+2PoM/3sK0K7Ppb3Oo18E9oRD4yOLr/aoEQIW
	 9sCYa7tEAAtaj4v5MUJB9It64pt5X/wgdjS6zwadvKG97p6haU/bf496D78hen+iKP
	 2qGQyNFG/6Nt5Yv49GB3ORbCUYEJBP41BSt7CKj3EoP99ahfT+E4r2/ozdQ+DSUEgo
	 6PLoAZoWwdzJg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3F426565A4;
	Tue, 22 Dec 2026 00:26:00 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 01:26:10 +0100
Subject: [PATCH v13 21/22] ntfs: zero the clusters fallocate() adds before
 the runlist shows them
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
Message-Id: <20261222-b4-ntfs-delalloc-fixes-v13-21-6c1c5ef47a43@proton.me>
References: <20261222-b4-ntfs-delalloc-fixes-v13-0-6c1c5ef47a43@proton.me>
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v13-0-6c1c5ef47a43@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Baolin Liu <liubaolin@kylinos.cn>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3307;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=ngKJy8vpO34OXMocFd8Gafi+9d6ro5gK1gZ+41TTyPw=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzNwxPlViZ9iN5j3XJUenVdivnVvRU7n5omn7T6ZJlsw
 H7+0I2ijlIWBjEuBlkxRZaO/zdCfEK+fVoWp9UHM4eVCWQIAxenAEyE5zUjw4vFHwtmGvku0+Ke
 Ea9+d6t5wNLzb5eImH+2SizaGn5K8AfDP4PGN9H2a15oesqtVp4rMfneWu5nyRtEtpR/4pTiOeL
 6lh0A
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_attr_fallocate() fills the holes below initialized_size with
ntfs_attr_map_cluster(). That puts the new clusters into the runlist,
and ntfs_attr_fallocate() zeroes them on disk only afterwards. When
ntfs_dio_zero_range() fails, fallocate() returns the error, but
the clusters stay mapped, so reads of the former hole return what
the clusters held before, data of deleted files.

Pass zero_new to ntfs_attr_map_cluster(), as write faults do. It zeroes
the clusters before it merges them into the runlist, and frees them when
the zeroing fails, so the range stays a hole. The zeroing now runs under
mrec_lock and the runlist lock, so fill a large hole in steps of at most
16 MiB, the limit writeback uses for one mapping.

Reproducer: fill the free space with a file of a marker pattern and
delete that file, punch a hole of 896 KiB into a 1 MiB file, and make
the device fail writes (dm-flakey) while fallocate() fills the hole.
fallocate() fails with EIO, and then all 917504 bytes of the hole read
as the marker with 4 KiB and 64 KiB clusters, and 506368 of them with
512-byte clusters. With this patch the range reads as zeroes.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Reported-by: Baolin Liu <liubaolin@kylinos.cn>
Closes: https://lore.kernel.org/all/ac9b6f2b-9edb-42d4-9a27-d22b2b65a44b@163.com/
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/attrib.c | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index dc258790fe0..26429b690ff 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -6316,6 +6316,7 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bo
 	s64 vcn_start, vcn_end, vcn_uninit, vcn, try_alloc_cnt;
 	s64 lcn, alloc_cnt;
 	s64 rl_lcn, rl_length, rl_vcn;
+	s64 zero_max = max_t(s64, 1, ntfs_bytes_to_cluster(vol, SZ_16M));
 	int err = 0;
 	struct runlist_element *rl;
 	bool balloc;
@@ -6394,7 +6395,9 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bo
 
 	/*
 	 * we have to allocate clusters for holes and delayed within initialized_size,
-	 * and zero out the clusters only for the holes.
+	 * and zero out the clusters only for the holes.  They are zeroed
+	 * before the runlist shows them, with the runlist locked, so a large
+	 * hole is filled in steps.
 	 */
 	vcn = vcn_start;
 	while (vcn < vcn_uninit) {
@@ -6426,22 +6429,13 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bo
 						NTFS_INODE_MUTEX_NORMAL);
 				down_write(&ni->runlist.lock);
 				err = ntfs_attr_map_cluster(ni, vcn, &lcn, &alloc_cnt,
-							    try_alloc_cnt, &balloc, false, false,
-							    false);
+							    min(try_alloc_cnt, zero_max),
+							    &balloc, false, false, true);
 				up_write(&ni->runlist.lock);
 				mutex_unlock(&base_ni->mrec_lock);
 				if (err)
 					goto out;
 
-				if (balloc) {
-					err = ntfs_dio_zero_range(VFS_I(ni),
-								  lcn << vol->cluster_size_bits,
-								  alloc_cnt <<
-								  vol->cluster_size_bits);
-					if (err)
-						goto out;
-				}
-
 				if (fatal_signal_pending(current))
 					goto signal_out;
 

-- 
2.56.1


