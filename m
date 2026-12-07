Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663490;
	b=P+ul7bJYxuWMur7nX5X8/B/U6kZW+zACxrBVxn1udJNLpDtbGCbGRgvyUcBXCycV1Ja4
	 NTBS1IRPFPrD1jVq8mC/X56XMZFu4v/UjvoJnh1r776vu8Txgo8E6WP00wnzc20ECs7Vi
	 nPLGismW3Y2rZVfQz3u6Te/QqlLCqW4nGdWF9D9ZVtWrAI4odQ4TiVAR+peu/UXERnME3
	 qKVK39UwJCW62y7H+pGiiG9UY1IAO3XCT0TSVxV4IhD+zYlkFVvSM+BQ4oczvzvsLiPBB
	 ZWESwTs1vvPxrh1Xi28yoAneSBvRhSDhBVFqYJIMuRHnL1uuBrXRwGff6Q2vLZr+Mbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663490;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DtQWq7KfSamqvC6Cl+KjTEX8Y2e2WcJp4OGo/9mHqXw=;
	b=LRZr3U7fPFjNKyYv9TABMINLg5tGxAJ9Y2mPlIUIxxJo8t/mkPaICDaN9B9F0FTbIIiG
	 31jpj9OLphvFXlRZ4nPe/8FsHzVeZHhTp9uVMSlr2nwrPW1x8K8IG/+OIDMPjXDUHSmA/
	 bq0ahXGQil2J0qrv+eDcve1n+sQAPiiNZXpB1LdN3LcxRb/SRqG1gIP53Uk+2yNrexdAy
	 3LrxlEbEUeEiy+5+stFENesyUdAIDX0Q5XXVVsfeaiJl5JAB98vJmcphKjBgPYNYoXGcb
	 0mysQTdtQJIrj8W0dlD6vFBpyRVjtjdMp8erTwqW8K7Y4Ga3pmX3jWcIeshlMF56fqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QxnZiE/n";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 469F3606A33D;
	Mon,  7 Dec 2026 17:11:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QxnZiE/n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16D6A1F00A10;
	Mon,  7 Dec 2026 17:11:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796663489;
	bh=DtQWq7KfSamqvC6Cl+KjTEX8Y2e2WcJp4OGo/9mHqXw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QxnZiE/nW+XK50IJRH66hDO4yunMuOc2Zx0MDtGinXEtyY1LBO3LnUqxuRFCIz8hu
	 fIDr5Jo6WD/eibBVMTnN0bPFT8U9jB8kk0EFeguRfLxtAYJZXh8iADUAHrj6197TnJ
	 mnjkpwCeOcAn0wQM0DGQTBCOkIn6rrv2uuYYn7dHyG4sYeiFQnFwwhI5SLqZcuwCNu
	 nYhCnq4rwdwIVtA/sjkSKtWeMeGAzKuKpEilRVOr66jWnksM1ziKGtWbdGFy+SRwMv
	 YYMoHOuCUbVvpAyX2HF9llTaP/Nfoc0XuQ92Hkn0t9msK13Oc1V1iiXgO8fAxmzdr9
	 H9IkR7iH0LKiw==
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
Subject: [PATCH v21 11/23] xfs: don't report dio_mem_align and dio_offset_align for fsverity files
Date: Mon,  7 Dec 2026 18:10:18 +0100
Message-ID: <20261207171031.147822-12-aalbersh@kernel.org>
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
index bb9c1da6c852..23ec065c5001 100644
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
+	if (fsverity_active(VFS_I(ip)))
+		return;
+
 	stat->dio_mem_align = bdev_dma_alignment(bdev) + 1;
 
 	/*
-- 
2.54.0

