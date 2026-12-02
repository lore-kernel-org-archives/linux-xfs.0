Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248485;
	b=KCmqe1re04ztwfe0viqQn9UD75f4owV16gUcRF9RiiNE9st80niuPvGRJVqZ6og/cgON
	 474+beAYZM+bac1wUQY6BXD1d5TI/oBPrTNh5T11Jzb8fOFSNtmcwhELIck1/VKRr1C1b
	 JHVSmDe5hZrC6x3wblDA/rkaXaXq/6aWhzAc6qMhZAVDty3SdIk6kbHXEGYY8/xBhydfM
	 u9WtnzN6wG0c43HLCDf9qQHw1AVyyKGmyPdVla9FBEkq5skliPtvSDIKdjBmUrYzx85dD
	 c9sKfws4UTZTkwNYymCubabeoHqyRroytxiiyodFGc/LeaZY5ujCOBB2UC1OUdGEdDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lTjGM8oX8Yax9DAxdQE2clWkcZSx/WgrtTlGxS/ILgI=;
	b=ItzS/zNbUMTdB9Fz8Q93Lcn0sLFZ2rqJ9OMwTn6ik6avgCudEy7yjXU6fa82RXTH40cV
	 YgyJzmHRTUzf0Mze7Bm99z/gSnrdEsT36EdXKK58Gq9aa6smvObfJ7XOWGTHlaWpcW28r
	 ootqqq41LFugOsVJGAndhAhK4xrJtZT17OrxBCKtBYyy7QJ0UJRG8mx3JS/Rz3e1iZt1g
	 oOviX53N8gQjXXPFZefolzzIGFEO7DE9yaJbFqL0bX/guvPyxlH5XiXgOIL2km2vNi+NU
	 hXGTg/fvsjEX1AQUwSM2JQe3GcWYs5W7kJ21EcGOknMYEh2QANAAO7BmI2jzGgMPFcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HkPelISg;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66911606A68E
	for <linux-xfs@vger.kernel.org>; Wed,  2 Dec 2026 21:54:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66911606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HkPelISg
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48e47347279so8380255f8f.1
        for <linux-xfs@vger.kernel.org>; Wed, 02 Dec 2026 13:54:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796248483; x=1796853283; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lTjGM8oX8Yax9DAxdQE2clWkcZSx/WgrtTlGxS/ILgI=;
        b=HkPelISgKBAp0VItIYb3vpViniUpCMPmKtFUkw8eeES8S+vGqLjiVGUjArQbwDtfQK
         HIQTm8MC5G0E2m+aBCkKmo3KGhx0lNwxeBPOZE6rWQx0TFtY2c1kjIsNOA84S0jHd7rJ
         CcoQYFKRmXo3R8Bfz58HuPW1NxHFuuRVHPe7o6LFe1PpJs56ZKdr1XVKF3yeDMI2hJkL
         cvxhXqRYkQbATF74oInkgVB5eIMNI3Sy+ul0lz/9poe+aNKawcnWM/TZqPT1AvkgVKtA
         1Lua68TPNc0+4UvmNZArwOtlQC457zztQx/PBQUWNU1iI1L/5HRya3DDhUSBhGXDHtH6
         HHAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796248483; x=1796853283;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lTjGM8oX8Yax9DAxdQE2clWkcZSx/WgrtTlGxS/ILgI=;
        b=XYxNhtMOFoQHyNgv2r+ax7eovbTKb8vbLvecxhNGN2LvUwPIqcyZW7m+RyNConCiNd
         gmXQ1aWkdMEWm7WCz9g8TVH00U0Th9wcJzdo6/3wcxpun7mo/s5oxPdCLP/p2zNpxSTh
         hpNvUhOTtZzt8RBhc3jPBTl1LKK4gtURD8WF13Gk5+KPJctOb1u+848V031zCZZQn+4P
         HAtUFekR6Cj99Qgqt7BJlpHRNPXFAMEfwlcplmedxcs5D7npfcvOo38T/qcjrsXb/KjP
         a2KWPfo56ENns3MvXU2BiGSbq0rFOrp+M+OBuQv2zDYA11tlXiYR+cgQ0zkokCHpxWmh
         rmPQ==
X-Forwarded-Encrypted: i=1; AL+hErHv++zDZfvFnKg1JrXN+aDiGZ4IwzTP/gTEmpvpSXprGxz6SRt7kEJdnPu4WTJRT2OUVCgbsHyLolI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+MRIoXeVrw8EUQeTIZFFiYUq/ZpyUBdDx3/6XpbaoRb+ObCSWz
	CNltRUcCTZ3uOcYYUvHrSqNw1muCbvd+UzuHwPinNu5yacJv5iadMn66
X-Gm-Gg: AZFdTZeS9yO1tdkZnZno2hvdJyQGG/Ghwx1OOTJWEdBaxaGdi+TEC9y/2HOmHl4xeVD
	BUb5D/ptDp8Gm/l9ynVlinK9nV4yqQTGu5hhbpY9F3+6/PUpDPdtYtLLnPRZOBYnFrHcqraU2ks
	Y/vnmAeN8+QatoCp3QMd4p8hNY1SlVSUrV7d0dBYOzqeSRgqCfH9a7OdGQeAvN9WAK8rLU+W05+
	WygnWUAUiFBEEqcnllNsFRhvIANNh9RsZZiRel4q+yThXVQCoV43NtQgCoqxX4pr3zy6TDtbFJu
	w7VtTUHRf9KVowOFQGD/+CO4xfs9aD2RNq6iRnPTHDgPj/9ey1yaluLGuQreh0JOHFbXExPLlRm
	EO48NxN8pkXjP1PEB9DkxJ7N7NuQ4fOkM2kpooNk795JSslOY+tbpTn7212hQ1qzY8SQZnQ/uof
	qRfyqzdhS2FEr36AKMalsQNECfP/pV5+4UENxXDuK6siiA0OvXPeYGKqpjq1bJV0POhzaeR8m10
	RtL1tmOaR5ukGn6GJ4xe/6vbP9uZU2zZDh0LAjFXe5XrZKvnuiBsqB6Tz77y3ttg6hLF1mi8gD2
	QWDmA0Vya/dAI6w9JssNXjEZ
X-Received: by 2002:a05:6000:2f85:b0:4a7:557:fcc with SMTP id ffacd0b85a97d-4abb8ac1227mr71116094f8f.53.1796248482749;
        Wed, 02 Dec 2026 13:54:42 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm78560708f8f.1.2026.12.02.13.54.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:54:42 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>,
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
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH v4 1/7] fs: use goto out on error in vfs_fileattr_set()
Date: Wed,  2 Dec 2026 22:54:21 +0100
Message-ID: <20261202215427.798262-2-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261202215427.798262-1-koray.fra@gmail.com>
References: <20261202215427.798262-1-koray.fra@gmail.com>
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
2.56.0

