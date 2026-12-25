Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798157853;
	b=yNNVwGwWeVHvsxje36XPCUJPHB4H6ssvhbstCmXhXw5n7ewOgghmrQXoGLguUTa+3FAz
	 483/95+3+9gC1D0gnO+qJYfppJsM8ArQCFYxpbIAyjePyXyEtiVF7RAM2emKGyrCFHhhE
	 TMiHavl2goGCHAVk9jZj1xidFg8TJcrp9vLFzWw5Dedf3V5tBa5FcYTClW8TpugdVYGt0
	 /k5VOgbfeRzdSDO6H9oVDM+lC2vZA+LlnPO5zc5SMP5byCUkoDySU0YSuKhSWrN8uWgX3
	 hJkVMVq7hQRdcgc1dAVwQe3NOa9MMCQu01sNldAZCvAwEM0ZzJTh59Ei58V7etuFaWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157853;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CJ5QLsqE5GqxrWRseEmGUC34UNhGtl2bE+Xu8OfsAIA=;
	b=zCC6RP10HTIQ+3KXX+UvOB7mFQF5SvcfXZfcVbGTBkOVf8YTXVYHMunXjAn3g6Wn1s6I
	 d+hFYCKfRXA5UEoI7JuDvxXiWp2cm75QTO3QeHYq0SvHnSgC7sIX38UZDFseBIvkwfAtV
	 312WPiE2bq7J88hFw/bncA3XQ1HZoevx6SV3RE4MmWU4fABz/FgRZgUd0BKtO+AcV/YB6
	 u0zUI7PIs8MAErESNwRsGejJugUnby+j8UajPuuJVMtMBr+iAC12Q4yPt+cvkJY8cYBLp
	 5zMwQ9ocvhHWghLqOgESu6G9fQX8bSl+a62tPdbi45F2Y6fPS7qgGGkwVSa1EVHuKvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mYncKhYF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A809606A326;
	Fri, 25 Dec 2026 00:17:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mYncKhYF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798157853;
	b=zgB/qQ3jC+q1NYMWkQ8wEoUfPaquiN5pdK62A6y7Bgw9cxKNZRJclHu7IdBbOR32ZiYd
	 i/xKCVVqtgkq0+PSiazTQswnDjRQglg5PqQ0v0CxWl0lSostd2KpmFPAUTrlSnTKo+RAb
	 574Pjhh3K/IKvpmfuNaK+4GcXQYfTP0wlWEEtkLipIu9fceyr4hglTTTYlhYKPdsXxekV
	 ujmgVc30AWPApUPTXQrTQutavsVjvj1zFyf52gDUyrYJyMT8FWUKaqQ+InFpQZvL+lljI
	 wdW0VU94aCGWNl0wuLEe2nC/LvDCJJor21vm2BOmBKVbKWXbk5bxMOAyTRKzudApjtQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798157853;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CJ5QLsqE5GqxrWRseEmGUC34UNhGtl2bE+Xu8OfsAIA=;
	b=Vv10uu7wxCCR/QIGnhsisNOX7DGZgcP0nE6ZP1YoNUT0Z2AXUCW2YgMLxolJzg9hT70B
	 8LucSCWCl+8UEgAGuuYoDRaU38s9VPFH4r+QhiI8435pxomDdeqIzzU7yb569gnF5kqCQ
	 LN8qNiL1N27UJaTskVhSO9V/hPQ+YWTP2U5+yZhL+Dmv37LN9lnZJImBamnxVfuKzpFcd
	 w4BQHZ3vFCbeOfhpgkldXN+9DfUeEQCYYqe6cftvi/lerPp74Oqb6Zu9YZVsdgjDTzy3g
	 Sb/EH1gj4LKQBxKnNNVxKrgm/x2OAABAI0aw07/S+y1h2Muvs9aCf3OLkTepYxa7jPA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A5C811F000DA;
	Fri, 25 Dec 2026 00:17:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798157853;
	bh=CJ5QLsqE5GqxrWRseEmGUC34UNhGtl2bE+Xu8OfsAIA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mYncKhYF1qL3snwWhseU0fMmMBo4CQqAlpXNf3erC5pjs8xwxf7gfRyG9wsaehgGy
	 bf+nJfkhtKVu5lxJFuTDLaX67rD39TFLKUr3+RVvLYqTvbHtmSKE6aRP2qSKnwsh2a
	 E9czcKpKoMRS0+PtUPjdHp4nm/JPFSWvbnLoCcgQCjZCK+Or4FFVlWIfpUO9rSM1lb
	 vxJrpW3kgNB/eiqWa18ZYb478Q+ESfF3k7YLZPkL5FZxMRbbqV4cZmL8r1Xagm/iV6
	 A0EBeYMsGfmQ+iz25ZlXBEkPnyfLLL6gjnwM+/qJHkVHNz2XXiustymI/cszSZgv9j
	 0gZ9IpeD4r+Ew==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3094F5772D;
	Fri, 25 Dec 2026 00:17:32 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Fri, 25 Dec 2026 09:17:31 +0900
Subject: [PATCH 01/12] xfs: check the rtgroup size when growfs sets the rt
 extent size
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
Message-Id: <20261225-xfs-growfs-rt-fixes-v1-1-57918f3ac3bc@samsung.com>
References: <20261225-xfs-growfs-rt-fixes-v1-0-57918f3ac3bc@samsung.com>
In-Reply-To: <20261225-xfs-growfs-rt-fixes-v1-0-57918f3ac3bc@samsung.com>
To: Carlos Maiolino <cem@kernel.org>
Cc: linux-xfs@vger.kernel.org, Dave Chinner <dgc@kernel.org>, 
 "Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 pdaejun@gmail.com, stable@vger.kernel.org, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798157850; l=1247;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=07MZe1eaDEk4bx6fbzNol5lGd0/9cz+lGAp+d/oHUxg=;
 b=z0YpDkiFGwlRIXrwN91/tl1VuyCN2MFBwZ2YWNjKnsEJwzmK76BuOsQkrWHJLb4FrsR5zv9hx
 R67ZhAwjlpqCEycHbJglux+HbHgtyi3Hdm0SA1Cw3SzioKFemZ2A/jj
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

growfs can set the rt extent size when it adds the realtime volume, but
it can't change sb_rgextents. Without reflink, a large extent size can
make the rtgroups bigger than XFS_MAX_RGBLOCKS. The superblock verifier
then shuts down the filesystem, and log recovery fails too. If the
32-bit group size wraps to zero, growfs divides by it.

Reject such extent sizes.

Fixes: ee321351487a ("xfs: grow the realtime section when realtime groups are enabled")
Cc: <stable@vger.kernel.org> # v6.13
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
 fs/xfs/xfs_rtalloc.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/xfs/xfs_rtalloc.c b/fs/xfs/xfs_rtalloc.c
index 31d90828b4..2f2eb6ea6f 100644
--- a/fs/xfs/xfs_rtalloc.c
+++ b/fs/xfs/xfs_rtalloc.c
@@ -1462,6 +1462,11 @@ xfs_growfs_rt(
 	if (in->newblocks < in->extsize)
 		goto out_unlock;
 
+	/* The rtgroup size is fixed in rt extents, so keep it in range. */
+	if (xfs_has_rtgroups(mp) &&
+	    mp->m_sb.sb_rgextents > XFS_MAX_RGBLOCKS / in->extsize)
+		goto out_unlock;
+
 	/* Make sure the new fs size won't cause problems with the log. */
 	error = xfs_growfs_check_rtgeom(mp, mp->m_sb.sb_dblocks, in->newblocks,
 			in->extsize);

-- 
2.43.0


