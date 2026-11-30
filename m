Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043521;
	b=qWult4BzYbR5xgGeRdUGdS7XMaCp0lE6QcqC5XEA6983IChUj1XYqn6ktW/+Bu2MU1i6
	 iBD0L3r1Fuo0Cb7tqlb4STXNMmpcCl37lPpo4S/s/VqiLMNQ1S2zNdpodO2wSnUPHblFs
	 tHwZC1BZPQV333t/MEBShAB1HGsuIww2Mi7oZ/b35o9FQzNVnXw9LcPuOon8Str1PgcXF
	 bvQn6amUxiX58dHha53EZKx2KjBtc5ZXReIYgI7pnFGI52SmkbOr7HvdeIRi8zuSe0tkl
	 tHlvIu04uYi6/NSkIrUrJ9OU1ZslOW6ZiKi7ppu3kEbItt/rXmvozQPxl9BHg5JwuhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043521;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7oQB3/O/c4dFGNnygzjgJHN8nXWsiGK/1pYzsrZRsWo=;
	b=o1++9Gov47feleKnQE3QdKaI2K+CH9OeKgQ+0GyLjbzUGUMp31DzDtkvfl0iUyaGxev5
	 3Cv2XSWCwim2RycOaSVAGyv/QNnwhg1/2JpJ2YAW7ypyEZioMAk2l5jylN3CjGt5TCV5i
	 MG/KjTNGd1wgCMZFwPbFvQuZN8oTMBGHMVZL8MHeBEYx9WIKNyHQMIKpLSWNVv/E366PY
	 GBmQNC3Buwh1oJ9X670XUbaFaT5poC84xQh5hG8lHkakw1RDY4XubxR5MvtiovdSVIlFh
	 ijkIZgIXdoJAIC33KB+KPs+C3pwhVMTHtPj4EWBelnnXS0BdsmaGQ7HPCvtn51BFWWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lN58fiWF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44BA8606A692;
	Mon, 30 Nov 2026 12:58:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lN58fiWF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796043520;
	b=jAD70Z8LZhOnoZx8UFmZGEAm7JBNwb2dtOGN9tLBvMPrMQW0eRyYpDEILh58/yuBXbI9
	 jvL6ONl54gDAlJ6tAj5q53u+D+2bZBNixxpQ8tnPJOm9NgIB/CqNlagfvD0SQYTLTUykE
	 QQlD7DznGh07B3h5D5qklhU/C5oQegxqz37qrooVaa3wqCbRTD1/s4BkrDXLh9jiJXrp4
	 6fnhBYhXGyJCqorKTunD3d0VIJKmV5O5LETtgxL+pnOPU55KMPwLY784To0ZESq/j+gvN
	 t4ACImTM3S3NOGv3pGMdAydDgRCpLd8GI7xEIR4jlqWFdXMNMhvVgcscB4Wwz48X+KA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796043520;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7oQB3/O/c4dFGNnygzjgJHN8nXWsiGK/1pYzsrZRsWo=;
	b=VY8gV2XDUT4s9deLseXzB3CggSKfjHCYY6EO72IPUq1lWneKIQpwaEPRwwXJuL6qKAKk
	 zRvz1QUAHMIImZQ3LrYr9yXgT423Lv18B4/hPaBe07QmBeaZF7u2wUEPBafXmdZaUpFCJ
	 L2cUJIGUJoWWoVdiulx37y5OBQBgAkVDZfattA2qRbD/ndHkOt10NCsStyBeD49ujfhb0
	 J0P4khgUneZDRhcxXthEqH+dTyZsAL9X+x3aLZRKa7Liz8FaP66YoTbmNFi3GuliKV/6M
	 a4iiVsK7pJotvqDYM1qgafLwgBZVKBjn7F7cQMGWMrDG+Yto/l/hWyhQAFlIHnmg05A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8165A1F00923;
	Mon, 30 Nov 2026 12:58:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796043520;
	bh=7oQB3/O/c4dFGNnygzjgJHN8nXWsiGK/1pYzsrZRsWo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lN58fiWFD/yNfyIXBJ6d33f+cXzWTnEn2lOVVgCXRytC4r0AHShutEW1mbLrmGNJN
	 1ZUFXlYVdy65OU0xubQTp1ytlhYNuBTEHH0Mn4dIsgyFGeRdEBO6UuDrCL24DzHz9o
	 9nNKnHMf8eSasji4X8OM+vKArroaAhyz48C9/TIC76yjlTiCnHxPa8mCgw/quy4IYN
	 74Xhr3irdIKkttYRweDwGb0AmeylX7JB5NUjXLu7eumQ7qHk8PDO3Qru6sBaokxxZo
	 fwmkk2JGXZaFTv4nyA37zhZeX1sBd1BVhlDoc/xOx94U8bCo87MqK7LNrtw4kZQdXb
	 IDQoSBKr1orZw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0E8114E860;
	Mon, 30 Nov 2026 12:58:27 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 30 Nov 2026 13:58:26 +0100
Subject: [PATCH v3 03/11] ntfs: release delalloc reservations cut off by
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
Message-Id: <20261130-b4-ntfs-delalloc-fixes-v3-3-874d34a6f1fe@proton.me>
References: <20261130-b4-ntfs-delalloc-fixes-v3-0-874d34a6f1fe@proton.me>
In-Reply-To: <20261130-b4-ntfs-delalloc-fixes-v3-0-874d34a6f1fe@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, 
 linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, 
 stable@vger.kernel.org, Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3407;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=3nT+zUonqfx2kvoDVZIlPQfmCvPmSP51Ad2wiF9F3AM=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzeog9LZtcLSuXFs+hdP/QtOFPipmTh9mn/dv1b2cSkW
 L7xSfT/jlIWBjEuBlkxRZaO/zdCfEK+fVoWp9UHM4eVCWQIAxenAEzEO43hf82FM90T11Vovq3T
 XN446Yn+P5ZS/8Zp+jptRzt/7T7eM42R4Vla2ZT0Kdq/f8+ezMKxx/3IDCP3LZ1n79W734paf66
 DnQUA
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
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/attrib.c | 33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 6ee6b6bcac..4028c310fc 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -4383,6 +4383,37 @@ static int ntfs_attr_make_resident(struct ntfs_inode *ni, struct ntfs_attr_searc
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
@@ -4479,6 +4510,8 @@ static int ntfs_non_resident_attr_shrink(struct ntfs_inode *ni,
 		}
 		ntfs_attr_put_search_ctx(ctx);
 
+		ntfs_release_delalloc_from(ni, first_free_vcn);
+
 		/* Truncate the runlist itself. */
 		if (ntfs_rl_truncate_nolock(vol, &ni->runlist, first_free_vcn)) {
 			/*

-- 
2.56.1


