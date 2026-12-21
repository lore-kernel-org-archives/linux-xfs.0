Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797841234;
	b=eqr83ifMUzskWgbSZj9LsLaC3DtfWNxZGV1kOUgAGjunShQYDef75BZtmr9JBGDJa0o1
	 vXtnWRrXi52IHTS4HWpHsdAArZxg1V9CP6XbYkpCpthV959itexQ9vptNgOoKOysN/Rx6
	 G8w3oACqTCEGPe/sV+808OQFDTt/M7R+TMeovyMyCrgoSCC8KXwjebroef4IArW1WrCI4
	 eAPHV7PLpz/nhkMFAjD/hi4leXGzvT+934Z5p1QMNXefDq+IwTf4nlqDce35mUPNaEkbu
	 +AWPVIY0AU7tARYUxymhcAxTOLvcYVz5LDo9QZbNVT93gniWlY1sp1yUCF3ED4YVaYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841234;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AjhhmFBNt2CsocJH0+xyakGEKLhHBD89u+5F3YJqXOs=;
	b=DzwSWK0zvJtzL8ltiMCHR/2GIRxLuOfz43c7fPhAqtHmc/rmrxZ1V0EviZliTDXVhBCn
	 furTLl3RdtqvJS1FQpg1/xluhgstjEFddR+pkuwHwUzbM4u56Q/uQc8ZfFpD73V9e3W+1
	 SPcTj/NtKOo7DkeJi3M6Rw3EsX9ZAhGcMT0rD5E3nG5Jpb6PbeH6r9XfzcflyrHrzfv0Q
	 VXpghOCO2VjDUdaHheKbiHGSuyo0mwTgXq+XV/pIqmIAkLgAmHDhDGNXpoiGj/Ua+N2mi
	 xn94FLLtOr9uC6wWFuxulWl6gEim1FMTeriVnHxZM5tiMdlkfA1KajOclW/XS7OWvow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cu8h9y/2";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFF8D606A335;
	Mon, 21 Dec 2026 08:20:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cu8h9y/2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797841233;
	b=jU++q4IFK0AmnUiyhlvug90etAEo2P2HStsKnVIx0a288P5LPHrh3ewsO4vs+9mCnQUG
	 k/H28lTO77sTqOrJah1o4vQZfDkAL4SVTWYptVAvvSqOmStcXmm1F0OyUtrUXR+ZOWlPP
	 j0Km08jVBh5m6GRv5HuTNdPqky5d+9AzcP+g6uDqiR7V6SpUol8SZQSG+DOwc9s7Ly9Ca
	 QGM6ZlH8HHQkYKw7hpaxIfQNk9fIwhWSI6dG2VqgEiIK9w/NIgWNhlgnQrHOjuO59ScBX
	 X1lBO2bdYxdVuc2MhoQsLjr/9X/MsVkuDbp79gl7F0DTu8ogciamUO1M8bVyre6RbjQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797841233;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AjhhmFBNt2CsocJH0+xyakGEKLhHBD89u+5F3YJqXOs=;
	b=IjkAURy0G73ekxrt4kb+2WltIZ4w9wwoRu2OTr9+4941NYifCHBIpJHYG9QorvqL17ip
	 6i3Tc7NbjL7b3F6pum7K5hATVeCwWrr9kLxPCTmVdxfPaT8AS1Wn53/qVwczVEfr0Pyiw
	 Yy5XQtPhL2l7pLWb5xromjrcXWhT7M2LZz7770lkNYnZkW4ZCvg7sttT8VWfBcUcCwlK0
	 E5INstqwihG7PmmzOqo2g0J54ZXwQLmnWWeUGLjjkYj07K8bmX2XDKvrvtpRIqXMgKdsj
	 ds1qkfRzZk/6BonvkbZ+NBE2EaRVxbNbyUebtCM/r00eV4syHWhO1HiRx6cuLYlkVOQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BC6B91F000DA;
	Mon, 21 Dec 2026 08:20:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797841233;
	bh=AjhhmFBNt2CsocJH0+xyakGEKLhHBD89u+5F3YJqXOs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cu8h9y/2bnL8YJmiYqVNXld2BM2yQSdqtsSiFEE8rmzQVGR3Dqixvo6AmapuYdP87
	 vY5WTmyjsxw+EbzsNs1N/hKSYxovef48qy8NrETLBEzNfn8E1PHPwlFp2QH2XcGs2m
	 /eXrZ03/RL6iARTFZqJxdxge0y9wYIydM/swz0l25eEVKsxr4K2x1oZQmzKQuwFnOq
	 uaj2VCEm7XYWHCNzR1deADb14/+ByBkYjZw0CX2GKmEu1H4vLuowCLKRH61GwwVdz4
	 uF/Nh0cUFh5izqz95WYkNqSdDbB7RzJgtwwdqCToIzoTI+kQ0k9H0JEq41LQFJSmDg
	 sOpUgWV4pcucQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 48261560B8;
	Mon, 21 Dec 2026 08:20:32 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 21 Dec 2026 09:20:29 +0100
Subject: [PATCH v12 03/21] ntfs: release delalloc reservations cut off by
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
Message-Id: <20261221-b4-ntfs-delalloc-fixes-v12-3-a08e6c1855ee@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v12-0-a08e6c1855ee@proton.me>
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v12-0-a08e6c1855ee@proton.me>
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
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyNh95hWavmBIax3fx1+YJV7iSv2MDGapmFt5idemzeJ
 p/5u3dHRykLgxgXg6yYIkvH/xshPiHfPi2L0+qDmcPKBDKEgYtTACYSe4zhr3TI285Dony6rO2H
 jYt03YKUeSdfSj5n8ZtpfoXkpi/LdjAybHXi+FBY1qwixvbu0rV3blt2f47QPVLYILjh5JTF8h9
 /cgAA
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


