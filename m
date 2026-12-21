Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797836605;
	b=LAnOOqt0IVluklaCOCmHArzN7X3znVbt0nCSU6McYpg47BF3uZeTNZuG5N2KRAHz/8Jo
	 ab5Bx05xrM2SYWzzTLbHii5cYdJLniuX+JOSmEk6Ym3CwCi/IcDexdOm+WqOndR8WFGFU
	 OX2lIhxBFaz+U6fk5OpsE/qMLwyprxNnLVy6vwrC0Of/h4a12Ee/ZlS7bqN4kqbFBzXJ6
	 O7301eXtsIEueNpfa5qG99lAVBCBWI42Yu+6Y/hRLqOIfWdqStXjPqCp9P0LGkAUgLdZ7
	 Nhua9f437lQrpwcMdCprq1+Y+ap5/0Sk5zjLVUOpUNmnnEoZKFYhL8Rha/kERKRgkBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836605;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AjhhmFBNt2CsocJH0+xyakGEKLhHBD89u+5F3YJqXOs=;
	b=jMJFqx8BU3Mcxhe4y0Dy5gxMvCfE5NM5fF9g2SVXT6qh+9IUucXeX7UZdXPrpPAoXa4I
	 Pvvwri6Tw5xWk1jPmzbHd4GDAQ1RtpW1GkqLeZo3xd7o7NXyvzIKDDCrOf0t3CWqUSkvc
	 T1No+Dgt09cQlA55KEFc8i2Nef2esTpKgLPgEW5jx4IA2LHIm45wCGfWAJicUaN2uCnqo
	 voYGc7T/T2my5tSA6XY8pLpIq33x4PY+LSt0jVrDAgaB4QX3lxP4qDynfzl813JmubjBZ
	 sK/OPzHl3SPoS1Ts1HE0BOdnUqiWBv0N+nM92950yBIdtHJmLRMgRXPWll0yI/k7e0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D+m4PbJw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CFC0606A68D;
	Mon, 21 Dec 2026 07:03:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D+m4PbJw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797836605;
	b=d/njc5eTqZtcM6DETVOQ9bMVbr8wCcwbY3HxoZ/sVExhRigaVEqHVhhAhzZq+SfWA4aU
	 wPCTPT8OdbxX4F2Dd3wzhyyuZSIfKf1BY2EVEx0CJFmj7MegC08fgR1WJaC7Cvw2rudwU
	 kO8GIRL3uvJZ6DGGZK5dYIpAFA4+rI6DiarB9yYnCyFpyCS6G+SIZx94z6KuuKa9DUUu+
	 Mibl/TZPuRvRZcQM6/Xd3D8Nm1mxfOOqi4+Ht3w7H9WPSzYv/vF1sZo6vrC0hItNmKjIa
	 hZqJ+OOAwlm306tQTZaP3tOEnsJ5+nBCYzpdpFdOsg5NkqtknNjq075+U+KH6enefWQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797836605;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AjhhmFBNt2CsocJH0+xyakGEKLhHBD89u+5F3YJqXOs=;
	b=Ls8QYCt+hlhKcj8glNQ1NfI2SZzFRNI5X1mRhEuftiFLkdn4gYwI0ZMmZhGSEtP9gGqD
	 wiUbi2WIIIWpAoNl4bPWmZFy7wu7iIV7x4ZXmq5FtUofq6G/ES01CGCzC8+F/mGENEaOj
	 HfrP71LcyL0sQwA/I0HDuwXeRobRc7pJoU4uoqF3SoqevHfJcQ7t7mWM0wr//5FDFSucj
	 msgSCWj2BsW4c39sYNnNwoBbUefc1a9tcVv+AM8I87GHCLN3D/OHo/C8wiVQPUZVvMkMk
	 WapHWHQjhlsFSEhLr1pmVN/DIRDFO3Dj318fpwpTXyYaxHdOG5BaGUpuv3hdyjE/I2A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9B6F81F000E7;
	Mon, 21 Dec 2026 07:03:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797836605;
	bh=AjhhmFBNt2CsocJH0+xyakGEKLhHBD89u+5F3YJqXOs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=D+m4PbJwia35ylFBYb2/pcazz96fO6q3HAgPMwTx9Zecb0Jj5qkKrpS/BjXVpEqw7
	 fd+fo4c56D50ix59JbAjU7jSv69gjKn+Hd8BJkyrJPB2HdrTUFL7rXzWiN7czqtG2T
	 kGLLOPxbQGjFchkLAY6PPAd5Hv+diIVQX7RTy9jjSu4GMslJdM8HYna+BtrfMv6MRX
	 ShkI32syP7fojJKbI6Gu92J7EbqxCDoawRT9Km6PkmM5T/M6kSOByDRpuuQf4GUuEb
	 0YinpSRuhporYg3dIpesl282n1O6p3XhlPCtMGidmumVmmGFgmKQgFcSmyuhhiS/Fq
	 iMkyD8q5wqFkQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2AE0155F8E;
	Mon, 21 Dec 2026 07:03:23 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 08:03:20 +0100
Subject: [PATCH v11 03/20] ntfs: release delalloc reservations cut off by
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
Message-Id: <20261221-b4-ntfs-delalloc-fixes-v11-3-b474fb252ff4@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v11-0-b474fb252ff4@proton.me>
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v11-0-b474fb252ff4@proton.me>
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
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyN82aPn3vfdmO9rH4q6LLDxtkWhYe69l8st1A78fNRn
 +bWm9O0O0pZGMS4GGTFFFk6/t8I8Qn59mlZnFYfzBxWJpAhDFycAjCRviaGv2K+8gfsVjsv9Ey8
 tm7bmzVffRtf/xYqyKirdjLQVWt/2cLI8GJbQ/f+BYuK32Q6qM11Xmvp1nr039Y7Jhzriz6dDtX
 cyQEA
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


