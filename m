Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469707;
	b=JzTZLKUidEcZLpoPRar1mNlcG7IJWcjH0SHkS2cQPdGL5Nc3xvlIswduO0OLuRHhSAgh
	 DLlojOOfRC+9WGgUlPC/f145CQ/mjZI43o2KF8xSMumXT1CPhH6m2dojNgif9mUC2G7z1
	 uRpumAnpgM1P5RxR4HBAIdeEcRbV23WT+nRQv+aCghSZ9ZcAmibRDW+LXJOAU76hmn3s1
	 JoLEH4RRHiGwqWeAteLr5CGfzweYDd0xhbxxjG9KSNjdzM3hqzyhQhvCsls1IjGq/ciEM
	 QPgdwgu3IaWNBuMXFLG33uzu3lPCbJlItT/MgxBphhs63K+kt0qrYXqWoBIHu7HLr4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469707;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=2KMRiHN8eyOXiCicc2RT2YEgrGd3k5dbBXbJL75P93M=;
	b=nhsDH3jrfwgo60LWKbitfznthv84UK49IZFIUfM+ZqYhVrTV5feAtIRrbqc/T/CgiUCT
	 5Wq8nsLPr8qPT7368hdX52yDmsL9A9eWhm2gCcvfiG6fWgLZf8L2Kpce6Mx0WQxX+4JQF
	 7gmnnd26VRMgujtWjdHE2edVCsUrTsihVUh2whhO/dl4GFoKAeB+EzP8A01XavHwHL0a2
	 0/59O93ZzS6QqwEMyHeLxMmc4EpaTlJ/NrbnExQraq5D6DAQhp1RatRHMsXIxV8m+eS3z
	 QOQP+sQe3Hy3rKrrryowYs74JrAmrB4LIikPpVcr821EPR0fQVpOfZZyLmTJbYnSDRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bk1mWawb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7676606A685;
	Mon, 28 Dec 2026 14:55:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bk1mWawb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 501351F000DA;
	Mon, 28 Dec 2026 14:55:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469707;
	bh=2KMRiHN8eyOXiCicc2RT2YEgrGd3k5dbBXbJL75P93M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Bk1mWawb0HauBWzoVnIptdkdcOUmQ2d3CDuhmq3yR2X8pG3XSGwyPjvu8kpDnjVYx
	 kM874Q8fAT2Lkir4kHHRO7ZYLtIDLukMJ2Q0ZTAiaCtU4TziqrullEiCjxmgLjLD+S
	 ZTjc5vAmfjXgM0STZt8q8HDMEXiH74BCpIw02Sb0atiJx+Mgs1rvMfeOuouRKl/k/N
	 0EnppANazbRoJLaILiIzzu5MX6wlOsoaUuyGYZa1NT8+a95owWsOLloZVwg0IeuTv2
	 KUpcVXYWMCoNirF67n1vEZV6/yIgw5WOAWl/7ebsBKXA1NVHXD8f4UJMvunbeZp/xF
	 gbGAqcLHTCQBA==
From: Anand Jain <asj@kernel.org>
Date: Mon, 28 Dec 2026 22:54:44 +0800
Subject: [PATCH v4 08/19] fstests: introduce helper _scratch_mkfs_uuid()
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
Message-Id: <20261228-f_fsid-v4-8-91121a707594@kernel.org>
References: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
In-Reply-To: <20261228-f_fsid-v4-0-91121a707594@kernel.org>
To: fstests@vger.kernel.org
Cc: zlang@kernel.org, linux-btrfs@vger.kernel.org, 
 linux-ext4@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net, 
 linux-xfs@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1367; i=asj@kernel.org;
 h=from:subject:message-id; bh=sbrpC76llF7OUy5tmbewah/78qfA05QT4U798/Qf3tE=;
 b=owGbwMvMwCXmOfnq/Mk6moqMp9WSGLKNKsxUFH/s73Jx/1XeOKPjr7BbnIP5lOjOj3Gztxdfr
 fXYby3UUcrCIMbFICumyDL3o3H8u54ZjVbnJ96AmcPKBDKEgYtTACZSkcLIMNdwwqlVt9ZEpk7T
 2ff2U9XJ+tnb97MU6oeZ7erNPCPH7sLIMMkmneXBvaM289ZPtVyoeF/szOcz+xcF9f7ZyCGeK7x
 SihEA
X-Developer-Key: i=asj@kernel.org; a=openpgp;
 fpr=9DF1335FEE8C98813ACF91D84993D59F932C2921

Reviewed-by: Zorro Lang <zlang@kernel.org>
Signed-off-by: Anand Jain <asj@kernel.org>
---
 common/rc | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/common/rc b/common/rc
index 066d20a0440c..b0fb401a6afb 100644
--- a/common/rc
+++ b/common/rc
@@ -1449,6 +1449,36 @@ _scratch_mkfs_sized()
 	_try_scratch_mkfs_sized "$@" || _notrun "_scratch_mkfs_sized failed with ($*)"
 }
 
+# mkfs filesystem with a known uuid
+# Input argument : none
+_scratch_mkfs_uuid()
+{
+	case $FSTYP in
+	f2fs|ext4)
+		if echo "$MKFS_OPTIONS" | grep -E -q "-U"; then
+			_notrun "Config contains mkfs uuid option"
+		fi
+		MKFS_OPTIONS+=" -U 12345678-1234-1234-1234-123456789abc"
+		;;
+	xfs)
+		if echo "$MKFS_OPTIONS" | grep -E -q "uuid"; then
+			_notrun "Config contains mkfs uuid option"
+		fi
+		MKFS_OPTIONS+=" -m uuid=12345678-1234-1234-1234-123456789abc"
+		;;
+	btrfs)
+		if echo "$MKFS_OPTIONS" | grep -E -q "uuid|-U"; then
+			_notrun "Config contains mkfs uuid option"
+		fi
+		MKFS_OPTIONS+=" --uuid 12345678-1234-1234-1234-123456789abc"
+		;;
+	*)
+		_notrun "can't mkfs $FSTYP with uuid"
+		;;
+	esac
+	_scratch_mkfs
+}
+
 # Emulate an N-data-disk stripe w/ various stripe units
 # _scratch_mkfs_geom <sunit bytes> <swidth multiplier> [optional blocksize]
 _scratch_mkfs_geom()

-- 
2.43.0

