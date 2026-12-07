Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687549;
	b=T4C54Nq0MxFgQmzGkou607FygNWd3945UOJjzZgpG1GodCv8gF856FaNsCBFNGs9LJgv
	 a+4ozuxppKNw6LesY/RZFW5FOseIDfxNDmPWVcBtlUxcW/CKXcPcucdn2zC8j/hUuk7HA
	 nDY8D5ljFVGGR0JTk6A+OYnBWWMoYfv3R/ujEGrq4HQDN8ox6ZvqhZjud5YmlS5cpVxp/
	 yKQmSLnMrH8q7pgjleJnysHf/BEmkNM1OESJbKZaasQX7+fRfOyRl7uXdxwwYbI6Q/3Fi
	 ak4KqeztzDGI0qx78KsMpjDaZamdJG1Tg45QJBjp2GMHmJMTGOqqpx8d1QiL9lQzDyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
	b=LN4NKhX1m7see+AJ4GSy9naIPhSvCygl/UVyKnqZADgmSAEOLecLBi0EyEJF/VqH5Oh0
	 N/ojJpozP1HPG0AyOsl3EjGlAw7qeI7G8Npu1+ax9xIQ7FCiBa2BaNAnU/hrsg2R1VKZk
	 OMl2D2+LHEpOmtu2e/VpND+Jyd9TJ8t7WILYZR6fKFnGgZ/o1Jm9reXbSOE+lA4m5hbYC
	 X8k9nMFSVeQlD6GHYDrzH3VYYMCjsJFWe/kZdzSAfMvoQ5MtUFu3xi8CAZ+qAzBRYiP9k
	 f0/YyR1Th9teTlZZx0bYTF8aIL+42UtKyMPX00xhYwcPhAlFgORWdcyIqcrevQHkq2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nmnkAw0s;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16FCE60A260A
	for <linux-xfs@vger.kernel.org>; Mon,  7 Dec 2026 23:52:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16FCE60A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nmnkAw0s
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso2730986f8f.2
        for <linux-xfs@vger.kernel.org>; Mon, 07 Dec 2026 15:52:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687548; x=1797292348; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
        b=nmnkAw0sc84TmUXzIB5F2oqaOe9by838raqOptigHswPstAinZHHSt/B9q2fdLHNsn
         x4HCMrYKS4WS4zdUzmI+I88CTV87B226TOWVXL1yqVN2tpO9HZ+VXfYECXPchXc2SZID
         Q5arCvyCGJKcqU1qRlnwl6Uk0vxsgx6MDujPc8tSGUL2WSSW2FR4hLVyzrUTiqRyLZRT
         HIfswyOFLn76Jb3YtunB5jGXREOFOmSk5i2jqj6fqST85L9Xii0K2QLFNwj6yYa4moZn
         lMhFg0WaZ8BjOZVuMhWZUzHV7NeeYKWiwjcoBou2cIctL5KyrGaA3mDp9Fo0aDzy4whm
         kQZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687548; x=1797292348;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
        b=TxBN9kr/DNGuEDGK2wTBudqbQlN9xT6Uz4OtPqtI785LlYbHkKvjaQLcKWjDZwsVyB
         R9dcebvLYcX1YbmJ7POv6QrbXqA5rqQW9JeL4WkZCoGzq8Gl5TqtKg1chcY8rL9Yl0DT
         +lu8rrOuBGh9ttOAZfYYyUaGzIbTzwsMiwCglDE5HTU04CkrFR4o8QTZBz8rnJpSKeeW
         xuBVMX9cYQgym3bcZxv5IXDdB6VO+yqQ3OTN2qWpb/A/g5+ZWkgJFxeEVfNsHcmyWLz9
         EdrorAx8G/Bf7YDCT1qnDzpwXMJBqV0V8eVavxUODWtFIblJlVwxZ016N1AAhOD1LaBw
         piXA==
X-Forwarded-Encrypted: i=1; AL+hErH6mBHBUqQKFpz2thjXphPUSpYLblx3GbkYxsyid9jH8akv4iPTS8ZwJyui11qKfe06jW2GS013xp8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbsw3vVGfiCJ5k20x6zjcRA8HLLQsUkr286iHisyd/3oY6bbhm
	x044iDbbGPp5IM2cp1+FZsiMNV+HV+G3DGx+EkzPTKxdl+NkOLaVoOo0
X-Gm-Gg: AZFdTZeiaH8O43bmP1VzeUQAVLTnWbqt5mxtxuulNSzYr08OtAcE7U3OKf9u34thcWa
	qBO0WNnFqsizcTGaNbEuaLHVgQo62X7kvHdymAuOVDRwDbvUIErdvV1g+9y+Jkw1587/ONa5Icp
	jhygn++LwfrmbBIw7PwRt3khB7FRFyyR9TiwDQAdjm8HmBTO1W4SvbLJkFoxVKBUuF5FZu9Codj
	jjFWEJIsqB/Iwl9K4em1b3Z6wQHXLJVXXc+kLeeCXXBj68AWDOvSt0POJRjqGlKV2+Qkmw3TPQO
	G8MkfkjYlyNe7fIrRB6+pNy9xpEYFTgaaXcdEUbtri2yqqZGSsIYo6ydACjFYgoKw8PEC9NGIM8
	v80y5N3tlFQnissuSe4S2Wddvcsu+H7mkToZpNDuDw3YQ/FX0VCOz/KlxToVlpPyh5tbZ2Ob4nL
	FKoqHcQ7XGeDHBigBiPx8pq/k0s//nzM0yFsLlywqKaFJy+KLZIPz6duGOM9gsvqklZHtABgVFM
	ayR7Ii8yeqmKMdg4JmGxymq7jGRUnaAaFV7+ABNG22+QJAd3QUqICbr+H4yc4uPfn0OfpKuCfxd
	egpGm2k1/PJgz9vAYq7HbLSL
X-Received: by 2002:a05:6000:455a:b0:4c8:802e:4300 with SMTP id ffacd0b85a97d-4d1eab661fdmr16544403f8f.33.1796687547583;
        Mon, 07 Dec 2026 15:52:27 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm34475722f8f.9.2026.12.07.15.52.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:52:27 -0800 (PST)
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
Subject: [PATCH v6 04/12] fs: factor out fileattr_set_preserve()
Date: Tue,  8 Dec 2026 00:51:57 +0100
Message-ID: <20261207235205.2180813-5-koray.fra@gmail.com>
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

