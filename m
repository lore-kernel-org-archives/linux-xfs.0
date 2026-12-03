Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796338328;
	b=c92lpIFOLA9vuILLUzCsl86g8j0WKFfqgBZSQ7AC0LG6giyF4+SE4NxRaCEcBrJZK6L2
	 gzKJ+1xu7sIhm9iBSVo0JK8atmnyE344Kc102o+DVbzuf9ogWeFbchwzpXUHI4j6CCnDV
	 T2ug+kJB1L8yH08MHJvJdxRvne6eKB44Deveh6u+8tYzXRdvIc01wMI9SL1FpJCiN9CWS
	 XvTGOp7EWbec5HdSzUBSmwDvgLxgmGSlfS/4NcFMiD2TcQ2/izwkcNrYgP27nJW1ixv/T
	 msQpLowp+i8Qe0xT+HfDWz/oZTESl6g/QRoo13bamu0Fif2KQPQ3q1noFYm4I/HBRNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796338328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EyBnXjsA1IRbl+/CjFlE5s5ESRe1+dkvfK5pMAs2G38=;
	b=srkbhw/4lliJu7kfx8zM1qkW+TcV5Wc/gLd8a4eTlmKSQclxyN/yeeW8DjwG2Tnz82WQ
	 BxQewafCY1svTBYpXkzDmFjAFbyJ4V/PETATXw+ReCXb8FoDBCZX0APX6kQx2JwrefKjV
	 Smb3ogqHEo9KdyK8cMbVQplRHCv5R7T68zSIdlfopHwjrYF7evFVOoQFBdFwfauQU1woE
	 bCpaVfiMgxQkBEF3FWgmeqWZ79K0f6hUpPvhWLlM0pHA0g7odj2hdThdakA+aLq0KJQKx
	 pCjK5HfuraXqRIT7o5g/9ZOHSF3JdHvLMjLULwu1gnPKPBAp8n7iX0RvhN8z3kA0O+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c0gBeAqX;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 620D1606A32C
	for <linux-xfs@vger.kernel.org>; Thu,  3 Dec 2026 22:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 620D1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c0gBeAqX
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55b8cd4e2abso941781cf.1
        for <linux-xfs@vger.kernel.org>; Thu, 03 Dec 2026 14:52:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796338327; x=1796943127; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EyBnXjsA1IRbl+/CjFlE5s5ESRe1+dkvfK5pMAs2G38=;
        b=c0gBeAqX57zTNcPjPCm/68JpeRcPnqHgGAuF4EdKh07Dm3pZ5mOecpkgoamvevELKS
         JM3ud57KVtIHsuwRuHKmn7Ckb05eTcYa+WP7mnbH8JF8I832vm2NXeb/c+wl6yMZM0Xd
         3RymjL3aNWHRMWraB/YrlQWNqPHnQb3Ie3acfupNxR70jWW9bfhqHLdj1bs5fyvCVuhg
         pU+wvMyymW/EqmGFUQUaUvsIVBgfochkV2PIP1n4GhV2IqdqjaBZsI2Stym4DxxVX+JG
         08s8Z5G/gZFGOXQN9uGIZ4nnCYW3JTBPlFoaVuohhvJcLuMA1Lae/menY1RMAC550Fhk
         6x4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796338327; x=1796943127;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EyBnXjsA1IRbl+/CjFlE5s5ESRe1+dkvfK5pMAs2G38=;
        b=VhPvr+qqkLv9y17PFSq5uTR7x5AuwqzqPsJpzJpwtGfHSjhWMUFClqeYYpYx5e9nti
         93WwisaiA3I3fg9PQrM4XKZ0kjDun90mdsfueC2u4JSq8xtZe+8e7e4xmB9nqA2MvzNY
         Fi5IPtJjsuyQjNbCuuPXBGspbGwycAu1ufKzvQFkgdQL58Yxcs6oDpbmQFwZVzneFzik
         lYj8SS0e2ZIuEbjsA7olu95j/6mi7BEXXdrRs6GdCYDoOE4a6Ju+VBjWJ7Yg5fzAL7gV
         RX5vc1sWRGYsM0cKqbz0d2FYhCY05sq/MOTmabmgDxCL0MorIDgv4zJSEk2fN1DYqFFe
         eL+g==
X-Forwarded-Encrypted: i=1; AL+hErEUEMHZ6A3g5FmEstk7JQIigFm9XYt5BTeNR1N2L2dXJVGydl9I9jKIlpKaLhArN8Zv0+4IN3+R+EQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8kdvdTvhtHP3ag+i5PLsTEjbpFnDNsq6DbrcnZCQ02TX+yHhZy
	dD6Ogi+7PAWkMC30CjK3+oPPJOoUQ+HEqfGt9JEnZmDtDs/0nFzLrdWT
X-Gm-Gg: AZFdTZcsxhL1dWfuZNRWx7e1fKkKU7edZuy+2XZuU17QSka9s6UzZcIc3Vkdwqy7bzd
	QJP9qZivYxJg1jc3td54tpx3Oa+ajhiq6s/n8Qci+TnOJit2k2jrhgG624TmLxon4o025rdBln3
	ra25aTdNhHbtro0XPb4nJCft/fl4Yzjo+eQLTj7jahlGAlcfB1VhNzA8zybwj2HDixxUK0uEY44
	LafNI3Hdz9VfELW3vc3KYHJiNxt5yh3+E90Dd19z1vKVCh8rfUmhD4ZmfdqbsZC6V75mDmCVGuI
	XEqSmW7mA2cL1S0FDSREZg0ciiXBbrsGZvbEEMOarpJeCkWWAkt5OAThuB3x9M60F/Q8AF6iDcg
	wGW6bamn0fYDq9xNrkS6p4UuIptbZFF73K810t33hHTA1S1Ynb8T6Lf+yQAGnunPangbOpYIPG8
	YUzjWZRLENX8bQRIJHNdTtNZN8N9uaY4chf1o8Vl7HRwf4zEbeiPiCa2qxI7PAONRAItUCqFGaN
	Lctg2gXWaPlSri0zG4tZd+4NaOMUBFhqDh80QedBT/vIb+sp48W6DPjnv5d8qCuAfu+LYYL5iA/
	+NKfG2Z92B4vfCSMSKbk/Kqqu9MtEcZbC+lE2N1LhSI8y4cC9X3c5cNsU9g2tm0NBgGOaF//Pin
	9/fLulfPNby4jYJsEONoerURx6wGPJUJAbvvv9Q==
X-Received: by 2002:ac8:5cd2:0:b0:55d:846f:ca93 with SMTP id d75a77b69052e-55e38d7dc89mr1433951cf.54.1796338327399;
        Thu, 03 Dec 2026 14:52:07 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e36649c3csm3377701cf.14.2026.12.03.14.52.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 14:52:06 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Carlos Maiolino <cem@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>,
	"Darrick J. Wong" <djwong@kernel.org>,
	John Garry <john.garry@linux.dev>,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH v2] xfs: don't reset max_atomic_write on a remount without the option
Date: Thu,  3 Dec 2026 14:52:01 -0800
Message-Id: <20261203225201.52120-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

xfs_fs_reconfigure() applies the max_atomic_write value of the remount
options whenever it differs from the mounted one, and without the
option that value is 0, the default.  So a remount that does not name
max_atomic_write resets the limit:

  # mount -o max_atomic_write=64k /dev/vda /mnt
  # findmnt -no OPTIONS /mnt
  rw,relatime,inode64,logbufs=8,logbsize=32k,noquota,max_atomic_write=64k
  # mount -o remount,noatime /dev/vda /mnt
  # findmnt -no OPTIONS /mnt
  rw,noatime,inode64,logbufs=8,logbsize=32k,noquota

Start the options of a remount from the value in use, in one block
with the inode32 setting.  A remount with max_atomic_write=0 still goes
back to the default.

Fixes: 4528b9052731 ("xfs: allow sysadmins to specify a maximum atomic write limit at mount time")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
v2: one FS_CONTEXT_FOR_RECONFIGURE block for both inherited options, as suggested by Christoph Hellwig.
v1: https://lore.kernel.org/r/20261202210828.24694-1-evanfengff@gmail.com

Applies on top of the inode32 remount patch, https://lore.kernel.org/r/20261130001917.56901-1-evanfengff@gmail.com . Tested in QEMU with mount(2), mount(8) and fspick()/fsconfig(). fstests -g quick plus 178 remount tests give the same result lists as with v1 (XFS_DEBUG, xfsprogs 6.1.0).
Found and written with the help of an AI coding assistant.

 fs/xfs/xfs_super.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/fs/xfs/xfs_super.c b/fs/xfs/xfs_super.c
index bdab50bce3c9..808be1bafe3e 100644
--- a/fs/xfs/xfs_super.c
+++ b/fs/xfs/xfs_super.c
@@ -2319,10 +2319,13 @@ xfs_init_fs_context(
 	mp->m_allocsize_log = 16; /* 64k */
 	mp->m_read_bounce = XFS_READ_BOUNCE_LAZY;
 
-	/* A remount without inode32 or inode64 keeps what is in use. */
-	if (fc->purpose == FS_CONTEXT_FOR_RECONFIGURE &&
-	    xfs_has_small_inums(XFS_M(fc->root->d_sb)))
-		mp->m_features |= XFS_FEAT_SMALL_INUMS;
+	if (fc->purpose == FS_CONTEXT_FOR_RECONFIGURE) {
+		struct xfs_mount	*cur = XFS_M(fc->root->d_sb);
+
+		if (xfs_has_small_inums(cur))
+			mp->m_features |= XFS_FEAT_SMALL_INUMS;
+		mp->m_awu_max_bytes = cur->m_awu_max_bytes;
+	}
 
 	xfs_hooks_init(&mp->m_dir_update_hooks);
 

base-commit: 822ba3a89c7896b26e4beb70e2ebffb881924dfe
prerequisite-patch-id: 93a7ebbeb52b34e90e778b08c274509b56e37733
-- 
2.39.3 (Apple Git-146)

