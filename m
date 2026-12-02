Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230735;
	b=RyjurAQwhJngvGlNpb+jZwd3eGn1QBQxd/LDTgdrSYTBJbY1kZHNBsh1jp1NpMv1+xvg
	 tbXuvFucjwdId3NU1mZTOcaFOx+ERs71LYlDJYfHrklQKvj7TQL+nsNfH/ieVO1jf37qA
	 Yk4T9pfyU55zIF4ry9QtZ9K1pwcvtmtgF3ByzfgwPlSgdKNHLWvDodceGFhMKeupEq5yO
	 PRAng9rwOxBCjE5DhM1afNI//7ZbvW62WtHahmFkfcLxKproIvJXOJkPeNJ5FRjt+a2V9
	 zBATS/FXSRaexyI+jDGJQ61XMeq4A1BkLRGuBj98paluh6T11ZvG+/Df5MLdd8ofBdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230735;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2WPQVUYZvUdIxaKgiNTH7bti6DRxAsvvFMcWeztADhI=;
	b=eY0QOdhfRySKXaEBYXErZenRR5VLiNuDANwgaRpDdFYhQvXqs66wr9JEZx3PIPztDn1q
	 PN+/cmVY7gfFJpLOiGn8jEQnvaHe6+AWDJeicgkEL7VY0ZRUn/TIpznkwgNGsTdaZgsEZ
	 9YM4jYUu/lGw626Dp9qCYsFi0OVNdeB9mFVVQ7AbJWSTRFAKQuNsheeKfYhN5AZhqbPJf
	 6e4qkGu5eYQmmatv6XlKzi6pOCAdq6GmjLjdsOipfYN3iREzZy4MQtbf7F/0o+DPIIyh+
	 Zmnq/rvv/bUw2J6Jb6QZvc/BAnsywKNLMBIUyLmXhTxZzT/Nj5R72Jv/niCvXk1gTGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ihaXQit8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5457E606A31A;
	Wed,  2 Dec 2026 16:58:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ihaXQit8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 966211F008A0;
	Wed,  2 Dec 2026 16:58:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796230734;
	bh=2WPQVUYZvUdIxaKgiNTH7bti6DRxAsvvFMcWeztADhI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ihaXQit8MPUnKT0eE8mzRggF3SjJPyN8j7KbkFM0iQv0H/FoBwZbNiBrfr9kTfwSf
	 orAPiA5FNofZyEtInNu0Av6mzU2FcVabmmyHEPdwmyG0dCpnakb6LH4TNro7/Ebtmt
	 5k2JCmDWQpXA3zuT45UzmgcNrhqq8QkYAeE6YeMvOnFp2A44IX5ftMFPCXByrfV5DK
	 XxSpfpjITgNayPpHYYTPlM3/lYB+T0u9rsdnFF/62fE8s36msW5JYW5YvF0IJEKSHa
	 AmTlaV4Sbr7Gt2NJ+lKjpKeMlt2HSc3Y4NtRiEa/m+B9+VWCr+KJ7H6ELRGvmPHNpO
	 +qT6AbkstQA3Q==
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
	"Darrick J. Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@redhat.com>
Subject: [PATCH v20 20/23] xfs: advertise fs-verity being available on filesystem
Date: Wed,  2 Dec 2026 17:56:50 +0100
Message-ID: <20261202165653.767961-21-aalbersh@kernel.org>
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

From: "Darrick J. Wong" <djwong@kernel.org>

Advertise that this filesystem supports fsverity.

Signed-off-by: Darrick J. Wong <djwong@kernel.org>
Reviewed-by: Andrey Albershteyn <aalbersh@redhat.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/xfs/libxfs/xfs_fs.h | 1 +
 fs/xfs/libxfs/xfs_sb.c | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/fs/xfs/libxfs/xfs_fs.h b/fs/xfs/libxfs/xfs_fs.h
index 185f09f327c0..c80133784419 100644
--- a/fs/xfs/libxfs/xfs_fs.h
+++ b/fs/xfs/libxfs/xfs_fs.h
@@ -250,6 +250,7 @@ typedef struct xfs_fsop_resblks {
 #define XFS_FSOP_GEOM_FLAGS_PARENT	(1 << 25) /* linux parent pointers */
 #define XFS_FSOP_GEOM_FLAGS_METADIR	(1 << 26) /* metadata directories */
 #define XFS_FSOP_GEOM_FLAGS_ZONED	(1 << 27) /* zoned rt device */
+#define XFS_FSOP_GEOM_FLAGS_VERITY	(1 << 28) /* fs-verity */
 
 /*
  * Minimum and maximum sizes need for growth checks.
diff --git a/fs/xfs/libxfs/xfs_sb.c b/fs/xfs/libxfs/xfs_sb.c
index 7629fc3f499f..3323b8dcc793 100644
--- a/fs/xfs/libxfs/xfs_sb.c
+++ b/fs/xfs/libxfs/xfs_sb.c
@@ -1546,6 +1546,8 @@ xfs_fs_geometry(
 		geo->flags |= XFS_FSOP_GEOM_FLAGS_METADIR;
 	if (xfs_has_zoned(mp))
 		geo->flags |= XFS_FSOP_GEOM_FLAGS_ZONED;
+	if (xfs_has_verity(mp))
+		geo->flags |= XFS_FSOP_GEOM_FLAGS_VERITY;
 	geo->rtsectsize = sbp->sb_blocksize;
 	geo->dirblocksize = xfs_dir2_dirblock_bytes(sbp);
 
-- 
2.54.0

