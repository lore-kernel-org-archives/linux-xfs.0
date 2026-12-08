Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796756529;
	b=ji9z2mQ/N+2s972EXzPwXSXDLFP9kx4THdD4Wz3RkSQLKzvQw+jXs/t+aAG1S1fyWPB0
	 7Q67lF30OS2gvFt4nlvtr2X3kw4IyBFzBGvbyDLnkHhNSnhJeWeD4AzP8NZfdw5raWEUv
	 vwrKFO6CqFS/RCSZdYfnoO4ZPHBd7xyajEmQuiCyqv53HAtj5cqtl+onFAV1m+V9PM6Dj
	 hdSOBxh72vjjGu1Wvps2D9pq76cu0phZMstg6gyvgyML5ui7bvoWnoqvklLfxY+g/emxD
	 m6GoqiY4zG0m2l9Xu2sMZoyaRnRgpKjyleO6704gwfVV2e5EEA6OAcoG0VjnwWZfDjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756529;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Eh61wLrksXa6pJN+X6EkH6kiN/Kv3OoNBvaOnPJrSec=;
	b=YyF2H2JbOuuGmIEA8Nhsgi2dMZvrs/oXmilFAuJGSqY1VLNeZMl+ud2Lb6aAvTdu/WGM
	 cCSY5a74eqEJqpjIwS/DwftNnO7YsM3mEfW8H7AEZE4y/QJ28CE18rsCG8oMdZf3EjBLQ
	 647SpimyT5Kz3Fp362ErKabxoqdlnSmBLwXbKUnmMCM9ARH/wbQoGc7Ijtlcr9mXmu00P
	 InylO7q/1Zlt51HrZjXMj1NMGstyjnMOHk6xJ/JW5cERj7pJHPAuwmJroZ1yGG4+alvAL
	 QuyWCJaIPHS96+nG/Qj54ucEbEdTDnse7P6OowuIB1i4Dc8rKURPNM5PcfDN8myMJtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QHh9006J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70130606A33E;
	Tue,  8 Dec 2026 19:02:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QHh9006J
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796756529;
	b=hMkI8R8DeQsAZu7OoMWgE+BdHTK4aJej792B6vUvCkiWN+3+zlRO83tg/Zu29qJLycJU
	 Jjf6GbqU4Fq0+3laoy6CRS81yZYZKGhNRgMt00//HyUnsLdrm8s1JXjXqsweTXHnXBNP8
	 NUIbFobp+NSaPV3WjSucEKUsrWl7sxHgJ1cUeDUd/V3eUhfMw9+9JcyuTg+jB8o4CMJnx
	 brbwrq9ddrqoKt2X7IeGoPgvyJGRq3OEVZXDWBeWYr9guprvGPMUmbwJNiDQC/zigijGj
	 SkZUNnFRxvtgL4uYs/n/R1z9VdhAVd5dmmOxh5ZchH56spc+K9ICzr5/+0awR34HUUg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796756529;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Eh61wLrksXa6pJN+X6EkH6kiN/Kv3OoNBvaOnPJrSec=;
	b=KCDXmQ3OiK4jZNrhFF1O+cjjsmmQKg/Yi4LWGkJFmiqu63vz4AQRryxK8bv4Moiap0fF
	 e8/nSW3zAUr8LvSxQQkOwttxZsLvphmehxh0GtRSQiVxG7DyMD8ucPeF58ANT8zfvM+0N
	 JefSVZbav3563kGU6pVW7DYr+ptM8PBrUr7glpSJHqjgKfxHBb0+vdDQTVjqfcfsje8UM
	 hGaFROAT6CBNd4CehrDG22KjUZ+fjiQz2MfMXrA+vyPOZq5eiPu8A7uH7igGFmRHKHGP6
	 3NDgt0uJ6J4odPjtfj+WgbWkH/vrHqn+TLmfETY43gyXlEmZeLkrBgxkWWj+jSISa3A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 39AA01F00A06;
	Tue,  8 Dec 2026 19:02:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756529;
	bh=Eh61wLrksXa6pJN+X6EkH6kiN/Kv3OoNBvaOnPJrSec=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QHh9006Jw1tefMFqAC2vULwskDXwM/Jzt5JSf1HYT6ckCgxfGgDJr6eiRTpOKlXUp
	 TFmmRuFvYJMDsweTjNWi3coou7gv0fxa2CpO1oeslt+MPoJ1wCNqtuSUxzF/wLT7kF
	 jXSOIdowniH0wxDgTV1II3NTEKtuOmG58CCnCnfNAPyz74KTyl/AJPXItPyYz97SaA
	 HrL+CIeMD/MQPcqEDh8WX+ppJhbG8RQPdizK0dKrLOrvxGBVJimR6uj4Dah9WUy0Rn
	 VefGC74qPZ2YuCWmbzWhdbBrn5t0XuoR488+IF/xliNkXjyUMdDg0yCWfKbcW5nBuE
	 lH5Z5BckM5E5Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B8973514BF;
	Tue,  8 Dec 2026 19:02:07 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 08 Dec 2026 20:02:05 +0100
Subject: [PATCH v7 03/17] ntfs: release delalloc reservations cut off by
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
Message-Id: <20261208-b4-ntfs-delalloc-fixes-v7-3-10746df5a0fa@proton.me>
References: <20261208-b4-ntfs-delalloc-fixes-v7-0-10746df5a0fa@proton.me>
In-Reply-To: <20261208-b4-ntfs-delalloc-fixes-v7-0-10746df5a0fa@proton.me>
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
 bh=og7/f28KEYbBvrVE/zxwPGsYGOdCOksPA6dKHyszzrw=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyJEO0m+QuPV840TGn46fBf9l/o9Z1xdvs3LRXIzwqd5
 stxScS4o5SFQYyLQVZMkaXj/40Qn5Bvn5bFafXBzGFlAhnCwMUpABOpS2NkeOr+a79G16/Lf66s
 WLRoSdj2Izvfl7soPeJXjynzZznoPYvhf8IajrnThHu2rrh17nvmVpmbd80MruZdSVK3sBFZoTM
 hlRUA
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


