Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795920212;
	b=htgsC4XgFjVdc/ZIkz1nWa3dgXTw+OaHfLehdwbyeZC9c3+QfZeHb1IsN37S/vQj2Dn3
	 DArXYotrTBIb/vw1/7HwmtxMn0GCH3z7QkUquXLRL0ZgSdgUzULfJQwiGaXYavY5DTeQv
	 gTJipiZ+yTPoM5wWK98QzYdCisM8uYprLqZ2rnzxPGHekDL1wgn86GA/BrFdTXEvO2rcr
	 WJt2fH5sDOsnYxy9dOpTwlvURBVtd1pRxOoo3YPR0gAtHir2O74uKscAcY84s99WyWO1U
	 GX4SJEZaYvRyGdwtSqR0N4Zyy4+jTEbXOszJzCDnQIlm972fZCkbLA9By9tFCv2vZaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795920212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mfpEhfbyhPi8fEOS+N1QHzNJFz4cU/NZgKWTwuKYJ+M=;
	b=LPP42889aUzGVXKm+07q1Yw0QBStiiXk1V8xqZR1THawP8vQ16rDZGrcZd7bx0AMV67C
	 JxAyA1E/LBrUUdM94+Q1f22q19blpffy+bsxPhHVRUTqoYJW2y/4tuCn4QTz5XSua5v4g
	 65uzqqJsBV9L+LbQAP45F/Ns3p2gWYDtDxSIqvJEOxxp7mNvu7zdcwjjdEV2ynJ+jbd/H
	 FGGr+dVnWiQoPAYamWcHVByAyR4369AM0/Y7mAX4EICcWaaxn/ZRoItZJh32X/aTDxgA7
	 Dqu4F6jZ1643VtggXt0oXAy3wiJJG+Ij973viclIQgBRrANjtHqOU+OBaJu/jziZ6sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0fSQRdE7;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D05A3606A68F
	for <linux-xfs@vger.kernel.org>; Sun, 29 Nov 2026 02:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D05A3606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0fSQRdE7
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso66282795e9.1
        for <linux-xfs@vger.kernel.org>; Sat, 28 Nov 2026 18:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795920210; x=1796525010; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mfpEhfbyhPi8fEOS+N1QHzNJFz4cU/NZgKWTwuKYJ+M=;
        b=0fSQRdE7qkwEoPatP0uwNSzPwAcK54OhJ7HG6Lsa6xE5WIHGK674gIWkcgdBYFh9Co
         uT825bCjE+f2QDnx45FLOQhL3QGAOWZv5m2epeyCxL58fVQZkeJ8Nt2OIJ7upmBopfgc
         bvVmpcCQGr1JyLejGGhxtT0Nf7DwRvmuJLDqI6EoVTsyxrI0ia6ZqlvHJHaAzF7qoy8e
         kF5KaoYQG44Gt3xvCDxl60rvQhico7bK/zbXfU3CH+DjGumhTJq8eLTJuCxNtkaWBoIT
         NSwWE70LcabHGd45eLsGL2DEUrpoFSRDwK0f4U/0g/QxGLXvoG8WNnLI809U5XNQZHxD
         Vsjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795920210; x=1796525010;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mfpEhfbyhPi8fEOS+N1QHzNJFz4cU/NZgKWTwuKYJ+M=;
        b=0Lyh93P622eQRyk9k5MexvYJCUbpqYRKQVw9nwLuJspSSiQtJQmOyQ/bKbBz3vfc/F
         1EcIFSP4gph1zk1vNbD/GFIS2RZwLhDainCaNqlDDAW7Di8JSI5guXrB/H8VD+n7lHiJ
         6ZpFaFv4al0krZChLJa8GeXvTsb4iOKwbnXNjJhqP1Yv1OzqirEgrN3BKxrP3GQparBH
         tfDRubAEKudSJjRCYMKVmiW/yi8nm9FXI//FZ1RK4MUYF4oYzTvQIiEsxdEfH/Jp3sAG
         hY+ym9IiUVfxW8Wnz985Ves0JiKnh/afPc7cUpouX+CpoRh0Pl9EEJQ84CTehFpd4oko
         vxgA==
X-Forwarded-Encrypted: i=1; AL+hErGAA/xF7PeKmedQwzFrsBieRm1kI3VcVZSfn0hx+W2h0oUCgBV/i7O3dmfBCRZziwMOoCbYy/yyF9k=@vger.kernel.org
X-Gm-Message-State: APuU4Z8sP30fjRh9eDeEzsiQIrkmjVlbsECI4MUGAR+14uB0tK3pZwCL
	T9TGkmObNvioGtpZIiylgt5K/kFXLE0cYqLwb9LB+vB2cLsdTpUwGh68
X-Gm-Gg: AZFdTZfT/rC4pGJZMzkN9TVS1cbRl3AcwNU2sfhWX9O3yy1B/9oEOJpDa7qKJVftVKS
	N0Uj3VIVCjDGVHTzKCJ6fMEdm9YxhlVCJ5y2jIThmNalfvoLA30G3XhNDCCorg3GEcR6Qg+JX2R
	S8sOhxHHHEhFe6XRqXAWz0ZG2u6IeFlA/bj8RJmHibbl7RwBAevk/YFJF//kMkqY5I/rPg9dvZ0
	hyW3BS/2DgagZLZVu/pi9MgJ2ENGdQwcVmbEJbhAkgv5PIlxkjbWsfOJ6lb/t4yrjspCeJdMXFo
	iMps/2A3ObjSXjX92Q23doGT/1hFHUtfhsPlwE8jf7PjIOWZtM9lhcOy+H8Std1DFJ3ks1qnRmb
	+X4FHn6Fe8Ru5n9RQB13ARFD+1asvAK0AyWOXKZI0x3Yy91aSqTPFTT2mTS5OX7t3GzBhz38B+w
	7Jv/qJOvt9AOJyqaDCfkm8+rBFPmJIyRaqVcL+2UiLTrgSGakGJmVBLPmT9bgmNZ1DSdodRxS/4
	KvHsYV2d2Chs8jYAeh+11UnSYeFmPRoXhvFsw0Q0+QC6fBdwd8DMLAMEiODkUS8i7quN5OVgG5l
	oSga4S/Chnwm/fsMI54XRVUk+HiRPx/7j7kjarF1xyUaOQ==
X-Received: by 2002:a05:600c:3113:b0:4bb:693e:4c8e with SMTP id 5b1f17b1804b1-4bb88816a53mr622456625e9.21.1795920210127;
        Sat, 28 Nov 2026 18:43:30 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110ba3sm46551960f8f.35.2026.11.28.18.43.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 18:43:29 -0800 (PST)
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
Subject: [PATCH v3 1/5] vfs: use goto out on error in vfs_fileattr_set()
Date: Sun, 29 Nov 2026 03:42:29 +0100
Message-ID: <20261129024233.2361718-2-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129024233.2361718-1-koray.fra@gmail.com>
References: <20261129024233.2361718-1-koray.fra@gmail.com>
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

Signed-off-by: koraynilay <koray.fra@gmail.com>
Reviewed-by: Andrey Albershteyn <aalbersh@kernel.org>
---
 fs/file_attr.c | 45 +++++++++++++++++++++++----------------------
 1 file changed, 23 insertions(+), 22 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 833e03810b24..40d6518f1d8e 100644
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

