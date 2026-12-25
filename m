Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798157855;
	b=kUkHv2RTyI5JExon93qUawTDUfMKjTY5PPEdnK4oq7JRtiCUhhQraTMBtKkLE5kNuHg+
	 PWeTtaCz5szlNTPTN5DQpzXyg818GxbYtbO4Ft91rsa4AjrU1DWp3Rt33Q7Db6E8vvUNn
	 4AoWC7yBPLnEAv0Y5obglLfTp9DpIF1OJrx783+tRDLo/JKeBuTHg73+UJY5r+o6J3aI0
	 AOqhOQQMsVzVaWMRK/7SAr58kuzdj7Fm8EQOt5/c0Q+OVCbPRJ3LmHXFIEn7k15OlRKv6
	 vUyILX6N9Wv3jrTe9/zQ3XAIiqEIXLKgxiLCgbJ1UtjoVZSC1tEkkgF4TVnNnweoueg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157855;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kFk+fB8koXoV4NRnrmr4jRtm4/ROpcjp7rhWEk+Qgoc=;
	b=WjiJdPRqvQEw38+uNaSANJnKfSwO8/MI7LOZpN/asfq9QG0uX0F7vCgHPcHZHIHvBZxk
	 +1gE1f06OoKMGZ6hGtlxsTyHJl3ODK/ujWMEu/0NSonnTgMAzD11z7FaXHrgBeLLHS1+R
	 UztwFbmj70IMPmOry1FHWhSyKD63AT5WHKI/hvcVjahwH0BMIoujKkuD2r6O3jQwMnGar
	 FtoqOxUAx1yDsCVEUGTCVztRVJVg2oct+rKw4Xv9LUy2sJYxFEjxXcLAMJvLbRLqbVrNC
	 XwnSBjZ7H1SJ2hEm43zo+tbSDQ/avrUVpCG8A2nKWBlC1x97sw142MtruvyVlFAcyxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yh1EEl2u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0D65606A697;
	Fri, 25 Dec 2026 00:17:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yh1EEl2u
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798157855;
	b=rKqNKfL7FhenDUwLjlnR0Len4YYoMwMECLAmvCvDWFtk4b6gBT7OJgAD1Xz/AyqhaQyx
	 TbaRYSmMAwBXsZiNRI0BU+GCXig7/VQdMDR+td2ueSjxH+HXFmnHw+1izGQDUdNYLW2I7
	 +xaYRr50OtfE296wbfM8iid/IOD/1K4BxZgeBck8F4lFAGQtAcF8PN9u4JmTUT5m2skAI
	 Ktm2t1zdDypDmD7hVweof0aEJfPFBF4Gp/GV1pmUsb3SGg5UekPfajCnDymDUnDuked7o
	 EYa69bHXVblAus+j+RzFw1trawSxnc3oxBORBrwMAAQzolRovDy/Dg/wNnlUx16E8LQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798157855;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kFk+fB8koXoV4NRnrmr4jRtm4/ROpcjp7rhWEk+Qgoc=;
	b=osRaZPjNcEmOwmZeJu5bX8Tq+tEsh9AmxraVzUwuCqxZpwSHAFPxp4SVIeoAC8HLQ+TO
	 EkRRB1zYbljctSo07bsyPZXL8qiuOpImznfnIgtZ5/Q5NmzWzd9rfGa58f8aLGP8wnYNI
	 rGg0T8D9wTMz3iNSS0GctpSEWHHZ1n+gejHtUO/p5ItFGP2iuumGN4c1npvO3bz36IsvB
	 PV6GIQDw6lKnzLfTbXlk7R0JhN7sjjUAVrWz+0EtgvG7lDuh2Is1k4UwpOu5gwxom1DpO
	 AQIqNSxWLpHz2b41X1bHjxGGBuytkeOWjivVaZW1QWKnLzB9KquLQgXtqyHFcvnucWw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3970C1F000E7;
	Fri, 25 Dec 2026 00:17:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798157855;
	bh=kFk+fB8koXoV4NRnrmr4jRtm4/ROpcjp7rhWEk+Qgoc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Yh1EEl2uNcMEZGjTuZ7xJUfstzzpXzkyOwJpebLW2VFTUKlFnor6817fBiYeo37/O
	 eQW5bZsVFMR2IUfltRQQylQX3iG6Wgb7H1L3M8c0F4TMhMGOQaNqZsRdyPlcVk6RhS
	 JakdK9bOXcHlWcyUUfn31QITAzxVnvK0ESLNOKcvvEUuVDEm/8DmQB6jEY2l7EShDi
	 e8IbLCYcimhDnrU4Lpjn++wkpaPpZ0xnW2LeGv/8i7Drt/BCUUV1J699bCMyy1kk/Y
	 jbgygsKVEmdx7nkoMVFCeu86LJ4IiQXPSYfB8eCTp59vPa33CfBMYjLvzbR8RBYVxV
	 e/xvqOCme2OuQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B55705775A;
	Fri, 25 Dec 2026 00:17:34 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Fri, 25 Dec 2026 09:17:41 +0900
Subject: [PATCH 11/12] xfs: read the rtgroup count under m_growlock in
 growfs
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
Message-Id: <20261225-xfs-growfs-rt-fixes-v1-11-57918f3ac3bc@samsung.com>
References: <20261225-xfs-growfs-rt-fixes-v1-0-57918f3ac3bc@samsung.com>
In-Reply-To: <20261225-xfs-growfs-rt-fixes-v1-0-57918f3ac3bc@samsung.com>
To: Carlos Maiolino <cem@kernel.org>
Cc: linux-xfs@vger.kernel.org, Dave Chinner <dgc@kernel.org>, 
 "Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 pdaejun@gmail.com, stable@vger.kernel.org, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798157850; l=1502;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=fUjqRAJCz6uEW1hHUR2qhNZPlMeThjhIXY0SfFFzWJw=;
 b=ek8r9uPnnUeR5VROAA/2u2SZ/x+DZjjQIxTEXBZH9XrFpOnLI9KRpGSMiUfa8Mx5GlrL2fdN0
 W4LPbbTK37rBIJ0dexVqTbEhhWfi54LbpqmXO0NKIDJon9Rr6Wd8OAm
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

growfs reads the old rtgroup count before it takes m_growlock. If
another growfs finishes in between, the count is stale. growfs then adds
rtgroups that already exist and fails with -EBUSY. If the last rtgroup
is partly full, it clears a bitmap that is in use. It then shuts down
the filesystem or shrinks the realtime section.

Read the count and the old rt extent size under the lock.

Fixes: ee321351487a ("xfs: grow the realtime section when realtime groups are enabled")
Cc: <stable@vger.kernel.org> # v6.13
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
 fs/xfs/xfs_rtalloc.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/fs/xfs/xfs_rtalloc.c b/fs/xfs/xfs_rtalloc.c
index 2bd7ab4004..870e0a12f5 100644
--- a/fs/xfs/xfs_rtalloc.c
+++ b/fs/xfs/xfs_rtalloc.c
@@ -1412,10 +1412,10 @@ xfs_growfs_rt(
 	struct xfs_mount	*mp,
 	struct xfs_growfs_rt	*in)
 {
-	xfs_rgnumber_t		old_rgcount = mp->m_sb.sb_rgcount;
+	xfs_rgnumber_t		old_rgcount;
 	xfs_rgnumber_t		new_rgcount = 1;
 	xfs_rgnumber_t		rgno;
-	xfs_agblock_t		old_rextsize = mp->m_sb.sb_rextsize;
+	xfs_agblock_t		old_rextsize;
 	int			error;
 
 	if (!capable(CAP_SYS_ADMIN))
@@ -1428,6 +1428,9 @@ xfs_growfs_rt(
 	if (!mutex_trylock(&mp->m_growlock))
 		return -EWOULDBLOCK;
 
+	old_rgcount = mp->m_sb.sb_rgcount;
+	old_rextsize = mp->m_sb.sb_rextsize;
+
 	/* Shrink not supported. */
 	error = -EINVAL;
 	if (in->newblocks <= mp->m_sb.sb_rblocks)

-- 
2.43.0


