Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797899158;
	b=bguebTwf1XUN5k8Vy8+WEkFiMIxU1qbXN0WppIcQmpCXDtyLurGnLJ77VYSkCBt5Y8pm
	 ar/gTblSnN8K8BsbrQ+AOOqj8e4O7yp1kcEAXT+8g5T1YC+tdQfbYyHxlImwWLNVIL2lQ
	 Vgnj2NAHNf3LKjflE97DwRj5WgUBXVDIsFMduX9KqzH7XGmg8qelwZzijo+EOB4oE0szp
	 nvhwW/AmTsNqFLxEGq6cmkiPhUM4WBMWHXVwPGlFJk9qHmzWZ11BNHVydFeaBXZWUcM0F
	 mSqaBx2ohb3bugajx+L3FQbmUjsCuH1Mwb5cPqWJRnhX6qd7w7k3bOv5HVUk0XbBWFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797899158;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AjhhmFBNt2CsocJH0+xyakGEKLhHBD89u+5F3YJqXOs=;
	b=Zw4eFeDSo080uC9ABgsTTplwYiGmonCq/MWnQSYEddc0ZoJWP0Sq5KV9UnoWWvTU01TU
	 vFtaENBrI+SiDzUXiPXS3UqKC50u2/9vDhoZvuZsiKJsegk062WlIN/6dujGU9b52sXcH
	 +iUhnPEH7D8iQr/qYkBze3k/N9td5Oka/MVXCWz5Ms0x+n7A4A0hRM3eJs6UxXxK/6Vwz
	 +fd9ZP8M97CkwwoIoHFuAnol9PwPiSzpRLwVZ+VI4PVIXTtSD+V5/57uy+Cf6vwFGhwj1
	 S/FTrWgDAryeU9vRNKtEyx4EnyZbV5qB40yCDgIWrzdCaeypp1P7qsRRNYr0A4MFWHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cgci+2hE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A01606A69E;
	Tue, 22 Dec 2026 00:25:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cgci+2hE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797899157;
	b=obzLz4RgncnMLcUcz4GmPEZoQpq9Vs7Hm7qt18suiY8BO++QS0X/IBjUelipmRNKfQg7
	 hxFr9SjM8DNEHow6GMvE4zPe2SPFzyBHs9yorgn7rwt8jC43kl1ca4ed7QKmVMYUqketY
	 HAc0Kica/Sd74TVs0yzIcCR9xoO6gX9/3CRP+wPl8gLXZI+28RUxJYWv+fNpT9nYaVomy
	 g+L3QbtEAKxWoaFDJ/CIQH8xjdhHCXVf1cgpZ3hrTnHJUoh5CbbG99rGyNgeR68qP0q1/
	 lSktEWPzUzNmKwIU2+sd51xt95Sac3c1n2+zjocdwUL03xXZ9CYBdvTh61IQ+nkFFnw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797899157;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AjhhmFBNt2CsocJH0+xyakGEKLhHBD89u+5F3YJqXOs=;
	b=0ToriCvlBYl9bFsNsDj0twfFGChqkYRomlpteIzELtB5jhc58fwFH3tHMwKRrnUoXTCL
	 GolSlmDx8HaiwF12oA9teUZmP7SSCmijoUz1PvBhvt7PbAdpveScx9QZIZD1T4i8JlJ1g
	 V7laQkX+fd9mmX3eOq03+unOympulPfS4NNxQ7MUY2dolJPhRYbDmps+wzSG5YzZAb94J
	 7PyjsnqvxGzNW6lnHUKqkQzt6CVI/VuS1pHyq6NtuVbg8nXduZFrCbqsmH3zQREaguIH4
	 0MrNR5X1IsJ9MImVLsJJcUC24WLgHOXEnFtE++zWtVddwlwgw/rY+fTr5Cx4C44malg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 801061F000DD;
	Tue, 22 Dec 2026 00:25:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797899157;
	bh=AjhhmFBNt2CsocJH0+xyakGEKLhHBD89u+5F3YJqXOs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Cgci+2hEfRhocziZTFyygLtf77p1RfFFYBh7B6tbnAwC0u2LPfyOQXqF0T0eZ6AOa
	 TPs5hhf2LlYNTOLdFActtC6W0CcooetUzg4cRDbTeQRMKKo3czMiBN8R9Gw4YPhz5d
	 Rv0XL2wM/UxcerlRGrH2gAG29wr+1VUsVIV0pDh+llI+wGDWaxhUgFLR6lmnXi7Hbd
	 v0kXX29W6/Ymd5wrH5dbOF4W4FQOsu1weQwjb5QCXAMhXYMvGTEWO5B718qp70HZjE
	 l28TjulPO4p11oV33PRn02iEEl4marKfCqOaiwsGipHYBGFJHm9HXEgt0uCMBrUBWF
	 NuETDDUCj0PmQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1191156562;
	Tue, 22 Dec 2026 00:25:56 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 01:25:52 +0100
Subject: [PATCH v13 03/22] ntfs: release delalloc reservations cut off by
 truncate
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
Message-Id: <20261222-b4-ntfs-delalloc-fixes-v13-3-6c1c5ef47a43@proton.me>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3453;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=uPoMw53wVosap0q9DrO0N+M3HBLeEuQ5fw5ftU5lFbc=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzNw/0z/09bY9+8xVs961b5o3/VX+/vKJjwYC6TztXb1
 UbCb3987yhlYRDjYpAVU2Tp+H8jxCfk26dlcVp9MHNYmUCGMHBxCsBEdpxjZDg36Qdjzx7+Q/oT
 12/lW83w1/ty0Dv+6S0fb9UaXZJ9Ovcdw3+3Ap4nD9ua/RSPdR1gtZk3I8uSb+3yzau/P1suPq9
 twW52AA==
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

A buffered write into a hole turns the hole into an LCN_DELALLOC run and
reserves its clusters in vol->dirty_clusters
(ntfs_write_simple_iomap_begin_non_resident()). Writeback hands
the reservation back when ntfs_cluster_alloc() allocates the run.

A truncate that cuts off delalloc runs before writeback drops their
dirty folios, frees the clusters of the attribute with
ntfs_cluster_free(), which skips everything that is not a real cluster,
and removes the runs with ntfs_rl_truncate_nolock(). Nothing gives
the reservation back, so the free space reported by statfs() and used
by ntfs_available_clusters_count() shrinks by that many clusters until
the volume is unmounted. $Bitmap is not affected.

Workloads that rewrite files (open(O_TRUNC) + write) or truncate freshly
written data lose free space quickly: a test that writes, truncates and
punches holes in six 400 KiB files on a 128 MiB volume sees statfs()
free space drop from 79 MB to zero in 80 seconds, after which writes
fail with ENOSPC or come back short. A 1 MiB buffered write followed
by ftruncate(fd, 0) and sync leaves 256 (4 KiB) clusters reserved.

Release the reservation of the delalloc runs that the shrink cuts off,
before the runlist is truncated.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/attrib.c | 33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 6ab27cc1dc7..61614689d90 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -4453,6 +4453,37 @@ static int ntfs_attr_make_resident(struct ntfs_inode *ni, struct ntfs_attr_searc
 	return 0;
 }
 
+/*
+ * ntfs_release_delalloc_from - give back the reservation of delalloc runs
+ * @ni:		non-resident ntfs attribute whose runlist is about to be truncated
+ * @start_vcn:	first vcn that is cut off
+ *
+ * Delayed allocation reserves vol->dirty_clusters for every LCN_DELALLOC
+ * cluster when the buffered write is done and only gives it back when
+ * writeback allocates the clusters.  Runs cut off by a truncate never reach
+ * writeback (their dirty folios are dropped from the page cache), so their
+ * reservation has to be released here or it is lost until unmount.
+ *
+ * The runlist must be mapped completely and locked for writing.
+ */
+static void ntfs_release_delalloc_from(struct ntfs_inode *ni, s64 start_vcn)
+{
+	struct runlist_element *rl = ni->runlist.rl;
+	s64 nr = 0;
+
+	lockdep_assert_held_write(&ni->runlist.lock);
+
+	for (; rl && rl->length; rl++) {
+		if (rl->lcn != LCN_DELALLOC || rl->vcn + rl->length <= start_vcn)
+			continue;
+		nr += rl->vcn + rl->length - max(rl->vcn, start_vcn);
+	}
+	if (!nr)
+		return;
+	ntfs_release_dirty_clusters(ni->vol, nr);
+	ni->i_dealloc_clusters -= min_t(s64, nr, ni->i_dealloc_clusters);
+}
+
 /*
  * ntfs_non_resident_attr_shrink - shrink a non-resident, open ntfs attribute
  * @ni:		non-resident ntfs attribute to shrink
@@ -4602,6 +4633,8 @@ static int ntfs_non_resident_attr_shrink(struct ntfs_inode *ni,
 		}
 		ntfs_attr_put_search_ctx(ctx);
 
+		ntfs_release_delalloc_from(ni, first_free_vcn);
+
 		/* Truncate the runlist itself. */
 		if (ntfs_rl_truncate_nolock(vol, &ni->runlist, first_free_vcn)) {
 			/*

-- 
2.56.1


