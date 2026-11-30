Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043517;
	b=lZJpr4kaevBJ2t+Nz2YqsMd9wzkwcxm/WreWj+ukIu24/9l4iJ8pGxnRcH2onahOwS2M
	 4S79RvmU3uK2q9mxg506VDYOkq644ao3TjARuYZKnAY1x59oqdjAPsCD44mR/0nFSzI81
	 dcvZLsO1PU7NZEzz7SPv7YL3XmCLr+0g2TgVtb5xUpbJNdW+2WxcO8huGxZx/KEuGhpqZ
	 K1OZlCR+ISFLiuh169m2n98aTXJjkkRktWVrR7meZpeStZJPwZptjmwlF6+nsOSqQweYo
	 0npoBvrP6UyrqSXRk7SIjfadkB4AYY8wy/YiqpXy2yJn1kr3l88NrgW/T5t9O6Qi0Ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043517;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+RidziUgx+kZM9EX+B/idvPdGe7SZT8gd5HysQwlsX0=;
	b=SmERu89mv9WAQNa22TL3RTBZauilJrd8nps5RTuObzHvcT6QQPB2aw7aoAflrL3HhCRs
	 izZ2DeijeiRyXrk5gh0mONFqdrm6M+sYYeysYVV6sERlYSY99SKC1pcLe1Kw4xWFt2CDY
	 KbdfRItw/rKSShDl0OWKva5Z9wbj9zJaODcnNAKzeUOYD0ThNvD5Fc2GewTJGe/3b8/hk
	 Wd4DMQg5ra6NLttDql2j5pLTRPOFWlHwQJB15lE3tR7jOgS0YydRYdXMPrJrj8DdDpGYx
	 7QHHz4hUTZLRNmAqPrC8FRFcHkY1FSorgDuz5wyRPDwA6giEUt3CQkiyVjerjknqRTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kd8QPtCv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C453606A320;
	Mon, 30 Nov 2026 12:58:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kd8QPtCv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796043516;
	b=BHhq+80RghQmtvlNkAH/g/BFuK5mQXN2dJk79aLdoCkNEZJBEXXRePiAwWuMvXU5bkOx
	 YQ4USEM9pw0lsC2PED4u0gy27lQOsKCeKl/L20Mwv4AvWNxHNkcd5Q4h6SG+vMJjKC8/h
	 +31niJEcoZ4eMeH+eBQbDo2NUQsHv2WmZGqpufmdVTyZ8Q+8j2vKoGz3r44oFDB1XHfpO
	 AMayA1eynmZTW9oaAeVcrTwBAJH0b7/JuF76TdwtDO1g70OJRge9LIlzZG7SaA80l6BFq
	 ElbiM2jWq7L+VcPaHMu5qSwDtp1QYZiWrXtsh23DU7dXPbOL+asQZKL41GngHaHE97g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796043516;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+RidziUgx+kZM9EX+B/idvPdGe7SZT8gd5HysQwlsX0=;
	b=03ezt7zGhK6vx7FSiWZlLLkNVHGUlxrpD0MCH629KE7OmRsPXL+pPZpFC8OKRIyAr9bc
	 kIhR+uTU/RwnzeLrTf8lzjysyMHqKVv6sTogS7s8S3D/U0OmZrlT8aIPXvQmMccKEn42g
	 BdG/EiGb+BKi7jZrm7r5VkpozoCASaPY0ZXX1Vh/gjgRxB1MjL6nMciOhlc7K1GECJq6E
	 4A9YRcVV2uy0e7NSGytWBSiFppEHby4+VQDcVPsiGtj2RDBtrs1bNEkGYZeT1zjBm+zHk
	 UvYis2alwks1zsDe9eKb1Leyqp2xJQLwP/0i9dT3E63X4uaVOfrGld3e17yuopDrK8w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A73711F00925;
	Mon, 30 Nov 2026 12:58:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796043516;
	bh=+RidziUgx+kZM9EX+B/idvPdGe7SZT8gd5HysQwlsX0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kd8QPtCvep3qUVGqQtYU7N83MSpGK8Cs4YjXhbgbzE99QuH10P+L9PmgrKfYIuIWY
	 l1DNf+bJQf+LP13oZE5c3L2qr+4fMkTjzhHPQ4yFy5Y9x0D1hNa444pww/Hd0xJ36g
	 VraLm23m2JtC+p/bmJFYC6sJiI8wmEyYiskUm5w9hPkDliw8jJm3xkkJXONK92+wBd
	 NcP+oEAbQi4KtuiIVaFCqqEj1p47vhqKCUZnJvoeFA9e86/O35Mh1D3PVFqfcpIMS8
	 A9bQOSv08VsALVupe/miw2dNHksmr/jYSDkQUMI7Wd5mzK1v4vv0S8N2xMSRx+IorU
	 qfqS56hiTJJ7w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3320F4E864;
	Mon, 30 Nov 2026 12:58:27 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Mon, 30 Nov 2026 13:58:27 +0100
Subject: [PATCH v3 04/11] ntfs: do not consume delalloc reservations when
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
Message-Id: <20261130-b4-ntfs-delalloc-fixes-v3-4-874d34a6f1fe@proton.me>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2158;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=+jVS4i0N2xYWTOmK5KLBxioqsjuDV8wLrjNVc80eqAM=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzeog+/mWZaxUQY+703nRVrtP1y3Dm/Wz43vY7OOzKh8
 eRhHsOTHaUsDGJcDLJiiiwd/2+E+IR8+7QsTqsPZg4rE8gQBi5OAZhIjyTD//zfSzN3LpQSvNAT
 /EXC6PwVRdbyfONDCxr3RjyeFrzvwCKG/yHnT31Y3uLqXGtlbRZ0KyL48Le9Cw8H3NPn/lp8K/7
 xFkYA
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
and subtract the allocated clusters from vol->dirty_clusters.  That is
right for writeback converting an LCN_DELALLOC run, whose clusters were
reserved by the buffered write, but ntfs_attr_map_cluster() also fills
plain holes for fallocate(), direct I/O and page_mkwrite(), which never
reserved anything.  Those allocations release reservations that belong
to dirty data of other files, and can use clusters that are promised to
that data, so writeback of the delayed data can later run out of space
although every earlier check succeeded.

Reproducer: write 1 MiB to file A without syncing (statfs() free space
drops by 256 clusters), then fallocate() 1 MiB on file B: free space
does not drop at all.

Only treat the allocation as consuming a reservation when the run being
filled is a delalloc run.  Filling a hole now fails with ENOSPC when the
remaining free clusters are all reserved for delayed data, so a write
fault into a hole of an mmap()ed file gets SIGBUS in that case, as on
other filesystems with delayed allocation.

Fixes: 495e90fa3348 ("ntfs: update attrib operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/attrib.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
index 4028c310fc..cdac846f37 100644
--- a/fs/ntfs/attrib.c
+++ b/fs/ntfs/attrib.c
@@ -5520,8 +5520,14 @@ int ntfs_attr_map_cluster(struct ntfs_inode *ni, s64 vcn_start, s64 *lcn_start,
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


