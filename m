Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796245716;
	b=C5iKc97Aqb/vPoTnBmmLQF96IF7CNXOYpT6391/JwSwQyTgLUEsmB0bwOg/gia4MBPCT
	 FcvwhW0vKPUt7wIOkgDx8w5VEhYFdZIJZl+e4hYV0hwNby1vV/kjfhocGZwjToTw7TMTc
	 rWG11Qg1h2sh50RV52qCA6IRBkGfT5eTbpX59wGG1vy5X2UcQMIx3WsfZtQBmfrZ3N+fS
	 IvMHy+aLDZKuZ1hPHps/+WB/3eh+gSVkNwiILNOg7ai6c2bMI7jSztfrUi0sSITNIaNJj
	 dZmlWXjwEt7NV8SmS62uw9bVd8MViKzKJKJRVVoH7uZPB1ztDxsb0sfJGcy1gOLipYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/xun31LldFABwZfjYre6DsYqUI7fRST2RN/hvyRQgCQ=;
	b=UGFffBzvHlb+BHI3+hLMp4Zzqr8d3sDViBkenN/YNls/5jHq4BzTqXRv5TdruZiMJ83A
	 5fmrhwfJ0+oBSqnfZUP+dtLjj4HLMGPzbTKQQMMdTw9TZpoidXIlk2NBdwQKoUhAhGfNo
	 szto8PTvDOA6ociIs45KWVP9iJYIQgGJ95/56Fj3o+M8Iob7jeLjrJEGFKx28Jkp42yhV
	 EaorOl5aEryRM4cQS2QavivO0G14Lnd86S87LxSw3BolQqPnxwzeb7aenLBC0MDqT3HS8
	 X59qq4IrtgvsEd4YlGx5D/OH9Efe0eNtV5RvAO49wFfIkamLWy3vyU+8a3XQlVBwKjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WnwnkdNd;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED022606A332
	for <linux-xfs@vger.kernel.org>; Wed,  2 Dec 2026 21:08:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED022606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WnwnkdNd
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-53644ab1f7bso115401831cf.3
        for <linux-xfs@vger.kernel.org>; Wed, 02 Dec 2026 13:08:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796245715; x=1796850515; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/xun31LldFABwZfjYre6DsYqUI7fRST2RN/hvyRQgCQ=;
        b=WnwnkdNdDUzHLhQTkD2il9kCRYYe6fjQ8ej3PVso9VDZC+zzmacDGfGjNFexOWpr/P
         MWyOjrAS5Q8H9b8C0BJQ4sE4V2R20TEZw+G2yXH3yNfemsdjDg/4OjShrBvF0/931mYG
         e88gO+ZpCRazs7YP3EmOaAq2sdevqYefV0hw+hLyh0RvW3/COL1Z3ObBGvMukMofL+d9
         A10U2fvOlpgqW9zY4QiuhgyMOdNh6eKP9YRHDIF/e8Glk8gLH0fbnaxQsL9BbBP0+Vc0
         ee7LYG0CJbKKBsE1hq5jey/XhtukTXnGzNcDVXBcwiddUxvQsyAITw7AIgMLH2V01lQO
         EoCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245715; x=1796850515;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/xun31LldFABwZfjYre6DsYqUI7fRST2RN/hvyRQgCQ=;
        b=ygSMH5HhKQ+A4yAnuiKdWbBIVOU26H0jY7c66QzWNEWBZavOabhE7wVAlKZh/kk79Z
         QHDEAWA0ruuz8W6VTXvnEelus7eQE6joojTsxDjJAoVpC/j1OcQTQPZlONGLPPPJwQuC
         +b4+0jP8uWYfWlhTIw6xKrTTFaCxTcebXhc6WZ7j8aJhTt72Ryxhgc/Ii0IXGeZ7KgoC
         k8j1ohN80F0Bjt5QEpRcw1xalyIeYDRKGnR0kALqEqCkbPjvsnOVYhOLYVuVxJnnSMrl
         WGfWlnq90elE00Pnywi2gsmcS/Il+6ly2J3n5m/2CJYap/qv9nCHMYGjuJUuEM2fypEs
         elkA==
X-Forwarded-Encrypted: i=1; AL+hErEVKH7PYAVnQXDmZPoyzDG2NvgVNzljH0oE+B1sdROl6rYr087v5nG5WSvyxf+W9eIuZDAHhEIGQpc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+nqpnMhVQ2wd15ir/rjf8HDJirQ9oxeR+KmvmSi+oYCG9a/w+2
	Qziamla2YPCF53nEyoKX1/UNQEO9kdRDfcK+YB3+Hj4HvWCKYskpe8rf
X-Gm-Gg: AZFdTZeaMR+8JiGHQH9CgyNGi2+OZ+n0HmHp0Rc8tcLSbG+v0fWFlSJFqlDZZom9oYQ
	3TE5aEiT/hsHhGE21Bz5GPS5lnwD0UzMxsmkuehRZ2Rscajq0zf0SRP3vIjjC2FkC+xClnp4Fu6
	VY+iKacj7Et6wa5xb3/o3DBhQOYggCbqlmoGjCVbgvY5xedEdO8E9ndz5fumlwcPxON9jJ8cGCB
	xZXEWsBghAxPhv4XmIWtcbe6EMcgnlOWP5o67UpaqeCKrWKC6OG25wgRNIVqsrkijYj+EEA2r4P
	IKUepd2as1T9N0IIU1kGFZGZK0s9liJqsCW2x2atfb2wUbqijBg4UVtlN3OVg2fi+BWTm1sSjTf
	b2UuQH7yB07TWWNO319BJH0irvb6h2QGg4qN+Csm12n/HQR9mkX2lED1GY48orBdYf2I6z7En+l
	W9J7R5hEq8jk4hT5rAdawj0+1hFxk4tmPxPB3Q6O0rxGjQqblLys0OguEcCLuVF5iSmN/pzi8N0
	p2zziGQ9iJPQlfTxsTdJyuWaYroZfNpJ0/FKvho+JMR34TijJry/bw8g7KCtDkdsX/sZnFgqxq7
	tyxEhO8zOryYivCRNpBmJHO9VhA39AtJDXUfhMS4IaXrWEo+JEDjiSHA5SlFi2Gz4XGPOrDtW5r
	/Q3qBREX+j89HSnPQTJNpLmb5RZKpX5Pu382k9fY=
X-Received: by 2002:a05:622a:580b:b0:534:d386:fa67 with SMTP id d75a77b69052e-55d76a518e4mr738189541cf.40.1796245714693;
        Wed, 02 Dec 2026 13:08:34 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55dbb8546ecsm202798841cf.4.2026.12.02.13.08.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 13:08:34 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Carlos Maiolino <cem@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>,
	"Darrick J. Wong" <djwong@kernel.org>,
	John Garry <john.garry@linux.dev>,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH] xfs: don't reset max_atomic_write on a remount without the option
Date: Wed,  2 Dec 2026 13:08:28 -0800
Message-Id: <20261202210828.24694-1-evanfengff@gmail.com>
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

Start the options of a remount from the value in use.  A remount with
max_atomic_write=0 still goes back to the default.

Fixes: 4528b9052731 ("xfs: allow sysadmins to specify a maximum atomic write limit at mount time")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
Applies on top of the inode32 remount patch, https://lore.kernel.org/r/20261130001917.56901-1-evanfengff@gmail.com . Tested in QEMU with mount(2), mount(8) and fspick()/fsconfig(). In fstests -g quick plus 178 remount tests, the only failures are the 6 tests that also fail on mainline (XFS_DEBUG, xfsprogs 6.1.0).
Found and written with the help of an AI coding assistant.

 fs/xfs/xfs_super.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/xfs/xfs_super.c b/fs/xfs/xfs_super.c
index bdab50bce3c9..e158adf61cb6 100644
--- a/fs/xfs/xfs_super.c
+++ b/fs/xfs/xfs_super.c
@@ -2324,6 +2324,10 @@ xfs_init_fs_context(
 	    xfs_has_small_inums(XFS_M(fc->root->d_sb)))
 		mp->m_features |= XFS_FEAT_SMALL_INUMS;
 
+	/* A remount without max_atomic_write keeps what is in use. */
+	if (fc->purpose == FS_CONTEXT_FOR_RECONFIGURE)
+		mp->m_awu_max_bytes = XFS_M(fc->root->d_sb)->m_awu_max_bytes;
+
 	xfs_hooks_init(&mp->m_dir_update_hooks);
 
 	fc->s_fs_info = mp;

base-commit: 822ba3a89c7896b26e4beb70e2ebffb881924dfe
prerequisite-patch-id: 93a7ebbeb52b34e90e778b08c274509b56e37733
-- 
2.39.3 (Apple Git-146)

