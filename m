Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184250;
	b=UOef2/ouJQEmdJyPsAH3X+2Qc8Ru0ZiIOIqFifYukvcROKfoZ/frQfoM4ZIaJ6ZCRIvl
	 f1o3kKHvSNGc71cTK48X8hZh63hjtRMg6L3kcFEUGATFd3N34D20AU3Rp198yUb4mSD69
	 iiGa4gY9q+I3tL8GZu84m+kMLi24wUa6rZuWXUyRaRzi0t6DZLTzJ1/j2sUJtnxzGcdfq
	 ZKG/DC/pNcIaZr3+U4nuhDYTq7txQ/hIdfSOh9TvAmB9tK4bDNtcIR4UXky5Xi9Mn8JZj
	 sk7shQw2po94EFh/kzx1C18/J8qSqav52+Efyh980qaza264fj8U+9aY3Dzxb+5tkXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184250;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=WrjOrXMCq9ZQipbaF3vOGKWJOjy3XuwHaqeHZvzhOyY=;
	b=Gr3soWtzsJqB0dSayHSEwlteKx2OHJXZeXDUxBPAg14VZiPJDxCCYcEw7O8mpE1SLr0b
	 t6+uNXQYH81CvBoRFCMO4peiPjzQJF/CQJgKsDNpvj2jvMDJtJd+3wy63QAzegIsLVtjQ
	 yJ/vEwFiduJJLeb7OUfjr1U/7oV/o70TPGlr0ycgsHlkp2AuSCElY//UtFtbOydp9v3Sb
	 rXeyfAupoGhvJffhsKtPMg1T2U00KBgHfEmrcHMxCNZKs65RoraOhjW7uF4IbBCwk1uTo
	 Ghe2PFKu1WNvVNluWZEqCy5ynOJSkMiPaYo4KUotWk5dTnZ207ifdf2eoG+ZXhq9fTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VYW5sLRT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2267B606A31D;
	Sun, 13 Dec 2026 17:50:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VYW5sLRT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 243DB1F01562;
	Sun, 13 Dec 2026 17:50:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797184250;
	bh=WrjOrXMCq9ZQipbaF3vOGKWJOjy3XuwHaqeHZvzhOyY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=VYW5sLRTexZSWgt0fGiSUtPwChwYGWRtDT+NvyDsysZOrxPF8z87F0UkMxtF0mqwQ
	 fZYLr3WUY7jCSa+Lz1WQiIRhClUo9DGhxJfzGcxOD4If8bqGETGUybmvXXhtrlISTi
	 Da5tisVbhXrefd8Xo0R+GKq83YcG9k1v96z+1AUvcjCipTIeM9Bb0b2VPoZxFPETrq
	 QYtel0srwRP0VWSSYzBrppsDLZo3j5Hq9mB/J2cPa1vvFWJyI0Y5SJj+5So2RJbPdi
	 RMNJYWzgyh5vcLkzztRVzH7xIFQWDgDR7MN6487JnzERg5IFHDd+5Iohqu87FdUBly
	 Bt4q6BnzHUinA==
From: Anand Jain <asj@kernel.org>
Date: Sun, 13 Dec 2026 23:20:07 +0530
Subject: [PATCH v3 04/20] fstests: add FSNOTIFYWAIT_PROG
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
Message-Id: <20261213-f_fsid-v3-4-528f214bf54b@kernel.org>
References: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
In-Reply-To: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
 linux-xfs@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net, 
 zlang@kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=732; i=asj@kernel.org;
 h=from:subject:message-id; bh=nIkZshHbt3MKNDVvOkQrLzTx6+vumanQm1kGiOipc5k=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLLlbj1Pk0vLWMGxSn0+31XNE+LyXPdqAjwMD99Izg3wL
 Hm2Z/2KjlIWBjEuBlkxRZa5H43j3/XMaLQ6P/EGzBxWJpAhDFycAjCRdXsZGX5UxXRJZEqeOJxw
 3rQ3W3XmrxJflmnWlq8YKkSZJX+KX2P4w7Ewr9hrw1WrRXu3sf6Z87ema0PzjELVYI9fnUetrzB
 /YwIA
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

