Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663511;
	b=nUN+DfQYsiiozn+cEtA9HelqcYpJ1rOWZ2SOLXZnJNGesVBaSqeS+mkNv7x5R1doC7RH
	 DtrnLmhP7I5dpEoGBzc23H304kQbqCE1DTZotR2g7MTyf83GyEAyEG4KbMC6QhD3IN0T3
	 3aHGQ+mq2LsgqBH94jLYWv0V/bpNAeaT4VbpF3KxwJE4zHw9Fm86ptAwm4j2s1O0b3PyJ
	 ifQd80MXkuwH2EzFqqHh9LAbZ6qGChxVq/kDtzw7SRw+awSu+dz9995jGkCjLHulphMVf
	 qAvJVlBl987EWwGOv4lKEueX9pgYCyAUaqF6FZbB02B0uSQSRprIijdU29XWyXcTXaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663511;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IlrFqvjteiEfHXeg1NUkI1ARrSDdS1i6nHg76b/HYls=;
	b=prDOzHPEH8328ctwj8P92xIzCI8SRoBQFV0MGjlLuUSAy/ufSAuJYEsYdzaTCws+7Xgn
	 V87RuvfMk9jxvt9PsYWjJqCAPsUzBgx+oRki+gdF+2jWUG1YVGbnSmKfF07EkN5bv6mNT
	 mW9ZLc9tjo2MdvWVb52cDL7N949YJqhdEpN1aK1FgIsUh6JlzVbofok6HMMD16KnV1fuS
	 1Pj9IL+XojokXhNxTdocVg6RJb1DPVC6oSDfPzVorCQwWtMKBi0u80QhWyZmRgkdKLgBj
	 Pe7pmdRvJLm8UYw/qyPZVpHsfTk2tb0mBU2ZEDpLW7/PoNOqGMVhMYkTXUvj6oocLgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZUOiIvR3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF3D606A33A;
	Mon,  7 Dec 2026 17:11:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZUOiIvR3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB52B1F00936;
	Mon,  7 Dec 2026 17:11:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796663511;
	bh=IlrFqvjteiEfHXeg1NUkI1ARrSDdS1i6nHg76b/HYls=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZUOiIvR36a5jZXYSPA705BGcvFt2pVoK0iVYHTvLzMARarWPfXyUYS5dQETi7dGfL
	 M4b+68TALBPuYJ5mXiQwXhfn7reRO8ZN/Ue7TklGBVoUBj7oaiXejqzuasIHN68fxw
	 pQBqcBJfAdErZobNiIQ6Wz57T+XpfsBJ8RJZDVjjXdvcb1E45193iBPZgqkjz5u16d
	 uPltOLm1WZsEodaE+iV/OEtuUCbrr/jOM5Fa9/DsNxu6aC8aAF2WbGPU2n6blj1cTz
	 wJXZLBiwZEIR+0amMbiE89gKPogF4RmtInp0WS5SAtiaxdjAClZVezHxDtlJ0rvREF
	 fEEEl4QuNYYfg==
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
Subject: [PATCH v21 18/23] xfs: initialize fs-verity on file open
Date: Mon,  7 Dec 2026 18:10:25 +0100
Message-ID: <20261207171031.147822-19-aalbersh@kernel.org>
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

fs-verity will read and attach metadata (not the tree itself) from
a disk for those inodes which already have fs-verity enabled.

Signed-off-by: Darrick J. Wong <djwong@kernel.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/xfs/xfs_file.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
index 3847a8963169..b6b4ffbb8a47 100644
--- a/fs/xfs/xfs_file.c
+++ b/fs/xfs/xfs_file.c
@@ -1850,11 +1850,18 @@ xfs_file_open(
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

