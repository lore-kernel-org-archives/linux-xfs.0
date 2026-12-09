Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827221;
	b=f+4flYkefVKkBZptmrNvDt9FM5LFbk/9/UaVbS57INJQKGfApXlojXu7K1SjOPPLphdS
	 GHBiqt52OUqvXU8pS+hJbQls9vGsgBLI9FTJgeuaBf0MinMP9MneAc7pGfqgVRZLJxayl
	 plug/J7hYMZIBTR+VMKyGJnACGbPUhxOyo4iFoNljgEiHxf2NGWcmYdSn2jQdPTLKMqxm
	 Q63IzI4i67K7OpLcLwO82IPdvS/8mSHqTOKNQogrt3eZ0Ek2ZfLo9/hS+/y7mvSIKwK1H
	 vdWKmPWlJ/b+va/glmNMs3yGioxgFUcqgqBDWMF0WhYDO9X2Z6edeNNTkGfSPZwJfkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ATruA8IjEwpgL3Jwf4kb6ZRgUp8nIyt2k3pDt0ZXzaM=;
	b=g4Kt/TRIa7/HQNwdJjDAOIRlUQv9cxvVyE1qnUZi88qYytpWwG6rXTb9/FUtbPAUrbT0
	 JhBTvutzzGflsk75A+SVBFgguzs90AhcVkXKa83Z/LRWuNr0t/14MkON235HKuJVoieFD
	 XWPrkbcYviDOpNsDA6MTk7JpoOwGZD71pK6tPvAOAvdFlVRp4lwxl4Vw8JLTjWR2VKEx7
	 MkDkPYf7tgpWXmWORXTazw2yVrlTNJL1JfM0EVcIc8stifZ80sspUzsCKihWo+0A+wrcT
	 1qtXKV+t+a+/JbO2GKi9AKqFeTEC1J+U7bAxmJtI803xJy0ysbSIugabuqAlpl+0y3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XOpkA7bU;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 412B360A261A
	for <linux-xfs@vger.kernel.org>; Wed,  9 Dec 2026 14:40:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 412B360A261A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XOpkA7bU
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso703834f8f.2
        for <linux-xfs@vger.kernel.org>; Wed, 09 Dec 2026 06:40:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827220; x=1797432020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ATruA8IjEwpgL3Jwf4kb6ZRgUp8nIyt2k3pDt0ZXzaM=;
        b=XOpkA7bUASba8LNRoO2wpu8CVoviLEfGsaUWE1bQ88qIOIrSASlXhj+IKwO95+7oa9
         KODCNzOF3JUnP6q3hW0LMcjZYoQKn86tXyrmQ2IITsLEEtv6o/4qaTPQg+gsRuWc6RMv
         SPn0f3bdgX6FkHyYL7pubr0GsVJgeDl0Yc55iiu128yCS3jPfMJ/SFSmHb1Z54EubQlv
         WibZRUZlUzM63oAelzIompwBBpABq0Rih+B1Y4oscQ1FpWjLpAjrUbW157+2r1Weu6D5
         N2izNzCVh1S6iviI4ex1AwX9Il2MyuSo3R2BvMD0NORcRI4sKccO9URMfIjDWoGztdUr
         29dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827220; x=1797432020;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ATruA8IjEwpgL3Jwf4kb6ZRgUp8nIyt2k3pDt0ZXzaM=;
        b=uOLkfeDkC1TxZYSJ7TYN0RpowDzqFC/SKgfIgLGl3Qeh3+RvW9H332hWFcWkSzzMuO
         GRAyK60W/jXxtcXMgjIWc1Gma0dtm9oGjwDsmIhTpOM6fi3H+LLDiqK3hskRLtJ5DEe2
         aUMxcMbH197g9KyMxc0c3qY7LA2ct+r8KGGZW78ZdMf2T+2WjK6Elt3OGKr+fbtLa2bt
         8nCm7PK7kQTlek8M7GkIA0C9e3pW0tF27f84FeRIwA8CuSb3vTTtKbp9JgqrvnnlTvgR
         6nMD3AjltXNSofeIulVi0DeIfAyDm7XQsL+TOEiBB/AnABCgv+Gno4L0JgQI4B1O0cOw
         WH+Q==
X-Forwarded-Encrypted: i=1; AL+hErHBP6k9LU0rVXYEuiHCpnfcrajW5WtCV1Y+rKE9AZV89+ZMSVQL6yk+SIJvNfQVk6ET49gRv9ijW4s=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1LpTZZiQMbc5FDFVf/ucpR9Opoo2tl2eGY8tQlVYZCzy7J9cr
	df2ytSy1ki0Q7qVt700av1lPqLDDkFsStkTvijsoVK46bdxPoX22FN36
X-Gm-Gg: AZFdTZftN93EttxbhxebD++CBL/weI0gFuRQWydkbItj6p+seKyCxlQ2+TZa+KwLXNN
	gk94D+Avds8rugYM6M6ot91svUZw2qg03RzzGIAw1qMsdLqn6YuoqafGp4DCJacb5DCcpPUsPCq
	6PANA5o63k1MbfSnc2MYYVQQnZCqEM257hm6f0ZQvqpPDgfsVsV95GRa24hpefweq7QIKdMijI+
	nNFoFvdZpfyvRlovIY6+S44lPo+J8j0RXfJ8M7PBMBEzEeYQPtz4TZ7oU6gwqu+U/NIc4nw63w9
	2eFwe/pIZo7+0b4VVNkhtySYET6k7+hxCCiYZg2JOFSePs+hgkcFJZ2VyUjalTV3HVCv7f2bFJK
	d/6+fdIq/DDDr2amyu2iv98hKjwDg/+X9zrS3xYy6rt6fH3YaP13B71HfsWrspjkFXh3GE7RrlR
	2Zo6IbmpoAiICdqvlLH12TTx7AiSVH4xnov655fCSpU7UZ5yaSFWZIYmrCE/eisxCXe/zePu0Ql
	zS1JmTecixgN6Y0kMzrkPG0B5yMCK6Rhxj+8bztBuXmA5bRAsZtG0chrnZPGZWZ9RQsxohYeCdR
	Y2Aj0vRgRuTHUBjxQ+JLEqY6
X-Received: by 2002:a05:6000:2902:b0:492:7efe:3fc4 with SMTP id ffacd0b85a97d-4e0495f61edmr4839195f8f.21.1796827219503;
        Wed, 09 Dec 2026 06:40:19 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be57c3sm6256065f8f.20.2026.12.09.06.40.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:40:19 -0800 (PST)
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
Subject: [PATCH v8 10/12] ntfs: switch from flags to xflags in ntfs_fileattr_get/set()
Date: Wed,  9 Dec 2026 15:39:49 +0100
Message-ID: <20261209143951.211723-11-koray.fra@gmail.com>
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

Switch ntfs_fileattr_get() and ntfs_fileattr_set() to use FS_XFLAG_*
xflags instead of FS_*_FL flags.

Add macros for NTFS specific RW and RO xflags.

Add fileattr_fsx_ok() helper to let filesystems that support xflags
check for unsupported xflags and value fields being passed.
Use it also in fileattr_has_fsx() and update its comment to say by whom
it should be used.

Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v6 changes:
- use fileattr_fsx_ok() in fileattr_has_fsx() and add comment on who
  should use it.

 fs/ntfs/file.c           | 48 ++++++++++++++++++++++------------------
 include/linux/fileattr.h | 37 ++++++++++++++++++++++++++++---
 2 files changed, 60 insertions(+), 25 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 7882e256133e..68e66e7912ca 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -150,6 +150,11 @@ int ntfs_file_release(struct inode *vi, struct file *filp)
 	return 0;
 }
 
+#define NTFS_RO_XFLAGS (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT | \
+			FS_XFLAG_CASEFOLD)
+#define NTFS_RW_XFLAGS (FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
+			FS_XFLAG_NOATIME | FS_XFLAG_NODUMP)
+
 /*
  * ntfs_fileattr_get - inode_operations::fileattr_get
  * @dentry: dentry to report the flags of
@@ -159,27 +164,27 @@ int ntfs_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 {
 	struct inode *vi = d_inode(dentry);
 	struct ntfs_inode *ni = NTFS_I(vi);
-	u32 flags = 0;
+	u32 xflags = 0;
 
 	if (NVolShutdown(ni->vol))
 		return -EIO;
 
 	if (NInoCompressed(ni) || NInoWofCompressed(ni))
-		flags |= FS_COMPR_FL;
+		xflags |= FS_XFLAG_COMPR;
 	if (NInoEncrypted(ni))
-		flags |= FS_ENCRYPT_FL;
+		xflags |= FS_XFLAG_ENCRYPT;
 	if (vi->i_flags & S_IMMUTABLE)
-		flags |= FS_IMMUTABLE_FL;
+		xflags |= FS_XFLAG_IMMUTABLE;
 	if (vi->i_flags & S_APPEND)
-		flags |= FS_APPEND_FL;
+		xflags |= FS_XFLAG_APPEND;
 	if (vi->i_flags & S_NOATIME)
-		flags |= FS_NOATIME_FL;
+		xflags |= FS_XFLAG_NOATIME;
 	if (ni->linuxflags & NTFS_LINUXFLAGS_NODUMP)
-		flags |= FS_NODUMP_FL;
+		xflags |= FS_XFLAG_NODUMP;
 	if (!NVolCaseSensitive(ni->vol))
-		flags |= FS_CASEFOLD_FL;
+		xflags |= FS_XFLAG_CASEFOLD;
 
-	fileattr_fill_flags(fa, flags);
+	fileattr_fill_xflags(fa, xflags);
 	return 0;
 }
 
@@ -207,8 +212,7 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 {
 	struct inode *vi = d_inode(dentry);
 	struct ntfs_inode *ni = NTFS_I(vi);
-	u32 allowed = FS_IMMUTABLE_FL | FS_APPEND_FL | FS_NODUMP_FL |
-		      FS_NOATIME_FL;
+	u32 allowed = NTFS_RW_XFLAGS;
 	u32 readonly = 0;
 	u32 linuxflags = ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
 	unsigned int new_fl = 0;
@@ -219,43 +223,43 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 	if (err)
 		return err;
 
-	if (fileattr_has_fsx(fa))
+	if (!fileattr_fsx_ok(fa, NTFS_RW_XFLAGS | NTFS_RO_XFLAGS))
 		return -EOPNOTSUPP;
 
 	/* chattr passes the unchanged read-only flags back to us too. */
 	if (NInoCompressed(ni) || NInoWofCompressed(ni))
-		readonly |= FS_COMPR_FL;
+		readonly |= FS_XFLAG_COMPR;
 	if (NInoEncrypted(ni))
-		readonly |= FS_ENCRYPT_FL;
+		readonly |= FS_XFLAG_ENCRYPT;
 	if (fa->flags_valid &&
-	    ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL)))
+	    ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT)))
 		return -EOPNOTSUPP;
 	allowed |= readonly;
 
 	/* Case folding is a read-only, mount-wide property. */
 	if (!NVolCaseSensitive(ni->vol))
-		allowed |= FS_CASEFOLD_FL;
-	if (fa->flags & ~allowed)
+		allowed |= FS_XFLAG_CASEFOLD;
+	if (fa->fsx_xflags & ~allowed)
 		return -EOPNOTSUPP;
 
 	forced_immutable = ntfs_is_forced_immutable(vi);
-	if (!(fa->flags & FS_IMMUTABLE_FL) && forced_immutable)
+	if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immutable)
 		return -EPERM;
 
-	if (fa->flags & FS_IMMUTABLE_FL) {
+	if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {
 		new_fl |= S_IMMUTABLE;
 		/* Do not persist an immutable bit derived from the mount. */
 		if (!forced_immutable ||
 		    (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE))
 			linuxflags |= NTFS_LINUXFLAGS_IMMUTABLE;
 	}
-	if (fa->flags & FS_APPEND_FL) {
+	if (fa->fsx_xflags & FS_XFLAG_APPEND) {
 		new_fl |= S_APPEND;
 		linuxflags |= NTFS_LINUXFLAGS_APPEND;
 	}
-	if (fa->flags & FS_NODUMP_FL)
+	if (fa->fsx_xflags & FS_XFLAG_NODUMP)
 		linuxflags |= NTFS_LINUXFLAGS_NODUMP;
-	if (fa->flags & FS_NOATIME_FL) {
+	if (fa->fsx_xflags & FS_XFLAG_NOATIME) {
 		new_fl |= S_NOATIME;
 		linuxflags |= NTFS_LINUXFLAGS_NOATIME;
 	}
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 3c5727fe45ba..c57b0482fb07 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -101,18 +101,49 @@ int copy_fsxattr_to_user(const struct file_kattr *fa, struct fsxattr __user *ufa
 void fileattr_fill_xflags(struct file_kattr *fa, u32 xflags);
 void fileattr_fill_flags(struct file_kattr *fa, u32 flags);
 
+/**
+ * fileattr_fsx_ok - check if fileattr flags and values are supported
+ * @fa:		pointer to the input request
+ * @supported:	bitmask of supported FS_XFLAG_* xflags
+ *
+ * Used in ->fileattr_set() by filesystems that support setting xflags but do
+ * not support masks.
+ *
+ * Return: false if @fa contains xflags not present in @supported or if any
+ * value field is non-zero while its xflag is not in @supported, true
+ * otherwise.
+ */
+static inline bool fileattr_fsx_ok(const struct file_kattr *fa,
+				   const u32 supported)
+{
+	if (fa->fsx_xflags & ~supported)
+		return false;
+
+	if (fa->fsx_extsize && !(supported & FSX_EXTSIZE_MASK))
+		return false;
+
+	if (fa->fsx_projid && !(supported & FS_XFLAG_PROJID))
+		return false;
+
+	if (fa->fsx_cowextsize && !(supported & FS_XFLAG_COWEXTSIZE))
+		return false;
+
+	return true;
+}
+
 /**
  * fileattr_has_fsx - check for extended flags/attributes
  * @fa:		fileattr pointer
  *
+ * Used in ->fileattr_set() by filesystems that support setting FS_*_FL flags
+ * but only FSX_COMMON xflags.
+ *
  * Return: true if any attributes are present that are not represented in
  * ->flags.
  */
 static inline bool fileattr_has_fsx(const struct file_kattr *fa)
 {
-	return fa->fsx_valid &&
-		((fa->fsx_xflags & ~FSX_COMMON) || fa->fsx_extsize != 0 ||
-		 fa->fsx_projid != 0 ||	fa->fsx_cowextsize != 0);
+	return fa->fsx_valid && !fileattr_fsx_ok(fa, FSX_COMMON);
 }
 
 int vfs_fileattr_get(struct dentry *dentry, struct file_kattr *fa);
-- 
2.56.1.dirty

