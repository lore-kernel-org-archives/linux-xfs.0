Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797184248;
	b=vLk9k1JjkMdofqINeJvnYNRbY1FWoIPSoRZwjl03m8peN+jZryTD9TxYou6eoEJWVGzd
	 r+nGHXMhmevLiNvmNhHikfnwF0W6PEvqwXoq6Ba8aVx9u3Qw7Q9krSpSerfX/QutlEjnG
	 wSs+jcdcCtsjrgRTVj5eci6QFlS7RxBY1P1n6cko5xwgsbzvQdGKNwixOLO5hWXQhAvKZ
	 IE7G0tQrvOuIUJvDbhLvuorqQ5pSqux9Msw9pq2gPfd4cspj0qrDncQICJqsTC7Pq4rjl
	 EJoPCcM1XGNNm7XWKymq9VG4QcmXcCzF07ezhwd2mfYSNcoV0EgQxIfQrRT5UIdAt6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797184248;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=M4QNzhTJJuKRJyPXq/p8t81gpfMmhKQRcmO8F6IRTgU=;
	b=FHsIFc15OX4x8ZH7crh0JEDEivfZZJyEPBRsmRdrNWnIDSwzvrIUYL4XH7194qiFAoF2
	 F3+6A8OrxUFQE+qHevG9T2eJTsxfi9WKlC6a3w+x74pBsFwo4uzbYB0pUWyBUod3yk3Di
	 53+vGapkqBPJxrFa37kQy5TzIVwLJ5dC9EbM4Ijt2ZiiGhzrPxvTRTKM20LuXHJjyNXlS
	 QpUuW+hNUWRbVx7yPCVFTD4BT2aQupIu81HkNgnzrnCIjRCdOmCm9epzaFjKXfyoNt3d5
	 jfM58Bb2Wc9zWShJUEfTqjt6+hhujfRstyKazD4I8eny//Ip9Dzcu1uOLpo5cngpClg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WN8WD4v9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 593C6606A327;
	Sun, 13 Dec 2026 17:50:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WN8WD4v9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADBA31F0156B;
	Sun, 13 Dec 2026 17:50:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797184247;
	bh=M4QNzhTJJuKRJyPXq/p8t81gpfMmhKQRcmO8F6IRTgU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=WN8WD4v9CJkvMqHA3PEtppNMTVnNceFrwg/edBWi+Fshzy96ESDAUdR6HSGSd7i1s
	 ZHPd+GQsK6UU5BifSAYr4O6sFA0zrSgxgQgDKWD2EDX330KcshHI1QGDer4/LPXbCX
	 8BPCSbwEi/TLscrcULNUvdnIbCQKaWBJk75eGCIClU+uGsN8vkhoLkmnIraqbGmIbf
	 uTST8/U2Ry3zVdK2H6OXgwK2BQaC0myZdWW0UV2VBIHHiX8DCbGRFuc+DRVlUeyPpu
	 l2R1z7SIGIHEcrZUBizEBapV7bFfgjgH3K5yd65/YI7XDQh+pGzFGbTCY0jDtzhxuR
	 YPiy0djL04xow==
From: Anand Jain <asj@kernel.org>
Date: Sun, 13 Dec 2026 23:20:06 +0530
Subject: [PATCH v3 03/20] fstests: add _clone_mount_options() helper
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
Message-Id: <20261213-f_fsid-v3-3-528f214bf54b@kernel.org>
References: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
In-Reply-To: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
 linux-xfs@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net, 
 zlang@kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=892; i=asj@kernel.org;
 h=from:subject:message-id; bh=5MC7frQHs8R3R43LpZn0jdLfALF/h6SuusvNmeeqUwk=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLLlbj1rmcmp/aqWIfVj9IUbYobbY+KYhCw3+tdP/LvsY
 571n9lFHaUsDGJcDLJiiixzPxrHv+uZ0Wh1fuINmDmsTCBDGLg4BWAiVZMY/ooXxhx92JzPtc7x
 xpsYF27V1OoS5XYzxWKmRW3neRkj6hgZXjU2i3rNPVT6af8CXu1nc5WXM7ruPrZb98qaA7NNN8t
 c5gIA
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921

Adds _clone_mount_options() helper function to handle filesystem-specific
requirements for mounting cloned devices. Abstract the need for -o nouuid
on XFS.

Reviewed-by: Zorro Lang <zlang@kernel.org>
Reviewed-by: "Darrick J. Wong" <djwong@kernel.org>
Signed-off-by: Anand Jain <asj@kernel.org>
---
 common/rc | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/common/rc b/common/rc
index 02d9a3562c3d..83a371fd7f48 100644
--- a/common/rc
+++ b/common/rc
@@ -428,6 +428,19 @@ _scratch_mount_options()
 					$SCRATCH_DEV $SCRATCH_MNT
 }
 
+# Return filesystem-specific mount options required for mounting clone/snapshot
+# devices.
+_clone_mount_options()
+{
+	case "$FSTYP" in
+	xfs)
+		# Allow mounting a duplicate filesystem on the same host
+		echo "-o nouuid"
+		;;
+	*)
+	esac
+}
+
 _supports_filetype()
 {
 	local dir=$1

-- 
2.43.0

