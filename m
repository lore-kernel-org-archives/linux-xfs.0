Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875280;
	b=OScrVUm7ngANg1pmAK/bdS//ud2hrpZaAqbFjU48ZA9Al79FXQfLD3f+QMKWJxbmsNAj
	 EGi+xeCJX5g9toEhxQKPnffjLIyVvmUpAuOG8RX5Rgn9hZQeuwUOYD1pwghn/V+L11/Xz
	 mvBEW30d6iJJpBgiBmIUq65NcCS+WAfb7dcZAxHZU7BKY4tuwfCKMJyLAX//TffaAfL3n
	 KBwSSkdAxM2cSrde68b6r94CTdVaDW7ySIqLzRiYWBScwMCfB2T88A0LIyShHbBU4irsA
	 2270oKh9li3K2fg00r7CAlev878oGeOPlQTN/aw9zAsiOMGdK6vu9qygjnzsacq/afQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875280;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5m7thevAesOpNB+x0gDlbXUjEN1X9+/oBIBsHUkHCeE=;
	b=HFPcnV0S/zqvLf7gcopl8V4HNyHbg/6FtBT8k23P2Yz46XuTuriT9z6nDLBaeRqAmNVx
	 0pVt+loVeWNnM+zn3olUJUkw5EbNsr1Zi61yXYoBXmHlo42P/rR/UvPrg4DEafw49WTUX
	 mt8XgVxI+Dc7ptQxrfAehATSGUc7mhPXqaGqoqToAHi1IssOirg3ukBENZLwA64ohZSaC
	 A8yPQoI3c6JH5WC46NbhdLHGgF6lieg2YwOnKBLVCsaZzapX4ru6jElEY5NBWN63jv4kQ
	 8bk7K03iKFUCiYY4jPjD9eGsId3APTTSW7qO67cPpiHjWA+Yp5sUefgAmu0/JGST5wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gjAzkp8C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84DB1606AF2B;
	Mon, 21 Dec 2026 17:48:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gjAzkp8C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56F031F000DC;
	Mon, 21 Dec 2026 17:47:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875280;
	bh=5m7thevAesOpNB+x0gDlbXUjEN1X9+/oBIBsHUkHCeE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gjAzkp8CN3SHIhu8OReWPiwiK1v6UOGm2k++GElttncucA6GfIks23oIhbFwrMTTu
	 GpBl48bKe29iubrDH9nfz6akT9feyNncrsdFXo1mmbtAnd8s0R3K1YnbhA2Hsz3fLu
	 SO2LAHoQSNJzL0sMWLdxKexjTGhS1uKJFPy8S70A2FrovNPUzj1Arb0l2QDcii9Scm
	 XFPeEyGKu5ahW2uMTaa428DUCq40MYHIx67EQv7Cm5Kr4on0wjC+s7O0p7mh81t4no
	 SbdYEX0RIoIyliuhrHEAD9OwkCIimydrwrbM/XMUL0sQoCw0tkppqtXlUTuRGkW+WS
	 mx55WazUs6/Lg==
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
Subject: [PATCH v23 21/27] xfs: initialize fs-verity on file open
Date: Mon, 21 Dec 2026 18:46:39 +0100
Message-ID: <20261221174645.47242-22-aalbersh@kernel.org>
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

fs-verity will read and attach metadata (not the tree itself) from
a disk for those inodes which already have fs-verity enabled.

Signed-off-by: Darrick J. Wong <djwong@kernel.org>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/xfs/xfs_file.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
index fe2ac58b6f54..f5869b719736 100644
--- a/fs/xfs/xfs_file.c
+++ b/fs/xfs/xfs_file.c
@@ -1849,11 +1849,18 @@ xfs_file_open(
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

