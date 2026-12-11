Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032307;
	b=YVj9BZXJkJInokTI3HJGK8fx39wv3J8TnQzRNMVj18VEmqw4iDAezAo66PUwOdCc5/Ch
	 mUkvtA+koeTl4H8wixOJ8lX1eFkYq0gtInKWnbJS7E9L1m0yxPa9g0eVjk6kCP5EnOJ31
	 a/Zq14rDs6vLQ+7oi+JJhZ7suj3egAvHn6QiucMfKb/Za9xLQr0iq2d1/SJBYo0vJHDbA
	 dRG3jnGhA8MmHjpsvGLXtbA6WVbmsAhOqZlkACuEElFV+TeIJSyP53zdr0KBfAkBW9juC
	 TioqfvJFlmDTL8dMBNDJZtyW1HrI9NfzsbeaDehTCMeqWKgRUuEuPFbaPkiw9nP3bOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032307;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5m7thevAesOpNB+x0gDlbXUjEN1X9+/oBIBsHUkHCeE=;
	b=2O79H0wVl1wRSHtp7wXmIQEnE45vxFX1P1bkfjuFo2TvEHLELwYAehbMNN6xS+wK61FD
	 Kvc1fxZDIjboKgKCPSUL9jaRlLnjXBAuHMXdv3TRh/4ypQ/+3ncSqDK4SGM4pavrMh0Yl
	 Fv+8ITmuzfhmgaV3DaabWLPWGKkHC/xrlwZdHqpmkTa//9OslUehG5wxXMrMC4KvSvuJ/
	 QuoSF4cDPr8ENbpwby13gPmB5FiTSqVm+OwYnc8J1DltxxfpATuYrmao0RuHkkamPK/xr
	 SYZql4iansRixeNCjj35eM13XpsiLfz1FpDxNJHF2rBcry69rt7VN0C4y8XHS0rl6SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aR3xaOkV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A956606A31D;
	Fri, 11 Dec 2026 23:38:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aR3xaOkV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45F461F01563;
	Fri, 11 Dec 2026 23:38:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797032307;
	bh=5m7thevAesOpNB+x0gDlbXUjEN1X9+/oBIBsHUkHCeE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aR3xaOkVR8DMKhLwSl7Iv8edTtfQcbWpm7/jLqKrz8u3QWuQkmZyGCAPogcMWDJxB
	 vpaSik9fQ1VIoDAUQmh/SaHJZm046VF9XyZ8huZqFkLC1lUOsDcIpDdQGPbiUbQ7jB
	 z1a35o/t9QOkG5OOn31KZ8B/dJBhfyOYBO1u6X9qtdIYRbvCF4Uf4Chu8tJUBb124n
	 KHHCu5wzz52wkQoB0AX8OSB5rtLWGxfkLGoCviXS/zosYbLnlhwMbFjp0fIV486v3I
	 RlJFvlTsJ04or7KugwZ09PvUOxu8b93qa6QEs3YXGPD96KaHYc9uTY2Z6/ZPWbXzkI
	 /sFXEUvqZSFQg==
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
Subject: [PATCH v22 21/26] xfs: initialize fs-verity on file open
Date: Sat, 12 Dec 2026 00:32:27 +0100
Message-ID: <20261211233232.76047-22-aalbersh@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261211233232.76047-1-aalbersh@kernel.org>
References: <20261211233232.76047-1-aalbersh@kernel.org>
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

