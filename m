Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297195;
	b=MYglxzrGCIaNxzvZwqMr8LZ0XmIlb0LKFbulR4UFGWhcQZeHIEW6aTKolw7vCwTTVpxF
	 6fjfVQY1/jgT9TMBHM7ZH5MfusNiTxuCZ8+hKf5v9W6Jjv/5oDfz5HLfMo25mHutmp815
	 dbkmo5lJ6pEjfIrsgyXlbecZ8jRwaCf6g7K7RmhM3mUcxKR+u41JayaNArqBFmhn5XH4e
	 ps5H3Ez10BlMwsvoLOoIfy8Ng46gJaBqM7Fd346+860OeRnMwYFy0WEhYQWzcuYrCrbAz
	 /2N9UDYxPBLSQpDyYDVXx9bA2CkEn20y0+mhTJvfnf6rf3Vumyi/WIwDK6AKxiACHzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297195;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xKXAZnueyfgsaBNluDZu+634zbOAsGyaIcNGpB2HLtU=;
	b=biSsbsfFUd2INSTVQCl0krfK4mZROgoGS5cQS32RJXdAQBE4THOetkiBI+R9k34hKVk+
	 BaFPk3IIoCDd3A9IVpKF1E1ZgB1KBQkBPlg+wvjXQO5sRlz/jbqH4YfZrW3pXruJKrjf8
	 k3UboBeoJNqgSqMGK+qx7biDkjzooIrxro7eUUWvb3/ptbEaxImyUzXDjyExx1qAzW32d
	 TKVzALIbkXC6L2o5c6YCra6Wh2VjEIT5ccRFFZKUd3+BsQUb05qAQcwSOmMdbL1wSb+u+
	 nhId5gVYHnbNTqKmrDYfNXb4ZnpvJGPX0+SmajB6m49/Ykv8epcWhaqhO2LEYKVn2AQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Un4yKMgn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C7E606A332;
	Tue, 15 Dec 2026 01:13:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Un4yKMgn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797297195;
	b=h9Rv6pgKz3aPQWswG0wccCKwMOY5Vy5Cz9YmUie3Pu0Mn4z6HJverMMywBFqVX9iHsSJ
	 JzisKvGjNmp2+B0osVUa4oSegfwC5Avzvg9LJAitgCJZ/ghPl0eu7qi0/r438RhSGZftZ
	 L9kTN7WKLvf5WH+bPPnIKlyjBoanou+u/g5KhlCzEPlhuJ1iYxU7yKNJ5pFSJT4eDKyta
	 99ONEUC4zYpAbDZ6dueheHX2DeuJP3bRIEMGqWV6o0h93prnTdWasU9UQKtbcen6TtxXQ
	 5jNLtCZEkztKCaZ8fUdSQha08YOr5Le/a9angq4eoGhDgEmeih8cpdDOn/MC85V2Bog==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797297195;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xKXAZnueyfgsaBNluDZu+634zbOAsGyaIcNGpB2HLtU=;
	b=KmhkLpCBRgB34uvd6+VNDAnhjzXq41Sth7uapjHs8eXxICmtJ6cOGJO7zpP8m1WH61hN
	 jcXg2hhpCI26zoADoh0/F4jje9m5c453pDFWw9unk5qT8E15eG022DTlJXCjL8X7qN7u/
	 J7b8KMpAeN4olVf/kgKKasBjbgWGp+zmgjbnC/nFCnL2E64/GWHAgKLXRZT3vvoe6oosW
	 ZBcA8nypJMpoD0HmLAHWTzsaspHtiZLchGVpGnveSnz6YPn/iZb+kt/CpJGn2Ya/YsQe/
	 Zj43PsgMCiN9UpAgz4XcCjs7olNFldrkjorPlMnxTRB+81U7ZTZRPpwJyFzWyq3L5rQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0D6FF1F01567;
	Tue, 15 Dec 2026 01:13:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797297195;
	bh=xKXAZnueyfgsaBNluDZu+634zbOAsGyaIcNGpB2HLtU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Un4yKMgnig3TQwzKGAvHus5bpyM3NEfQCN/ErK3VL1WpbIdyCRKX6pv78OQXChYzD
	 10XPAOtOcZGsSVubka1rmPOeqCtPytGZkeiq/m0ekSbo+kgQUzfXRg6wS8Vca5JC/8
	 fS0pgSAV+FPwecOWf/Uhiu0z+eGJKMbhLhJ1oMCZCK87Djy14yszLZKs0jHVqwGcDZ
	 c9F9+yBj+UpfElI7oWHi4DiRRhhgStvtU070cgm+cTdPhUTctGIpg2WtwHR5gmND3K
	 6cmBFaIwd2wW2uHHz8ksQFgbeQsfz4t+u9R4fCcDc5RGv01Bv36EmsirIcV8LdlMlz
	 TxYCf3DpCN6Eg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9214253E96;
	Tue, 15 Dec 2026 01:13:12 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 15 Dec 2026 02:13:09 +0100
Subject: [PATCH v10 03/18] ntfs: release delalloc reservations cut off by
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
Message-Id: <20261215-b4-ntfs-delalloc-fixes-v10-3-0ddc527ea7b8@proton.me>
References: <20261215-b4-ntfs-delalloc-fixes-v10-0-0ddc527ea7b8@proton.me>
In-Reply-To: <20261215-b4-ntfs-delalloc-fixes-v10-0-0ddc527ea7b8@proton.me>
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
 bh=qTvVNVw5h0pgGcN++GeYTISQvfbD4rgWEafJhtuD7Xs=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyFKSpblfZNZhBKq+hffHZ9cf0S+cKwa16bD76aKPz+v
 v7qrCe1HaUsDGJcDLJiiiwd/2+E+IR8+7QsTqsPZg4rE8gQBi5OAZhI3ymGP/wSbger1St9VvFe
 rL743v9yhkXncrYD+9Lu9CVK6RUFsTP8M271+3jq7qv5n+d3RQjddFngMH/1I+GoTK/1swWDU+Q
 MWQE=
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
index 33ce9b81ffc..035922a2484 100644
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


