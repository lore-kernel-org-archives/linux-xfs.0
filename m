Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751972;
	b=SRFiLte8WiJp4KXghl00KdjQGwFceg+VhCDKWxxSmt4nSAcmro7tsicE91z0zM3rapGU
	 1Uu03b5yzrG5DWF8vp5A6SpGIkq3e90DE1gZGiJqjbcC19FCoNe3wULv1LyFO8DBr3vgh
	 Zm6eyranC34oPMfB/xAzplsqikaKBOjVgbLya7RdewxfVKIJCPCl1IarcXC0hLGJiUJlu
	 f3new3E1arsJ6c7AGEmp3nsesfpk+HLzcfpBB5hGcnjCkohl84Ea30ld/I6QCnRTo0TVk
	 AFXtsGGLyzVB7UZCpPNXSq+fQfTL5EP8onGPbGMaFMx8MGiGwF0NQdAHtgEXjs9xJ7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
	b=Q/Azw+P6SQpR6Epv5k4a+rgaHhS1Mu7X9A4aYk6BkXavCaQnKrEVawEVpL16X4NmbicV
	 avdeUsOuOo2+uSvD7SU9fz4Y6Mdc1cXNPGRcaln3NUZJYU58FuC9cOaQNAhw73rmMHM9Q
	 I+I2fS0TENGSpadlXpL7t+mpECc4/ETlZzqO36SAxGP/R9Ps2bsX/3TIptHbU0q/DZE6I
	 WUzDRAiqcQt5WLf8nP6bnNQ875KJsQazfSuclskFxOlWYitmLT8ZARGocjy2KYuY7ihj/
	 zujKKThwMwYszTUGzmhGztfCa3/m7VxTXoNA5/vTgj1t5suHMRAleKI4QXFUmUO0gLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yO+KkTvF;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B57C0606A69A
	for <linux-xfs@vger.kernel.org>; Tue,  8 Dec 2026 17:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B57C0606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yO+KkTvF
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso65796f8f.2
        for <linux-xfs@vger.kernel.org>; Tue, 08 Dec 2026 09:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751970; x=1797356770; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=yO+KkTvFKhSm86vap6UgVGnn9orOSO6btrddtaF/ACZfNE5PXAGrrPhOkmlMstae5d
         XYt/Dj5iWl/AmoNO9AtH4paUnG4g1v1dN3OJUa599AQA9m9Pm+2yB2vdSnICfpTmykZF
         HZqS5DqQ+BB299Tgs3XDvBxT9I7cFeE6Gq+0KFJizUl4M4YPpZl0ovP1nL6ccYtciDUp
         GbnHGbnhCiu0xhefJlMSjOisCIlNwfIuhazUdmsjSUZkbxgEAcPlKUJ6/wLH9N93ziQl
         6iM0+oZIvW5C8+HbdgU366HKqjLyxybfV/498rGrfkbhNqUTHmzv27pMZglUdMa5iYTE
         0Zeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751970; x=1797356770;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=e+vxv0LgrngLDpoptuvI6uK8pcllUeNC0oSsAF7mwg6IECqV7+E9FsiQXaNG5gG7ON
         0KxkkFakbL8mEqXUEJvqq7p0VVPGEjiuGJfAJiWoBBKYHkk43Po0YHDhvWFTiuUOgUiM
         liikd4pE0S6L3hGs1T1SDsgqBr8K+Eimf7UFxH9rwi2366aTtKFfpfIcDL3g1fSLV132
         Ov+dmUr9TT9lTk0Yr3+JIKZdztCrhUsk/ZhogR+kVmH400A1BLHglwgo8lB523A/r1Xe
         T75qBBdpMGe7UUvGI97MYw8PGo8a2uWHnK+BQlBEXCBJrqdhl66husvA3GxhDBCohyI4
         Hbgg==
X-Forwarded-Encrypted: i=1; AL+hErFsbiQ7TZi2iuM2mzV0lQzXYwMIiGJ+OPPlxU/B9b3PFXVDCFXGE58m2+0y08SFRJy75IwtsfO9hhM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaLsAfq/6UUv3s+Mcz0rwClF0Iu9ODmRhkX2n2W7PpXlVGpHy3
	X7U+AhSRDfIRi9ZuNKydeUFXatKRd/JTET79wfqmuVY382gxOXr3VUJJ
X-Gm-Gg: AZFdTZf/CPm/81lBTBdFYpOtsdRb98c7cK741AGyBh0i+U9AVaqRn+LnpNIQ4YILkSe
	e1kP9F/sZ+AU8FF3oLmJQW2F6ngt8iYhjcWvlBBuQ6LHLHTaSKUIGFDPUG0yb3qZNtzRUv2onFt
	7pBLSRKrHb9rAdft+Wa21UOzL9rEhE5rfRQF2qnsoANzeEaMZMMQ5M764fs1SnNtobbp31SaXAP
	e22As5G2jpMQYRRgLu5FcaIh/Alid3xv5DMHmpAJxxXCfJ1jWCeddKjkeOK6sXeNAx5psxkbTRg
	ayiolvH9F+mml+LEVGAymTkEY8bcICzORXl0w+iXZSBp6iSyY0+At/oCKGhQfKG7SVCf9jYS3fH
	j4YFl3n9NZi5tOWpCWaWwdgPdJWJTpiaRucL1YcmOCPGImDprkfVyQq/090BowRxej+Rgrw+qVI
	2v/fUgSv3dwA1xbf+GnT4Tlo0YqBR8yTeUhmzW2nZp3ARuws7uUxY/h/azGxbx0oR3nC7bOClJj
	qPIRmKloPwdHWKD5ZEDWq7fad3kN5x0Yh1PvSR2VNW+VBEDoCXZ1leSSy5U2Y5vUi4nubEsCTpX
	dsjLE/EClrRNuwXkK2h+pl0D
X-Received: by 2002:a05:6000:2997:20b0:492:b1c5:6db4 with SMTP id ffacd0b85a97d-4e04c020eddmr83806f8f.26.1796751969981;
        Tue, 08 Dec 2026 09:46:09 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm462977f8f.46.2026.12.08.09.46.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:46:09 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>
Cc: Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Lauri Gates <lauri.gates@gmail.com>,
	Christoph Hellwig <hch@infradead.org>,
	Dave Chinner <dgc@kernel.org>,
	linux-btrfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	ntfs@lists.linux.dev,
	linux-nfs@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	linux-cifs@vger.kernel.org,
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH v7 01/12] fs: use goto out on error in vfs_fileattr_set()
Date: Tue,  8 Dec 2026 18:45:46 +0100
Message-ID: <20261208174557.468649-2-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261208174557.468649-1-koray.fra@gmail.com>
References: <20261208174557.468649-1-koray.fra@gmail.com>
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

Switch from using if (!err) { ... } to the cleaner if (err) goto out;
in the main body of vfs_fileattr_set().

Reviewed-by: Andrey Albershteyn <aalbersh@kernel.org>
Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/file_attr.c | 45 +++++++++++++++++++++++----------------------
 1 file changed, 23 insertions(+), 22 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 3b249a0a6b36..0f2975c9b7bc 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -285,30 +285,31 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 
 	inode_lock(inode);
 	err = vfs_fileattr_get(dentry, &old_ma);
-	if (!err) {
-		/* initialize missing bits from old_ma */
-		if (fa->flags_valid) {
-			fa->fsx_xflags |= old_ma.fsx_xflags & ~FS_XFLAG_COMMON;
-			fa->fsx_extsize = old_ma.fsx_extsize;
-			fa->fsx_nextents = old_ma.fsx_nextents;
-			fa->fsx_projid = old_ma.fsx_projid;
-			fa->fsx_cowextsize = old_ma.fsx_cowextsize;
-		} else {
-			fa->flags |= old_ma.flags & ~FS_COMMON_FL;
-		}
-
-		err = fileattr_set_prepare(inode, &old_ma, fa);
-		if (err)
-			goto out;
-		err = security_inode_file_setattr(dentry, fa);
-		if (err)
-			goto out;
-		err = inode->i_op->fileattr_set(idmap, dentry, fa);
-		if (err)
-			goto out;
-		fsnotify_xattr(dentry);
+	if (err)
+		goto out;
+
+	/* initialize missing bits from old_ma */
+	if (fa->flags_valid) {
+		fa->fsx_xflags |= old_ma.fsx_xflags & ~FS_XFLAG_COMMON;
+		fa->fsx_extsize = old_ma.fsx_extsize;
+		fa->fsx_nextents = old_ma.fsx_nextents;
+		fa->fsx_projid = old_ma.fsx_projid;
+		fa->fsx_cowextsize = old_ma.fsx_cowextsize;
+	} else {
+		fa->flags |= old_ma.flags & ~FS_COMMON_FL;
 	}
 
+	err = fileattr_set_prepare(inode, &old_ma, fa);
+	if (err)
+		goto out;
+	err = security_inode_file_setattr(dentry, fa);
+	if (err)
+		goto out;
+	err = inode->i_op->fileattr_set(idmap, dentry, fa);
+	if (err)
+		goto out;
+	fsnotify_xattr(dentry);
+
 out:
 	inode_unlock(inode);
 	return err;
-- 
2.56.1.dirty

