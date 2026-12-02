Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230731;
	b=jlTkNQqDgjSY9GA2qJs83Mc/RNfMrtYbnvdxvH3205fCC7uOHr3SjaDlxhfxPJMbwITs
	 3CgyBCmLBXEB0kdj/Yg3hkJgDtRHoIsmErEF2pAuL8cWJSZy9FyDykJ3ebxu4AAnwmCUT
	 DnvX04bVY1q4uS0EinhU6ffYIj/CkhB6s/jYIVbgiXoOQqTS/yQng06G4ZujZVLIZx6mc
	 YsJJ+APEQ3+4saJ2G5cfGKuLO11AHFzJ/3szR1KDQncLJs7kBeJeNeZX3QIAVoQCQUIMB
	 RL2zWlZYtEz1hVN8044NAhyxRgXScZy1OOhkgMATSoZ1zEAxdLdteH/Xec0MFaFiuZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230731;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ei70LSee92lljGtRmo5IqIs2i86LjbzrsRtjMYLPHM8=;
	b=zvm+6g+8jVOzHob7AlWNTz3S9QT0I1qQfty2DqXoZCc5BKtuTkz6LzjAeqM/X7PiE1iH
	 TJs5ECXeaovEYd/Zsjp+iPT2xwfl/fGR7hpSJ+CQhi+DedhTQVtZZNUQg/7FwX5J52oQQ
	 kaU2Rmv1Sxsu03azahLWm7CLSClKIWUznbe83a/zgHJDNrAxMs6H+3VQbk5GwSLmCgKps
	 L/74sCmOrbhBeTLx1tQe/11sSjg5WV1LpfHyQoT7UMTt0xNPyZ75ywl+QQ/SIdkjrUaEE
	 v1PUOMQwNRHB77IRXHYRl4rZSXyokMXicg3KdtBiJnjhUAIpVLV0LhbqCG3ezKyqRgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KagHUW+F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87031606A323;
	Wed,  2 Dec 2026 16:58:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KagHUW+F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B263A1F00935;
	Wed,  2 Dec 2026 16:58:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796230730;
	bh=ei70LSee92lljGtRmo5IqIs2i86LjbzrsRtjMYLPHM8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KagHUW+Fu8svX6O6D0p73T0vPos8fQBq9as6uXkmkXqAZWnAH6RsBrInGlv6idGeV
	 uFGLSZM7+d/TrMg6Zhh1KtG986Db+hK3zYznmmT23gB6moE+NJdxJ5Pf2i0x0IHv83
	 OWElBAWdcrlXemF/FsXL6zxSLylQCf82lqHbtHs495uylYM3XfqvvewyDB+YcKXTli
	 WgvrcYTPzs4GgtukkYPNhhWlaCucdH/1u/FJCOApTCUQxSdjp5v9JtwGs+bvAYDBJh
	 OvXGey8y0OksNoAFwUe4zc5lWNhA7s7b5v3Bm4aJAjydGKt7AGA+kRxapxJsXIAk4C
	 o4KBvgwnVX4fw==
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
Subject: [PATCH v20 19/23] xfs: add fs-verity ioctls
Date: Wed,  2 Dec 2026 17:56:49 +0100
Message-ID: <20261202165653.767961-20-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261202165653.767961-1-aalbersh@kernel.org>
References: <20261202165653.767961-1-aalbersh@kernel.org>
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
index c4199c5f9079..6a6cb9d797fb 100644
--- a/fs/xfs/xfs_ioctl.c
+++ b/fs/xfs/xfs_ioctl.c
@@ -1610,6 +1610,19 @@ xfs_file_ioctl(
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

