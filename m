Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795920215;
	b=qc1atnRQ975vn9+MMV0C4Tkeik9mlFQVTLsd/ToPuu1vCkJN2SGLZxdN1yyJ+c35L1m8
	 6BGzhLGXJXhKq2zeEGCWYvDXwTtjPJ3Nc11fkxpubDBG2dVqXl8NczX/UZl3FUEiDozYX
	 iqYntytVm2A8FMljOJU/TX7hieGiGDVikXuC2lkg+6mApezWI6WQ8RPcmdRh0ZVQZMY7Q
	 R6ElNcIu63Ah0VlvAJLmNhhiaIZbps3tPmIGcv6Tr5z/oQmfavLx2RNyU1qJ0KciewQA4
	 gSHu4n6t1qkKNWQx1t5EC1YDu0Q6/gT8ui9UaiVgBy/Al6m+Znlc7sp/AvI5EoM+saQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795920215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hNRKjGnj3rO0LSPp4UxuM9KNbIZ6GI2h9pr1deVkISA=;
	b=Z0K9mVKfOohtkGkVVyA7ZVjULGbZV+mmF++hSCiyqkK7wtlsyMq0MOPGVlec5aiBDF6o
	 Txx0ucw+TnEHG6XoR6gfo2VFPDUdGuu13zFs080vfC+ks7OrOFlMJGfC5V4burhvoGRYs
	 tUqJIfM+dyeyJfv3YZO7sLGApZUQLm8gXLaI7kDyV0Zd5ZcLARQDezU/0MB31qvslxzxl
	 CcBjvppV8T2uqgRpT4z7grRPY1DVk8vsJ4PH0CGadg84DYZ9Myc7sYAnwvUgW5gnZ2s2s
	 BEEhtYnfBjMB5Cq1iLLEo2GGiyWgntJaGkl0gEtNvR/FTNFu8u/81UD+bq+1Wzy3IwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dJFTO12u;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A69060A2603
	for <linux-xfs@vger.kernel.org>; Sun, 29 Nov 2026 02:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A69060A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dJFTO12u
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb77a462c6so73200355e9.1
        for <linux-xfs@vger.kernel.org>; Sat, 28 Nov 2026 18:43:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795920214; x=1796525014; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hNRKjGnj3rO0LSPp4UxuM9KNbIZ6GI2h9pr1deVkISA=;
        b=dJFTO12uq/KnWNmQvDVjoyqaRE0fTKCd7/9VpWQlgrg4z3vb1+xpkDeDNyQkxaBb0W
         aNCq+Xaz4z3P7I7JrmjzvmmAuh1B8cStTstQFrf+WjKuMdOW/qRLO+S6p4SGr3CSs6IP
         bzUZYBHC4nopCEmSOYuaqBsrzBqsu8BaYpa0MnYNoMmG/zBbnYMyEnyVRP8uo+DRzNuQ
         yPROs7afgcr36I+w1XL6qt4jQiq5t/TCF4sSDJPU0/tydNXAGbAWK3StmqCr7TrRuasy
         i5241KOlRB4e9sRhIo6AY1Fzo4FSWwo8bdk4DP6LkzsBU3bP6fSnLO0jMkZFDc0+p218
         4XaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795920214; x=1796525014;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hNRKjGnj3rO0LSPp4UxuM9KNbIZ6GI2h9pr1deVkISA=;
        b=nupja5xaXJKHb8tp1KNWXqVl3OmadeFY0VZbraBuyhjRf2BoAJTOg5rqbTCHMOt5D0
         dO3EO/Fg4xkBW9Vfuw5Bd0s/FU7Dj88nfb54i5/5YFoiTLJCYgc6H2vOGmEahtiVydFT
         PxEgUnVBGUUXIc9t6hxgWSzbP5WocZRg6zLyjKIqpqsYW/XVBO1mddU/krFwxsiF6tzQ
         TWPZoN70PV8lryqpHl1Uo8vRQMSz5BrDQTuAnUUHRo7VGkrQsN+8bTnQSoYOAknIOO+1
         T8IW5+CBsTmWZI5t2oWr6MYMXMzL0RluwEXqCbgDi0Oq2WKbkPznEuMUWJsj2FPP01jH
         SakA==
X-Forwarded-Encrypted: i=1; AL+hErEizdV3wWdgSikncK/5qOaf4k3QsP3LuhI+fC4tR9FtQz7nyHJ7X2FRVVFv/RZvc7LuejhYFhwUYgs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Dp4CPhkvJyAyD07oFgFw96IFbCnmb85V95OW3h7Vzyr2WvRXH
	UufApKukDCX0R5ikb78za9rDNfXGr1T5oyCNKkOztLUF5ZK8nnuawbFn
X-Gm-Gg: AZFdTZdLG4a5gdYKQJv4yJltH6WXCNOszIzjkxldXW2+mkYTk1bdlrmetog14RG/ahK
	EtABAyO///rqxM2Q+IISgRY+aIQNh2NOV41mJ7Z5xHE1gUInOFCYrpdb9v8qVqaIZv8rP5tjUNU
	UKPomDjTMNXYDezR+LVye11eBfuWeTAmwVaUy0tQ2zBMVSIqQbtoPayvYkHLU4J4KxggQXNP346
	QBrFlfEN8JtUf02Ol4+ZTn8vr+c81G2jVe6R+CCc9j4M46qBwgN7CES4tMpPCM6vlnq7SADFHuZ
	VyQHkcPCBMZ5RZYkyPZOWuyshrDtAf92msuvokIYQEMEm95NZCLR8C8w0ZFzqStXi9szUa1js1m
	a0HzsVh6WwU4r1l25+nkaHayr9rIV6J4MMcLKDeULNBKm/RDQlpn9MNuDWYfgIkDw6V6rS1UekX
	YCEGK0k0Cl5jieqgt25Mar2k+YqbuBB7qz/j9epRdwb2TksmwW4Nr+NNqzRsVU0hlg7fCp50zlc
	pXi3flN2iSY1VktPj/RqrU8RIGDh7aR3LNz9uiyChVcd6e7Rn5RvCVkiILr4dH2syYATjfDBW4J
	wVBFOphJujgclK8L4gQJS/Igwuva14F9W8FFkChZaC30CQ==
X-Received: by 2002:a7b:c4d2:0:b0:4a1:d291:d863 with SMTP id 5b1f17b1804b1-4bb861394f1mr489784395e9.4.1795920213687;
        Sat, 28 Nov 2026 18:43:33 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110ba3sm46551960f8f.35.2026.11.28.18.43.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 18:43:33 -0800 (PST)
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
Subject: [PATCH v3 3/5] vfs: add COMPR/ENCRYPT xflags from FS_COMPR_FL/FS_ENCRYPT_FL
Date: Sun, 29 Nov 2026 03:42:31 +0100
Message-ID: <20261129024233.2361718-4-koray.fra@gmail.com>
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

Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT to be used in the vfs
_masks API upgrade for fs/ntfs ([1] and newer versions).

Following the FS_XFLAG_CASEFOLD example, put FS_XFLAG_COMPR in
FS_XFLAG_RDONLY_MASK but not in FS_XFLAG_COMMON, since it's read-write
for some filesystems and read-only for others, to avoid breaking
existing filesystems.

Following the FS_XFLAG_VERITY example, put FS_XFLAG_ENCRYPT in
FS_XFLAG_RDONLY_MASK and in FS_XFLAG_COMMON, since it's read-only for
all filesystems.

Also update vfs fileattr_fill_* helpers to convert these two flags as
well.

Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.com/ [1]
Assisted-by: Gemini:3.8-flash-high antigravity-cli-1.5.11
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/file_attr.c           | 8 ++++++++
 include/linux/fileattr.h | 7 ++++---
 include/uapi/linux/fs.h  | 2 ++
 3 files changed, 14 insertions(+), 3 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 5d3834f4405b..314d779e41d6 100644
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
 
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index fb158269b4ea..9a8de4190133 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -12,17 +12,18 @@
 #define FS_COMMON_FL \
 	(FS_SYNC_FL | FS_IMMUTABLE_FL | FS_APPEND_FL | \
 	 FS_NODUMP_FL |	FS_NOATIME_FL | FS_DAX_FL | \
-	 FS_PROJINHERIT_FL | FS_VERITY_FL)
+	 FS_PROJINHERIT_FL | FS_VERITY_FL | FS_ENCRYPT_FL)
 
 #define FS_XFLAG_COMMON \
 	(FS_XFLAG_SYNC | FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
 	 FS_XFLAG_NODUMP | FS_XFLAG_NOATIME | FS_XFLAG_DAX | \
-	 FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY)
+	 FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY | FS_XFLAG_ENCRYPT)
 
 /* Read-only inode flags */
 #define FS_XFLAG_RDONLY_MASK \
 	(FS_XFLAG_PREALLOC | FS_XFLAG_HASATTR | FS_XFLAG_VERITY | \
-	 FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING)
+	 FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING | FS_XFLAG_ENCRYPT | \
+	 FS_XFLAG_COMPR)
 
 /* Flags to indicate valid value of fsx_ fields */
 #define FS_XFLAG_VALUES_MASK \
diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
index 9834f6eee000..c1c487d07d29 100644
--- a/include/uapi/linux/fs.h
+++ b/include/uapi/linux/fs.h
@@ -270,6 +270,8 @@ struct file_attr {
 #define FS_XFLAG_CASEFOLD	0x00040000	/* case-insensitive lookups */
 #define FS_XFLAG_CASENONPRESERVING 0x00080000	/* case not preserved */
 #define FS_XFLAG_PROJID		0x00100000	/* project ID */
+#define FS_XFLAG_COMPR		0x00200000	/* Compress file */
+#define FS_XFLAG_ENCRYPT	0x00400000	/* Encrypted file */
 
 #define FS_XFLAG_HASATTR	0x80000000	/* no DIFLAG for this	*/
 
-- 
2.56.0

