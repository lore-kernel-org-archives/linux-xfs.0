Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798157855;
	b=VpnP/sDuELcS0si0WoAavWI8yfJ0kr6hDN+JbOKh7Z3EtOhsQEefRUbTG3iiyyKB/OeS
	 AjYjy1kxEZJHIzvaQczHOGN+siD1kjkkwURDV/ymojGLJYn2NNi+F6PwBhELvybSymFaN
	 IIqw9a0/HrpSi7eKPiIhy8e6b9pDtmVQFoveqP8cOETEh9as0s+7w13sPeDucnLwWJwVF
	 eg2Xt00V+YwTzTx8xicj9oU20QqlyT8oQw4mkoaAP5ER8pW6Lvmxdnda1NYEA8ws1AQDZ
	 Thc4EdNqURoXu1pWRAGHFhcoCNCgUJN4aNArGA/fFuDKSxqK8j6+g482xxZKjHJOizw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157855;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xMFjjXC4l1OXFh2wZcxY9xwFoJZNe3Qx7FCu8myFvWc=;
	b=eWL8mQpmtKYomUBqOP4tse0D3tBsEJo6LG2WW6zAjhKHt450Yxe1cqJqWZktUnW47Dfy
	 ThwvngMHVlCNMkPag+IsNJ1fxPPwmAw3Xv8LZt3tgZUJheXvSEa77TsXzVXvBMUT6hL1J
	 Jj1+6pzRBIqQOFvHVMnv2an+fGd7Qy0PXOcH3waipCg8SCgv1E1MWbNNTUAcdk47taMQY
	 MyS84PN8elYuvxe1UiOweGeOfPgH09MxsDrFy+Q38FaBMuo0njq0pahut5F9dGAtalHDM
	 zsalUZoXmEJ0BIXIOHzI8+f/U/B/CeK2msqDsWuqEqsK5H5KRntf0cHhtxxoy6KUObQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=miFLnsKX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B757606A68E;
	Fri, 25 Dec 2026 00:17:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=miFLnsKX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798157855;
	b=km8guBzpxexZCdWf3sXegoAxJZ3vo4EY8az72aMALF7fAN77PqUsiwlZ41NiUe98DLx4
	 x1JevM/dCqxAPAomvOQo7R6eULpL/449/bSVLgw0UtCByoJOT1Dl6RPvsOhpaJ9Rc6Cuu
	 zbHq1E+U1NGWAj2SQk36xLjdYn9G3mE7dNdb6+T0GiJWBX1DDtcJxUEkgCHcXH5G8dAWn
	 LE65JUii9a91Zu0Cry382H4ljR36To269e/ghq0lawyonWnvsgFJgZ6+0q1dLUHQrApBT
	 tGgv+2uVNJ7omQZxz8eNRQDG7JnBPd+zC5v9CNSOB5hjVbXaTUKzVnlYwLA1e5KPYVg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798157855;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xMFjjXC4l1OXFh2wZcxY9xwFoJZNe3Qx7FCu8myFvWc=;
	b=s612Dk7RfmgFCWU09sPArclgQH9vEnHTL9BOhiIiJXQJi1myDxD0k8ZPwEZBK/Z/SEug
	 scV1EF6IkDa6qLNwA4zSSGPJXuN1vGkPir9VzPK1L8LbldW1xMwUEm2NNyMEAasDCv0Ci
	 mVv65PNHLbwTH7ju4NfeWACtlyXeLXjStaJorDx/VGMLCRt+Srd+OcdK/OzUWghP1oeUv
	 LoZw9m5oiP1C/QSnHW3afKDu+r7ZUO84Wc5B9rc2MVfQjGcpn7PehO7pErG+/kFLM5cr3
	 gumy2nMDvgG14LCAE/zUIbxv2b3H2tTRKFCoxpEWSlnjVnBx4mFrupeP9dtZ1be0Ixw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DDA4D1F000D9;
	Fri, 25 Dec 2026 00:17:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798157855;
	bh=xMFjjXC4l1OXFh2wZcxY9xwFoJZNe3Qx7FCu8myFvWc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=miFLnsKX9XkOhttSRlCW9BjIBpm/4gH9v5TTQZKwapl0W17v6ZYGtyTPZDIIVXP04
	 aImoaeswgvW5idzMcTs7+tHQCui3A8096wiSLNE2H/QNmA7nf5zghzdkzboM2X5a9U
	 n+1P8X/ZHIX6fO4vE0icPT4DDWUukLUITVLKMAopKiUeuAlNt070T1u1zmmugmkVpe
	 l0tr3jkHSBUtgttYRwzU8LoED0QF5EylUD4SjmhHsqY+yP+L+d4rT7e2NbzP4otvsK
	 B1FkDi/BDYU1Q2sY2p8fKlwRdlb//MgZCFOIyMLNr34df7AeL0HlesCpP2bGpm9Imd
	 rMvxa0dZSkF+Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6EB345774B;
	Fri, 25 Dec 2026 00:17:33 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Fri, 25 Dec 2026 09:17:36 +0900
Subject: [PATCH 06/12] xfs: keep an rtgroup that the superblock counts when
 growfs fails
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
Message-Id: <20261225-xfs-growfs-rt-fixes-v1-6-57918f3ac3bc@samsung.com>
References: <20261225-xfs-growfs-rt-fixes-v1-0-57918f3ac3bc@samsung.com>
In-Reply-To: <20261225-xfs-growfs-rt-fixes-v1-0-57918f3ac3bc@samsung.com>
To: Carlos Maiolino <cem@kernel.org>
Cc: linux-xfs@vger.kernel.org, Dave Chinner <dgc@kernel.org>, 
 "Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 pdaejun@gmail.com, stable@vger.kernel.org, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798157850; l=1098;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=iktPkudSSGkaABv6jTd3clGI9VpRBVX1lcS6/HugDRc=;
 b=1DKxoosk5+FHwkQS5uAM4IfkuVu3iUeDOzrg7MLFoofYzTcDTSHgjBRLIX/fHrzNZ2CZ9I1z/
 fdF5ARkpZSsCHokv+/x/SS/F+vGtdh8WrF8PX7MY2Mioq3Gj5S2PEIm
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

growfs adds a new rtgroup one bitmap block per transaction. If it fails
after the first one, it frees a group that the superblock already
counts. The next growfs then fails with -EINVAL, and unmount
dereferences a NULL pointer in xfs_group_free().

Free only a group that the superblock does not count yet.

Fixes: ee321351487a ("xfs: grow the realtime section when realtime groups are enabled")
Cc: <stable@vger.kernel.org> # v6.13
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
 fs/xfs/xfs_rtalloc.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/xfs/xfs_rtalloc.c b/fs/xfs/xfs_rtalloc.c
index 8eb9466eee..c62d0acfec 100644
--- a/fs/xfs/xfs_rtalloc.c
+++ b/fs/xfs/xfs_rtalloc.c
@@ -1508,6 +1508,13 @@ xfs_growfs_rt(
 		if (error) {
 			struct xfs_rtgroup	*rtg;
 
+			/*
+			 * If the superblock already counts the group, it is in
+			 * use and unmount will free it.
+			 */
+			if (rgno < mp->m_sb.sb_rgcount)
+				break;
+
 			rtg = xfs_rtgroup_grab(mp, rgno);
 			if (!WARN_ON_ONCE(!rtg)) {
 				xfs_rtunmount_rtg(rtg);

-- 
2.43.0


