Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797957633;
	b=sHTCHB8iDAWa6SUhquWgz35y3sjTunxOI9AUgS1p7OduH1hy7Sy/i9MYWOBQgGUj4m4/
	 OZHC9xg0BDWegQrOC6J9fe5zGjrkv++FNTLZj9QyDoqmWIyLSlkZvAZ1RgXnOmd0b4Rs9
	 H02mV/74o3nMyXq3U37c1tIGVkdWIGfLb+O3v9nQupdUZqbxgiHFzbytYk5YsOu42k0kg
	 yIC9COF5vlNhlxmsK5PhsK9YYi/1aWRKb80u8Sc4ATgxcxDUtyZqS/Lkbt8CLlagGR0aE
	 CrLYWXXsgTKpodMQ4uDZBNpo/p/a49rvZhvBpRQmDYEWsxyuCXjBPGpI4WK5MXpruYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957633;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AjhhmFBNt2CsocJH0+xyakGEKLhHBD89u+5F3YJqXOs=;
	b=wPqAe2G/xOfy96HRtcTKq2REN56aF88ckxRcfC4iMYiVtX86rlvkePGTvL8ZjGY/a7xy
	 M2O+DEuIIGXwD6+EXyBTjVmZLygry/RQBbEXTwoUyZO31r7DhILEGYECW8o+gUW76snkO
	 PyVnVdh/j/NouyXOZuUqZTLytIY05OdwJuYvCDsrOUfMmz3jJHrvbrSoBZip2ZTZJUi5v
	 b5iu+oU8v5U16hjtizW126TJzTMBOEDRNrHYnZMnAC6+QtKQrd7DjeI0hlYHbAwp+r6Dv
	 BF/0HVtXJpKrTq1Lr7rsFL0DoAjpP3du8AYQPYPPkUCeuyBlahgunW3nEVkMufnjNrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NDrPK5be;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F9D8606A699;
	Tue, 22 Dec 2026 16:40:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NDrPK5be
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797957633;
	b=Oyr9W+ACzlw3Lps2gDPsx7XzcnQYg+4lZckYgaxd3XpXEkdP7WnGVpidEbf60aAhSYYz
	 B5yFVdiNJjhigFOV3jzZ8a2hCuBWJrHAsGTcoAy1Rpnx3P0ZWF8k4lqkoy5fNK3josO7N
	 Vtrs2/UVm42hyjXzH9LFe2xaaIrPqQOW05j8CeawMtGQ6TiXMZXSArAYk/UFmYvAmSK8e
	 EPtz4PDy7YOeKjHVHl9zn/UMeBqGBUvtBXU5xCNgdXkcbgQ/bAG+g+DkeYrXEYudX0h0E
	 QtC3ImH4hpWMCeNc4UE9ds6R6xoPUlg7+HvdzwQWUygImQ2vdWSxCZqxcJcIQisaUCw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797957633;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AjhhmFBNt2CsocJH0+xyakGEKLhHBD89u+5F3YJqXOs=;
	b=e/Mq6XV3VIke5Uz3RfGxIgvUwV1N6N1GWDljmixMxv/LIE2x+U4R+gzQue3LG9/pkjaD
	 DrPJehSdmy5bzPL+lCsjze46EEkghU3oo3FdYINoRSlJZlXgs0rSkXmqz4BdjRZ/pKShC
	 0JqBhGQIrAWA9bDz2MJRAS/b++TGuyJeN8VjZryQgyg1Xz9Xhl9eWwS8VDUb4XKDWvpk8
	 86VR/261DOhDhhpJSvRhQCrNwvUZLZnFLIwefdGOy2x3kolditQPS3quwdwoSMFBz2cfQ
	 +7ItuiMh/sEchV9VzfWhhzDC3Won86RMHNIZS3adLz3Y9sbkfl6j1mG6OZFYfS3iLXw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6C9161F000E7;
	Tue, 22 Dec 2026 16:40:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797957633;
	bh=AjhhmFBNt2CsocJH0+xyakGEKLhHBD89u+5F3YJqXOs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NDrPK5beguADGgEBV0xGZFgOiX4VaI5mMwTeUO5RtCr3aUlxjXeGi3nshVHVP7ZXa
	 mMrw3LqRivKl7tcLueZmRXGgbN0i5QpGBkr4DQy5uPCNVt0H+2XOaWW3Qj9pBynwmv
	 up3hsSU9PmqoykGIlS5Y5Uhf5tRjJHIXeqLF6PNkv0Gtxp0CKcqG/Sh1QtkFJ7pyvW
	 +uAu8AoSAmSZU5uj2v2w1cPYHiXXVKQyC+GhEe7dyE+K/sU6lVtJtEfJ6LEyxYKc/C
	 ljcBhD2msq0D4xOBZALoDfaEZM475kG7nq7slmvsJ/S1u2PwNV2bb4etqADJsZGHfk
	 X/0R1gOSP2StA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E8B8656944;
	Tue, 22 Dec 2026 16:40:31 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 17:40:29 +0100
Subject: [PATCH v14 04/23] ntfs: release delalloc reservations cut off by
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
Message-Id: <20261222-b4-ntfs-delalloc-fixes-v14-4-bd44bfa84fa7@proton.me>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3453;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=uPoMw53wVosap0q9DrO0N+M3HBLeEuQ5fw5ftU5lFbc=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyt5b9uzZPw7uHnf5s8mXHnpPxeSaZlRhclle3vL3Ypl
 pjR9Wp5RykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTACaSXMrIcPNS05xTxQten7ac
 dW9hwkTT+dyNHfc8BUo+OO4zMolbtYDhn/7UU+/SLvQqm1ccm+e8ttWg6Xlbibm3rJP7karFQSu
 iGQA=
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


