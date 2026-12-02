Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230697;
	b=f1W2CckbKvwL6+WVuy9Ufb2mdN+9Y9+SwqrkalLpcJrXgRimvnuFc7eN1D9/UI3VbHdr
	 Bsee7+Yr2t/0QeYFfciQEoKsBzf3f34/2xTaBz2butZRM2Vb3TMgR7iz4+ElJfyPa4gNS
	 5b/o//a/PHxVZ2IOUxnVEVhiFYuRGxTlQ0NMmeJtOo2E4qJT5+X3wSfCaqVmEHuvivDBO
	 AXQDACmj7DvOpib1XEcL7EYICi6RqMUgqaEuwIREvWyM6ZNlEz1I4OfiAlQFTNxxcwos+
	 AKArUi9xePGZsK0vbw/rlvJHzILDekUPiBpNJVjYmRbkA6VTnQ2eEwZLFqDdu5MyzmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230697;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rJCoMTsGEnPSPCv73gqZSzLX62CcaufyHsIYY5LIXKs=;
	b=X6T4zd9fyIR/uPX52rC+X5rFwva9ccboiuuki7wLuJELKB8UVYbLj5OJU6f5zLTVxlSL
	 JkEPlb1XKH6BzATqB3OEqQpfz3EN4XAm5wQjiNPDO7yvX7ZT/Jo91Ziz/TKI52pwCykc0
	 cFVYeo1GvYjoWeRbKUi67i07j1rLsjjFHxzzmZuDijAwUbeK3mgcpIcHBIqAdIIxcBg89
	 dPsLbo75GaNIB14tP29EQZKA7+9ns7xG46c/odHw0z1KKPFC/ZHRj6AmGnWY7xzGZ3CVu
	 MihWTBnz4eeA210pVRtEZoxEyNAZmpXIjSGEkCywoqlE4qHqke5ehgNYB4DgSrynpaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GymDITAg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EA73606A33C;
	Wed,  2 Dec 2026 16:58:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GymDITAg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04F741F00936;
	Wed,  2 Dec 2026 16:58:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796230696;
	bh=rJCoMTsGEnPSPCv73gqZSzLX62CcaufyHsIYY5LIXKs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GymDITAgImTy9ZZXG44ugi+usXwCocoUXerAMndYR92lELUiFbMQGzTIoIJCFR90P
	 TzOJOWSN+XzoB9e5PkTLMdZ08WTEQjD1FyALhi6ye6xgWbs14gH61RhHKLFzKi+Fi7
	 sqK4R520h3WHRWYuuZgS7l7M+Xf/A3tsSw09emJhL6jrZyBb9BuOIQQp3ZZz3LlOgE
	 1nfptY39xZCC5m7HpIx7HV4Ioti8rY4SY2SUin1aLUmR9r+/lVhtqLC5NGZTq61cIm
	 ST4eqccRAo7IjO0/qZ+YBFnhp72int/XKClJVr3khv5DjnkuD8x/7KIe613rqudbW+
	 aKBEZjcNK2hyA==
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
Subject: [PATCH v20 10/23] xfs: don't allow to enable DAX on fs-verity sealed inode
Date: Wed,  2 Dec 2026 17:56:40 +0100
Message-ID: <20261202165653.767961-11-aalbersh@kernel.org>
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

