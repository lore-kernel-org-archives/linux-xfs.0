Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469700;
	b=xDVgd3zB3gfZ9O9Zbbxu5MimxCGXKL+wITlcerAzIo+uzcQmI6hSE6l7oyBwr8QNJOz/
	 QVXwaDdlcDRZo/bQTF/IS0XVVYigtQ7dqynPas48LshrRnGYQ+90D2WuEIu6RjPziqpyt
	 31spGB8lknrDPP7+1D71BqZHeLiMMHKKigvph0OQPo7Eatfijvxa60nshHeVtM3/3kr8Z
	 7AtmjgjIA+GZePaIOo74x/2HAuk73QEcBkPkQ0ZAHHcGdN8wUrlxvFOCucYm04r748hYU
	 JCEQDs7gWw8UMaySkQ/R1wGZiZM+ggJOdzNDaQNEbPRP5eiPtjLkx8dukXRx9zuoUNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469700;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=WrjOrXMCq9ZQipbaF3vOGKWJOjy3XuwHaqeHZvzhOyY=;
	b=T4cq9PRFn5QvyYH/zz3jpPDOr2pusdOqPG5w3EqB36DS4DL/ecIPnCWnNo5IYB46/2bM
	 ku34vesnrvTX1pw/wM+QsjQSn3nZkinaMNm+nAp5nIvpNvoarLTUDMnnG2RDVM5kJB82c
	 px48Gy6Z3JpY6FJQFrBIBioD0fy386bdU2JTR/3FlGzzMAmNQvRYslm94xBq+p5vgBrq2
	 km/z3ojixDoue11aoGRW+61nwEekX/PIykP2qH+BeJ07NTwmcp6Hj6Aan1VjZNZHqs75P
	 qxTub+vx6M/L0HQFhOKx0Cv4QxXdbM6rPCR533LPFwfS0enP1U8+zCROr+AWEclY2oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VLOfrWK1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64F09606A6A1;
	Mon, 28 Dec 2026 14:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VLOfrWK1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFFE91F000DC;
	Mon, 28 Dec 2026 14:54:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469700;
	bh=WrjOrXMCq9ZQipbaF3vOGKWJOjy3XuwHaqeHZvzhOyY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=VLOfrWK1UbnM1R59/7r0qWb/xszjzf73XKLKcXyUHAwIkwAI+Zpbkk0atKPmMC5c9
	 ELfYg/C5TSb8BBgNOKCMbXiDPhbdXie2lEx6kNsAWpJhD52cJ2mJjyu4/6s0vSR/sr
	 GRHDRHkq2DXMtzScWcyu9VcJPLTRegdk4oeY69EIHc1v8JNVvx2FUdGnJO2X/r5sts
	 iE4udlmub3XZSJ3u5ZAeutlyQss+dOd6teOg2FYF0VGrYytgyPiRiwjd1y6y7DfC70
	 mMZhseIbmh79MXmkvXtrMAhHUhshICiiq+dHY4MuPtxur+9CxaE5XfNHeqDn9azhDr
	 Qx3OsGbVfbwGg==
From: Anand Jain <asj@kernel.org>
Date: Mon, 28 Dec 2026 22:54:40 +0800
Subject: [PATCH v4 04/19] fstests: add FSNOTIFYWAIT_PROG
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
Message-Id: <20261228-f_fsid-v4-4-91121a707594@kernel.org>
References: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
In-Reply-To: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
To: fstests@vger.kernel.org
Cc: zlang@kernel.org, linux-btrfs@vger.kernel.org, 
 linux-ext4@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net, 
 linux-xfs@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=732; i=asj@kernel.org;
 h=from:subject:message-id; bh=nIkZshHbt3MKNDVvOkQrLzTx6+vumanQm1kGiOipc5k=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLKNKkwiFK1+p8q3OHcqvJc6lin09MT9s7NSTrMnzFj0/
 IrG4n33OkpZGMS4GGTFFFnmfjSOf9czo9Hq/MQbMHNYmUCGMHBxCsBEju5gZHiis99FdY3odJ/O
 SW7G2bHdouUaKdN3vrkpulNMb8ppmQSG//XlR37zupjavNKZrGHxpfmXiIFtU55JUbboI99cZ6O
 v/AA=
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921

Define `FSNOTIFYWAIT_PROG` for an upcoming test case that uses `fsnotifywait`.

Reviewed-by: Darrick J. Wong <djwong@kernel.org>
Reviewed-by: Zorro Lang <zlang@kernel.org>
Signed-off-by: Anand Jain <asj@kernel.org>
---
 common/config | 1 +
 1 file changed, 1 insertion(+)

diff --git a/common/config b/common/config
index 69e5d83319b8..76b43b8c6ad9 100644
--- a/common/config
+++ b/common/config
@@ -242,6 +242,7 @@ export BTRFS_MAP_LOGICAL_PROG=$(type -P btrfs-map-logical)
 export PARTED_PROG="$(type -P parted)"
 export XFS_PROPERTY_PROG="$(type -P xfs_property)"
 export FSCRYPTCTL_PROG="$(type -P fscryptctl)"
+export FSNOTIFYWAIT_PROG="$(type -P fsnotifywait)"
 
 # udev wait functions.
 #

-- 
2.43.0

