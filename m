Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797957642;
	b=VyiSu/abxOhABMsbvyFVFcxKRPJRYV9V+x6YFHVdayv/JmKDjPi1lSPHSIwtbfwVQGjy
	 CEAIkWYGptWcqDcPj7VY4i301RdEDfX9Irb+NtcSL8OtJJJWnypi7XRWs+sTj5rlMkUfl
	 rWgfdAmbPnqLUOVTncGBiL6/trgLmnuCmPl3UEgHXzXo5LHy/YatIx87brz0QZJLNJk/8
	 1iZ3vDNl2/L4wBVrJCBXRdkz9bcBJZNYA1FsWMHvlZkPeX6Ig0IrfKpTamHbEBdiK2fJ3
	 bdMnc7vBGRK5UErjNqdTCUYlWcTSRvDLIcPmeWniBC0GVnog/YDoNFDIhvY6xaLL6Ow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957642;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aeaHHu9/BHt5SypGKeRqSoZfi7obgbdxutNdbVhtCb8=;
	b=egKHZDgzjnU8/cy2BMuMzGObaCjcrDGMa86sgGHxewg6qvjyqq+LXLaAs/8dTIGYnt2s
	 HlLP4pUWeRYLCnotnUjJRkz0zUmovFWXL/VORCQOYvI3qx53xtx0sbEiF/6XhpKX9vbfq
	 HaDSrOakrtWNXf6FpCeTQfkKYUu5sW+9+KusFeX2CDUY/jFhBNwOvdu7uwDhCkwIRezab
	 Swp31Q5TXWMm4W4Nyj8rC6QrfT/3QKqjKSgEbO4Q9GfnJMkM5xYW+nnR3Lb1I26uuvYa3
	 b5M0+fTHlfI0LjPkI8QSX1d0o71br6SFfnyqRMrW73oddIprIPAScdotOPH0j7stzzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DYfOvyFk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19528606A6BE;
	Tue, 22 Dec 2026 16:40:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DYfOvyFk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797957642;
	b=UIFZ9rZ3ycOVlVgXraYP3ZUYRzalo6WOynDYkNco1klduw/cxNPMjTCtw3C/2uC1sIAH
	 BfCEI27CPwCNIL+zvnkXjuoqqWmLlM+FBkJdTZU711dqGib4N5rX0PxaxvusNFnGUIscU
	 LHtBIrvqruTe0IKBuDbB2Y4NVdkCPGTip79Jm9r0uQGUmlrBFvwGujVXZk6qS+00dkpj1
	 CqJsy+WcYNODb+Xy5swh9qvnQTg6lgk3NXNnDJ4Jwr3iKNo7vF6+xnYV2yyrpF9nSbv2W
	 EqiXFGjBgNWh/+0/XtMFHX03MfAFJ7BGGF/hJWV0VRehVabZCRf4hGaVePjiFdvKuAg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797957642;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=aeaHHu9/BHt5SypGKeRqSoZfi7obgbdxutNdbVhtCb8=;
	b=PE4KwNYEvMWlk0iyeFmfpzEXJzBpgUkN6NZD13N8+oxBuajPHHHHQ2MG/e46tfkwUKc8
	 sNK76ZXB7y1th0KqSh0scBlexx3sH70fZZ4S4n05QR5DN9JcRX/BlEDhhe0LLx8+KQPY6
	 yxtBBhDHSZ+kLz30JjZnqRa3i3qOWyiGE7k61D6sBaf01c1eOlSG5TfPE0SfZS0WmTtIl
	 mI6CnmcXe+tbLiPPqiHckk88heziezJ4+ejJBb42HBHseWssdnYszP2EXi7Shx0Un5C0W
	 /LpZgeJf7dSLu+QNVru3m57NbV7On5hBCP9qe85wHnZqFDdeIPKxnhV+KcMWMlrKxjg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D4BED1F01551;
	Tue, 22 Dec 2026 16:40:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957641;
	bh=aeaHHu9/BHt5SypGKeRqSoZfi7obgbdxutNdbVhtCb8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DYfOvyFkDCG8KyBt6mGbOXVMnJKIZnrrbneqKJO+OiEeO9Vs49tCuanzFIWP5Popt
	 t9f64hHHfFKQ2XyziLEoZj87yh9pjHLslJsHiW/VuWgRMwLI/5nIDqjU74eGdvjB1h
	 CFlNaNvJV2URBWmVksjOGVpO7Smqgi1e+Zx0mriX/aC6M+foS0JOlDxc+jnrWakD0u
	 +IgHbFe5wOJSwumLP/QVwARJDFNEhuzvnMNZoP1JZfXrTvZGKVllRAL3PxUZZH3Hl0
	 Q3aStOOxxUXyECD5lD6tBjzRREa36P6imCv8r5s5UWSKNVDJZlHubXCbbkpeEtMojJ
	 VQM6IM4pIM9yQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5D20756984;
	Tue, 22 Dec 2026 16:40:36 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 17:40:47 +0100
Subject: [PATCH v14 22/23] ntfs: zero the clusters fallocate() adds before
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
Message-Id: <20261222-b4-ntfs-delalloc-fixes-v14-22-bd44bfa84fa7@proton.me>
References: <20261222-b4-ntfs-delalloc-fixes-v14-0-bd44bfa84fa7@proton.me>
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v14-0-bd44bfa84fa7@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Baolin Liu <liubaolin@kylinos.cn>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4395;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=jvEdPjVJMWRlO+D4WslKs7kXtsWaxc9zj7+nPahF38Q=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyt5X+Z1h9IFvyWLuKluGJRfkfw6tXaf/5L8r7P3Fmrt
 GWX+5emjlIWBjEuBlkxRZaO/zdCfEK+fVoWp9UHM4eVCWQIAxenAEwksZbhv9d7B8EPv3eFbNkR
 x914QND+0aXkk1WP6mUW1Oxc9/q1phEjw66oPvuNQsqCZ2ffyDVSmLk4LNzqVtu5NxsbFvhrLNy
 8kh0A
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

Filling a hole in steps gives an error or a signal more places to stop
between two of them. For a named stream, nothing then wrote the clusters
of the finished steps to the mapping pairs, as writing the inode does
not do that for a stream. Update them at every step, like a buffered
write does.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Reported-by: Baolin Liu <liubaolin@kylinos.cn>
Closes: https://lore.kernel.org/all/ac9b6f2b-9edb-42d4-9a27-d22b2b65a44b@163.com/
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/attrib.c | 26 +++++++++++---------------
 1 file changed, 11 insertions(+), 15 deletions(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 91e9960e48e..74780140358 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -6329,6 +6329,7 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bo
 	s64 vcn_start, vcn_end, vcn_uninit, vcn, try_alloc_cnt;
 	s64 lcn, alloc_cnt;
 	s64 rl_lcn, rl_length, rl_vcn;
+	s64 zero_max = max_t(s64, 1, ntfs_bytes_to_cluster(vol, SZ_16M));
 	int err = 0;
 	struct runlist_element *rl;
 	bool balloc;
@@ -6406,8 +6407,11 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bo
 	vcn_uninit = min_t(s64, vcn_uninit, vcn_end);
 
 	/*
-	 * we have to allocate clusters for holes and delayed within initialized_size,
-	 * and zero out the clusters only for the holes.
+	 * Allocate clusters for the holes within initialized_size and zero
+	 * them.  They are zeroed before the runlist shows them, with the
+	 * runlist locked, so a large hole is filled in steps.  Delalloc runs
+	 * keep their reservation.  Writing the inode does not update the
+	 * mapping pairs of a named stream, so do that here at every step.
 	 */
 	vcn = vcn_start;
 	while (vcn < vcn_uninit) {
@@ -6439,22 +6443,14 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bo
 						NTFS_INODE_MUTEX_NORMAL);
 				down_write(&ni->runlist.lock);
 				err = ntfs_attr_map_cluster(ni, vcn, &lcn, &alloc_cnt,
-							    try_alloc_cnt, &balloc, false, false,
-							    false);
+							    min(try_alloc_cnt, zero_max),
+							    &balloc, NInoAttr(ni),
+							    false, true);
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
 
@@ -6473,8 +6469,8 @@ int ntfs_attr_fallocate(struct ntfs_inode *ni, loff_t start, loff_t byte_len, bo
 		mutex_lock_nested(&base_ni->mrec_lock, NTFS_INODE_MUTEX_NORMAL);
 		down_write(&ni->runlist.lock);
 		err = ntfs_attr_map_cluster(ni, vcn, &lcn, &alloc_cnt,
-					    try_alloc_cnt, &balloc, false, false,
-					    false);
+					    try_alloc_cnt, &balloc, NInoAttr(ni),
+					    false, false);
 		up_write(&ni->runlist.lock);
 		mutex_unlock(&base_ni->mrec_lock);
 		if (err || fatal_signal_pending(current))

-- 
2.56.1


