Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480693;
	b=5kYHwlxmdL+0ha0dQg5t/69DlxP8xvR0QXr0T5evzDp/qQS0qwIv1YoAOv3FGzjbbTW2
	 fFyZp5ehOYx9pCKFZHyQeb3lqr5/sxGWFurX0BAeRjha6ZDOx91fYl8I1ZfqkdM51XWCZ
	 4TrUFmiOpjn5eQAPw17EA9OQtrcO1ex5c35RGovKZ+Fb2BqUcMU1XMdPcFXPP2doFmwx6
	 9bvLQTtI0aLHuH7s9H7chq2LyRmSx+aCml9iS0hDtVtjkHVJgiG/bzslF0UOPeLUSZlJ8
	 s7Nuil9ypXPeC0tEF8hkqiU7SSttQlo7/UY27p6w3affgAhFJrx+HioDFiqUFnE1cwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
	b=Urj1wDI5jsASBQRJybsyaBW96vwzWnig0WHAEWi/IApadIGBW7ukhw9oEHfM3usIvY9Z
	 W610f4yed+7DFKVbBtOXJwnyQoc1ni5jX11L86tJZpa/biWVAtr1r8GyKeMiQHJsZUwRd
	 spMsVZrApPbChSmJa+qNHUvgLQ+MMYpuRJ2MQB7JHUZHqDPi8JxEetRR7kwmdJSKP4I1U
	 /jHsx/1KQUar4HwuZbSiOzdWVSxsSZbk9cp5PeKgRMmEM85aAQUuxnF3wTxatQaF80r2E
	 yrZ1F00ZIdFeQJDVSZD5QSbYa53sIRkY/lCg4jBeXOvgeMC8x3D69MTu0JMvO40MpGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="y//Px3HH";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B86D4606A68F
	for <linux-xfs@vger.kernel.org>; Sat,  5 Dec 2026 14:24:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B86D4606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y//Px3HH
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a358881793so1005443f8f.0
        for <linux-xfs@vger.kernel.org>; Sat, 05 Dec 2026 06:24:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796480691; x=1797085491; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=y//Px3HHdFWz3y7tZIO4/Oj/6ovrqwoOz+qO6XargpWcsRaai5WWsnU2aRohONFUB9
         4Y/5sWR3ztaYxxNl8gT/kHdqobWjWD17hdq6aIvQeTF3aEcVJhhaiPGAlkNUaNjCTrt1
         rLmkE+UHwzMSHQkav/SILivZAyMXtReUPBC+G2wvNhloud/dGiAjmtlSNA7z+zNhvPGI
         JKu+TEiDuo244Iz+ltwHD7XsESeX0O4H027JdoGCcNZlQ5s/5vnXA+7P4jePg5fcvt4Q
         vw2Q3AWbCgDF9phliB+9ked38smzPlk68DT1e3s+D3e6ACEgp11AXcNDEekgz6iO8UYM
         /l8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796480691; x=1797085491;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=oxiIQKjBomPtmXGmUdW0epyZIRwgfdBR+7Ua3ys7nXPzt6S0nJ5hQxUzcVXao6D9Ou
         YSEpdmHPqpgkbs9XJYt0Eh+qCiRu25BhhOolZRkZ6Hl0sftUN67LKFN3Yb+03XI/UnuE
         SNwqj4lCrP5vYFm6+fYWuNW9zhQHdxPFoRpWXwiE+JwykOrjpp2vmeUIx4yn477/3qlp
         CPvKJUHUY9doUxozVAAjBRmeQxH0zRZnZ7ic2qBJOx/VC/6evjpDMvR20H6TaUBfxWAN
         IWF2VENMIaBAuH47SVDUxajCo7/sqOD7q9Dz+P45P2bnSLFZWbWcllDlq0rk4BAScQfy
         v3fQ==
X-Forwarded-Encrypted: i=1; AL+hErG6gPlqgoueaLdFG7rtsF07DrWivp5E5MkqdgzN+M3WGModdrMRbRstqhO3aLpZyKoc0jJKDigMIc4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFt37Wpb/Xu8KFyebe3H9FJ9PXTn2kqy2lXlIs8v9uAvDCUp9G1
	onZM1nPU1PuyYD9JUU41iUdVqDF1eB2xUtShFEX4bkvZjrntXHtMdGPj
X-Gm-Gg: AZFdTZcxQojl256gdGrt/Hq7Q1vSfOgoXwn8i7jmK9AV3XvlojNbvB7xnF9UKuAa8Gv
	bjMNjdgvhMwfSZ6aKmJvJNdb2+quXHFV6OG8fPkIuSDIDrBSi+SEX76XazpPhEUMsDUoOBwWV11
	gBgj9R15OT8Dlhg8nlk21VOgTqP3qXoO6P2qd/QHKwSGDDu6ynyQGg8xvjxDDhjjNWVZionNw/b
	cRDy2lwckgiH9J/qt7gvU6FnpUVO8jNzB8jYGa3p60mOuQ4kBgBv5DBU5dZLik714YJn50UXS8u
	Ljhn0AwNReLGr4C4pmlBZliDyvOHfCBKX9m9LqkeTVlZ50+zslJrz7jMI8jOUi+TRym59KZ2xa/
	NrH6/C/FTBLzSmLafEyYBNycNIXEG3YNMKw18+KZ8UQlUlfOitQpInECylNll0I1sUMqUgD+87J
	X39jTghwIO1ShsiriEmzC4n9M1H2mFWflR6SaugD/08Q8x8sOGcMpN/S3MT9gdnQc0ZVDuCWebW
	/rDWr+oroFZkT+osBiLKqzbjWuMJjFoa5Z8nuRJgP6MYCou/IvKoa9TaU8eaGKyXyhrZ3hzF+Cx
	MgC7F//pY7twlFT5qOFlpXaw
X-Received: by 2002:a5d:63cd:0:b0:48e:7b12:ac9f with SMTP id ffacd0b85a97d-4d1eb7d825dmr7656366f8f.40.1796480691154;
        Sat, 05 Dec 2026 06:24:51 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm10776969f8f.55.2026.12.05.06.24.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:24:50 -0800 (PST)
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
Subject: [PATCH v5 01/12] fs: use goto out on error in vfs_fileattr_set()
Date: Sat,  5 Dec 2026 15:24:00 +0100
Message-ID: <20261205142411.164484-2-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261205142411.164484-1-koray.fra@gmail.com>
References: <20261205142411.164484-1-koray.fra@gmail.com>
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

