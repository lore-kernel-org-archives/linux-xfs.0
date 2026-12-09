Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827211;
	b=Q3YL0fPd00jGNRrOEEW/UIngjQZIRre6UWNzVLMsM9y1n7KVMgohA1Fhuwnhaufx8K4n
	 VmINAcdeBbdJjEvjFdXBHego+a1rEVtytmaTIBwadCigRxdICD7Hr7SqALuzJjHhtOaS1
	 HnW2tOB+8Msv9f6+0PD9stBcF2S2lxU+87p8YszDBJ6rtkoQsqLbm360Lylegg8HmIHXA
	 FnE+30cNCb4kaQr+Hmr7LNWCmfJ4/m5nh+Yomyka82dpOB1xzNhXVJi3Mnkg8fD4iFs/Z
	 zNVZeCKwCyxqrokjjZUO6rVj8n90xyFRPtoRtStaFSmlDsTplPnODgD8eKXvbegl/jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
	b=PnTXp53G4XDB4jsY+LrTkt2o8P6ej9U7oyKBE8lwlsz3uepASDCuBUrsiEX2xJ+eY0CU
	 BT1PmM9pWesf21/kPvbEocrLwN9EtzQk936/7UkNxdI7cjZdxGK8osQJRvBimIPjSiT5Z
	 +fEtiDJZdhsDXFIVwgv3k4tArrr/vSKecRPWBUwrSnYTC7Kihk608zSOBIVgGhXI360iC
	 UwdG0xQlBxYIyFS9tQv8t4tKX+n3jrtjhFhXFHHT9LDHasXiLQMcUt9uMs0FfFxl5BPhQ
	 2SCq4ZLBPZcWkEcHMV4A39UjzTPa1Iusz5T3c0V7OlIFyDK4bdsbGZbuTpQN9sSOFPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dVkUKHxK;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E924B60A380C
	for <linux-xfs@vger.kernel.org>; Wed,  9 Dec 2026 14:40:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E924B60A380C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dVkUKHxK
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-491971ac844so866049f8f.2
        for <linux-xfs@vger.kernel.org>; Wed, 09 Dec 2026 06:40:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827209; x=1797432009; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
        b=dVkUKHxKaLwjQLIaxAzLiGXvTZxXwCumsgEKi9+iyI5a8nSncwBvFOHe6SR04Rsam5
         jiGBR/kqSwNfa5Zd6IqzjAgUYPrzwLZG1be0uyU0fOk3sgxA9D51RzZuu4vOAyLqOMzl
         GaW5iPZLrOVEq52hcprjyLgqFfsuRTq2kgyR4wKkyONf7s5krZ6ioGBqKH0ofSM3Hu4f
         yhar/uaa6JOgXN0pRwUeK7zU3Z8Kc8Q/RJpIdO82fd0Mvw71BuIdAJ7+Ymtq3Bn6UQfz
         O55SOvcT1vw9jQfUkfqjyCsT+ImAhHJ61+jbGLHgHauixJFjOHOkq5muXRHKwB8ghf0J
         odkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827209; x=1797432009;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
        b=PmVZEsdEsBsROxfQqu93RZpWW1ravpZqWaXjfBbIBoytzQKLtrxLtJQE6Kw48eVDoe
         auFcEC62hI4xF0BDRyZOfcFFyuwv0Vi/m4XKcSeiO6EE1/f5lOi9E/KjB2W3BFp+gkOD
         NHORWpKhO62vzsDLg2f2nzc0rBzsEau5nLqxzYdYKA9vMQGVV+AU615IEh2UwswrtcZE
         kL3koCiTBYG82ppx6mW35m75MyqMIvQ6bvQ9yE/2xPyP8KPTOqDZMWFPgteCvB9eFEQm
         i02Q8Cn7HKcuUIQsdfkpLcsKiS6CV1Wql++5uDC3AuplUzcKuwgC3WbDhFTYJbQjEAFk
         kPKA==
X-Forwarded-Encrypted: i=1; AL+hErGI2Tco1iCtpUbQbDSiItqwtG8htxKcGfJNQSdwh0Lq9oZuBS5HS4htFMjLin7P8vH077X9NIk2NZg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXZMOpTq6V4/HLsidM+iOCRa2VNVS2TeuqddhWOuydD/43DWCR
	hauJFDJzq/g79CtQ0InJl/3aeS1U9OecoQ03uhBKOIlvJeik6maKdvL8
X-Gm-Gg: AZFdTZdWkqcv/jMwXvncIV8nWOmnoghzmqI4AT6NzPoFMZFexqy59JKNihOOh4eSKrb
	DzsUlWJLepANRNEmx5AlvmKFh4lCF48g3X1euOtld1Mp13rM6iPJ1xYcypr1Z2fKReWU8pfvN/9
	sirvkjxhEdymIDeyPfR14jkXZO/6mmg24bKPqKp8YKcKVPacXRWldFVnuR2yyf/QGFhFp1k3Gd+
	Vpiw2qwbsbL7AnYeRYU5y9NyjyZrcIaUWShsvOd4eRrIYs8EcjVpUa7B7dus67qPvaacwFs09Ty
	qc7+XPTg1ZOsVc40s3A7g38tQbMN2sRri5kZOHasgZJfRI6R2WNzY4keoms1L78ZXfXgW9E9TeV
	bPAeOFcF5BC/wRJV9LOlBLFKApHD/tePPlyhM26At8XFyGTnw+Puc1vMPbemnOmEzQCEi+wrZAd
	IAk472c8sYlt65cpqRveEQ3DZkIdshFyz3P7B0iHMYmGG89335K9hP99EYMDmu9idZQM3c9jtx3
	F4mhT+2Mk8V9U10eiAJ4691YSQ99GTomoRbNfuumWzUFogXv4y6QcgtLyg/27qYgGms+5tXtuOv
	bnB0zoOArLxBkzwYR+qnGH0i
X-Received: by 2002:a5d:5d0f:0:b0:48f:db47:6ebf with SMTP id ffacd0b85a97d-4e04940beb8mr5213310f8f.38.1796827209213;
        Wed, 09 Dec 2026 06:40:09 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be57c3sm6256065f8f.20.2026.12.09.06.40.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:40:08 -0800 (PST)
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
Subject: [PATCH v8 04/12] fs: factor out fileattr_set_preserve()
Date: Wed,  9 Dec 2026 15:39:43 +0100
Message-ID: <20261209143951.211723-5-koray.fra@gmail.com>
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

