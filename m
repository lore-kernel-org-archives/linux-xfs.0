Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875300;
	b=jLoC+j72OZac0h/e3t5lVY4WQoy+Hh2rsOF7yQmClZBrJ15Vpt2AvOUD5YaX3cqlQ0xi
	 O583BG8L4DZsxhtI+m4jv4Dg6OepF3+dRhxDQUd1kWU4BrRud3by9/765kM3t/cwPgMjK
	 OtZEnVdTi/MZsWInSf9S5gK0u+PGN3hy8qJfjwZfuSMbmNDVkarF95xHIpkQ3cFw5Jpdh
	 GdFE2lIv5776sfeUrs2czgaClTTRQZ404kArk3uluSbKgE/tn70Eo1R21Y8+UOZvBazHo
	 SA5ktRZLzdyXrzlesNgMf87MBLituEMME/DdgWaajb70vz9JPp34A0Prh9XFgmvJrPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875300;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mLrhMaMd/YSPd5k1lTrbsLJ1V5WmlxaSmAHENq3gEes=;
	b=BtDmgFToNLFzoQtZxZcoW+pEPf9KgJHI1N2cfo+glBACaniFM56WGGNrm6dWe/aLTTH3
	 GY0n9pA/TfbeYaH8rJE+wCA/Tr/f5/uaYOIEMKmyHcJPAn+ct0nOanOikyitbsZtAcJoa
	 sSw+3/NlyrexXwNnxS7SxsHaKaAXKHY9oxONb4rIZUqvDEBAIdEVsKanMibEi1nvSrsTr
	 UQyvxfKbKZCm1RbZpPW4RzXi5tVDG0aVi7SIR+IUXYYtTqBbc35PTbDO5rEj5g7Js0Ji1
	 zyOiddZOf4lDra2AkI6jmLJbdAk4qE0X2ZiLLe6cTRI2NmY5WCE08sZHLfut+v8qZHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mcar2nR/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10D1260D51C4;
	Mon, 21 Dec 2026 17:48:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mcar2nR/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E9BD1F000E7;
	Mon, 21 Dec 2026 17:48:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875299;
	bh=mLrhMaMd/YSPd5k1lTrbsLJ1V5WmlxaSmAHENq3gEes=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mcar2nR/Nz7K5iSwl6Uuivo8TU4+I0AVpJ0lgoxnUyfWbwuWJxuzzJl8yJEXDXVZF
	 CsRbGubTcdYpH+YIdUFbY3IymvmJBxTcvOWsnzLXxJ5ThLdnAbIVoQHQjjE4PLLzqa
	 D63tmQwA7VI/G2aBI5EFDFVGCX7XwoJQPPSsYwij77aqWKoXmjNm6J8Cq2ePim31MI
	 EiShtT5nRLzT0T/R8jy7/H5Jq8RclTGGIS/yldusRrum7YqVmYEs8SSp45A0y/hDVB
	 drtTqOJALVbhxolxzdoqtalRAH5j89dOkpbj9m1K71lyRWimpPPLizIQAeJOz1LIPR
	 M8tBJQG3QVjWQ==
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
	david@fromorbit.com
Subject: [PATCH v23 27/27] xfs: enable ro-compat fs-verity flag
Date: Mon, 21 Dec 2026 18:46:45 +0100
Message-ID: <20261221174645.47242-28-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261221174645.47242-1-aalbersh@kernel.org>
References: <20261221174645.47242-1-aalbersh@kernel.org>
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

Finalize fs-verity integration in XFS by making kernel fs-verity
aware with ro-compat flag.

Guard addition of RO_COMPAT_VERITY with CONFIG_FS_VERITY=y. This way new
kernels knowing about fsverity but without fsverity compiled will not be
able to mount filesystem read-write.

Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/xfs/libxfs/xfs_format.h | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/fs/xfs/libxfs/xfs_format.h b/fs/xfs/libxfs/xfs_format.h
index 1e017f4e328c..a94e20c2a790 100644
--- a/fs/xfs/libxfs/xfs_format.h
+++ b/fs/xfs/libxfs/xfs_format.h
@@ -375,11 +375,23 @@ xfs_sb_has_compat_feature(
 #define XFS_SB_FEAT_RO_COMPAT_REFLINK  (1 << 2)		/* reflinked files */
 #define XFS_SB_FEAT_RO_COMPAT_INOBTCNT (1 << 3)		/* inobt block counts */
 #define XFS_SB_FEAT_RO_COMPAT_VERITY   (1 << 4)		/* fs-verity */
+
+/*
+ * Kernels built without fs-verity support don't know how to work with
+ * fs-verity inodes, so don't claim the feature is supported.
+ */
+#ifdef CONFIG_FS_VERITY
+# define XFS_SB_FEAT_RO_COMPAT_VERITY_KNOWN	XFS_SB_FEAT_RO_COMPAT_VERITY
+#else
+# define XFS_SB_FEAT_RO_COMPAT_VERITY_KNOWN	0
+#endif
+
 #define XFS_SB_FEAT_RO_COMPAT_ALL \
 		(XFS_SB_FEAT_RO_COMPAT_FINOBT | \
 		 XFS_SB_FEAT_RO_COMPAT_RMAPBT | \
-		 XFS_SB_FEAT_RO_COMPAT_REFLINK| \
-		 XFS_SB_FEAT_RO_COMPAT_INOBTCNT)
+		 XFS_SB_FEAT_RO_COMPAT_REFLINK | \
+		 XFS_SB_FEAT_RO_COMPAT_INOBTCNT | \
+		 XFS_SB_FEAT_RO_COMPAT_VERITY_KNOWN)
 #define XFS_SB_FEAT_RO_COMPAT_UNKNOWN	~XFS_SB_FEAT_RO_COMPAT_ALL
 static inline bool
 xfs_sb_has_ro_compat_feature(
-- 
2.54.0

