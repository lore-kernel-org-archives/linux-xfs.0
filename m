Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875248;
	b=Qttfg6VZxRAHo+aByQNfmlrK2vmpfAPP17rMLOEEb4vPwqGm0rv7obWwWF4MhZygMvQE
	 HJPIZ9QQQdCCqB1sTIXz13lOpBMB8uUulI2GuDiv4R43Iwmp+3Uc9l8d1ADyda35H+ttX
	 ruvQLHToTt2XMsI0k9L7rtb9NE6XmsWx9jVSVK8TZsijiZgaE9EudyjqBTKEhnVK1EBrp
	 YX4TOEZxoeeTFvHzAE6wanpXwTQ/xkzMzWAAZHW8sjVRD1A2jBbaX/TerNy53uK+0roK6
	 fGW5MTIGjfkamS6lYTd4TPbCAt0TGD4hwY6ZhZYmqEj3/EeNwxQPFLZ21ub5uH7EfQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875248;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ofXBM7nnjfag5tEpRd7QiV9p1CIXYkxy8cOL5UjiyPY=;
	b=xvznJ2vK2d+lI7OihGe9heRdLKhU8WVelfs2fV8wbiijhxZreuh/eh5A8z0lzpSPDKb0
	 tw9i6WGkOEAdynZr6cOLmkOquxfvrzSRrOk0tfCQWxg3oGvCUnEo9cYeyci8QcGmPbqI2
	 m2+nkuziDurlfNSTiZ8N950p8Qu+uvEPSxnskZ8TKVQSQoZpkgnDAb8m5rbkYI1yS8dqH
	 abuSSEfmN8GstaYqOKmHMs0Koe4ZH/4hYBtMVrOGzvH5V9nlLRlkBhrkiXl41CK3LUVOj
	 hngD5uNE2SFArSuwP1HosqMXS1DrCmB9Je03IoFobaQPYLSjXxvEDKBIGO/sXu8xDSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGACbXxA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0FA1608BA66;
	Mon, 21 Dec 2026 17:47:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGACbXxA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBD681F000E4;
	Mon, 21 Dec 2026 17:47:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875248;
	bh=ofXBM7nnjfag5tEpRd7QiV9p1CIXYkxy8cOL5UjiyPY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZGACbXxA9gOSx+bZj1z2OA9JpJXbSeBq30QP9dbk3HHO1D1tTat+2Ryv+E/mpynCn
	 6QrY8OUfvP6jE4Rx4WUThN85Zfzy+PA4TAOV6oNoA0oJoTd2K/z5VYkt9DiQVqhkAX
	 l8QEWn5G5kHdmNr9gMxqvqWANhkf/LUjvWqLjoKN79hvDPLTS76wB++5g7yVD7NkaR
	 S6P6nCH24MFUZ2MRBOGp4WvTJHW0SS1U/AeAiH12aN61l24mtedgFkR6kXpjgRH423
	 q/xQmPAdko8vvQu10c/TuJGKlSjYclqFfnv+Y7/ZH1b/yRb8a7WMbGJ56L6dEj/6Kw
	 N0dBBnnXKYV2w==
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
	david@fromorbit.com
Subject: [PATCH v23 11/27] xfs: don't read-modify inode flags
Date: Mon, 21 Dec 2026 18:46:29 +0100
Message-ID: <20261221174645.47242-12-aalbersh@kernel.org>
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

The read-modify without lock and inode_set_flags() is racy. Other
threads can modify flags in between.

Reviewed-by: Christoph Hellwig <hch@lst.de>
Fixes: 840d493dff1a ("fs/xfs: Combine xfs_diflags_to_linux() and xfs_diflags_to_iflags()")
Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/xfs/xfs_iops.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/fs/xfs/xfs_iops.c b/fs/xfs/xfs_iops.c
index e04b7d9d212d..8e387b748fdb 100644
--- a/fs/xfs/xfs_iops.c
+++ b/fs/xfs/xfs_iops.c
@@ -1406,6 +1406,8 @@ xfs_diflags_to_iflags(
 	struct inode            *inode = VFS_I(ip);
 	unsigned int            xflags = xfs_ip2xflags(ip);
 	unsigned int            flags = 0;
+	unsigned int            mask =
+		S_IMMUTABLE | S_APPEND | S_SYNC | S_NOATIME;
 
 	ASSERT(!(IS_DAX(inode) && init));
 
@@ -1417,15 +1419,17 @@ xfs_diflags_to_iflags(
 		flags |= S_SYNC;
 	if (xflags & FS_XFLAG_NOATIME)
 		flags |= S_NOATIME;
-	if (init && xfs_inode_should_enable_dax(ip))
-		flags |= S_DAX;
+	if (init) {
+		mask |= S_DAX;
+		if (xfs_inode_should_enable_dax(ip))
+			flags |= S_DAX;
+	}
 
 	/*
 	 * S_DAX can only be set during inode initialization and is never set by
 	 * the VFS, so we cannot mask off S_DAX in i_flags.
 	 */
-	inode->i_flags &= ~(S_IMMUTABLE | S_APPEND | S_SYNC | S_NOATIME);
-	inode->i_flags |= flags;
+	inode_set_flags(inode, flags, mask);
 }
 
 /*
-- 
2.54.0

