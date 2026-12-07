Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663483;
	b=o8Xr6iEZZHOMbGfjtElbspcwxjT4tRrRkFhtWPidzplezKYMc0nC5na/Trb7hBiKS9K4
	 myS3Md/qUzujfCzENeAQu3Eol0n7H35zBUmBS/KjgfAIPgfvMDl5P+RaLX+DiLm7nJZaV
	 BgfgbFS1ZfK6pFx71V5wLCEUa5R/CCRgAw3hGRYDTMp1DKzQgGK9gJXE9uyVAqajc/JSS
	 +pLxDLrCoPwIZ2nslkBxDxQ97lfHCfwwzPHmEoId1fw+76UCDpoZqDmxBCMCbl9+P3ANR
	 VFPAMZcA8XiBKg8ww+FoJe7dCt6Nw5A/vIEJodFlR8Xsq8uQDOflkkAqXzSbGdBqwnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663483;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rJCoMTsGEnPSPCv73gqZSzLX62CcaufyHsIYY5LIXKs=;
	b=I5DJPs2RLpTbh2FOEsB03NvNjudXrLt1i4oM1sCk6Gg+mpvbfGfwHWYZEpYBj+j64Tuz
	 vj9i5NlR1exQw/5SqsZy4JGwOS/JTiZE0wNcQxOr/dGLzcc9qSrgX6H2zcHWyHaB5e16Y
	 /pGCu2YVUaKLy/ELKwXQ15BOQzP5fyW06+NMaqRh4tG5BPP6BKl+xgnBBuTv8bzEY0t0q
	 VN0ndeQuxj+10d+eOpbABReGFqgQp2yXv5LNiuT/sIASPlu+Y4eQefUIVu0esd1WnBXKl
	 pEhuxmS6fj8G6C+QPeFhRmkEusk41zPEy0OqhQW+fFCSLKprk9MYwXpwhInnQk/9c9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gpLR5eGq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D8D7606A31D;
	Mon,  7 Dec 2026 17:11:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gpLR5eGq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DDC71F00A12;
	Mon,  7 Dec 2026 17:11:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796663483;
	bh=rJCoMTsGEnPSPCv73gqZSzLX62CcaufyHsIYY5LIXKs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gpLR5eGqL5QWwJtzz3LckLt9xwKisy/EefomDkPcuskahtW0bDmY7loZ6cGH3atTp
	 Y0xWBpl/R9GiD4xT47xAR2PSajI7NUPUD7Lf2yDs0vDcYk9kqlzdrq/ufx3IPrL2e6
	 4YRPUQanlrtvmyqw/qZTBAP3rece+F6vcOexAzvqXeCIeT7QC6FBqO1O4m0CRr3jlc
	 gQd2PKZ/05mYQ40vEqghHUZiXGd3S6xadDUqYgm1UT17zFGrB/D9pr4x4mkRUt7t0u
	 EjTfcnBNNiDw9mLQqgrPqbfkbdVTxP85sKpuSHjMngrs0RBvpDjeH730uYkXaROfrG
	 3Ocr7q9l4+w4g==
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
Subject: [PATCH v21 09/23] xfs: don't allow to enable DAX on fs-verity sealed inode
Date: Mon,  7 Dec 2026 18:10:16 +0100
Message-ID: <20261207171031.147822-10-aalbersh@kernel.org>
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

fs-verity doesn't support DAX. Forbid filesystem to enable DAX on
inodes which already have fs-verity enabled. The opposite is checked
when fs-verity is enabled, it won't be enabled if DAX is.

Signed-off-by: Darrick J. Wong <djwong@kernel.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/xfs/xfs_iops.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/xfs/xfs_iops.c b/fs/xfs/xfs_iops.c
index 8c2c06cadf70..bb9c1da6c852 100644
--- a/fs/xfs/xfs_iops.c
+++ b/fs/xfs/xfs_iops.c
@@ -1391,6 +1391,8 @@ xfs_inode_should_enable_dax(
 		return false;
 	if (!xfs_inode_supports_dax(ip))
 		return false;
+	if (ip->i_diflags2 & XFS_DIFLAG2_VERITY)
+		return false;
 	if (xfs_has_dax_always(ip->i_mount))
 		return true;
 	if (ip->i_diflags2 & XFS_DIFLAG2_DAX)
-- 
2.54.0

