Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480698;
	b=T3710xxtd8m9H6POe5cvKuZzIv0BzJ2ROFm++AcYjAfsHyxsUd+pSRKSijxx2XIpD9vy
	 C3R+Sv5ebzKMB4NZFcuzLJH1gFHZMejtEpHGyIiztWWToWpUwDGhryYAoynIBHc7Nkg9M
	 Ow4bvi443Y7CQADQcBCp6zD9H3YZAMDI/7HSpjdDa6gdzTvGFuatqS6aXRUpeA6f/QK0i
	 hWLIUASosW9z3puratMfSWgxbOCXBKDQV4HHMcO3GDy9Q/2ZUnn+JU5ObbIW6eSuA42uE
	 G9T6bIL6WcekCP6FuU2Uj6b3GOEvSTDEYG8+7k99nmH+0Xi7Tc4uMhr5vMC+iIfqBQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ju3jgvOXIOAk6aNQQhNV1BrLLJIPCWwDNrBFLfPwvG8=;
	b=JQJDf8fINMvilKwSWqU1XrI0mODnaX4vC6OKGzHaRBs0w+04lNGDd1dvL8KVtz/wd6n/
	 34YXwim4x8st68fgsCIwANlBO4Q6a3ZAhgTsjyBvfeQGXaeK96U9uvv4bgN1iQGDSBkbE
	 t4PLEJuTmgfZrcv1sqLxTKkWGoJi5UsSxxnBlJS8tj/NNx7/0d1CqrQNs0Ng9oreGxsGP
	 4xt8ZPmF5/l0Kksp9v0BKl1YNq+3IkvhwlP766Heu7uR6aOSC5w7ZVdF2xQR5OTRLh9J0
	 NBJclcCb9aTtDYcBDL0OrCngw0q3u4GleWLg9yBS9LtZW1wVFV2zqrA/lcbYX5T0LNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bP3rHRdr;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFCD160A2610
	for <linux-xfs@vger.kernel.org>; Sat,  5 Dec 2026 14:24:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFCD160A2610
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bP3rHRdr
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso1741982f8f.2
        for <linux-xfs@vger.kernel.org>; Sat, 05 Dec 2026 06:24:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796480696; x=1797085496; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ju3jgvOXIOAk6aNQQhNV1BrLLJIPCWwDNrBFLfPwvG8=;
        b=bP3rHRdrNSoAWJXWdYpNEb1fGWuz348S21P9E7gO1C7GazgeSNm6ieBoKEhKkxBknq
         L6eGsoME5fZa+WfmRcKTFSPwi+jWsa+vmpfrQ4VIlMy1rlOEzv8xGIXUbRQcmlomIhAU
         MPfxZgxew5E+3mNo4G3V+U5UlKHBoIETy07OMFt3lbm7H/XX7evG3vK7SfgM8pbffLiB
         5E+YU8rNJx7bCYRF/ITESOHK5KSSru2mO7tii1VvpL+EZKuLJAHEo5OlTa5592NtD7yU
         2+Yz9lNU2X2LmzUtSAVTTpTtlaoXkmDjJneBKYc6Pma0XgmX7sIIHG23zgP+eNbwWpFS
         a8+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796480696; x=1797085496;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ju3jgvOXIOAk6aNQQhNV1BrLLJIPCWwDNrBFLfPwvG8=;
        b=iRH7kdffr73aKCjUpPdgUrjUvxNhATeWtfUiOJoZkKx2CankyzQgb4tBAtrkJB5KiY
         yMUfe6NLFDYVPZakucKMROjHp3iDUpgFpJXa9cM7WcZPuxR5qIGY33GYwpGEPfGUDOGg
         GDdG7RPe9nspd7RKEOva4WbiiytIwb43eHi3dzcbCT2TYf0i3t9YpScxvxHKeVt6l06u
         CGQFQaGu7sQ7Mf1HzduX7LdIfgqtn9i20hjoUSqiGNjno2zj47UprX9mgI8uINIG+jfR
         p9Zj7oO79xvaW2L5mJ8IBtEhl+Tr8uSEPbnBssuQbtZl2moUrST4QxCg70yqcwEZK2I8
         01CA==
X-Forwarded-Encrypted: i=1; AL+hErGU9mUwDjq3RCrG0UJtWXPjnlsb0oPbyimjPU8eX++SpiKJiDtk0HqwZYU9xZaxEOatwE+thsXgiYg=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0ES/Nyidky25ZSRtrhr/U4af4dBaSLEXrdJU0PjSfIIBGsfBt
	QTGziFRt/69mphklO6wo1/TVDLPdOLfrQW8FyeShcaZ1DAHf7aNZGTFV
X-Gm-Gg: AZFdTZc0Qq6GrTwIAlHZvgC7ZwS9BZKcsbnxOSuygjVryBMrM/dnV7RJctrLQfEqWdq
	YtXmfOy4FNGcXmrHUkW6XV4N9x9FVNlyM6sEftDR7gGbK1I69XLw4vhHwFFZjSYgaymZ0sdQGQq
	vi7TEOPkyOiLLVsaPnHdIBbNPJj4CUyRiYqiRaPX9zh/Kdykg650Pdo0y5hp/tQtPZ3QoR0wqKy
	BeaQaFm2YSjAGuSlPvr5Og1/RFv2hecnnJ+gXi4v8Y9rLT55qqBaqCG750AqgfnKfCAXsBIQ89X
	06dIUx/S4MWiWRty6Gxj0eosiYKqkUO86sdu1/ObTHd0DOw/WgAQEISAd+GmlFSOVtVmjoC0MHc
	UCE+XeSN64IlyQEKC8sAu3aq34NHNXOXivgM2XmYkwRZ0URjo5h3FGgAvnisxc3zHZz5ptHJ1Z0
	FaaOfoimooEKa1/AV+TtaoPbivm08V0NQdkvmEVL5hrMxZTmjpymJs98kZGRANJYE2phQK9RZWM
	utalS/1pi24/PnLKO2q8EJV7/aEQwsbExf8QCnBHagLPKkCfJCLKkAgQVilI3kcnNKyKE2Pec5y
	Ws6hJr+8vOHI8dn1GLna9l6W
X-Received: by 2002:a05:6000:2507:b0:4a8:647c:f963 with SMTP id ffacd0b85a97d-4d1ec355a2dmr11461085f8f.51.1796480696234;
        Sat, 05 Dec 2026 06:24:56 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm10776969f8f.55.2026.12.05.06.24.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:24:56 -0800 (PST)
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
Subject: [PATCH v5 04/12] fs: switch fileattr_set_prepare() to xflags and refactor projid check
Date: Sat,  5 Dec 2026 15:24:03 +0100
Message-ID: <20261205142411.164484-5-koray.fra@gmail.com>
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

In preparation for the addition of masks to the fileattr API, switch
fileattr_set_prepare() checks from using FS_*_FL flags to FS_XFLAG_*
xflags and refactor project ID value check to be cleaner.

Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/file_attr.c | 30 ++++++++++++++++++++----------
 1 file changed, 20 insertions(+), 10 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 77e2f1bc22ad..c1a0272f1a83 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -74,6 +74,14 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 flags)
 }
 EXPORT_SYMBOL(fileattr_fill_flags);
 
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
@@ -201,17 +209,20 @@ static int fileattr_set_prepare(struct inode *inode,
 			      const struct file_kattr *old_ma,
 			      struct file_kattr *fa)
 {
+	u32 changed = (fa->fsx_xflags ^ old_ma->fsx_xflags) & FSX_FSXATTR_MASK;
 	int err;
 
 	/*
 	 * The IMMUTABLE and APPEND_ONLY flags can only be changed by
 	 * the relevant capability.
 	 */
-	if ((fa->flags ^ old_ma->flags) & (FS_APPEND_FL | FS_IMMUTABLE_FL) &&
+	if (changed & (FS_XFLAG_APPEND | FS_XFLAG_IMMUTABLE) &&
 	    !capable(CAP_LINUX_IMMUTABLE))
 		return -EPERM;
 
-	err = fscrypt_prepare_setflags(inode, old_ma->flags, fa->flags);
+	err = fscrypt_prepare_setflags(inode,
+				       xflags_to_flags(old_ma->fsx_xflags),
+				       xflags_to_flags(fa->fsx_xflags));
 	if (err)
 		return err;
 
@@ -220,21 +231,20 @@ static int fileattr_set_prepare(struct inode *inode,
 	 * namespace. Enforce that restriction only if we are trying to change
 	 * the quota ID state. Everything else is allowed in user namespaces.
 	 */
-	if (current_user_ns() != &init_user_ns) {
-		if (old_ma->fsx_projid != fa->fsx_projid)
+	if (old_ma->fsx_projid != fa->fsx_projid) {
+		/* Caller is not allowed to change the project ID. */
+		if (current_user_ns() != &init_user_ns)
 			return -EINVAL;
-		if ((old_ma->fsx_xflags ^ fa->fsx_xflags) &
-				FS_XFLAG_PROJINHERIT)
-			return -EINVAL;
-	} else {
 		/*
 		 * Caller is allowed to change the project ID. If it is being
 		 * changed, make sure that the new value is valid.
 		 */
-		if (old_ma->fsx_projid != fa->fsx_projid &&
-		    !projid_valid(make_kprojid(&init_user_ns, fa->fsx_projid)))
+		if (!projid_valid(make_kprojid(&init_user_ns, fa->fsx_projid)))
 			return -EINVAL;
 	}
+	if ((changed & FS_XFLAG_PROJINHERIT) &&
+	    current_user_ns() != &init_user_ns)
+		return -EINVAL;
 
 	/* Check extent size hints. */
 	if ((fa->fsx_xflags & FS_XFLAG_EXTSIZE) && !S_ISREG(inode->i_mode))
-- 
2.56.1.dirty

