Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032288;
	b=dN6MkW0OxDbZooFceB7e9RBYDO4Bcnm0elEygYGBzeaUED7lMYe3eRN6Bri/MyxRnVd6
	 CbegNiOGRCWPQFqbR/c3LZLVUDPhUvp8wOqFOWZpi2OaZJCAaXP3vjw6M2CJqw8hSSCWY
	 NNEi6IEm4RR9CxM9Art5xwUslwD2FbvvaDdJGrSt1RNgErgCKIlA4zTKNof9S4xDaRYZo
	 6fmeYOkRjfDM1d4J+xf306LtO8eRCOFs/vXynDNzJ3g2xxdXUk75iDpbUlxkVl2fSY6NP
	 dKrO0SK0nb1jjcCLHs57niHFkOCX24IjLFXjQ83MXCAmhxp900HI+4Ao4BoF/o32vEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032288;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=n/HgKcCo7doXaZ4IqMZ11B7tkBpjm98GqAqTqet2XJk=;
	b=dswyBsowDh3kaCKfK5cXLCc9F7S0IWOiweh6t3rcSZnTAbpLx/wFVPxYNqq/cMtRGJt5
	 bhiQ5e7RJs4EyUb/ID2yTCjrO8aHW17ZYmVhKs5Y7qHJnT23WqQZWRlEhhAPdW+xFSwlr
	 flXxXwRIaPimIrn2S+wLZ1Zoip1gR1BDccPOX8MI3ebUyCgU2WjnsZ7B6iUUArYh2Tqr+
	 C7r/E4l4VtMJFmaojCL3pkpEb/RmGKSFsKCjVwzG/YwoAAsYj4plMF88wPv6DMxAl5FQd
	 Jz8JeJcnTS1/lvXIslGOBfQFg/PUivqdT1XE2dqMdOJYnXrHwDE8m44yyCJpYWC5tlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h7YN1RCS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D60D606A329;
	Fri, 11 Dec 2026 23:38:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h7YN1RCS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30B491F01569;
	Fri, 11 Dec 2026 23:38:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797032288;
	bh=n/HgKcCo7doXaZ4IqMZ11B7tkBpjm98GqAqTqet2XJk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h7YN1RCSKy3xCE4LaM8O5T4avvvozCOCshtCZZRDrqBXHd5YEVriOQg3roQrzD+PR
	 bxGHelX41E6Rr8XJpUTEbd7ZvaDY2EypIGfKjkFjEBlknuDMHjAYZP9GaZw9KzST+R
	 5KfZP5LF5J82Z3KP5iB5653zC7emZbcN5Q39chek7E3l950+D00ureQQZKKHigqawL
	 MWw9Va2PZ2Tu7YzrrCzXanI4JEOeXTbfTbm6S4gWyoPF0uCF38UMercgSSurGTNrLP
	 iWr57d855xlljVyGdCmFjQeLpXwEdqpS6AOXarWZApvK5G+nScuxmc3IKiY42M9MUD
	 q2W7Rj09NgKgw==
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
Subject: [PATCH v22 15/26] xfs: don't report dio_mem_align and dio_offset_align for fsverity files
Date: Sat, 12 Dec 2026 00:32:21 +0100
Message-ID: <20261211233232.76047-16-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261211233232.76047-1-aalbersh@kernel.org>
References: <20261211233232.76047-1-aalbersh@kernel.org>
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

