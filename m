Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248492;
	b=lEGJqITpTOdYdZ99ozf2W8IbSllyL7okS8GXQKUVCvQrPrqs9HvrclQFW3xQ5vkQo/Ab
	 mylBWhTGu6aMesRdYQyArAA95RJiZgIgwqjGhk0V0v22k2LTC7nOtK85dnSnjYGToG3H0
	 KuP2RCpxSXgDJZKyQN8fz5zMu8TEGghvsEMtdyxUAt6/wXP4b5zy+djuiW64VGK5fquzM
	 UukVsbhHFYngqeCtcpSRzWRXPvatpIX3rOezIQQgFfoMd/JM3lesaDrb2ix5i9z95KCwS
	 j0rSrN5yiE4CT07ILIrWIdumW3gRcEVNZUnJxytsx70ScKnXO/tFEBI0tbpl+WpXGUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dWuKQPn0h/uBdpYiH/peSDhg4F12Eh8ulCpLExrxc+o=;
	b=Yu3XR1sQdLmUeBMrVaglscWf/JUITQ1+W0NXRUuWWm614E7fpH3CfrJuS8/ByZVoVO3a
	 rs3w8ZGLmp9Rj4B7GDIgADgBlbQpVdq/tVx9KdjwF/tq6iD9C6D/4CLrEcTkCeFlCTPVK
	 ekQQu/xKLAne35mL+JLEmLIuJXPFXjMrsvQWZAN1H2deSfjWixJNQYL3iJitZ0hJanCkz
	 +p2FWdIl3DTT34eoDMOA010XyFxoV9kir5pTngUK8fYQVZACk33DQR4Z1jdM/6HeZNUHS
	 8QrsL8KLOY4Lz4pUtuKPZBuqGS28ScBROpoyF914G2EHdxj3qLqt37dU+jBPtZAlfgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DJMcsRaC;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3406F60A260F
	for <linux-xfs@vger.kernel.org>; Wed,  2 Dec 2026 21:54:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3406F60A260F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DJMcsRaC
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-498f5fa5103so8172334f8f.2
        for <linux-xfs@vger.kernel.org>; Wed, 02 Dec 2026 13:54:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796248489; x=1796853289; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dWuKQPn0h/uBdpYiH/peSDhg4F12Eh8ulCpLExrxc+o=;
        b=DJMcsRaC6h08J3rv4Oy93wIc/4P+gNki6EV6J1CFkfF4q+czhBj+vKXViy/IGbLES1
         KwuGz5fW9yef1bC90/5Km4pv5UmXEJp2avG3FpJMwVztuXE88XIkFjXoxGqxJh9KmIp4
         CNXH0fDRDW1JZYUwSh4JOlSnYYAACPbiqyFQgGu0X3cts6VCMFRn7f9UnL1mIARMTJNB
         8xdic+ByMGdHGi6DeN1g3KLW4raktFuQDfLWUTWFN6DWpoDYl42aD+/Gv8QDv+84mY3j
         w0Ymf7QWrH40xkbRXjdFkwRgFbmrdPywnktpu6kU3h5gHlKcfXbHDVLxPSXXRXSlDJ2f
         7Kzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796248489; x=1796853289;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dWuKQPn0h/uBdpYiH/peSDhg4F12Eh8ulCpLExrxc+o=;
        b=SiZCIJ9SeRt8vBX4gRqPLHjJ3tixDvgNWysehme5TO5cD7kLyGLFbHKnmcL2TiDhSN
         Tw5wHFftCn0GAVQfny1UG0/Z22OgfzEHPuDpqWfoH8BDmxw+sMeGAUQtSZwi0bN8o8gg
         k4V2uqv32VOpnp2EUTjbDlO/shC1Mph25a/Th0Nbw85mn6L1o7qD9sCjYxdTnSV7roZA
         bdIpQAv+fwXVbcNsag4LZ2WUTmWvPJ9XOPEy0HUxhjcdsOK5NCqTek5TOqJobOSf9uGR
         BmfXLh/18CcEldjgy8pSwMrXPTHKb9Wp2r1ccb5HQ+PqbHgeUvn4ankrtLnvB59R2uD+
         Lj7g==
X-Forwarded-Encrypted: i=1; AL+hErG4LZhaoQSHxhmZ8Ehv+GcOtYRt/umg4bMv3XX5+JrlCdnPQkADooDNi180hExE3pMXcVFYrzTNMdQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8VH+AOIXF0coHser0CxuZ5Z/x6fviemvAUj9Y/I5lqVDXmXC6m
	uEYDq4EP5GUBNMFXbBoemY51wXr3FhpnRW7jE2h/7V4F9odljBpGsLKY
X-Gm-Gg: AZFdTZfZT5ptkbsP+KbfTz9MOf/dJNp3dmfzU4W+7rQWEbCgDfNcW6AAQuy51LCvb1N
	RQq79TEiG5Q3ehJYRYSQsS1ogjwlMekrnJRSJAF5thDmTZr7EtriKHYMCmhxKsVQqmJliNRqr4L
	vpUUI0ItkXG3fC/8uSNLcm9QwsXktbhESwSajwTr6KeYYRIzogHNOFZHQ3VL7WRy0EVtpbKQV0K
	cF0tfima/4nO0mzO/kcFO8h/JbmuUEKgUeYGCpyZ+lU1KiibJysgyb5DjGcjt9J0bF5J7ekFTMP
	WIdNilPjadGVgefoTsAmNOTpT6hY8ixQNIX+A+dWNvl34uBbw2f+GYiOD+khfa+SChLtjA91LKH
	na/h4ifjSxYNNa8TazdJDjs3mKKcfd0RtEAgFip7/Dfj0RTfsLRAJyuaUX7wy8fZ8zENByWGcHE
	EJjHoSGapRab1NsQxyBrrbqsXZT8ujz8Qt6QCc1AYS8SwwvQ43qj+xuVH/GtUXG6DUUq84GwttP
	nBIhJH3dsMVgOp0tw4AyRP/OEq7uJAUq3tZjOK8tObex+v5r13NI9M49LDAt0nhGCk9LcPmnyys
	F8OKNKbz3yHkC7a53Xh8Sxks
X-Received: by 2002:a05:6000:1865:b0:4b8:75e5:301d with SMTP id ffacd0b85a97d-4b875e5306amr60224358f8f.0.1796248488608;
        Wed, 02 Dec 2026 13:54:48 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm78560708f8f.1.2026.12.02.13.54.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:54:48 -0800 (PST)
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
Subject: [PATCH v4 4/7] fs: advertise COMPR/ENCRYPT xflags in file_getattr()
Date: Wed,  2 Dec 2026 22:54:24 +0100
Message-ID: <20261202215427.798262-5-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261202215427.798262-1-koray.fra@gmail.com>
References: <20261202215427.798262-1-koray.fra@gmail.com>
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
advertise them too, in preparation for upgrading fs/ntfs to the masks
API ([1] and newer versions).

Since FS_COMPR_FL is read-write only with FS_IOC_SETFLAGS for some
filesystems, put it in FSX_RDONLY_MASK but not in FSX_COMMON,
following the FS_XFLAG_CASEFOLD example.

Since FS_ENCRYPT_FL is read-only with both FS_IOC_SETFLAGS and
FS_IOC_FSSETXATTR/file_setattr(), put it in both FSX_RDONLY_MASK and
FSX_COMMON, following the FS_XFLAG_VERITY example.

Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.com/ [1]
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/file_attr.c           |  8 ++++++++
 include/linux/fileattr.h | 18 +++++++++++++-----
 include/uapi/linux/fs.h  |  2 ++
 3 files changed, 23 insertions(+), 5 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 3b3e84226f71..5e8979e2bb44 100644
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
index 4db19556981a..898511c04f3f 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -8,21 +8,29 @@
 #define FILE_ATTR_SIZE_VER1 40
 #define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER1
 
-/* Flags shared betwen flags/xflags */
+/*
+ * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via either UAPI
+ * flavor. They must NOT include flags that are read-write via one API flavor
+ * and read-only in another (e.g. CASEFOLD, COMPR).
+ */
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
 
-/* Read-only inode flags */
+/*
+ * Read-only xflags via FS_IOC_FS[GS]ETXATTR and file_[gs]etattr().
+ * The respective flags may still be read-write via FS_IOC_SETFLAGS.
+ */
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
2.56.0

