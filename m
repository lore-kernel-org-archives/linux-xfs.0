Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751977;
	b=wIATSw0BZhKJgnkSHiqtlkVQHDHgXlVGQ+7tvNjt2NTKBk9MtTU+ccLN9KRqvZxJSQWo
	 H0qy8AW5ZoE8c606ytk6aW0SoE1dMeCGu5YOjE+AphzXy/WDJmMi77slmrQhXPgiFyLez
	 Dgb8fh7nWFh2f/F0AKDadzRYUro59CwRAwMAYVCUU1z/M5Rh0R42lfefWxfCzO59fmcg3
	 KBf8Vw1efrfN3MVWJOXT4pyWqQFoCdmprLMahpQqe0qBS9JUaZRuqNQQGIUvsRIP03csS
	 nQeoF5orvbmtgAQ8gQgNJ0GqQste941GwEr7n5i6UuHUQkgAkiiUdaTCPXLIVOToq2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
	b=SgOFxSy+Vz2V8uWJwshoroydj8oQmu6hTxdgVi3Ih3WdTSGzrbZeSjZZJw7C0nK2+r0O
	 kWELgR1iAWGKaasPI79XRNOqg4kKjSdPNVzzN16MfJ/A4R/ysbYBurA8ngG7zwe/PuMQu
	 Q1KizwawTJRkiuA7JmDp1CvxAGucmsBBvGwUBxFP1CdHtVxI/HZKLyAEvAfA/wm3GowTr
	 HYb5qW7a/ovRhsgoqgVbgfUghDxzeN5J+Xc4RC1bJFfzK8jkRoOmNzR6w2NFn0BGMFaUS
	 vSMumIBwrrNM4zoNExDOcfE+oXei1SN5jvJWq49zusxiaRcIVPgzy9CSRd45kpN9nBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K8haDZj9;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA895606A6B8
	for <linux-xfs@vger.kernel.org>; Tue,  8 Dec 2026 17:46:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA895606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K8haDZj9
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so81278f8f.1
        for <linux-xfs@vger.kernel.org>; Tue, 08 Dec 2026 09:46:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751975; x=1797356775; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
        b=K8haDZj9PJVEwm/0YYNzGCqjfW9ChAznuDICbmx4lymZWCqQ7j1jAM/K8dCw6eWvuT
         vnmZIAOdBxCjv6s0ELcgTGZvk85r7iFD51SyrCYdDpUua9wxyfRCgUeDkrW9yLaFIVFA
         JQm5B8LwkLpwmSvfGdb2U5E6+L4IVLo4pFDj/STdt2aQxQebL+unmgUO6sP0cCEirGUU
         K3SoonkDhDHw8ImDKnJjDWEtxdqjTBb1tvSIyNTq39OcAciaMrW7qVQUa0SZVHv5NWi4
         0/0f3eNd6mwPu5/cbW3P1NCoiEUTyPwdsP7sz+M7OR0bCihrdA6oXW42KxT5SolNb5ue
         u4Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751975; x=1797356775;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
        b=b6BFIy/2S8z5JPPBobP2i19QCdrOc0yjpSC1wk25aqsxV4xp2H5PCv0ovcd41z5WQC
         LDkskglFiZaFMzYbGHrNRG1pCjkT15jELz5QRoHxZmSB0z7RU2nNzJUAJqwAVPXtPC+L
         wkug+wJesQiQyzcepr8bDYzNTrqRZTF1Lbq8iwVTRRIIf9vp8KqJkwV7CE6f7+PQ8lmR
         q+L/MfIl5hfXXWSJPKVwmmmllcsZYwPQLb14ZEdjA/9D7JNcI9wcW0109kR3dD5qjzOo
         shUDkYIwrNnfPaIVrrk2ojU3sASasjRbLoAqrpYfLlubcDa87HvF2/+AzvrHOtG+tQqP
         qn0A==
X-Forwarded-Encrypted: i=1; AL+hErE7v/8pKyZFIeZc4MJIAdUlfRqxytutq6HWuf/M+UI9zZwjOjJrBqB7xKeBS06BjVAWWFBeo1Mbumw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWh1OTDGRZhxm8I9EwHU6lslr4WoRjcH1aSW+FC5QFCrUhrLoy
	OTwRu5eZeJjR+XR66IdiERUJjWxkDT2EKF8qbc8h4lRR6FxJRJtiS0Ma
X-Gm-Gg: AZFdTZchRB2KkpNdZMyDK3ZYu4QWj3NwLEH0JjmhhdfiATMDobIyVekxuqj8xxeaE9l
	9BZ7+eMB3v4U64RGjWnkKBO03kh+c4e+lMCKAUwG1M0yOjyy3/1u5uAkijG03TGfZmLEPd0NgHM
	pF3KpybdIIInWGBzj/xajIx+6qYFxzoKI2S2BAry8a5R4MlEyhOpOMRfyJHpEP8lb6YsE6gFzkz
	6j/LXJj25hn6w3nQRC14xFwJZ5d+hz/eowmP9W5TGe/Ag7/0jnyl24cOThSMZfG0Hf5M64sqbDp
	bbh0qJyD9So54Qe2WMZIjXJGtPtF2oFK+au0N6GMu10Oj3llZXyDnK3cNWBzux7pTFz4aNx7qoB
	bueSnhr+iDN/iwj81gC6urk01C+9nqszhIsA0pd+t1PCJ8cSl5sFMAzdOReMzh8YSQfA4eS+P6x
	AB8e1v/dxT1XsjAFQ/jLiPW8G68EfVu4Qbq54MBg+Z1sfqE+epIA8n42bcjugQ5D1E7Yd6XrpbN
	V/1PjFFCLLDPAC7nYHLhTMBLkO3h7MK6sCXNKgs5mmkbL3FzSuQ7fZPDLfFTlwzjkB1aRn7jR7b
	W4x+Vl09N9rpuvXg7q3J/X2S
X-Received: by 2002:a5d:5f41:0:b0:4a7:1fca:e52d with SMTP id ffacd0b85a97d-4e04879836fmr128017f8f.9.1796751975059;
        Tue, 08 Dec 2026 09:46:15 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm462977f8f.46.2026.12.08.09.46.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:46:14 -0800 (PST)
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
Subject: [PATCH v7 04/12] fs: factor out fileattr_set_preserve()
Date: Tue,  8 Dec 2026 18:45:49 +0100
Message-ID: <20261208174557.468649-5-koray.fra@gmail.com>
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

Move old flags preservation from vfs_fileattr_set() to a dedicated
helper in preparation for the addition of masks to the fileattr API.

Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v6 changes:
- move size macros move to the UAPI masks patch and update subject;
- add explanatory comment above fileattr_set_preserve().

 fs/file_attr.c | 31 ++++++++++++++++++++++---------
 1 file changed, 22 insertions(+), 9 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index a9a9b1c0f1de..f814aed6668b 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -175,6 +175,27 @@ static int copy_fsxattr_from_user(struct file_kattr *fa,
 	return 0;
 }
 
+/*
+ * Preserve flag bits/xflags values already present on the inode that can't be
+ * set by each ioctl, thus they wouldn't be preserved during each ioctl's RMW
+ * cycle.
+ */
+static void fileattr_set_preserve(struct file_kattr *fa,
+				  const struct file_kattr *old_ma)
+{
+	if (fa->flags_valid) {
+		/* FS_IOC_SETFLAGS */
+		fa->fsx_xflags |= old_ma->fsx_xflags & ~FSX_COMMON;
+		fa->fsx_extsize = old_ma->fsx_extsize;
+		fa->fsx_nextents = old_ma->fsx_nextents;
+		fa->fsx_projid = old_ma->fsx_projid;
+		fa->fsx_cowextsize = old_ma->fsx_cowextsize;
+	} else {
+		/* FS_IOC_FSSETXATTR or file_setattr */
+		fa->flags |= old_ma->flags & ~FS_COMMON_FL;
+	}
+}
+
 /*
  * Generic function to check FS_IOC_FSSETXATTR/FS_IOC_SETFLAGS values and reject
  * any invalid configurations.
@@ -290,15 +311,7 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 		goto out;
 
 	/* initialize missing bits from old_ma */
-	if (fa->flags_valid) {
-		fa->fsx_xflags |= old_ma.fsx_xflags & ~FSX_COMMON;
-		fa->fsx_extsize = old_ma.fsx_extsize;
-		fa->fsx_nextents = old_ma.fsx_nextents;
-		fa->fsx_projid = old_ma.fsx_projid;
-		fa->fsx_cowextsize = old_ma.fsx_cowextsize;
-	} else {
-		fa->flags |= old_ma.flags & ~FS_COMMON_FL;
-	}
+	fileattr_set_preserve(fa, &old_ma);
 
 	err = fileattr_set_prepare(inode, &old_ma, fa);
 	if (err)
-- 
2.56.1.dirty

