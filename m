Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875255;
	b=pkbouNjDVMXR7LqgL8yJBRMi5TpSjZory00jlQTrRQK6GxHJ2b9ooDQ++0MIyxSblwOM
	 HG4BwZTs4P3fHd5udf3+cvGfGWI2cwm1Irq5FxGwZyxU+AvDN72K31vl7h6B3vKCG+Wxk
	 ROHef4RUeUpogOeIT2lIr5w6KbL+AcgaJTTMEX36j6MQoi2g5v2+if5KwP1v40i0XHpEc
	 lobyv+aQsv65VCzTODd4v5zTvPSSIAFVXz97ObUUPa0bCZeWTin9iPUmTp8a/I8vzJ08y
	 eOtrpIwlMYeJIAL0wAmBkKb7pEwtLuk6BbCWxiz1SMgWtxXdrks/OAySEd7oeC2s+Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875255;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ieRE3pQ5czgNSBJJG0e2Jc+17wTYROerpEwmIFh8+NU=;
	b=H1ib7ty3L83jIr0YxxwB/49fnPSOduVKroC0OdKrvww6DlqXPqCT6T2JLxeg1SewhgyC
	 cyV1NBiLnw3KdsMiRGBMLhU/3Ybsk8vaHrz3+Jp1Vo0cEM6O/6d4dmAeIsYz68adOoCiA
	 DWuva7NLpV2+Ay0Qh5vna9of1/TKLs6Fr2RFDrB7NBfACevUsgaennLPUs4/b3CVG77Y+
	 4ccEotdVa8S3ljDax2+3ZxDidwZYdAt6CyLE3Q3KgnACgZoQXi25fPFZzfK2lQQZEZPaT
	 9cWkPVoZza8JmWgRAJJlUnSvaVjFgVQckEOoHJiSTsnz509rR+m1dwkJPBDcY5bXawA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NzXjBhZ3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 114CB60D3359;
	Mon, 21 Dec 2026 17:47:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NzXjBhZ3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 205361F000D9;
	Mon, 21 Dec 2026 17:47:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875254;
	bh=ieRE3pQ5czgNSBJJG0e2Jc+17wTYROerpEwmIFh8+NU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NzXjBhZ3h7sZACda55x4s/VlcwnYRKjCNNbuGhWhkW3IKnbkvkNZSCIlvRZZz9HEQ
	 ToVk/Rnh9EWsjXItpQw2YHE2tUcTgGx0oQA5tTtyoUMjb7w6F5jpk0PX6y/Hl0rKwM
	 w7DujWfRbcjhdZUwsysjF0mPXFW6RGKq2CVVU99yZoeLSA4iTpxMbljh50Bt+IOEt4
	 7VY/T/Moz95LPDd+im9TXytORXNo9EBHpEXy2axvYH8jGdxhops9ApGznGXUzY/w7e
	 FEDvoOdtSncAFRvCHSaqxmJCNYew8RjcFXyvI2eG9OivYk4jMcdeb4igY2eJu6gDXJ
	 yD8neNIGVs+kg==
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
Subject: [PATCH v23 13/27] xfs: don't allow to enable DAX on fs-verity sealed inode
Date: Mon, 21 Dec 2026 18:46:31 +0100
Message-ID: <20261221174645.47242-14-aalbersh@kernel.org>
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
index 65943c2f2a4a..362afa4c33d9 100644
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

