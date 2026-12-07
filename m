Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663518;
	b=mhbja/ZKfRqUHLjbrjRp9fO4SGWpQMagl5kTG11swrp3V0xUk6S/MivmzQOYM610cTNT
	 ncg+Ye59Oc9JUO4L9EZI2CXJq393HG3Or6OMpMTLswVX2YchI+QUvk9Ui923A31r8bEbW
	 2KwjNuU/lxocY7rXd2bTWCvYHwSSA1vQhiOWaoWmnnt9bJB6FhA/1nUmRLL1ETbOM9r97
	 cQfwDgnrMWX3fB98lE+M+VUMNykZczazK4KmQQqNW0FYPTuHUM455eVGAO2eErVC8/94v
	 Y55DPz+jWEpXm3WYuwkX44LZnnr1mb8pl3+T1icRLY1pOQLnloL9OS7Xi4C9o0ix/nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663518;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2WPQVUYZvUdIxaKgiNTH7bti6DRxAsvvFMcWeztADhI=;
	b=m2+i2OxpvV31EDUCYL/WpG3nABqm5c//kGVMS5vVcXr05rFXbrkHisqTizBLJ8n+inGP
	 UF52+6ld9V16UV2FnMnVMmnrGolGz7FO9XS3tHdIHBjimmI8TMTcR44iXKyMP66dWDPQI
	 W0dS5mr4Aklfim6CbQiUW0QkUYPUCeP0NQtZGc0OG4hnuswCLw5Y60pE0v8gFLplw3sJ8
	 JQ6wM7fU55X9Q6zGdhXEPSABwlhC/lMG2CIxa24csgsFWe4aHTam82ae9W/60jsZsagix
	 chqHDQvMFxDN3LnT0ht1A4jwZTozoX/7qcMNd1poa9nmJXT1y10ibgU0qvs6/xVYWIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=haGDYLG6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0B6C606A321;
	Mon,  7 Dec 2026 17:11:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=haGDYLG6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50BD81F00A14;
	Mon,  7 Dec 2026 17:11:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796663518;
	bh=2WPQVUYZvUdIxaKgiNTH7bti6DRxAsvvFMcWeztADhI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=haGDYLG61NgZ8myNkLSphsgu7rXX/Ie4tkPO6hCsI82yyuSgiHhJQopuWufWRnikm
	 gpeXW0fvHm0E30z+XvN1E5NeqYbOsSR7lkOT1XQex2lDxW5P/gFMVnLuO1DBKAC4rd
	 9cBnbI8/sMu8SAYzDvqvOAHz4m0t2eOxPtM55ORDxAFK6f4nKs3TcktP0sMBQ46cBP
	 LHxxaGVL+s2rRJl3ZAakUzi6MTnahgEgUt0OWaJTWqLth9fXa3elYXpHi+IQgftaoh
	 v9vzaQ7Rw2O/7/wiyWsXmA8vHy20yQ3RnYezgauNjZPkthVrolvX+jKntoYod94eml
	 iXjTSHoQ8gb6Q==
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
Subject: [PATCH v21 20/23] xfs: advertise fs-verity being available on filesystem
Date: Mon,  7 Dec 2026 18:10:27 +0100
Message-ID: <20261207171031.147822-21-aalbersh@kernel.org>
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

