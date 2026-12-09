Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827217;
	b=kLDYCkGJMMoMezNsgMcEtl7LKwpUl5dplzQ+sp8o9Kj8qiyR8deQwVe5RL43Fd39A/1o
	 0SA8jHjYY1vfH3dSPftLWiO6RCS61NOgJ0Hj2S0I5lQAAmqRokk8NdbaTzZAW0FnMsNIZ
	 eG6yDjdq4mn4KvJn0cet49xkLTaNpaQUWDPtDD5KUpCz+XBK+3DTRByf2mxqwwVQVaF3k
	 HMgQ/U54c0veEyxtHxq3SAwSOoDrRFPF2rozOHafAU09krWdsqWxJ4/qHRNzZAaiedcYI
	 Ur+98YRGCrrbidkw7LNpviMG7+PGaMF+EBTOjeQ/d4w8zS7sefcpUDmb2lyByFnYHZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c+R0iUucGDOcwVDtR9Nx0hZwEhabeyrecbl1aE6k+b4=;
	b=anP7PH5B/NeF2ImdkfcpuiTktOij2IIO8PYTwZ3fxlHdcgtw2CmfW0A9jQrjkFZi7Sog
	 euUVM6nNHkLUMwyKMr8tnD0YjxsXqtDjL7FxnGECDs7dBvASluSc0LFZw/XrHHRmLY6uc
	 pg92yD7nbjtLN/1FUNvcJmp7qBjcBxRZpn7KabdXVDwCC4Y5h4mR/pkMyMwwVhbyUJVxG
	 t6RsbD3thKh+Z/OGw8J+GbTqjjE7Edc0syUbldmcHsNjkDkKRKmn+RhJ0V62EblR3fcwS
	 GWL+dHXwEJCw6Uqy5HZiMxQTEDwdudRZpzwKuZI7LSe4HSNZ8kWF/M5PvM3Xtcs77gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lfj/b6jm";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15D4F60A6F5B
	for <linux-xfs@vger.kernel.org>; Wed,  9 Dec 2026 14:40:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15D4F60A6F5B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lfj/b6jm
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so737297f8f.1
        for <linux-xfs@vger.kernel.org>; Wed, 09 Dec 2026 06:40:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827214; x=1797432014; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c+R0iUucGDOcwVDtR9Nx0hZwEhabeyrecbl1aE6k+b4=;
        b=lfj/b6jmWnKMSwOYsiRPSEnejd7Cdtycr9DfrzQUu1cfEQ5q3zpGMn9+p1jRphANQ/
         epkJGwALcZBjGhFwkyOKtZBHOtrS/gjifW/H763wOL6BF61DU8cNkKb51d1Kifk+VuSL
         fVNE8RzzK+rIqwmLAOe8wWpu8fL4cYhVECn0L9FPclHl7t9OOXUQ9IwYTjD9cPgRau7/
         4NIPEVQwWTesG8/fQ5ukX+KBL1nDSpZQjNrzKG1BdJpxtzrXS8oowIptCjysr0Ve2KtI
         BDfA1vP/VwQoU5cPrwrDrIDaETWg+bbBdrvGGBtbOezo7YO8YlzjG1TCOp5Ri5Ba5Z/e
         Gj0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827214; x=1797432014;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c+R0iUucGDOcwVDtR9Nx0hZwEhabeyrecbl1aE6k+b4=;
        b=qqssqaDBUUyGKqXEaIYgl+5tD+MNikLK/0omBzR3aXEshTmpRfQwC480fIiqT33SWD
         7aLM10MlBm3r7//+8taF/lkbKWi2hWO7xsyalnjI47pbZaKuWkXQfgo7hiT3OOc3XVGw
         55zdzrb4lqmLmRt5GsbO1fJppm2lZnCCu/q2egzvj551eqL9pqpD/NbbVSybr+E8cS2K
         wn9KyNmFwr695paafXo4umwzmxs4nhkDVflsTlQiAInR2Z0CCDB2FH8DiZKelMYTNpd6
         +VhcoFdnxp1MFN7123TF4UuMfKuivNQFjvd/a+w7ctGaNJ+o5DV8XA52d91z31h784Gj
         HMXA==
X-Forwarded-Encrypted: i=1; AL+hErHhReHMTSEGpL2fV20L+PXC00ZegkTXkJlUGW3slkq2eLxqKDgL+iG+a5odl2WSrG2tpKI8Awdd0jY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCFVFe2JknRmLQibAm1+3pSwmKv5m0qfAnTYv3tRESlolJH1tm
	KObDaLWlRnsJrJFq80hL0b3KW/pB6qyDY34Wd3pLrHogITJtlbM94TLh
X-Gm-Gg: AZFdTZfusZJFPHkWFHUVweFJjGaFbMRiay9TGyzFmxZSgiUn++NHVX7VLM0JSXTHYSG
	aASWAqbqF9Ci9zYHyD2ZJkMPK6CTZRGapf/8jKBmNjBlQjpxnd0rwMzZnTUv0pihvrlNa2wx4oV
	M8P2nHozCdQ8oS841QsXIWLRbhRAhqNmLxUa3EmfIEL8Ff+sT4l+f/XOmimnAqLQxWY5Fr1vdSD
	sjnBM50xEMo3z0H0gwjM2SGkVyuQePXL6tsiFFfaKir9UeA6/588JWwVlUxg72d7yiVxKyCJQAL
	HlwZ3PQz5aye5ZDG0Q1P3IqeLrQjDrZEYMwoj3cWzljTdiSk624zKf1jYBEuX7PkSveWaddn7BE
	aCXzelBcozmirfdS8LBflAxkTjFaUNxEglhy2E/37vpaxFMqo9/5r8I+m1xhqKaKMoPhXo74rm+
	rU4BeehXXf9ODF6Pxxc0sK8e+4tEkT2RrgJMyjQtqF0AXZRxkkYO1AiwSUDPkHQN6L9sTI9/LxR
	okBFU+eBdR5tOS5jwEnQQqTs05s4SIN49f3VH7b7t0Mm/bCXyZzG2QGOiiMitIG+6tfjoCZWVI9
	DXC+nq7eDdKWUlmLu5fdYlRg
X-Received: by 2002:a05:6000:607:b0:4de:fe2:1cc2 with SMTP id ffacd0b85a97d-4e04b4a2861mr5511617f8f.54.1796827214339;
        Wed, 09 Dec 2026 06:40:14 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be57c3sm6256065f8f.20.2026.12.09.06.40.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:40:14 -0800 (PST)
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
Subject: [PATCH v8 07/12] fs: add missing FS_XFLAG_PROJID xflag
Date: Wed,  9 Dec 2026 15:39:46 +0100
Message-ID: <20261209143951.211723-8-koray.fra@gmail.com>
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

Add FS_XFLAG_PROJID to the UAPI header and include it in
FSX_FILEATTR_MASK and FSX_FSXATTR_SET_MASK so file_[gs]etattr() with
AT_FILEATTR_MASKS can advertise, set and clear the project ID using
masks, while keeping it out of FS_IOC_FS[GS]ETXATTR and
non-AT_FILEATTR_MASKS callers.

In fileattr_set_to_masks(), change FSX_FSXATTR_SET_MASK to
FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK since FSX_FSXATTR_SET_MASK now
includes FS_XFLAG_PROJID and unmasked requests don't have it.

Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v7 changes:
- fix regression from v5 that would make masks filesystems clear PROJID
  on converted RMW operations.
- (drop RVB because of this change)

v6 changes:
- move FSX_FSXATTR_SET_MASK initial definition to the VFS masks patch;
- change `fa->fsx_projid > 0` to `fa->fsx_projid`.

 fs/file_attr.c           | 30 +++++++++++++++++++++++++-----
 include/linux/fileattr.h | 12 +++++++++---
 include/uapi/linux/fs.h  |  6 ++++--
 3 files changed, 38 insertions(+), 10 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 4bbba686ca3d..da149f79e760 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -138,6 +138,8 @@ static void fileattr_to_file_attr(const struct file_kattr *fa,
 	fattr->fa_extsize = fa->fsx_extsize;
 	fattr->fa_nextents = fa->fsx_nextents;
 	fattr->fa_projid = fa->fsx_projid;
+	if (fa->fsx_projid)
+		fattr->fa_xflags |= FS_XFLAG_PROJID;
 	fattr->fa_cowextsize = fa->fsx_cowextsize;
 }
 
@@ -207,6 +209,13 @@ static int file_attr_to_fileattr(const struct file_attr *fattr,
 	else
 		fa->fsx_extsize = 0;
 
+	if (fa->fsx_xflags & FS_XFLAG_PROJID)
+		fa->fsx_projid = fattr->fa_projid;
+	else if ((rw_user_mask & FS_XFLAG_PROJID) && fattr->fa_projid)
+		return -EINVAL;
+	else
+		fa->fsx_projid = 0;
+
 	if (fa->fsx_xflags & FS_XFLAG_COWEXTSIZE)
 		fa->fsx_cowextsize = fattr->fa_cowextsize;
 	else if ((rw_user_mask & FS_XFLAG_COWEXTSIZE) && fattr->fa_cowextsize)
@@ -283,7 +292,7 @@ static int fileattr_set_to_masks(struct file_kattr *fa,
 		changed = flags_to_xflags(changed);
 	} else { /* if (fa->fsx_valid) */
 		changed = fa->fsx_xflags ^ old_ma->fsx_xflags;
-		changed &= FSX_FSXATTR_SET_MASK;
+		changed &= FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK;
 	}
 
 	new_xflags = fa->fsx_xflags;
@@ -294,8 +303,11 @@ static int fileattr_set_to_masks(struct file_kattr *fa,
 		if (fa->fsx_extsize != old_ma->fsx_extsize)
 			new_rw_mask |= new_xflags & FSX_EXTSIZE_MASK;
 
-		if (fa->fsx_projid != old_ma->fsx_projid)
-			return -EOPNOTSUPP;
+		if (fa->fsx_projid != old_ma->fsx_projid) {
+			new_rw_mask |= FS_XFLAG_PROJID;
+			if (fa->fsx_projid)
+				new_xflags |= FS_XFLAG_PROJID;
+		}
 
 		if ((new_xflags & FS_XFLAG_COWEXTSIZE) &&
 		    fa->fsx_cowextsize != old_ma->fsx_cowextsize)
@@ -361,7 +373,12 @@ static int fileattr_set_from_masks(struct file_kattr *fa,
 		}
 	}
 
-	fa->fsx_projid = old_ma->fsx_projid;
+	if (!(rw_user_mask & FS_XFLAG_PROJID))
+		fa->fsx_projid = old_ma->fsx_projid;
+	else if (!(fa->fsx_xflags & FS_XFLAG_PROJID))
+		fa->fsx_projid = 0;
+	/* Strip PROJID now that we've used it, old format doesn't have it. */
+	new_xflags &= ~FS_XFLAG_PROJID;
 
 	if (!(rw_user_mask & FS_XFLAG_COWEXTSIZE))
 		fa->fsx_cowextsize = old_ma->fsx_cowextsize;
@@ -445,7 +462,8 @@ static int fileattr_set_prepare(struct inode *inode,
 	 * namespace. Enforce that restriction only if we are trying to change
 	 * the quota ID state. Everything else is allowed in user namespaces.
 	 */
-	if (!fa->has_masks && old_ma->fsx_projid != fa->fsx_projid) {
+	if ((rw_user_mask & FS_XFLAG_PROJID) &&
+	    old_ma->fsx_projid != fa->fsx_projid) {
 		/* Caller is not allowed to change the project ID. */
 		if (current_user_ns() != &init_user_ns)
 			return -EINVAL;
@@ -490,6 +508,8 @@ static int fileattr_set_prepare(struct inode *inode,
 		fa->fsx_xflags &= ~FSX_EXTSIZE_MASK;
 	if (fa->fsx_cowextsize == 0)
 		fa->fsx_xflags &= ~FS_XFLAG_COWEXTSIZE;
+	if (fa->fsx_projid == 0)
+		fa->fsx_xflags &= ~FS_XFLAG_PROJID;
 
 	return 0;
 }
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 164d8273d5a5..8dcabbb294fa 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -52,13 +52,19 @@
 	(FSX_COMMON | FSX_RDONLY_MASK | FSX_VALUES_MASK | \
 	 FSX_DIRONLY_MASK | FSX_MISC_MASK)
 
-/* Writable xflags for filesystems that don't support masks. */
+/*
+ * Writable xflags for filesystems that don't support masks.
+ * The VFS converts masked requests to FS_IOC_FSSETXATTR format, which lacks
+ * FS_XFLAG_PROJID and uses only file_kattr.fsx_projid instead.
+ * Include FS_XFLAG_PROJID here so masked callers can use it to select project
+ * ID changes on unmasked filesystems.
+ */
 #define FSX_FSXATTR_SET_MASK \
-	(FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK)
+	((FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK) | FS_XFLAG_PROJID)
 
 /* All xflags supported by VER1+ file_[gs]etattr() with AT_FILEATTR_MASKS */
 #define FSX_FILEATTR_MASK \
-	(FSX_FSXATTR_MASK)
+	(FSX_FSXATTR_MASK | FS_XFLAG_PROJID)
 
 /*
  * Merged interface for miscellaneous file attributes.  'flags' originates from
diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
index d402db1a2254..337bb00b0e64 100644
--- a/include/uapi/linux/fs.h
+++ b/include/uapi/linux/fs.h
@@ -236,8 +236,8 @@ struct fsxattr {
  *              suggests a preferred extent size for new allocations. (in/out)
  * @fa_nextents: Number of data extents in the file, read-only. Filled in by
  *               file_getattr(2) and ignored by file_setattr(2). (out)
- * @fa_projid: Project identifier. Used by quota systems quotactl(2) to group
- *             related files. (in/out)
+ * @fa_projid: Project identifier, value of FS_XFLAG_PROJID. Used by quota
+ *             systems quotactl(2) to group related files. (in/out)
  * @fa_cowextsize: Copy-on-Write (CoW) extent size hint in bytes, value of
  *                 FS_XFLAG_COWEXTSIZE. This value suggests a preferred extent
  *                 size for CoW operations. (in/out)
@@ -294,6 +294,8 @@ struct file_attr {
  */
 #define FS_XFLAG_CASEFOLD	0x00040000	/* case-insensitive lookups */
 #define FS_XFLAG_CASENONPRESERVING 0x00080000	/* case not preserved */
+#define FS_XFLAG_PROJID		0x00100000	/* project ID */
+
 #define FS_XFLAG_HASATTR	0x80000000	/* no DIFLAG for this	*/
 
 /* the read-only stuff doesn't really belong here, but any other place is
-- 
2.56.1.dirty

