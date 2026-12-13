Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184286;
	b=bLeFeuunaOLCzbQW7jv05v+ruHtav+82aHVQucoBm6C2PJSHtIljd4anBHKJTDX9fGY0
	 o/SovO2Jntdx5SZ0O+AzatsmJE+E0zTBiK8qTCIzeKHGoa6wROqleSu9MEmzlPAzCWz6E
	 9KtNOcwQZhauZIqHPQIfCXNm0CvI2yLDRr/6BUBrvnQ1Vj6uiwbipn8Fc7UL9xlK2DPnP
	 kbw9/Px4ImyXPzD8lEriJd6y4Ddh33EcxJu2/wG+v2nKiU0qYFVQnggzkuZoTslMr0CYK
	 pooNGRKmhqk7O+DJUU6NLHiEjPsc2bNoWW/M7agsB7KWmaaCuRziqN1w8iiAUo9fnog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184286;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Xpz/T0+R5cyPBkbM0FzNF6a9tlyoLPJHTChCT3pvXwo=;
	b=SmWF/RtiTK2zkG5EraRz0sxEqUyL1dNBZomsvUR1SXr3zDbmYZuGfJnIGrxUzTMUlDzF
	 GqkFUzZ6CiAiPUjAO+ErLZcybtuDRbOLnGhy0h02IecWpbGtTqu7koRDh9y9pPm7C4Fdw
	 4waiZUM93Quapv2VKF8EKelHoGpbG4olhKDP08WR8BVLUR8gjJakQRml5NbMyDd4kFyA8
	 F1uUHOPgsh0+KkbhUN0mLuaXMIeJSouUByGr/74M4abymvFRcNl7I1BhxYjBBf2IZWyZY
	 RpuUzLhJ5/G6PDO7BEbTRslirMzTz4wmPm5k6pCfhDhMca8o79WsTPNaJmqLZ316LOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MVL6978U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 356A1606A684;
	Sun, 13 Dec 2026 17:51:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MVL6978U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A4851F01577;
	Sun, 13 Dec 2026 17:51:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797184286;
	bh=Xpz/T0+R5cyPBkbM0FzNF6a9tlyoLPJHTChCT3pvXwo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=MVL6978UYYbgPqMkP/uQuYzKN9U6/NHjzeUcCZLGqkrrlYpSn4H73vQsGnFvtTjBI
	 2R3CN6w/J4A3dtPUmMty/ONZ8ay97q7KDMBYbZLNUGqBW/dJ9EsFb887XM9+HcWUVM
	 N/MTCEWCXBsquy4eH9XZ9M5GVecfHT3nECgavcsBZ3DPNBr/XtWc82ZMVr409z7LX8
	 fRVb+RaQ45PEdNmNB7fuXS+UzbjtlzmaeL5gLl4YxHP1hjDbT1X7XeMW7MFFSCDNLR
	 f3ANvv2PeoIlej5DLth2e2goQdki4cKZu0kAoqWxlusJ617sA3TLhv1kMI/da0lWQq
	 U804eqd0YNY9A==
From: Anand Jain <asj@kernel.org>
Date: Sun, 13 Dec 2026 23:20:22 +0530
Subject: [PATCH v3 19/20] fstests: _create_loop_device_like_bdev() remove
 unused variable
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-f_fsid-v3-19-528f214bf54b@kernel.org>
References: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
In-Reply-To: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
 linux-xfs@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net, 
 zlang@kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=449; i=asj@kernel.org;
 h=from:subject:message-id; bh=EZVqzRFlhgSbJIZfbZOb0BQ4tSSjABqwlanvjt8+IaA=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLLlbr0Vvlx0UHk6b2KnTXXVIpf+Y+Wi4gc01Mu2nmfhz
 1v8YmNjRykLgxgXg6yYIsvcj8bx73pmNFqdn3gDZg4rE8gQBi5OAZiIfAEjw2b+K1qcm7b9sLJ4
 9eZii1X0ivSaZc8ijlxT9zp6Oys+9yMjwz2RzjY3P8VHF/ZsYpgmsvNVuNpGyQDdHr4jUx3PXH8
 lxgcA
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921

Remove unused local dev.

Reviewed-by: Zorro Lang <zlang@kernel.org>
Signed-off-by: Anand Jain <asj@kernel.org>
---
 common/rc | 1 -
 1 file changed, 1 deletion(-)

diff --git a/common/rc b/common/rc
index 93c61ebfa0cf..0ce19e89cc80 100644
--- a/common/rc
+++ b/common/rc
@@ -4829,7 +4829,6 @@ _create_loop_device_like_bdev()
 {
 	local file=$1
 	local bdev=$2
-	local dev
 	local blksize
 
 	test -b "$bdev" || \

-- 
2.43.0

