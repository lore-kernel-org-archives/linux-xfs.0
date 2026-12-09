Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827220;
	b=sWmbK7fXw2/vNOVLi0w8QpuwlOro9mLXu1cyISa/RxA8++CKX+5yk1p/1pu6Qis1YK5t
	 e5S7GpsbBfHkxPvw3mDj0lTkbFB1Zf9TTMsqtu6fv8+DyRhHUcw3eJALgK/T4KLJZyqxo
	 sKz/IswMdR/jaZ8Et78kUbmCyeudZcEZt+DJd9IBfRDvIong3PWc7qEObqTU0nSQZnDKC
	 Ix313R6gRN9OtvsLaewvQhuF0EQbQZRw1iQ6ZpfqsDuSNN4z31ZvLbnbmFUx7OM24S523
	 2sGgdfVOM2h21FTlccbTZBaL5/k7DWVcWVH/N4TU/+rxSOyQlb8lKEfCzYpg4V3hseA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2cE2jHP50vKkFh5LspuRFBrT+ZkcWOgjc59dBblvXAM=;
	b=xYmGTI9Mbjkjd1BtrMSc5yK2MaV7/RSG/kzYmP1O8ctny8uK1S1rsNoHAuzsD6F4xRr+
	 DrPlhMRltXEtkl+6r1I0tw3h+x6wMbUm1GtUXuUGi7ENOGoCcssk4+FpRAjmx2HqPets6
	 JYdh3vGAkYScVNPRhsn/FbwjoWEMJf77kx/KYUghNe+JMu5wvopvt1zXDlMYr2mBR+ABp
	 QAR/E6LDK8zA12sICbdMGoFgsGis1sXnQQhkbGp4RwM96HiI7CEU9TNwxxKVg8/6+mFzK
	 frX3mWSAf5v0TvW7ENJnD4q+ltdWNl5wp0GfFkHo2von4DqrKgahV6GVyV8o5tfBMjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xt8ctgk6;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 846ED606F7E1
	for <linux-xfs@vger.kernel.org>; Wed,  9 Dec 2026 14:40:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 846ED606F7E1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xt8ctgk6
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so6564645e9.0
        for <linux-xfs@vger.kernel.org>; Wed, 09 Dec 2026 06:40:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827218; x=1797432018; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2cE2jHP50vKkFh5LspuRFBrT+ZkcWOgjc59dBblvXAM=;
        b=xt8ctgk6acOQf9x4ki6gaXJRRoxhRDK1Tn9e31E4QsFFHa8Gxm5dZW2JNfBeUoiSVm
         OIXsNeGyIwiSAcmqpgbaysVqXzye35bLDi5LptYV4AoHkdhMSn8ZE99l2MToSFdlXWlk
         xRu/XPdquPfk3XJUquSyDvYLISgXoQIVmQVPr9ruhPbecd5BecTHsMoy10CmMVVcE8N+
         BCs1O5p3pHUoGBxpVN2y3Q94X95do/9QB6I139PdkjmERrURlaKlBcCZg9+jewKNPkb9
         2jz3BQdDAPtP4e75lVWzOcoMUnH5SLwcabJvZxmD9uasNIIi8+RwlwrL1hSFV5CATgn8
         TpNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827218; x=1797432018;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2cE2jHP50vKkFh5LspuRFBrT+ZkcWOgjc59dBblvXAM=;
        b=j/SxM8Q09IcAiK2eEsGSgQtT9EwafQWWpx1kNvx414AeuYCna2gRbTVVbVyZKRUgtA
         +YDDENf7hWEP36xdvWVK0ET2tN2YzqzzsRJAsJje4f0efwIMIFNUiaxuK0N/rbsMjQ2U
         RO57oSmYCDaNQUKxG89J5TDZ79MnAeToyZMU25GJz/MpLx98l1cMoioWcSO0m8eg+mgk
         KYfGIsLPpWPW00hwrM++bjJmG7DfCBjeQ/Eq8EiArFEr8cK1w4bWuWhOKhJaXP5YKQ4S
         dFcYDn4UbvY9fXyGlkBXulHmb66OJUvk9VIg+FvQCvJPH4IpgF6JCofQcetGq49NIQ2I
         Q/ig==
X-Forwarded-Encrypted: i=1; AL+hErEiGzhWp1/Cl3VNFybGr4ECF/2C+HmJtUCV7AP1CYQ9c+hw4Lp7PKiI0wipp/AJgI0y4ZOpf/pfrKY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+WIyKcZbOu4H/ugHK+Z8K44s1v0dlLXOYyA2KxjsJZxUlIB+Ny
	n79BaldcCZRGvpz0M/1nAwyXblE7ZdfKtILHfsnLGTW/hdktKqqp+u4n
X-Gm-Gg: AZFdTZeoLulb3VWbhWaTXnLKYZxGdhTSfu7F08Otc0ExPftKHanw+e4vlBV9v/nAZeQ
	c6hgCcbAVNA04toNxh7wkCLVjHQyXGD6tpTVYxjh8/ff7u/OfkGOXnBlmWIoZyoLZDYnixMyZ5J
	eh4sKpDvU4FJ9w6cPGuzmvCnDJhDKgIpTlXg92cHyaHapJ3ZDyJZL8Sn1Sqo4O0pGWmV1QQJfIZ
	TSQm4lmmMgZEu9H4uQc4/+5hFI8QU3x1Yq0qC9pGXvyC1D5nPJ+VoSEgYioP2QGbK1k6dFsMBY2
	Pi6mL5qsLfMFhrRyk5oQtl5i9Om6tZjVQIzm+gACe/gKGDDObpay9z+1HuDDtsSp3MTZQj8pSu5
	b1tgCbouZuLH8p/iwOJUTfj7vOM/JzP2RJnT5XIeLksyII/mJiCC+QJ903KJp1XelpnRmrBJGHe
	6srM0m30j31o2qryrS/Dlq8EJw0CHb6Ksa7CTWEj1hV3RlYG5LBFG5Qd5Dx2ExXQasHPf2sdBw2
	i1iGanHCyBDjkZ4TPHktuwf/NUxqSoen1sv1TLtLJE4SQYZi6aXFuMwiTvp/IlgWbAQmpLQBRKY
	uI0I3W8vAlgudFxiNgMIoafx
X-Received: by 2002:a05:600c:314a:b0:4a1:e00b:a10b with SMTP id 5b1f17b1804b1-4bc0ed14c47mr54606315e9.7.1796827217764;
        Wed, 09 Dec 2026 06:40:17 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be57c3sm6256065f8f.20.2026.12.09.06.40.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:40:17 -0800 (PST)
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
Subject: [PATCH v8 09/12] fs: advertise COMPR/ENCRYPT xflags in file_getattr()
Date: Wed,  9 Dec 2026 15:39:48 +0100
Message-ID: <20261209143951.211723-10-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261209143951.211723-1-koray.fra@gmail.com>
References: <20261209143951.211723-1-koray.fra@gmail.com>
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

Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT and update
fileattr_fill_*() helpers so file_getattr() and FS_IOC_FSGETXATTR
advertise them too, in preparation for upgrading ntfs to the masks
API ([1] and newer versions).

Since FS_COMPR_FL is read-write only with FS_IOC_SETFLAGS for some
filesystems, put it in FSX_RDONLY_MASK but not in FSX_COMMON,
following the FS_XFLAG_CASEFOLD example.

Since FS_ENCRYPT_FL is read-only with both FS_IOC_SETFLAGS and
FS_IOC_FSSETXATTR/file_setattr(), put it in both FSX_RDONLY_MASK and
FSX_COMMON, following the FS_XFLAG_VERITY example.

Since during FS_IOC_FSSETXATTR and file_setattr() (with or without masks)
the VFS strips FS_XFLAG_ENCRYPT and FS_ENCRYPT_FL (because they're in
FSX_RDONLY_MASK and FS_COMMON_FL), ntfs sees this as a change on already
encrypted files and rejects the operation. Fix this by checking for
fa->flags_valid. (This doesn't happen with COMPR because it's preserved
by not being in COMMON).

Also add FS_XFLAG_COMPR in cifs' cifs_fileattr_get() so it is reported.

Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.com/ [1]
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v7 changes:
- add FS_XFLAG_COMPR to cifs_fileattr_get();
- correct commit message for fa->flags ntfs fix.
- (drop RVB because of these changes)

v6 changes:
- remove ",ntfs" from title.

 fs/file_attr.c           | 8 ++++++++
 fs/ntfs/file.c           | 3 ++-
 fs/smb/client/cifsfs.c   | 4 +++-
 include/linux/fileattr.h | 9 +++++----
 include/uapi/linux/fs.h  | 2 ++
 5 files changed, 20 insertions(+), 6 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index a56363299b57..42abed47e1ec 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -39,6 +39,10 @@ void fileattr_fill_xflags(struct file_kattr *fa, u32 xflags)
 		fa->flags |= FS_VERITY_FL;
 	if (fa->fsx_xflags & FS_XFLAG_CASEFOLD)
 		fa->flags |= FS_CASEFOLD_FL;
+	if (fa->fsx_xflags & FS_XFLAG_COMPR)
+		fa->flags |= FS_COMPR_FL;
+	if (fa->fsx_xflags & FS_XFLAG_ENCRYPT)
+		fa->flags |= FS_ENCRYPT_FL;
 }
 EXPORT_SYMBOL(fileattr_fill_xflags);
 
@@ -71,6 +75,10 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 flags)
 		fa->fsx_xflags |= FS_XFLAG_VERITY;
 	if (fa->flags & FS_CASEFOLD_FL)
 		fa->fsx_xflags |= FS_XFLAG_CASEFOLD;
+	if (fa->flags & FS_COMPR_FL)
+		fa->fsx_xflags |= FS_XFLAG_COMPR;
+	if (fa->flags & FS_ENCRYPT_FL)
+		fa->fsx_xflags |= FS_XFLAG_ENCRYPT;
 }
 EXPORT_SYMBOL(fileattr_fill_flags);
 
diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 50be49f4c913..7882e256133e 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -227,7 +227,8 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 		readonly |= FS_COMPR_FL;
 	if (NInoEncrypted(ni))
 		readonly |= FS_ENCRYPT_FL;
-	if ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL))
+	if (fa->flags_valid &&
+	    ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL)))
 		return -EOPNOTSUPP;
 	allowed |= readonly;
 
diff --git a/fs/smb/client/cifsfs.c b/fs/smb/client/cifsfs.c
index 3ff7295908f4..3c3ec5ec198a 100644
--- a/fs/smb/client/cifsfs.c
+++ b/fs/smb/client/cifsfs.c
@@ -1305,8 +1305,10 @@ int cifs_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 	u32 attrs;
 
 	/* Report the cached SMB compressed attribute as FS_COMPR_FL. */
-	if (READ_ONCE(CIFS_I(inode)->cifsAttrs) & ATTR_COMPRESSED)
+	if (READ_ONCE(CIFS_I(inode)->cifsAttrs) & ATTR_COMPRESSED) {
+		fa->fsx_xflags |= FS_XFLAG_COMPR;
 		fa->flags |= FS_COMPR_FL;
+	}
 
 	/*
 	 * FS_CASEFOLD_FL is defined by UAPI as a folder attribute,
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 724a71287b74..3c5727fe45ba 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -11,17 +11,17 @@
 /*
  * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via either UAPI
  * flavor. They must NOT include flags that are read-write via one API flavor
- * and read-only in another (e.g. CASEFOLD).
+ * and read-only in another (e.g. CASEFOLD, COMPR).
  */
 #define FS_COMMON_FL \
 	(FS_SYNC_FL | FS_IMMUTABLE_FL | FS_APPEND_FL | \
 	 FS_NODUMP_FL |	FS_NOATIME_FL | FS_DAX_FL | \
-	 FS_PROJINHERIT_FL | FS_VERITY_FL)
+	 FS_PROJINHERIT_FL | FS_VERITY_FL | FS_ENCRYPT_FL)
 
 #define FSX_COMMON \
 	(FS_XFLAG_SYNC | FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
 	 FS_XFLAG_NODUMP | FS_XFLAG_NOATIME | FS_XFLAG_DAX | \
-	 FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY)
+	 FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY | FS_XFLAG_ENCRYPT)
 
 /*
  * Read-only xflags via FS_IOC_FS[GS]ETXATTR and file_[gs]etattr().
@@ -29,7 +29,8 @@
  */
 #define FSX_RDONLY_MASK \
 	(FS_XFLAG_PREALLOC | FS_XFLAG_HASATTR | FS_XFLAG_VERITY | \
-	 FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING)
+	 FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING | FS_XFLAG_ENCRYPT | \
+	 FS_XFLAG_COMPR)
 
 /* Flags to indicate valid value of fsx_ fields */
 #define FSX_VALUES_MASK \
diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
index 337bb00b0e64..54d970dd30dc 100644
--- a/include/uapi/linux/fs.h
+++ b/include/uapi/linux/fs.h
@@ -295,6 +295,8 @@ struct file_attr {
 #define FS_XFLAG_CASEFOLD	0x00040000	/* case-insensitive lookups */
 #define FS_XFLAG_CASENONPRESERVING 0x00080000	/* case not preserved */
 #define FS_XFLAG_PROJID		0x00100000	/* project ID */
+#define FS_XFLAG_COMPR		0x00200000	/* Compress file */
+#define FS_XFLAG_ENCRYPT	0x00400000	/* Encrypted file */
 
 #define FS_XFLAG_HASATTR	0x80000000	/* no DIFLAG for this	*/
 
-- 
2.56.1.dirty

