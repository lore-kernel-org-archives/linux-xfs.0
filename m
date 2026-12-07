Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687552;
	b=NhQbn4THgnsCE2IZgUexGNvO48Ns2n1kzEDWqXP+T8BObC2QpSHo0LJYSe95YCbsAZkg
	 091vsUFFKsU9k2XMbn5kCF6va+Q/IY2aFVn507hmltdxWePkxoRAfr+rSGIYxW97JEMtI
	 1tC6qHtQnJj823C/wiSh4TEOtItWCqkiuWRBu3N/XNme7gLYD3KyU9DjVOudMI1L741cz
	 HO+9Rj455ld/mAlJjowEyBrWQIXkfkuyGfb3pFLiS4z18HZqXqZeeX/APkL+fWe/j3eU0
	 h8PZf2Fg2bJWd3CvEDGJYGgudAX2Atm8DB0aaduEFRkMFuEFKOV4yLZMZEtkAmdp6VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0mFnGMTdBjweIwNwcGQKHfemJe5uFhXa/Idtk8DhU8k=;
	b=mIUASSAXbo7LSEnpLgvvaljJnVQeqjDXmWhB97wQqvqlpaadrS+1/5hdcZvz067uZFWp
	 nFe0LfpSgvMOK3ciQyen6ysVSHXU5strp9zacF7qr30YVS//Ibhv2AFq+Eb8InVLmCm3h
	 KGa0aVbcXoN8gan8Riv28quLv0WDF1Z4apa1UKg5rvbMGeaoyugwM5ehawint4dqXfGy8
	 d2/5C7fqQzZzIyOSx2brRRNQBioqm1It5JvGmM2mQW2iM0rsMSLvtdcXlmhIT3CN8dKk2
	 0TTdoQsxPO5rFOup/isHOCnQCMA2Uyo4S4WNbbtuvh7jBBzgxQRCL5m7ZxLhdFZB5CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aYLszsYR;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25F3960A3821
	for <linux-xfs@vger.kernel.org>; Mon,  7 Dec 2026 23:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25F3960A3821
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aYLszsYR
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a42b34e930so3225243f8f.2
        for <linux-xfs@vger.kernel.org>; Mon, 07 Dec 2026 15:52:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687550; x=1797292350; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0mFnGMTdBjweIwNwcGQKHfemJe5uFhXa/Idtk8DhU8k=;
        b=aYLszsYRWpYd4Tocfg8RfhhG7UNvqwP/Tv9OFMEVNHLTe3WqgyrrDGVlezpagRFwuv
         gJYNX0Ajl+G02LDEjthiFcnlrsDV9rKh3E4kShfBsfjGXLcqrzfy7gxZubGJpI/mY94v
         PwvPcrRwUeCVZp+nKZRfoSTmGa1nIv4KHpBPc2GcssLH19yNDj5JMQOmFHz80ChH8Ygg
         b25xcuIhPPCvLoufr7yqacmbiac5iIzDXy28+OcjwaxPUmBNdI4TklXjtDEF2mMcMEJe
         S1fTDaRFarCxeDCA3QCcz+YHPudVc9jg3uzPE7KjPDaOopMhVO01knUGqRz1J6ddGu7k
         wmvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687550; x=1797292350;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0mFnGMTdBjweIwNwcGQKHfemJe5uFhXa/Idtk8DhU8k=;
        b=YLCavh0opmPJ0NW4l5EPntmcqEG137t1FqWqq9qN04Z0m/DVcdDe4lC71W0MdL1wnD
         xWLGOGmdKr/1OCS7SnWc+vS5AokFMQvsswnqCaakRFObR0fd93eCTYI3dyGOlUvxWdsc
         Lqy/RedYVSIW3AWTy4a7mG79sbF0s4Z0EyHSo4WrzEgnMPMTj1r48hpx5el2E8Q6sAUd
         0G5axBH5kS+3SFm6M46CGKZI3SUet4SHDpZBTFNpfGr2Bm6aBt5K7ekC6IOUPNy9ZbeV
         IRidK9E71qkhHYGI+iKIviuwlglc5I6C6lvxeIQUD1ERPaQRFmMY7T0GXZf/bZBPnPVY
         drZA==
X-Forwarded-Encrypted: i=1; AL+hErF+SxMGAWHlX+VzQtk3mF50kImcnHJ/yWUaEcaCqiHzkEs7W2qSo1bzLGppf26BOnrpIjQhiGPZj+k=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHjjjYZvweCrRcr6PSsMYUtNxlj9IyMdVYh7heXtGHmyoqJKld
	Q7hxH6xoJpvL05fF3BC77Jln2/1v14cXnBBrCx4XEB+O0HuYhw+6YKlX
X-Gm-Gg: AZFdTZdWF/jNXn/oSaTG6mW5htyu1W3OF61OPDeQQBEg+PydLl7Ccc1srWJjZ17p5VR
	aqazV4FEZZJ1B8gYQmWpSnlSILWUMas0znUT74VraCTfEbVbmnKZVayYsLRuCClvXCPFy/2g0ez
	HOEECQ9w/xoEunxubgUfI0+1r+7jvA8A2WlvesfsMeCTqgLcTlJe3NRwr4rfgg/YJE3qEQucqGM
	lmVI2nAAWRJr9zj5XwujmadM/A8KFXbEvsFp0fN/aAc5X+s4EEA60F6R6fHipDAVD7MyekNlTqJ
	Glxfc8kuVVIp2NIiTRr/vs51Ziaeld/U4fnpJxsR6IW54yUw76KXYFWTe3xPqT3o8sNPycwkkGh
	+tndXrcVwk1hyc3THuMNTdP8i+OqigNMDnj9PwtjFGDcBHStSsGs3qTLrzpyKncTg7hIu8cCf0o
	Q6j+i+6QQWPMe9sNyG/fv+Srh7ISmYemoKB+Jx35czWAhuEVmcxSjTrkro4kC371g7R9ySXALAv
	v96HpmOVVrb8mtm6+RTPwci+xcpJ1uu1+s6qH+EQM6NF9Pp7disc3pjNT1je0vpkOH1Nxy0n6R4
	xvHW3gAHwky9KAAzQng3h7+J
X-Received: by 2002:a05:6000:299c:10b0:487:27f9:844 with SMTP id ffacd0b85a97d-4d1ecced5e2mr17340141f8f.57.1796687549524;
        Mon, 07 Dec 2026 15:52:29 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm34475722f8f.9.2026.12.07.15.52.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:52:29 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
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
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH v6 05/12] fs: add VFS implementation of xflags masks to fileattr API
Date: Tue,  8 Dec 2026 00:51:58 +0100
Message-ID: <20261207235205.2180813-6-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261207235205.2180813-1-koray.fra@gmail.com>
References: <20261207235205.2180813-1-koray.fra@gmail.com>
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

Add read-write and read-only masks to the VFS fileattr API to let
filesystems advertise their support for specific xflags, like
statx.stx_attributes_mask, and to let userspace specify only which
xflags it wants to change without needing a RMW cycle.

The masks have the following semantics:
- read-write mask:
  * for filesystems: advertise which xflags they support changing
  * for userspace:   specify which xflags it wants to modify
- read-only mask:
  * for filesystems: advertise which xflags they support only reading
  * for userspace:   ignored

And they should be filled according to the following:
- GET:
  each filesystem that wants to implement this new API fills the masks
  according to its supported read-write and read-only xflags,
  then:
  * for boolean xflags: it fills fsx_xflags with the current on-disk value;
  * for value xflags: it sets the xflag bit to 1 in fsx_xflags and the
    xflag value in the struct field;
- SET:
  userspace fills the rw_mask with the bits of the xflags it wants to
  change, then:
  * for boolean xflags: it provides the xflag value as a bit in fsx_xflags;
  * for value xflags: it sets the xflag bit to 1 in fsx_xflags and then
    provides the value in the struct field; if the xflag bit is set to 0
    instead and the value is 0, this informs the kernel to unset/clear
    that value (if the value field is non-zero it should get rejected
    with -EINVAL).

To achieve this, add fsx_xflags_{rw,ro}_mask fields and {has,use}_masks
selectors to struct file_kattr, so we can know when a user of this API
(userspace or filesystem) supports them.

To eventually make both non-masks and masks programs interact correctly
with both non-masks and masks filesystems, add:
- fileattr_set_{from,to}_masks(): convert between non-masks
  read-modify-write API and masks API;
- fileattr_set_convert(): handles calling the above helpers as needed,
  then calls fileattr_set_preserve() if neither userspace nor filesystem
  has masks.

Add FSX_FSXATTR_SET_MASK to specify xflags that are settable by
file_setattr with masks on non-masks filesystems and use it during
conversion.

Since we have no FS_XFLAG_PROJID yet, reject changing fsx_projid in
non-masks -> masks conversions and unconditionally preserve it for
masks -> non-masks conversions.

To avoid a few overlayfs bugs that would be introduced by this patch,
disable and clear masks in ovl_fileattr_get().

Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v6 changes:
- change "initial" to "VFS" in subject and commit message;
- move xflags_to_flags() and FSX_FSXATTR_SET_MASK additions here;
- simplify fileattr_set_convert();
- disable and clear masks in ovl_fileattr_get().

 fs/file_attr.c           | 204 +++++++++++++++++++++++++++++++++++++--
 fs/overlayfs/inode.c     |   5 +
 include/linux/fileattr.h |  10 ++
 3 files changed, 213 insertions(+), 6 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index f814aed6668b..c6eab118db4e 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -74,6 +74,22 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 flags)
 }
 EXPORT_SYMBOL(fileattr_fill_flags);
 
+static u32 flags_to_xflags(u32 flags)
+{
+	struct file_kattr tmp = {};
+
+	fileattr_fill_flags(&tmp, flags);
+	return tmp.fsx_xflags;
+}
+
+static u32 xflags_to_flags(u32 xflags)
+{
+	struct file_kattr tmp = {};
+
+	fileattr_fill_xflags(&tmp, xflags);
+	return tmp.flags;
+}
+
 /**
  * vfs_fileattr_get - retrieve miscellaneous file attributes
  * @dentry:	the object to retrieve from
@@ -95,7 +111,17 @@ int vfs_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 	if (error)
 		return error;
 
-	return inode->i_op->fileattr_get(dentry, fa);
+	error = inode->i_op->fileattr_get(dentry, fa);
+	if (error)
+		return error;
+
+	if (fa->has_masks) {
+		fa->fsx_xflags_rw_mask &= FSX_FSXATTR_MASK;
+		fa->fsx_xflags_ro_mask &= FSX_FSXATTR_MASK;
+	}
+	fa->fsx_xflags &= FSX_FSXATTR_MASK;
+
+	return 0;
 }
 EXPORT_SYMBOL(vfs_fileattr_get);
 
@@ -186,16 +212,164 @@ static void fileattr_set_preserve(struct file_kattr *fa,
 	if (fa->flags_valid) {
 		/* FS_IOC_SETFLAGS */
 		fa->fsx_xflags |= old_ma->fsx_xflags & ~FSX_COMMON;
+		fa->fsx_xflags &= FSX_FSXATTR_MASK;
 		fa->fsx_extsize = old_ma->fsx_extsize;
 		fa->fsx_nextents = old_ma->fsx_nextents;
 		fa->fsx_projid = old_ma->fsx_projid;
 		fa->fsx_cowextsize = old_ma->fsx_cowextsize;
 	} else {
-		/* FS_IOC_FSSETXATTR or file_setattr */
+		/* FS_IOC_FSSETXATTR or file_setattr without masks */
 		fa->flags |= old_ma->flags & ~FS_COMMON_FL;
 	}
 }
 
+/*
+ * Convert FSSETXATTR input format without masks, coming from userspace, to
+ * input format with masks, for filesystems that already support masks.
+ */
+static int fileattr_set_to_masks(struct file_kattr *fa,
+				 const struct file_kattr *old_ma)
+{
+	u32 changed = 0;
+	u32 new_rw_mask = 0;
+	u32 new_xflags = 0;
+
+	if (fa->flags_valid) {
+		/*
+		 * Assume that if the filesystem supports masks it supports its
+		 * writable FS_*_FL flags via FS_XFLAG_* and fsx_xflags_rw_mask.
+		 */
+		changed = fa->flags ^ old_ma->flags;
+		if (changed & ~xflags_to_flags(old_ma->fsx_xflags_rw_mask))
+			return -EOPNOTSUPP;
+
+		changed = flags_to_xflags(changed);
+	} else { /* if (fa->fsx_valid) */
+		changed = fa->fsx_xflags ^ old_ma->fsx_xflags;
+		changed &= FSX_FSXATTR_SET_MASK;
+	}
+
+	new_xflags = fa->fsx_xflags;
+
+	new_rw_mask = changed;
+
+	if (fa->fsx_valid) {
+		if (fa->fsx_extsize != old_ma->fsx_extsize)
+			new_rw_mask |= new_xflags & FSX_EXTSIZE_MASK;
+
+		if (fa->fsx_projid != old_ma->fsx_projid)
+			return -EOPNOTSUPP;
+
+		if ((new_xflags & FS_XFLAG_COWEXTSIZE) &&
+		    fa->fsx_cowextsize != old_ma->fsx_cowextsize)
+			new_rw_mask |= FS_XFLAG_COWEXTSIZE;
+	}
+
+	/* Make sure we're only setting the wanted bits. */
+	new_xflags &= new_rw_mask;
+
+	/* Mask aware filesystems shouldn't use fa->flags, but just to be sure. */
+	fa->flags = xflags_to_flags(new_xflags);
+
+	fa->fsx_xflags = new_xflags;
+	fa->fsx_xflags_rw_mask = new_rw_mask;
+	fa->has_masks = true;
+	fa->use_masks = true;
+
+	fa->fsx_valid = true;
+	fa->flags_valid = false;
+
+	return 0;
+}
+
+/*
+ * Convert input format with masks, coming from userspace, to FSSETXATTR input
+ * format without masks, for filesystems that don't support masks yet.
+ */
+static int fileattr_set_from_masks(struct file_kattr *fa,
+				   const struct file_kattr *old_ma)
+{
+	u32 rw_user_mask = fa->fsx_xflags_rw_mask;
+	u32 new_xflags = fa->fsx_xflags;
+	u32 new_flags = 0;
+
+	if (rw_user_mask & ~FSX_FSXATTR_SET_MASK)
+		return -EOPNOTSUPP;
+
+	/* Do RMW. */
+	new_xflags |= old_ma->fsx_xflags & ~rw_user_mask;
+
+	/* RMW filesystems only expect writable fsxattr xflags. */
+	new_xflags &= FSX_FSXATTR_SET_MASK;
+
+	new_flags = xflags_to_flags(new_xflags);
+	new_flags |= old_ma->flags & ~FS_COMMON_FL;
+
+	/* User didn't turn on any flag for extsize. */
+	if (!(fa->fsx_xflags & FSX_EXTSIZE_MASK)) {
+		if ((rw_user_mask & FSX_EXTSIZE_MASK) &&
+		    !(new_xflags & FSX_EXTSIZE_MASK)) {
+			/*
+			 * If the user wants to clear one of them and neither
+			 * is set after the RMW above, clear fsx_extsize.
+			 */
+			fa->fsx_extsize = 0;
+		} else {
+			/*
+			 * If the user doesn't want to clear either of them OR
+			 * the other flag is still set after RMW, preserve the
+			 * old value.
+			 */
+			fa->fsx_extsize = old_ma->fsx_extsize;
+		}
+	}
+
+	fa->fsx_projid = old_ma->fsx_projid;
+
+	if (!(rw_user_mask & FS_XFLAG_COWEXTSIZE))
+		fa->fsx_cowextsize = old_ma->fsx_cowextsize;
+	else if (!(new_xflags & FS_XFLAG_COWEXTSIZE))
+		fa->fsx_cowextsize = 0;
+
+	fa->flags = new_flags;
+	fa->fsx_xflags = new_xflags;
+	fa->fsx_xflags_rw_mask = 0;
+	fa->has_masks = false;
+	fa->use_masks = false;
+
+	fa->fsx_valid = true;
+	fa->flags_valid = false;
+
+	return 0;
+}
+
+/*
+ * Handle converting between FSSETXATTR and masks formats based on userspace and
+ * filesystem support.
+ * Preserve unchanged bits from old_ma.
+ */
+static int fileattr_set_convert(struct file_kattr *fa,
+				const struct file_kattr *old_ma)
+{
+	bool fs_has_masks = old_ma->has_masks;
+
+	/* Pass a masked request as-is if the filesystem supports masks. */
+	if (fa->has_masks && fs_has_masks)
+		return 0;
+
+	if (fa->has_masks)
+		return fileattr_set_from_masks(fa, old_ma);
+
+	if (fs_has_masks)
+		return fileattr_set_to_masks(fa, old_ma);
+
+	fa->fsx_xflags_rw_mask = 0;
+
+	/* Initialize missing bits from old_ma. */
+	fileattr_set_preserve(fa, old_ma);
+	return 0;
+}
+
 /*
  * Generic function to check FS_IOC_FSSETXATTR/FS_IOC_SETFLAGS values and reject
  * any invalid configurations.
@@ -206,9 +380,16 @@ static int fileattr_set_prepare(struct inode *inode,
 			      const struct file_kattr *old_ma,
 			      struct file_kattr *fa)
 {
-	u32 changed = (fa->fsx_xflags ^ old_ma->fsx_xflags) & FSX_FSXATTR_MASK;
+	u32 rw_user_mask = fa->has_masks ?
+			   fa->fsx_xflags_rw_mask : FSX_FSXATTR_MASK;
+	u32 changed = 0;
 	int err;
 
+	if (fa->has_masks && (rw_user_mask & ~old_ma->fsx_xflags_rw_mask))
+		return -EOPNOTSUPP;
+
+	changed = (fa->fsx_xflags ^ old_ma->fsx_xflags) & rw_user_mask;
+
 	/*
 	 * The IMMUTABLE and APPEND_ONLY flags can only be changed by
 	 * the relevant capability.
@@ -227,7 +408,7 @@ static int fileattr_set_prepare(struct inode *inode,
 	 * namespace. Enforce that restriction only if we are trying to change
 	 * the quota ID state. Everything else is allowed in user namespaces.
 	 */
-	if (old_ma->fsx_projid != fa->fsx_projid) {
+	if (!fa->has_masks && old_ma->fsx_projid != fa->fsx_projid) {
 		/* Caller is not allowed to change the project ID. */
 		if (current_user_ns() != &init_user_ns)
 			return -EINVAL;
@@ -305,13 +486,24 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 	if (!inode_owner_or_capable(idmap, inode))
 		return -EPERM;
 
+	if (fa->use_masks && !fa->has_masks)
+		return -EINVAL;
+
+	/* This comes from an older call or caller wanted VER0 semantics */
+	if (!fa->use_masks)
+		fa->has_masks = false;
+
+	if (fa->has_masks && !fa->fsx_xflags_rw_mask)
+		return -EINVAL;
+
 	inode_lock(inode);
 	err = vfs_fileattr_get(dentry, &old_ma);
 	if (err)
 		goto out;
 
-	/* initialize missing bits from old_ma */
-	fileattr_set_preserve(fa, &old_ma);
+	err = fileattr_set_convert(fa, &old_ma);
+	if (err)
+		goto out;
 
 	err = fileattr_set_prepare(inode, &old_ma, fa);
 	if (err)
diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
index 92df4f5c071e..0f7a8b277a65 100644
--- a/fs/overlayfs/inode.c
+++ b/fs/overlayfs/inode.c
@@ -747,6 +747,11 @@ int ovl_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 		err = ovl_real_fileattr_get(&realpath, fa);
 	ovl_fileattr_prot_flags(inode, fa);
 
+	/* overlayfs does not support fileattr masks */
+	fa->has_masks = false;
+	fa->fsx_xflags_rw_mask = 0;
+	fa->fsx_xflags_ro_mask = 0;
+
 	return err;
 }
 
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 79371aa93a61..896c03e5bab4 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -47,6 +47,10 @@
 	(FSX_COMMON | FSX_RDONLY_MASK | FSX_VALUES_MASK | \
 	 FSX_DIRONLY_MASK | FSX_MISC_MASK)
 
+/* Writable xflags for filesystems that don't support masks. */
+#define FSX_FSXATTR_SET_MASK \
+	(FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK)
+
 /*
  * Merged interface for miscellaneous file attributes.  'flags' originates from
  * ext* and 'fsx_flags' from xfs.  There's some overlap between the two, which
@@ -57,6 +61,9 @@ struct file_kattr {
 	u32	flags;		/* flags (FS_IOC_GETFLAGS/FS_IOC_SETFLAGS) */
 	/* struct fsxattr: */
 	u32	fsx_xflags;	/* xflags field value (get/set) */
+	u32	fsx_xflags_rw_mask; /* supported writable xflags (get) /
+				       flags to set (set) */
+	u32	fsx_xflags_ro_mask; /* supported read-only xflags (get) */
 	u32	fsx_extsize;	/* extsize field value (get/set)*/
 	u32	fsx_nextents;	/* nextents field value (get)	*/
 	u32	fsx_projid;	/* project identifier (get/set) */
@@ -64,6 +71,9 @@ struct file_kattr {
 	/* selectors: */
 	bool	flags_valid:1;
 	bool	fsx_valid:1;
+	bool	has_masks:1;	/* struct has valid masks (get/set) */
+	bool	use_masks:1;	/* in-kernel callers need to set this to use
+				   masks (set) */
 };
 
 int copy_fsxattr_to_user(const struct file_kattr *fa, struct fsxattr __user *ufa);
-- 
2.56.1.dirty

