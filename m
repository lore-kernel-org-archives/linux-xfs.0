Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184276;
	b=T1xRZqUa1ND/Qp1vSchUYAj8Z51PxIOJbdIhRNulWeVk/Zgf0ClCYuqk1UIodqHTYcGd
	 eCltiXAxx94zQ0yCdOBqezzFEHGgufEXdpz1whvQcsGd8KMkJ9hnpjVN7TIx5q9jBGtwt
	 nWviBYtL13ZmDgxLV74uSspL1qYfZsCLPvBuhcmZDSF6Fu+C8g5UrzP4R8PJ1NOo94md0
	 XBbWSDzQn+6rNNxLG4l6Q2WdvNPzGDeoaCqOb7DHl9HzCppSB4Ns+XzXVFH232X4iv9Ja
	 iVSXe7/dlwVYFQyhn5tfa0svS5o3jVaABw+6sAN2CQFYWoovCKABXFqcl7gSPjh5RzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184276;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=vU7QTa9zpTA/guKg9ZhsQZdWVBgHA58Y1XVIixo+6Mw=;
	b=W/vb8anyXz19UEu5S3SnSAOyScSjWZ3ZiFbgYxoXGQKLvCtrFNJ/NNKs66HnJQ7oJCFH
	 ag4eHYdTiENmLiL0NF/S4vYxDMAFG71tjleRg85122LubzfC1jqDjNqBorQjVX6cCOnZY
	 nUqtUjYnLDUvP2MgAdaRKGvT9z4pTSWEID3MHpN4KJpo70+HMPPwVLdhpCjCkNxtCrLeo
	 uVOMJ7BWaUPVbPgTBbHoEkjAWvxU9//tNnUXN/mIOI7ywZb3CDzjo4GHNHleGFlgtThAi
	 /fDnBAtzL00Xfa8UoZZzOaQke1ptjlm2bscRFISfgaMhWa49qG+JUVu3jUBFkkKvS2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XFZ/a1zC";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EC31606A327;
	Sun, 13 Dec 2026 17:51:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XFZ/a1zC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABDB71F00936;
	Sun, 13 Dec 2026 17:51:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797184276;
	bh=vU7QTa9zpTA/guKg9ZhsQZdWVBgHA58Y1XVIixo+6Mw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=XFZ/a1zCgIFznyR0DUToAdkfDD1tWlTWHOxy6lb7p1lVIrEfFDYFpiW6XydLm71/q
	 8kEPQMydwhTn79EwVB71cXPSEcp/IViyINNSTZkZAlu8L3dEZ4XOTYzbMvP5opSoFA
	 RnUQWItfsZAgqm8ngypZuKAtBe6ebGFMwBVwCOm+SSlIBqOMmUo+euE9HHAUIuglIu
	 nPERAsuNyt0eEDn3Hr0AWbSVkSccj6SKHy71Bu2Dy7sl3SNuuiFMk+ZtAneuNwLK6v
	 KZ3ldsdfQ9pGxxhTclKWCK/5+17LGsls4xfKd5oO7IKJ0h/U5Q6+eso6Xu3D8PbCPG
	 9p5nBOgEm9Zdw==
From: Anand Jain <asj@kernel.org>
Date: Sun, 13 Dec 2026 23:20:18 +0530
Subject: [PATCH v3 15/20] fstests: add _change_metadata_uuid helper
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
Message-Id: <20261213-f_fsid-v3-15-528f214bf54b@kernel.org>
References: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
In-Reply-To: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
 linux-xfs@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net, 
 zlang@kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=909; i=asj@kernel.org;
 h=from:subject:message-id; bh=zTsgJ8or2dJDOYRHZjlazCHwzfTLxyLs1vbg9ZCtcPs=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLLlbr12mpK466NHkESFqHWDr6Ng6KfYwI8K1TbeTPs3a
 m1l+BHWUcrCIMbFICumyDL3o3H8u54ZjVbnJ96AmcPKBDKEgYtTACaSaM/wh1tfPt6rV+uVzWdn
 tqzSvuXOvloqNlfWBPU3HLzJPP3HQ0aGS3U/mqZOn/O/p+tY351rp7f9L0+OZlW3OKL+dw3bi5u
 FnAA=
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921

_change_metadata_uuid changes the UUID of the golden filesystem before it
is cloned.

Reviewed-by: Zorro Lang <zlang@kernel.org>
Signed-off-by: Anand Jain <asj@kernel.org>
---
 common/rc | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/common/rc b/common/rc
index 443d4bbfd281..85dc8933dd54 100644
--- a/common/rc
+++ b/common/rc
@@ -1577,6 +1577,23 @@ _scratch_resvblks()
 	esac
 }
 
+# Change the metadata UUID of the given device to a newly generated one.
+# Args:
+#   $1: Block device path to modify.
+_change_metadata_uuid()
+{
+	local dev=$1
+
+	case $FSTYP in
+	xfs)
+		$XFS_ADMIN_PROG -U generate $dev >> $seqres.full
+		;;
+	btrfs)
+		$BTRFS_TUNE_PROG -m $dev
+		;;
+	esac
+}
+
 # Create a small loop image, run an optional tuning function ($2) on it,
 # clone it, and attach both to loop devices, returned in ($1).
 # Args:

-- 
2.43.0

