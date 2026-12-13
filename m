Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184257;
	b=JV+NapLKORiafCuJtlDJIgsSK3ih42QZnVTcu/pCtNY8HUtbmScnAlwUAgJI6oGE0HFq
	 d95923Wzs4kIu26DzaFvL49ShoGFIb2++g6cWSTM+Bm7nMtyxnIrkWYpASvhgT7sKbvum
	 1Lv5hbgJE/KhxY4EHhguhx9mit6aBGXGfk6/BxK8bvaT5Ux6KoSsFg5pMw4jn/RTAqL2R
	 YPdBKeAKBVRYyUq6IEpuulw/37EaRMi2XTF9vP2wXso5xkupyFTv2QvvJdqVxA0SJrBDV
	 n3128OE/VK65CRPtOE8iebGZnYE3wjgkJ+RcXpJqjCx6hYIaXi7CnMJvUgJaxNXDgaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184257;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=G6QYBPBjpTHvD8iY/FB7OdFlNR/q5vv/zBXmcSxKHWI=;
	b=KDesWgG4bYuVpTZx9aXUNSkCGWA6MfHXJoSL1W6QxyrDU0FPklpTswK4ye0ghVWQifOx
	 iNmFMwFv4QEXQJIJj/if447uKR3V94p5tLACAysx3r3n5RJXzFWqT+9aeB9fg0PzIdnKl
	 RZ9+rrLTsy4od05zna1Wc4WI4AUmj98j2P7RZA9HuovlmQG+uyr1tmZNlqV+xkmffI3I2
	 1jtJEC2x3e5MSrmXbRhJXFrn99hujAo5U26dEdT7S+bY6NYIS13TTW7/AKqhgOHG+XVLR
	 u1utpZ4S5HBWkTGPrbDuBVD4tuAhSTOSFj/FhntxnrPqsuUA5sWu+SufxYFIbxszSFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lWAcnrgV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F750606A31D;
	Sun, 13 Dec 2026 17:50:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lWAcnrgV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 557AD1F01576;
	Sun, 13 Dec 2026 17:50:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797184257;
	bh=G6QYBPBjpTHvD8iY/FB7OdFlNR/q5vv/zBXmcSxKHWI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=lWAcnrgVbQ5A3z/SMaYinYH8QSwSFZZUV+nCvoSaaxhwbYj9enVlK8nhTjLsND/4K
	 h9lyK719b1PnplZ8P8PW2A3dTvLmeMIvBb8dA42/NAdV9wEML0By1xuDhysnDkrpEK
	 N5gPTGblqtWEcBoQUR9cWiLvh7qK+E3CZWU9aOHvi1y040ylXxSTHGPq+uaUNM6Xs4
	 r88LcigbJU2Jgi3Cti0GazPq1q/5+HM1XYAF5eRCh3Jt0JdvT2Ff2h6H/yHM3SQfzM
	 9kZ29aniwZ+v1cDk9JcmxeqmJZ9DDoU2ZyOubSgEEVLeBI23gJ+0aG0zfI7wOzzVUL
	 pHshq7o2WqIWA==
From: Anand Jain <asj@kernel.org>
Date: Sun, 13 Dec 2026 23:20:10 +0530
Subject: [PATCH v3 07/20] fstests: add SEMANAGE_PROG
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
Message-Id: <20261213-f_fsid-v3-7-528f214bf54b@kernel.org>
References: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
In-Reply-To: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
 linux-xfs@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net, 
 zlang@kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=661; i=asj@kernel.org;
 h=from:subject:message-id; bh=B+Od0CgbLay2JAZCmfuVdK8PZ47kZF2RZSkZrKLxaXM=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLLlbr04cMkydFvnVNEEy9SHjdNu2+8q+btE6L2A38uVk
 wNnamc/7ShlYRDjYpAVU2SZ+9E4/l3PjEar8xNvwMxhZQIZwsDFKQATyY1lZFjpc1v4WdR7VWa5
 0qr1BbOlen8+zzpw0vVcydmz7ftbt2xl+KcsdI/7JPu+e5bTGl9o3f5y/4HrXVbn9S0Gf6XUoyO
 tAngB
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921

Define `SEMANAGE_PROG` for an upcoming test case that uses `semanage(8)`.

Reviewed-by: Zorro Lang <zlang@kernel.org>
Signed-off-by: Anand Jain <asj@kernel.org>
---
 common/config | 1 +
 1 file changed, 1 insertion(+)

diff --git a/common/config b/common/config
index 76b43b8c6ad9..e8fecc168e5a 100644
--- a/common/config
+++ b/common/config
@@ -243,6 +243,7 @@ export PARTED_PROG="$(type -P parted)"
 export XFS_PROPERTY_PROG="$(type -P xfs_property)"
 export FSCRYPTCTL_PROG="$(type -P fscryptctl)"
 export FSNOTIFYWAIT_PROG="$(type -P fsnotifywait)"
+export SEMANAGE_PROG="$(type -P semanage)"
 
 # udev wait functions.
 #

-- 
2.43.0

