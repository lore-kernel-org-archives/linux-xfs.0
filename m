Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875287;
	b=2nhvWi/Y0vOIVClyfVKza7Ics7vtsyZKDHWPjRsoGxyuEcNFlyThreYgLI4OmLHZM91m
	 igoORQE6e7KEQQruavBNkrG+wvpPjRGKO+vhOi95WFD5Kp+K3HhgWNRQIPttHGs25xgnN
	 QePyscyqNqCB7V3XDC00Uo5wFuzEiEss3f3r5ywBm7EgFte8h6jdPYB6C2qR7A/3sOY3O
	 KsAGzzg9RJ36Qmi3EYNmT1Gqwv3SAkDhmIo6aLl/i7gWflGgYCKweyujk92p+2qo8Ns1P
	 6fsfpt6HAl7EnxV3254VrxIZiLOKFc/cL3aiOSU7XwMLWpAgBQlGjldnz0CILhVP/gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875287;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2WPQVUYZvUdIxaKgiNTH7bti6DRxAsvvFMcWeztADhI=;
	b=GGoZNW1Qp8jJx7XIIrdiUMLHlCmJrEJtdbl1QkGKYXqhX+c4rKnKdKqJoSnrgElKO6XW
	 ohgIpIykAlYmRfMCVT6EYcRYKa2aB4ZhTta617IrornyLmHB0x6LRBol8txkznTFUftO8
	 iPCltaB8vc8Ix6ybnnDJWtiu3mvViQYI7AyVPUE3ldllS91oTP56gWYW0i4TWjgd1FD4f
	 bIX4yQYaOvRW5NE99TjbsKNhLC2BacDZvO+lGKYIG7v1A2q20HnKNBVrq3Th68HgG3+Gf
	 cFEdqxJEK7f0cA1X/jZRe7Z0aA9IjxdPEnR3fwdzlN7tgDXgXLZPrF0OPi4yxQMveTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GVIRzPlZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A9756073535;
	Mon, 21 Dec 2026 17:48:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GVIRzPlZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E82C71F000D9;
	Mon, 21 Dec 2026 17:48:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875287;
	bh=2WPQVUYZvUdIxaKgiNTH7bti6DRxAsvvFMcWeztADhI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GVIRzPlZqImHNJXfkIYI593+dfUExFqlqdB41mn+2CjzoeFOfhFRTLfztuaGiA7cJ
	 F2SIJdYbEMG1EvEm0EDzp5gT54wjlfiNSrTPT8/GGjBpvJ6k+ML+gff16I9fUzY1RU
	 x6zPQrd3b3TLlLsQVE0njQlNlqjDD/eWCb20eT149pCSBqmdMwgWmotFGO1ODa/Db0
	 hVkqjEJD8gVmQFYbHTso9At3nE1C4m+PdQx4LjxlcrUcAkn16tXPsW19vgGe0S45PQ
	 9lUF3No65OFn4q8GX1GVwSigIwJrl86xqaYHL7JbcZvAelKcd1GXjX6N6GYs1g2ZtS
	 TZc4JV6BF8zVA==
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
Subject: [PATCH v23 23/27] xfs: advertise fs-verity being available on filesystem
Date: Mon, 21 Dec 2026 18:46:41 +0100
Message-ID: <20261221174645.47242-24-aalbersh@kernel.org>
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

