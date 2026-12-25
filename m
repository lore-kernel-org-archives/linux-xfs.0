Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798157855;
	b=HkoH9xns59bfW7mx6bBqhmHzhxOIXCWpes6QyWSOwSRWyATy/xnQYrrBzf3NWdp5maIe
	 WvYr7tp39aMHkCjLNzHfapqIf+C+5rODeELHwLHdOH69zWlcqR290XmReZOm6+atvBe0a
	 AvwQ1HVKwu8z5yemKL3kQ4I0Qpx1q8jCu0v6oseYMf/yNgGtEJv+WvJqPmYgrURn1SHlR
	 SRA5HRPC0DScQ8Xb1cM1pxu5/7z21kLXoixZ8OUqyrq3aGPl5OZ2pY4oqhu7pd6RqEHcx
	 3NiruW8rP5jqwn63PMneuSdhkncUx9VJBohHRa6l0X+3nRn9WA4KP4UcnBQVDDSsrxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157855;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=q+klEvCMQCfN08Grh903X7GZAMS1t3XXG6sGf+sNvOc=;
	b=crPVqBKiszZa1M71Zbrd5Ktvkh5HR2oVSfcnEPM1Dd/OEqaJowYZIZIQu7VvaUn3zYSC
	 1I5zY6z34ezhHAZ+PE+KBoIz922XXXX4eA1yPi4tKrDQC2g7iH0vZB+K/f9DYd27B7U6G
	 s4wG/y6RltN1W1VpiUnrqRmqEZ3z9Jz0hUGb61XFi8p2dJnPAG3/kGGaHz8HHVVx5Dsqe
	 AB76AsTGqlFu38oDXRtAv9ok8wV5ixC3dIDGPnGRVVLq8NxnwSw6pK2hPMCB/EqDxRnI8
	 cyZE+fJon6A85cxs3y/DGIQpawmsOqibmqPYrTjTRtzUISsn7yH6ZMNrxJL9WJKTJkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZOdIRhL4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20290606A68A;
	Fri, 25 Dec 2026 00:17:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZOdIRhL4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798157855;
	b=Cu8KKJSb90rPKbfRuy+7nBA3EEBEGshRp+5DprDwMWmt0/Kx2XOKgI4gJ8aGAD8GWPxz
	 tgsGXFQucb2TuKhmbOPTQJgLhOLv/P8xEDBvYATFwL4hFw6+ZjcdWDaV0lEdxka6P8fUl
	 pZzqH/Nvaxama4KxMIEypGjVxU0lTguT00YLy42mSMInIsmFiPTFQ9xohBLOMhBzGMv9h
	 EE8n3uQOaLLx183bcp9uczN6SxfVSzOFxFHZlvc0RMWLEIbFotnlNBznbopgGYVKjBgNA
	 2OaBj7gu4QTlWVDdxI9UIInrerRrqysazgAJ8hNeLBCAAdduCOh5/nZCF/cEvSUgJvg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798157855;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=q+klEvCMQCfN08Grh903X7GZAMS1t3XXG6sGf+sNvOc=;
	b=pjpdzcO9a7ow1+SW82WLFfc39RK+BxRnBJbaVE2ZILSXlu0eDWGEcec3rBdBBEb9FVt8
	 RpJPLZplnmthmqqwy7BVFRmUdT6iw0RZIK0tdoG3h4R+Bp7yv855CjMfI2OA+f4YXlMzu
	 d5pBPuctK5WtuIJ2EVsKMLd5eH4aid1Jw2Beb6mXc7kwkerrZQpgtKzmBOa3/cmSBbN0/
	 mfTmzHHc3BraARe/cb9nCeaVUVlitlwZcfiQufUVjuIIytXUB2mY9NMBnJ9y9N+vzLELm
	 Z+zkLAsnuPuxfSrdHzKmahN8Cfhe5Hb1wmeLrKVAEin42WSvWFZADXPhUfZsNtWgKfg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6C2151F000DB;
	Fri, 25 Dec 2026 00:17:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798157854;
	bh=q+klEvCMQCfN08Grh903X7GZAMS1t3XXG6sGf+sNvOc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZOdIRhL4lAjXjg9nPlZfX5thO9YqFnHm7zeNq/FWeFda2hPDIoi6eEIavKK+z4eCN
	 lHUrurQv77hPNsDwS5EWDaE+/8yS+Ivy84UxqSNw9aTyLRFlE3on1twjr9VMm2Qsw+
	 UG+avh1ixql+G2gFGIEYEi5vJTRn6uEedjWc1VIJzv6MLJG/mu1LgZkehKzAC9F5GT
	 D9tOoOLIrC7esMGHy+pgUxsgghy2vY1x4MP/lTn7KiBuR8FVwB9tCbfeIjgP/5Vek+
	 HDHAuGfLjiRSv7E9njzwgVyX/nTJCTKch3+0P7RmRId42xlng1Y+QsPT8yuwY3eGVQ
	 Q4QQuIL64TVhg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EC7B357751;
	Fri, 25 Dec 2026 00:17:33 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Fri, 25 Dec 2026 09:17:38 +0900
Subject: [PATCH 08/12] xfs: keep the metadata btree reservation if it can't
 be resized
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
Message-Id: <20261225-xfs-growfs-rt-fixes-v1-8-57918f3ac3bc@samsung.com>
References: <20261225-xfs-growfs-rt-fixes-v1-0-57918f3ac3bc@samsung.com>
In-Reply-To: <20261225-xfs-growfs-rt-fixes-v1-0-57918f3ac3bc@samsung.com>
To: Carlos Maiolino <cem@kernel.org>
Cc: linux-xfs@vger.kernel.org, Dave Chinner <dgc@kernel.org>, 
 "Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 pdaejun@gmail.com, stable@vger.kernel.org, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798157850; l=2171;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=AhXBy+TvDIIpBEk2RllBbGHnsgGZ7J9nVTZNNipe6R0=;
 b=iyyhAZMnP2GeBiKWhFyxuIsrCAIXd4pnadbWGmioWVCmkJS8g+Fz7GB7cUJuXrNYvbbdFMG05
 TtdjETDL9OIBmusZrGPVOs33VOuT4DEpPCDLRB7u9jk/lAUxWizQXL3
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

xfs_metafile_resv_init() returns the old reservation before it takes the
new one. The returned blocks refill the reserve pool first. If the data
device is nearly full, the rest can be too small. A reservation that is
larger than the pool is then lost, even if its size does not change.
Other files use the space, for example after a growfs of the last
rtgroup.

Only take or return the difference. As before, it can come out of the
reserve pool.

Fixes: 1df8d75030b7 ("xfs: make metabtree reservations global")
Cc: <stable@vger.kernel.org> # v6.15
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
 fs/xfs/libxfs/xfs_metafile.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/fs/xfs/libxfs/xfs_metafile.c b/fs/xfs/libxfs/xfs_metafile.c
index 1f54d39003..03ab2ea7f8 100644
--- a/fs/xfs/libxfs/xfs_metafile.c
+++ b/fs/xfs/libxfs/xfs_metafile.c
@@ -266,16 +266,13 @@ xfs_metafile_resv_init(
 	xfs_filblks_t		used = 0, target = 0;
 	xfs_filblks_t		hidden_space;
 	xfs_rfsblock_t		dblocks_avail = mp->m_sb.sb_dblocks / 4;
+	int64_t			delta;
 	int			error = 0;
 
 	if (!xfs_has_metadir(mp))
 		return 0;
 
-	/*
-	 * Free any previous reservation to have a clean slate.
-	 */
 	mutex_lock(&mp->m_metafile_resv_lock);
-	__xfs_metafile_resv_free(mp);
 
 	/*
 	 * Currently the only btree metafiles that require reservations are the
@@ -307,13 +304,21 @@ xfs_metafile_resv_init(
 		target = max(dblocks_avail, used);
 	hidden_space = target - used;
 
-	error = xfs_dec_fdblocks(mp, hidden_space, true);
+	/*
+	 * Only take or return the difference to a previous reservation. If
+	 * there is no space for a larger one, keep the previous one.
+	 */
+	delta = hidden_space - mp->m_metafile_resv_avail;
+	if (delta > 0)
+		error = xfs_dec_fdblocks(mp, delta, true);
+	else if (delta < 0)
+		xfs_add_fdblocks(mp, -delta);
 	if (error) {
 		trace_xfs_metafile_resv_init_error(mp, 0);
 		goto out_unlock;
 	}
 
-	xfs_mod_sb_delalloc(mp, hidden_space);
+	xfs_mod_sb_delalloc(mp, delta);
 
 	mp->m_metafile_resv_target = target;
 	mp->m_metafile_resv_used = used;

-- 
2.43.0


