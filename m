Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797899157;
	b=Fv6xp3sRjtAkBMCVhQdfciQzKqVGPON2GB9RvD8NoV9p5HBx0hqmqFfGuRuM9pF9uqsB
	 MlWnLr9lzVhZLfatE/pCC4+kufF3J30oUvP+QyZQbtVqhoFS4Z3VHUZI7KuhojZOV2okk
	 MyR6SpyB6V7wSxStC0DtKtI3MiCiBp6jK0ZWwSXAW7Va40pGQ29icnqTcX0OXyc0iMwrd
	 icbL/EDtsW/ClqKKUUdtmHddE9N2VsfuliO98mBLLIJTV/rJWnmfJPASAF4zyVIRIr9kW
	 ImxfrtvhTwWmlhhGPRsQU8Ybk3ft11yqSK8H+t/w8XJ79SOOdtWEvOE+L0kTk0UnKFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797899157;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FgVfvc0FngEvnR9DQ2tD+QUrbcHlAx2ribfVm8zLv/M=;
	b=tUGNcQ8JqaF1wG8nvmppNEd/740MGaowkWEJr4WM9O/ixZkpLJMfCyOobuNI/rsk6UHg
	 A2eSI9/0cbLcKAFVFDWckPl5EtX6XMFBHXL/sdZhkValkt1Jx/Y6fGNC8ilICOH0R5QXy
	 OyFAMkYvR9hmnzDaZ/foJwfZQrjTtLt9emZzhEc6vF/0TjDip9ZeDvJrdIIZt7FufzLAc
	 BUWrSYHDPkmEvvKi/OD/swNds6I31pC7vk9ubc/REcYifyaOQNSNDNFSwU+QWGJ8Oez4x
	 HgpjOf9ay+1oYLbWseVGFb9QKp8Bz2BJjxqRZSzre5XPjleflVzQhNg0wOcybr4FUxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ztyjelod;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83B7B606A680;
	Tue, 22 Dec 2026 00:25:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ztyjelod
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797899157;
	b=gm9Wonn2c4QoPNPw2OChupfldM74vlgwBdwcOumzEr351GzO1s4JCFuh0TwTYndqM5Ew
	 XkT+Tp1jFf6hm+QM4krZ4uRc005D0KToUNbJwLguUs3OLP8DCb/SpI5NbOxUMn9OiPAEr
	 VtimjRVsDyP2ZTjSWBa5py6S7jA+d9XFaKotfC8NieGVa+XLyCjlV29uEtkAFm3ULiiOK
	 RL+WGpABftWk/ZJXhwVuSa1xIfLxN+b+QT5dOixZIuMr+90JROr/DoW0JsUWY6UquL8tJ
	 ci5dSfwrY7o0lo1H5ZJ/ODB85zzAJNb87+LpU0dfZbilMhEeigVfwpuwW6y2vH/r5/Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797899157;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FgVfvc0FngEvnR9DQ2tD+QUrbcHlAx2ribfVm8zLv/M=;
	b=ENcwhiunF/gG9skIsxOqB0cKkSCdGiFXIGcVnVo/85nPKWM8fq3E+S3jOafDF03ItHnx
	 qulTgRCXX/Ac46SD/iOOtsTUExY07AQDLm+MtnXLKyAkn+O/4ItYm/6i0PwQRpLjFxoJl
	 hjWT4mheJGYP5ojxWgnCrnpx07MQcVvshosoYqljC77lWjwJeIDkztE9JHQxiT7hMft38
	 i97vOuSEThYWKu2YGttWMvShPGCxLe8ZtLSaaF6WmLwCtMZhqmix4acodaQU946bYYNfa
	 oViY006XytKjoTsaO2CeT19RSHVYq+0Vm9V0vhTZ8pTf12fDPInbUSyXLW9oyCl1hgg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B8B0F1F000DC;
	Tue, 22 Dec 2026 00:25:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797899157;
	bh=FgVfvc0FngEvnR9DQ2tD+QUrbcHlAx2ribfVm8zLv/M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZtyjelodIALPpUz0QGhqK9XgTW9AEavKkWu7I94Gq2hh2sN+WkUIYjbmHf7jtaMQ3
	 Jm+LAUtLETl4GDnCKh19QnaXTO3STVQfueDKaVnXUQImSDJbm8a4+B2E6mtIUU8Glw
	 mTvR5EDTuziXFUZV//fMeq5COOlNfK5UPf0N0FG27InruTYPu2VvkNAdn6MddOYoi/
	 yMLLa+zvmsF5R6V4dmY7x8Em2IX4AKR8PkMMujAqkPnhSq2cW+3hUPfAlNlZAWCi0e
	 4aOx4yqkqG5b2UtOSHtZPue9tnTzmmLXOWnb9JsmKMqHLfIsv7EqfplNlL2SDM0R9f
	 0GZr117SbC3nw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 493AE56566;
	Tue, 22 Dec 2026 00:25:56 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Tue, 22 Dec 2026 01:25:53 +0100
Subject: [PATCH v13 04/22] ntfs: do not consume delalloc reservations when
 filling holes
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
Message-Id: <20261222-b4-ntfs-delalloc-fixes-v13-4-6c1c5ef47a43@proton.me>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2205;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=sEQn3wD7l9pMCsGbZNqTch1PDpF8A9/GMefRhygiTbI=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzNw/3NS2R/84kumFZXt8V869pXLX3PDym7pXIaNefHx
 sRxXL/TUcrCIMbFICumyNLx/0aIT8i3T8vitPpg5rAygQxh4OIUgImsXs/wP1V09Z83YlcCn/Qf
 eRV1wrD3hsy52I3XRGcFCvI9KTnSasvw3z+M89VG2V1zglm1OY/t6fDcpLVeU8RxNWfhGumnp7y
 jOQA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_attr_map_cluster() always calls ntfs_cluster_alloc() with
is_dealloc set, which makes the allocator skip the dirty_clusters check
and subtract the allocated clusters from vol->dirty_clusters. That
is right for writeback converting an LCN_DELALLOC run, whose clusters
were reserved by the buffered write, but ntfs_attr_map_cluster() also
fills plain holes for fallocate(), direct I/O and page_mkwrite(), which
never reserved anything. Those allocations release reservations that
belong to dirty data of other files, and can use clusters that
are promised to that data, so writeback of the delayed data can later
run out of space although every earlier check succeeded.

Reproducer: write 1 MiB to file A without syncing (statfs() free space
drops by 256 clusters), then fallocate() 1 MiB on file B: free space
does not drop at all.

Only treat the allocation as consuming a reservation when the run being
filled is a delalloc run. Filling a hole now fails with ENOSPC when
the remaining free clusters are all reserved for delayed data,
so a write fault into a hole of an mmap()ed file gets SIGBUS in that
case, as on other filesystems with delayed allocation.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/attrib.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 61614689d90..7897d20bb4a 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -5620,8 +5620,14 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
 		}
 	}
 
+	/*
+	 * Only a delayed-allocation run holds a reservation in
+	 * vol->dirty_clusters for the allocator to consume.  Holes filled by
+	 * fallocate(), direct I/O or page_mkwrite() have none and must leave
+	 * the reservations of other writers alone.
+	 */
 	rlc = ntfs_cluster_alloc(vol, vcn, clu_count, lcn_seek_from, DATA_ZONE,
-			false, true, true);
+			false, true, lcn == LCN_DELALLOC);
 	if (IS_ERR(rlc)) {
 		err = PTR_ERR(rlc);
 		goto out;

-- 
2.56.1


