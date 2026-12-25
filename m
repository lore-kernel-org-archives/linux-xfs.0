Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798157855;
	b=Astx2KDPWMztqRZqU98AXbVGG0AapR5mJ74hy5fDKLiK0hsS9osFZW5P0NfnajdkM0Tj
	 rGRAEaIYMArfcDF19qJ9FArRTM+WjJp0dOcLx+d7o4uc+4N72b/UHGWzwjAhyhXfkil0s
	 mljh/8ZlW2JdHTE5h7eK/8w9Y2wghHTRFoHDau/WOLuUzDZNZSs8fbb3YJX124+qgVvCy
	 OpjeW8L9RDAcAY/tmtlbI/uZmH8sHB6rKyxdZjfLmc3tfCVvCFa67umKakhR4lg9Nq+kL
	 B9kZwaLyo/PWATxYTGWZRsQjY8FcK2wP8SpiT0UZQk13hJdIH9XAk/yqzqfmJKAR2Zw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157855;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+lDy7nEqSApdkOrm7y6N0KIUy0J0mSrmDMe3sKVA6+g=;
	b=wqsBjyANahdk9VED8ns3BwdRV/7p6OoQ3oEyj6Lu+EGLcbpyrqkQDQakRLwepdOzCvMm
	 iJA5a47Cj/CfxOcDRIafQFUmIbpxP3CvPrTUVOLI5xaOqP0WP0dNo/9dKMLfLJPB5PxWW
	 UJdsNqPqgb9vpLO3yYEOvpHCXJkI22aO7ouaTVE0go5z2QDyl1UK28HTigstZOgG1aY0B
	 1URK/B1yg+3RHdXBoAOXT0Oh+Sc6hHufwikb3T1daxMMR3bc7vGs/5vuAo/jsOSyN3Kub
	 xDQHof7OHNmwXBBfu02YHoKtWTecVlzCoOUdCt6t/T3JcSbJ+AZs4AhKdN+mDFoWjoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AbJMMbuk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C424606A695;
	Fri, 25 Dec 2026 00:17:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AbJMMbuk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798157855;
	b=U/JTGcwDbkUfSNNMMC4BrTfYifUKXXWZ/7WPg/Os1Ls0h8vKEcYeegcMaytt10WzEIE6
	 zJKlfwgzNQCx8ODypgRLh8Wd7Xt/xzdqTSer9RsXJGlQA/5ICZ7L67QXdUHH9p0tyySO8
	 IFCF/kdUX1YSbDHVcPzGUbyP8yMhndR33erJ5Mh9d/6Jb97ciayGydvKvGxlcajUhurl+
	 6ibVS28j6oclYUncYyhQyJbM1CeG5hkXh6JkwyJSYY3zgMPLpBd403SqpY3wLg6umUTQS
	 FBiznPV9ezFKN/PsBAJ74mAg7sZGS0hfTg+tMG7Lw79U/mxAWzI2IcQkc+5wslmJR1g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798157855;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+lDy7nEqSApdkOrm7y6N0KIUy0J0mSrmDMe3sKVA6+g=;
	b=eMM0qT4hZ7iNCQTqjXUWNlatEg5Hff2P/iFSpTHAE5UDFlADWGblscKWBN+IWYCF0MN1
	 fuc3u56WgGnhNXwuM2C/GK9ihXbmbAB3T8d2lnRTezlzg8kv40FLYyta1+/YIQZerL8NS
	 JFjvY4oEUXERXj7tEBcueoWINaAyHAnAsslMss1RneQXwm5Y0oR1lONH4ognyqRK0bGn+
	 3OqQkwRnB+NO1Y18idNAl/khY+bKGRYoW4qqe3O2b4KUufPsTsbGoZQm18aT6M9hA7U8h
	 nASi+TNPqHObOz1ucxOtT0RaOjzaFwEuy740GkakzFpQrPtikuI69f+LC+FrZBDwnCg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A94C31F000E8;
	Fri, 25 Dec 2026 00:17:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798157855;
	bh=+lDy7nEqSApdkOrm7y6N0KIUy0J0mSrmDMe3sKVA6+g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=AbJMMbukiG5Scpjl5aC4W2Myt3c7s9AwS5rrHGYj25XJXQV68tlrppS33pGNVtmsq
	 pfQIYtZDXY39tKzsjUg3+gYikxl4DWFWJkYIcCAT9K6pqzDVPpjsrmPQMZnHwB21xb
	 V4GggxYI3aSRyhiaE5bb3syKPN6XA52raj/eVT6YbWwXT+U8TNTlU9Xejx1UCDDZQP
	 aMnZazV/85EoAyhG9ZjW1BKePTd5eUvcHg2l3dOrbSL3SvjSy2WZYcPdAXobJdQ4jm
	 vGYXIqx/W+CTFsRbfDkZm23sUX1TDHxrz4FLe295R+S6jV1GcVLYVQxpZMFsmAYLaB
	 jYa9Rfmg+pCCA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 36F7857754;
	Fri, 25 Dec 2026 00:17:34 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Fri, 25 Dec 2026 09:17:39 +0900
Subject: [PATCH 09/12] xfs: update the secondary superblocks when rt growfs
 fails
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
Message-Id: <20261225-xfs-growfs-rt-fixes-v1-9-57918f3ac3bc@samsung.com>
References: <20261225-xfs-growfs-rt-fixes-v1-0-57918f3ac3bc@samsung.com>
In-Reply-To: <20261225-xfs-growfs-rt-fixes-v1-0-57918f3ac3bc@samsung.com>
To: Carlos Maiolino <cem@kernel.org>
Cc: linux-xfs@vger.kernel.org, Dave Chinner <dgc@kernel.org>, 
 "Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>, 
 pdaejun@gmail.com, stable@vger.kernel.org, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798157850; l=1516;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=O+WZr1jVo+dEUKfidmqZfwzgzdFog4kwehxvCJ4S1aw=;
 b=g/Nrwt2I2SlfN9jAMccOvQZnXtM8pHC8X2fnLmpD3pxmjS3ZdmbbM1Z+vv0zsg//JFgYzlHOe
 Jg1SXqEj7boCtgyCXyWyHCkh/yeIevgoZApok/tBMVt4z7PIHCElkAu
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

growfs adds realtime space one bitmap block per transaction. If it fails
partway without a shutdown, the secondary superblocks can keep the old
size, with and without rtgroups. xfs_repair then restores that size and
removes the files in the new space.

Update them after such a failure too, and reset the metadata btree
reservation.

Fixes: 7249c95a3fd7 ("xfs: make xfs_growfs_rt update secondary superblocks")
Fixes: ee321351487a ("xfs: grow the realtime section when realtime groups are enabled")
Cc: <stable@vger.kernel.org> # v5.10
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
 fs/xfs/xfs_rtalloc.c | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/fs/xfs/xfs_rtalloc.c b/fs/xfs/xfs_rtalloc.c
index bd346fb647..b2a09da5b8 100644
--- a/fs/xfs/xfs_rtalloc.c
+++ b/fs/xfs/xfs_rtalloc.c
@@ -1491,19 +1491,16 @@ xfs_growfs_rt(
 			goto out_unlock;
 	}
 
-	if (xfs_grow_last_rtg(mp)) {
+	if (xfs_grow_last_rtg(mp))
 		error = xfs_growfs_rtg(mp, old_rgcount - 1, in->newblocks,
 				in->extsize);
-		if (error)
-			goto out_unlock;
-	}
 
-	for (rgno = old_rgcount; rgno < new_rgcount; rgno++) {
+	for (rgno = old_rgcount; !error && rgno < new_rgcount; rgno++) {
 		xfs_rtbxlen_t	rextents = div_u64(in->newblocks, in->extsize);
 
 		error = xfs_rtgroup_alloc(mp, rgno, new_rgcount, rextents);
 		if (error)
-			goto out_unlock;
+			break;
 
 		error = xfs_growfs_rtg(mp, rgno, in->newblocks, in->extsize);
 		if (error) {

-- 
2.43.0


