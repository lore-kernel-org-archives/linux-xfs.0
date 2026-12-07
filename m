Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663515;
	b=2tS4+NuzOwmWcnr+e8jPiMUkqfOxdzfXCbjBy6MCEwNR0CoXzyE5t1vCxU7VANpNrvo0
	 IY7gDhfM4nGymchJSb5PAZogGhGMDfQDgdI+7UdhSZIZESr1a8kk3E15/YVG6mrFQe80i
	 +KysdYuPam0XID+APORwd20Bd0k6Tr7CHl6Fx+pCfT05J+ywAPlwjxqNgXbf95Xq1wr8B
	 z37zYT73upsESu4Q7DaZ5ycT5qN2KmvfK11u4udFBlSZobeGjKij/cDpmvya8pmzPB76T
	 emwGVXp1LPI/xlaia/U9Gh+eYwQW5baPZ6FxVIl2QyK2jkkMgvBBqLLb8B4Pymum8bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663515;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KPEkd9xIyycrQFgZuZAFndnV+FEVPi116gxP+gxDofc=;
	b=bdRPHPd0Ul/YUx1OS1Ier0xfO8R+HppV+Vn0fcKSa33T3JJVB2c+dknV8uX1cSP9SMjS
	 lSE5xPU1N/U28vemqSCxqcFyzWY4JrpH13tZvWqamUDC8avcqQeaSd2UCaKI06Ip348zi
	 JvC7ygV4Cx+xUySDQMLcXh1zwZm2oCKimPQFpvlfdvYFzQK7TeH2u69HyaVo4MO8L0oV1
	 U00usd9Au79lf7IBxAl1yJJ2DfWwQzaqSX0uVKFjDYkLdVrynDKzS4zkgJnDa4I4R7Nfs
	 5usqZQHnckJf9+STMPmxmg5NljVhtuvxhKpioTzQ0e3ukvAM75rr6wizduhKfBKzJgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kn0mmPIP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00354606A33F;
	Mon,  7 Dec 2026 17:11:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kn0mmPIP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B0C71F00A14;
	Mon,  7 Dec 2026 17:11:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796663514;
	bh=KPEkd9xIyycrQFgZuZAFndnV+FEVPi116gxP+gxDofc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kn0mmPIPg9puVR8P3szeCHXwxj5pqtBmQS0OGyHZcv691pDOsa87qqrynDeW6zcWe
	 Qp5NeSEGvmHC9jwiU97oAA4ktan7HLd6RZ/EYAmJAVMLO3CETAOfWU8QUtWtrLdhjR
	 qPa7N6yFL1Dm/EpwsEI8juMw/njBuFCNBsiYCSGlyqFqqjIzcdg8g/cB8mZp06XC9A
	 guRRwZx+h+YW1J3DXpQlauyu5i59mSobediBFfOYCXReTWLT9EZSIYnSY8SETTFi9w
	 8wLbomUZm07zoT6wV2z+2hcYR749i0afxoMMkSe89kidfK/nrnU7X30ZIkijk4nQQg
	 qAnzac8n5Fxlg==
From: Andrey Albershteyn <aalbersh@kernel.org>
To: "fsdevel" <linux-fsdevel@vger.kernel.org>,
	"linux-ext4" <linux-ext4@vger.kernel.org>,
	"linux-btrfs" <linux-btrfs@vger.kernel.org>,
	"linux-f2fs" <linux-f2fs-devel@lists.sourceforge.net>,
	"Eric Biggers" <ebiggers@kernel.org>,
	"Christoph Hellwig" <hch@lst.de>,
	"Carlos Maiolino" <cem@kernel.org>,
	"fsverity" <fsverity@lists.linux.dev>,
	"linux-xfs" <linux-xfs@vger.kernel.org>
Cc: "Christian Brauner" <brauner@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	david@fromorbit.com,
	"Darrick J. Wong" <djwong@kernel.org>
Subject: [PATCH v21 19/23] xfs: add fs-verity ioctls
Date: Mon,  7 Dec 2026 18:10:26 +0100
Message-ID: <20261207171031.147822-20-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207171031.147822-1-aalbersh@kernel.org>
References: <20261207171031.147822-1-aalbersh@kernel.org>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add fs-verity ioctls to enable, dump metadata (descriptor and Merkle
tree pages) and obtain file's digest.

[djwong: remove unnecessary casting]

Signed-off-by: Darrick J. Wong <djwong@kernel.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/xfs/xfs_ioctl.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/fs/xfs/xfs_ioctl.c b/fs/xfs/xfs_ioctl.c
index 516b25313ea2..d121472ddb8a 100644
--- a/fs/xfs/xfs_ioctl.c
+++ b/fs/xfs/xfs_ioctl.c
@@ -1631,6 +1631,19 @@ xfs_file_ioctl(
 	case XFS_IOC_VERIFY_MEDIA:
 		return xfs_ioc_verify_media(filp, arg);
 
+	case FS_IOC_ENABLE_VERITY:
+		if (!xfs_has_verity(mp))
+			return -EOPNOTSUPP;
+		return fsverity_ioctl_enable(filp, arg);
+	case FS_IOC_MEASURE_VERITY:
+		if (!xfs_has_verity(mp))
+			return -EOPNOTSUPP;
+		return fsverity_ioctl_measure(filp, arg);
+	case FS_IOC_READ_VERITY_METADATA:
+		if (!xfs_has_verity(mp))
+			return -EOPNOTSUPP;
+		return fsverity_ioctl_read_metadata(filp, arg);
+
 	default:
 		return -ENOTTY;
 	}
-- 
2.54.0

