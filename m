Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796692961;
	b=yMdYe/2N4IqodFcnHGmnhK1qghG7HvPM9stEHZOVONAew5JWNdxqRQVi8Xcxtx9583P6
	 gL4c4Pa9xT1cgpjTCK2osbMZKv8pVazLTKwIImyJojGhtYvO8GGN9L6poTrHPsCAvk9FJ
	 CaB065u8Yz08EkuKiOWc5S8hATid6WSxkMJnpe2A/fMNWm04YmEXVTk7i4pRkahzrNxiV
	 2gsRerFlXIc0XZnjrFr9yutSZCTfZRm6yTxgrXb7/13ZzEWNulzoQYbfl1gutBmZvXgEM
	 oo3N6b8uP2OW9MuuujbgWQULSu21fDWuc6Si3bWKw50BZc3Srgr2V4dtuJEMFqQSbRg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692961;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZHUw4HxZCAH2mhEQcswaWQVF6GzrqUTC4hgb/1RYRfY=;
	b=fYyvyrFmHyHd5/I70Vg8sZEhu+QsVreG3whe6Nj+CpxMday6dl8/J6bweOBzTS44NC0x
	 ckiuHZ2Fj0hA3ttu/2oxzDW32NK4+rgQ6tg86qeC0K4T9oX9/m60v7FGkoO6M1TTX6vo5
	 HpkCMkRzp5Q3dZA4pacbkQC7Cz+mjvCPBLQS/XdUGng2AvKRV2uM7PVHqzlqEXPsYkN4A
	 /VxpEtUePwZ96Lc0W5eE5TO9TXgZA/vKAL4vSxae7jmi1I6ZTnXJpLzy7A4+rwZ1alVqB
	 jKRsjLvPApE/GZrhy9Yw5+FEGYUhbOnm9Eng8dp2Oj2TJ4ZAIz4CvDrY5SCI/0RXm6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FwC4EpOW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A412606A330;
	Tue,  8 Dec 2026 01:22:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FwC4EpOW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796692961;
	b=xpPBziqKatZPTO7rW8RUr4+CUToh+oL+OSrU0oqshKVmBPQ9K0kCMHF1TJTwx9KWsvJF
	 +PoExsDNozwBjsFfrY5QFUXEH1lqU5LAK0HpfS6ZJVN8G7mZP+YBYXZPMXsVVMfHX1hMI
	 toWsbIWi12pL3B9vRGIfJPsQGNRfL0yL8WXsoFMtH3ADrowy0/ibeDsJCVWkQXWzv1bnh
	 OUrok8VBbnIcAv0Sz5Q9erNpMiAMLttTDsfggVUnMqAeslBscWxoQ8aznObqOzNFXnF9K
	 5adfo9DAmduwH9pv88fB1AK4wy+eO51iD1eCfI4pXE7GGTaQt3wIJnA6e2KRG752Rhg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796692961;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZHUw4HxZCAH2mhEQcswaWQVF6GzrqUTC4hgb/1RYRfY=;
	b=Qc1JfK6hJaBIHttBhBuSVFpiqoMODkTd20TW8/e+0zjscDfdEg43wDJ67FqIEev8FRtR
	 1Zp9fK82NPhgpcaEBF3xMRp7hGFB56rMMVupLL/TXboemBXmj0GqLd6Rue2RDLHQsWi+p
	 9AMJSnRFzq3x5L99QuyvIPVEK76AFPLLkOJlDl7y0W6pD6CXglccwv4vCfUVH/Okj5DgG
	 rG9hFdT5dLjM6nuyFw5xo32j84mElPxRqc+dkmuaVfu9yxA6blM4tSvOSMzUsVFs6nl4d
	 ryVas7AtSNREiAZklKYJ9nOCCCLKjIKuZ32jsFrkST6R9z3zwbtDj14JC3Vu//idWrA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2129B1F00A06;
	Tue,  8 Dec 2026 01:22:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796692961;
	bh=ZHUw4HxZCAH2mhEQcswaWQVF6GzrqUTC4hgb/1RYRfY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FwC4EpOW+92ETi4xUduNpxnE77w2BZ9sf0FxY4qP5aGGywPtifFbsTeLWItzuoH3d
	 8JMnICKPrPQyI3qTiyp3z/wZfZ4iVIiX1OSKRbSg8jZ6cDRJFuVx2VjDkZf0bJcJhU
	 aA//2UzN64vXB3ifor92k1v98ZIOrcWrRRewOt23aU37B4A9+WyMSyvETPwaMCPFqE
	 gltWUBwbomOmIz2r2/ad6nYtcdzIuSjKk9xQgS4zho8gfwVunThmNBBXVMOhl3HNmo
	 dIdaLVp0bpDoU3ICmBVqKeBuD+vv1A9clbSQ6LRIEg4S30ApXD5UO+i0vuA6YCx/ki
	 URD1WVEop7UyQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A299D51018;
	Tue,  8 Dec 2026 01:22:39 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 08 Dec 2026 02:22:37 +0100
Subject: [PATCH v6 03/16] ntfs: release delalloc reservations cut off by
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
Message-Id: <20261208-b4-ntfs-delalloc-fixes-v6-3-90dd30989711@proton.me>
References: <20261208-b4-ntfs-delalloc-fixes-v6-0-90dd30989711@proton.me>
In-Reply-To: <20261208-b4-ntfs-delalloc-fixes-v6-0-90dd30989711@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Baolin Liu <liubaolin@kylinos.cn>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3457;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=xsDjC0JUbNvTCUdo+HxDs0yEOrr3835PmH4gBxFzS9g=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzx6NvaJZc82AOOZ3uH63/vOxMmtWF7xaeJDSrFD7l1K
 lVmXLjbUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgIlY6TIyTDI4smEFQ+QxLoWr
 fy7c+e8tKnHJcv6Vh4KHnj379PXnrS8Mf0WWy/EcXsRolvTwaLKWkYbdraLcAJ39D/Pdzc0/XVw
 6gxMA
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
(ntfs_write_simple_iomap_begin_non_resident()).  Writeback hands the
reservation back when ntfs_cluster_alloc() allocates the run.

A truncate that cuts off delalloc runs before writeback drops their
dirty folios, frees the clusters of the attribute with
ntfs_cluster_free(), which skips everything that is not a real cluster,
and removes the runs with ntfs_rl_truncate_nolock().  Nothing gives the
reservation back, so the free space reported by statfs() and used by
ntfs_available_clusters_count() shrinks by that many clusters until the
volume is unmounted.  $Bitmap is not affected.

Workloads that rewrite files (open(O_TRUNC) + write) or truncate freshly
written data lose free space quickly: a test that writes, truncates and
punches holes in six 400 KiB files on a 128 MiB volume sees statfs()
free space drop from 79 MB to zero in 80 seconds, after which writes
fail with ENOSPC or come back short.  A 1 MiB buffered write followed by
ftruncate(fd, 0) and sync leaves 256 (4 KiB) clusters reserved.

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
index c192333be83..3f19fd2ec76 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -4420,6 +4420,37 @@ static int ntfs_attr_make_resident(struct ntfs_inode *ni, struct ntfs_attr_searc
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
@@ -4516,6 +4547,8 @@ static int ntfs_non_resident_attr_shrink(struct ntfs_inode *ni,
 		}
 		ntfs_attr_put_search_ctx(ctx);
 
+		ntfs_release_delalloc_from(ni, first_free_vcn);
+
 		/* Truncate the runlist itself. */
 		if (ntfs_rl_truncate_nolock(vol, &ni->runlist, first_free_vcn)) {
 			/*

-- 
2.56.1


