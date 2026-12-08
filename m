Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751984;
	b=ZU4gKfvOObClY1iFSemMs5l8PZrtjyJw1KVTJFEUXQZ6426Mj9q0wr79E0pTDrjheSem
	 jdRWsQip6QO5DEVvcqXLiEWGW5IshfRyuSV76IPNegReY6D8zIUqHSr94pCKARKN66AQM
	 n6I/w6rUWQ9QKg3xgrE67+++jJIrKfE7q5ANgXzgQTsCoBq6xEOvrth5G67DapRF6dC8v
	 9wqAN2Eh3UrnAK2mUuljcMsqnxmHQ/dMF5jDyT/L0pe0TBEiwWRoX2+1Wx9TSktDm8HHe
	 WqJFaExwVXK7Yzv9kR2uM7BU7WSWk6WiK93O1742IO20Kasqi/gGhH3o8RBU8UMMgQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nCKTBSThQuVrb/C5T2oQVYuBhK022pBOYBPHjxcf250=;
	b=ejaGpKg/Rqla2bA8lkSJbyQAvDeRn3+O7zI8qO6AHKj8WASxgSM1Idv9ir/y+2ljnsa0
	 2A3u6siua2tTNYQT/AKg9t9jaO4d5e7W5ZvjKK7sKEaohmbiaLYcHHDItJ71QjuKxn1Fn
	 pES9WtTnzUvR7FaJTcTQNp2jUadeIRX1uLghfhcoCla4bls/7a8Gnmyb9fdyeXJaoSo3O
	 Ngp+ANL7QfI0xj2Ew1UvAsLpRsJpaXYCi3vB67+lldh1O3XlIvK0SCZYtW3+Fe3UeYJ2Y
	 mJYqBvGd2N5ziXHXMAkaPFvDjYGx52UlT5EazVwK3eylYhw5C7VTKBWHctSOArWh0Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P0aWS5oA;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9758606A31D
	for <linux-xfs@vger.kernel.org>; Tue,  8 Dec 2026 17:46:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9758606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P0aWS5oA
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso33935e9.0
        for <linux-xfs@vger.kernel.org>; Tue, 08 Dec 2026 09:46:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751982; x=1797356782; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nCKTBSThQuVrb/C5T2oQVYuBhK022pBOYBPHjxcf250=;
        b=P0aWS5oAEGi47C7Q/Hpn0AxyhToFdULHC1+eE4c4vV0GOmAKmbdHBHmiUr9H866Tep
         ZC4c8NLuSNES1HtXSQjx1EZM3Oh7W9dUNs6pgx0LPTig5D4McNvNbBjOtnGL7PaJvFj6
         kfvgKxK1MQ5lKhG93ay0O8XVH/a3NKXgzlhoco0cQ14jLh0uiJYHtTtScPOPVQJeBSm8
         Np219OFlyBRwn4kTanIRPRx9/tqq+3YSysm4LROEGzzFmdKhVmn093u6PiGUzb1bkieH
         hNzsKemgMJ5ZfVSouOZI90LRE3rpQqePiYH0crf/CvWwlbIp/c4JUsa6IfHgeBAkuXcy
         oIHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751982; x=1797356782;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nCKTBSThQuVrb/C5T2oQVYuBhK022pBOYBPHjxcf250=;
        b=yhTldiBt7ub6jgtlCmEylrJkL2CACM4sUzzlDs7MASukkDUGvKMc5MyJINg3nbMUsc
         iNw7b8QJukGmtMOHYOrlakI5G0rH+ibrvMEIHekxQpFJIWqVcU6ueaddq1WAJfku66SO
         quEAA8vBnbgdyp0knM3CovYr59i8LxedOn7ovjL3dZDeDc3LHIpgtB8H8iqOZYhhRk2F
         vhCijhl+qQv/+Fv7RFZOuqsWZQOm+JIYXQTJr3xuzx2m+KBXYH272z6MTWBsmKgumlIs
         80IxaaaBCvDYtts+qmegH5O/cSsmL3NFME5RhtkKn8z+E2d7PkjL3/Kv7gBfzANHlrb1
         jiUw==
X-Forwarded-Encrypted: i=1; AL+hErHCz/dbwDP5Q8D7jKxM4U3sLfQsFdipGUWihCfBtQY3AkJotUMvLX/trc7EEY5agVMuBwCMWJGFNnM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/D4GN+m5B1ffanBe8FZ7HnD4SLX+DG5/Juk/rxOFBF8HATi7I3
	vBtKsrAN1mChadmL4KemmPhaLdoFN+4usq//tG0+Te+J2RlHBBos4a9D
X-Gm-Gg: AZFdTZdJ7hA44ovu2mgabWSCpCuE9mH4/ZSfhWnmuHIjnu3j5lKpavR5hw4CpmYNamK
	+w/i0pHj+U7meUjMj7ENhFS2DMjYGj1ivj3TiabKGkZvWfxNkZRr9MVwvW9dYZes7fX+NeX6i/w
	iwrnhSKVkgf+a9jJ/uo1jPhiRNf2httNhjwkQ4HDYES7sbOJvSEWnC7ftBgHGcFmGFtwInASnmq
	t9ygIP/DhJPVkJPLXDXqGcvexDGVT+xRBA0+opeA2Ar0BCgAp16OVmwxQLpm8fxoSJ1th+00qYd
	ZeweJDsWZU6//qX+hTZs5A7Ds9Jxz+mvD2r5z2rMDEAqd7J23cbcJEIaVdhAu4KEsXm0ZBxYPhc
	UJKze2VNjjso8SXqdKBymQPn1XL1oCkdr17NpP/3HWYsC6Ktb2F1n7nSzT9A+AiGfMW8uCwzk5H
	vd9weOlDjuyDsWc4JKoTJWoruSwsUMZehi+lb9XAD42HtNoY8XfCWf8aobT5otG22r0bh7keQZQ
	o88hARyl83RUXenCTyHt8WVYMNAGOJoTi8HPgqXxn66ybYcwFLHK6ltktPHCD3UPGFs0jkysaJM
	aBm02GzUx26fFe8RwxYWhBYq
X-Received: by 2002:a05:600c:4f0c:b0:4bb:7007:4a5a with SMTP id 5b1f17b1804b1-4bc0ed341bfmr1314385e9.23.1796751982101;
        Tue, 08 Dec 2026 09:46:22 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm462977f8f.46.2026.12.08.09.46.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:46:21 -0800 (PST)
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
Subject: [PATCH v7 08/12] fs: let filesystems report fileattr masks on get only
Date: Tue,  8 Dec 2026 18:45:53 +0100
Message-ID: <20261208174557.468649-9-koray.fra@gmail.com>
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

Add transitional get_only_masks selector in file_kattr for filesystems
that want to advertise their masks on GET but don't want to receive
masked requests on SET.

No user exists currently, but it will be needed for ocfs2 (see the
thread in Link:).
Because it's part of the VFS masks architecture, add it now.

Link: https://lore.kernel.org/DN8I9NR5BOCA.2HY15ESL5G31P@gmail.com
Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v6 changes:
- move overlayfs handling to the VFS masks patch and drop ",overlayfs"
  from title;
- reword commit message to reference future user ocfs2 with link;
- clarify get_only_masks explanation.

 fs/file_attr.c           | 2 +-
 include/linux/fileattr.h | 4 ++++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 1f335dec37c5..1ae4cf0bdea8 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -405,7 +405,7 @@ static int fileattr_set_from_masks(struct file_kattr *fa,
 static int fileattr_set_convert(struct file_kattr *fa,
 				const struct file_kattr *old_ma)
 {
-	bool fs_has_masks = old_ma->has_masks;
+	bool fs_has_masks = old_ma->has_masks && !old_ma->get_only_masks;
 
 	/* Pass a masked request as-is if the filesystem supports masks. */
 	if (fa->has_masks && fs_has_masks)
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 8dcabbb294fa..724a71287b74 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -89,6 +89,10 @@ struct file_kattr {
 	bool	has_masks:1;	/* struct has valid masks (get/set) */
 	bool	use_masks:1;	/* in-kernel callers need to set this to use
 				   masks (set) */
+	bool	get_only_masks:1;/* Transitional: filesystem doesn't support
+				    masked requests on set, but supports
+				    reporting its rw and/or ro masks on get so
+				    callers can use them if they want to */
 };
 
 int copy_fsxattr_to_user(const struct file_kattr *fa, struct fsxattr __user *ufa);
-- 
2.56.1.dirty

