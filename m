Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875261;
	b=I85+ghKiiHEGa/kAk1l9VZYqoQ9az5r0fRAXvpMjq4DcToKP0CdbCAhnUwoQ/lWRftwq
	 bw5ucRWBV8aemYT7lFBPgn9hZiqAy/yoWnRUX2rydC/TPcSafL8ZE5CtauR+Q9iqQhshv
	 To6hlAIAMyTqAWWXNfe5Di9g791GfFBgZS8moVLWH31D+nU8+z82aTofDLoocYuFrS5At
	 0VymRnGkTOnKhaOJNj2GDNItklRVIu3uU4DUp4kBiJtaDB3l+iGpHKPa9byXuXeoImwrs
	 Qa0XjYEs21OADNs3z+yX2q9KvMzuh97gs0mxB+1bCNl50Dnv2tiJ6bbbpvU4l+KFf3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875261;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=n/HgKcCo7doXaZ4IqMZ11B7tkBpjm98GqAqTqet2XJk=;
	b=YE4P/by7lOSiuBS12BFO8QBOHkmV4vONfE9d20EVu1z/NHwx61Diez3gd/Pd1XcayAb7
	 1UyihOSL+PEGtzGzzM4I1t6Yv5ckvhitm2uTk4wwwt2BbsgzIjwxB9jUDhPugfXvF6jq/
	 yTUqNO9YKdxrZMZXxy/r+d6sNck6VwIhFzZeYQmf9QsDQJ3+sLY7Wbd6Lrt9YTNBTM5Gi
	 vYXuKEpiuh0rt+v7Ljto29FSa6ji/iafvz3tgBM8SRfCtLCtYbHOZBiOip2f0qXDfIug9
	 B8s7li+s95iRzE4mq6ORR46JBqy+OftExih3bAvRq5/Dl2u1PYNImHbQOSMJv481WWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f2KyC1O9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D66A96195CD6;
	Mon, 21 Dec 2026 17:47:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f2KyC1O9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A50451F000DA;
	Mon, 21 Dec 2026 17:47:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875261;
	bh=n/HgKcCo7doXaZ4IqMZ11B7tkBpjm98GqAqTqet2XJk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f2KyC1O9X94sIV3IsXYBAEoXbV2DwsZJ7AzdaMTW2kcFZzWq5zdjAmXIi9kNFcSlm
	 KkbB4u3PSPhdYTBgtHLUGOVDbdQTI7I90XjG1wVOjcKFi1XTeHzOww4YR4YQeXDi7P
	 NM87WG0giyF3YQLqQBwdiLaW5slUKnjnujMFIB9zfyibeJEUzRmW8xNnQkwyCr7u3u
	 MXR+Lz5Od/EnSPFt1F7NTrig1ORlfQvVeildBikxEV2iaz8PCzGs0PgRxaFhNbkoy+
	 YX+UvtBR0dHQc6S+KtcIzL/6KDCz+djVSSzw837E+pABgWkqBedk19VPYDhCvTk8+c
	 wDfQ68Hiw4KDQ==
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
Subject: [PATCH v23 15/27] xfs: don't report dio_mem_align and dio_offset_align for fsverity files
Date: Mon, 21 Dec 2026 18:46:33 +0100
Message-ID: <20261221174645.47242-16-aalbersh@kernel.org>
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

Sashiko.dev reported that while fsverity files falls back to the
buffered IO for Direct I/O, they should not report non-zero values in
dio_mem_align and dio_offset_align, meaning it's not supported.

The STATX_DIOALIGN | STATX_DIO_READ_ALIGN flags are used to explicitly
report if DIO is supported or not. They can not indicate that fallback
to the buffered IO is used in this case. The zero alignment values also
mean that DIO is not supported on this file, see statx(2).

Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
Acked-by: Eric Biggers <ebiggers@kernel.org>
Reviewed-by: "Darrick J. Wong" <djwong@kernel.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
---
 fs/xfs/xfs_iops.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/fs/xfs/xfs_iops.c b/fs/xfs/xfs_iops.c
index 362afa4c33d9..3d3ed311a16f 100644
--- a/fs/xfs/xfs_iops.c
+++ b/fs/xfs/xfs_iops.c
@@ -35,6 +35,7 @@
 #include <linux/security.h>
 #include <linux/iversion.h>
 #include <linux/fiemap.h>
+#include <linux/fsverity.h>
 
 /*
  * Directories have different lock order w.r.t. mmap_lock compared to regular
@@ -579,6 +580,18 @@ xfs_report_dioalign(
 	struct block_device	*bdev = target->bt_bdev;
 
 	stat->result_mask |= STATX_DIOALIGN | STATX_DIO_READ_ALIGN;
+
+	/*
+	 * The STATX_DIOALIGN | STATX_DIO_READ_ALIGN flags are used to
+	 * explicitly report if DIO is supported or not. They can not indicate
+	 * that fallback to the buffered IO is used for fsverity.
+	 *
+	 * Return zero alignment values which also mean that DIO is not
+	 * supported on this file, see statx(2).
+	 */
+	if (fsverity_active(VFS_I(ip)) || fsverity_is_building(VFS_I(ip)))
+		return;
+
 	stat->dio_mem_align = bdev_dma_alignment(bdev) + 1;
 
 	/*
-- 
2.54.0

