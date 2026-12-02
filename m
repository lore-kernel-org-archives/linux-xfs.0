Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230727;
	b=FowD7EDRIkil+fmoWpy8GoYpm8yLkJxt/Mnsch8KQ7QLixgDfKg76IlZI/B1ZIK8W2qP
	 Os6hnEKa12EkO1e4apmT6Gx3g01u4AGccrC/YreVH5nrXW5TRefCJ0zMJidDAryg9yDlW
	 gzQIGA3pcXhXV2rWVd8TWQ5FoyEjqnEF6j2jnNFeVNqpzzJ5GUPvaTmf/jV4uIOiYqcxQ
	 YLXrwJzV39O0KFnothchkxl+Jg9nVd+F6K/ZyvWduBpL18+o8ovOh85VgFTpCEftJCB+6
	 yDH2oSL+yOmZxcwJGFxXTSzVnfP0KAO73arR2dRinMTwnjeogbycJqx+WbnYkrTrP3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230727;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=17zwImK9zgURBuuFhYumnlAnnmeEEkDUVCzW8rHf0I8=;
	b=PTTXoYoOLTuWeB1LaHa6DrqTgzEiZxQaH0wh1wxJ7YCugBdoCpBeH7vuR9v/dws94Qzb
	 ncub6D3eRrrM4ulwwKXRCF+mnipESjmsnwiS0EyHVH1otGXHpIhaS4Jb5KNDkJEzxnT/v
	 brpsLJQzTRPkyBuBc6xlrk3IQwTnMDoB5XaG44xLRUZzcWOgAEZXaNN/3NOBBP/r96f7J
	 aXGUy9/NsjehsnZN8gEY6jxx5t+66pZu78FEH0fBYK/IktRnEvyszoOp1OAYYK7rQRd+8
	 nsIAudoqnvhtZzMEFxgigK2yqR0A0XcydUzs6Cs+BKQ7L/ZXFULnBJP3chyDNhCAHqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FkkFuA4Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07FA7606A323;
	Wed,  2 Dec 2026 16:58:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FkkFuA4Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6ED31F00935;
	Wed,  2 Dec 2026 16:58:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796230726;
	bh=17zwImK9zgURBuuFhYumnlAnnmeEEkDUVCzW8rHf0I8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FkkFuA4ZrQKm3kTWch1msgYHLObNNDug3G7PStTRNzRukf7f+xW/8uDc8LpVzfYGG
	 d9QwKZNwdOITwcH2zq41X7JoC9m7tvtcst4Me7nsPfGoVsNlSp76mJHf8DP1FnaMTc
	 paWjYN0FGk5tnhO5lxnzIfzCNZPeu33TdtVYVdHMkacG3EzKpBUkz+H/dlWqLznGHN
	 AldnMJyTrJJtrKO20fdv+lz0423n6BKXHKdqPMSFgBZDIgLI9/OznYT8ar7k5jnvDh
	 XBJteUgZR4o0n9RjW9xusc2zSRsm+3gbRb9eFcDHY3pqi/baofBeFThrbzx4vPxiBW
	 +VIlAFlPUR4Ow==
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
Subject: [PATCH v20 18/23] xfs: initialize fs-verity on file open
Date: Wed,  2 Dec 2026 17:56:48 +0100
Message-ID: <20261202165653.767961-19-aalbersh@kernel.org>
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

fs-verity will read and attach metadata (not the tree itself) from
a disk for those inodes which already have fs-verity enabled.

Signed-off-by: Darrick J. Wong <djwong@kernel.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/xfs/xfs_file.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
index 9965e6bc044e..2d6621a8a835 100644
--- a/fs/xfs/xfs_file.c
+++ b/fs/xfs/xfs_file.c
@@ -1813,11 +1813,18 @@ xfs_file_open(
 	struct inode	*inode,
 	struct file	*file)
 {
+	int		error;
+
 	if (xfs_is_shutdown(XFS_M(inode->i_sb)))
 		return -EIO;
 	file->f_mode |= FMODE_NOWAIT | FMODE_CAN_ODIRECT;
 	if (xfs_get_atomic_write_min(XFS_I(inode)) > 0)
 		file->f_mode |= FMODE_CAN_ATOMIC_WRITE;
+
+	error = fsverity_file_open(inode, file);
+	if (error)
+		return error;
+
 	return generic_file_open(inode, file);
 }
 
-- 
2.54.0

