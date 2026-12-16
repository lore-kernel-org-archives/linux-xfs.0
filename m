Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418340;
	b=0x5k1WlBZJwS/aoq679923bkZzBsv7nEUBpgecb1MxqtB0F6oXRJlphQdQVXz7mDbwYo
	 3dKyvc9mxTJ/p57cukh8ozeU3Qm7Td0FT1hWQIeaNpuCfFdD4n3E2V4ldN7s/zDVcukQ/
	 2l5ZWX5RumGXeiAuWMZ7Tadq6VWOi/ZcL3fnTgUp2TjDqLgx5UHbqrn2A+qmazwkdQtNl
	 H9k6YH2TpriwaXTA9kDJAtq93+jgQW59v5PALaG6PpmA8Mp4X34kvVj5nZO7N7m6Uo5rP
	 l/8TGzFF8Nets4ILfAq1u1HJYwJcTOF2dzY4GVgpeCmo6tE8Wfp8x4aWNl2ZbaV1uIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oHTR06m/thu4M5C55sfCTUaDcUxmdcGFasRXjJeSARc=;
	b=pQ97yljlLjWmC/yuQ6W/ORl6RF4Pq4Ix712BDxN1Y3afXerC/BZRw43HVCtIG/LHaDnG
	 lXlIiC74+XqLxknFH6KqKUDiHv9p2hfhe9OQdofTtLHRvGWb6NyQIgPF608OBpnTT4Ml5
	 mvrJo5zxyoHKVvcaHdahEvJx/b7/ovWcETOBE/U8FKS8wFaBNUzO1U+xccRaGQkPZm9IT
	 h196oxIdLkOUU7RBjmLbIr4/v8qwm7E4om5Iy1fJFY/EBsM9MbxQbSArmcrSyzQcbkpdu
	 j/AGVg/m0IvLy8mEg7dJ+rrq31i2owMe6OLOtk3g4e9Qahr9Tcu+WgeqKTSnJDN8LHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Cmsc7UyX;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6DD4606A69E
	for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 10:52:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6DD4606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Cmsc7UyX
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so892534a91.1
        for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 02:52:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797418339; x=1798023139; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oHTR06m/thu4M5C55sfCTUaDcUxmdcGFasRXjJeSARc=;
        b=Cmsc7UyXbRXspJ0IWnDLXdl5tfmk4O+OGgJA8+BFVH815VvIQ8n65sSk3ubZVp6OQK
         j2DqPQ3lLQbm2JaA0M83+zwgVRqPZxGre5S4gjHKO4y8Zjc7g/rDGGpqwRFPA/5986Il
         6kxSCLCeywDYNMfcVrCvcUHRsnsb2dx9iYZknPkNd5FdWgtLBLhNqH4HUedGHBKZsnJu
         P2e3RW5pcs2tTtCW/5EDOAPShfG/BsR17QoltDArse9qk7UkCb6kri4UEhL10WtfQ4+0
         tRGXMGXRb31j4vIay6IsQAjFoL92tfXeA+RSZf8PbQPHXf/UBp00LJAWfmec/DUkjVkl
         0aig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418339; x=1798023139;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oHTR06m/thu4M5C55sfCTUaDcUxmdcGFasRXjJeSARc=;
        b=lOfqU2I92X/oPA+usW9Lf0m1PfaxmzvtdjtqIkYa2I3QehyuH/NgVRArIXAElYxeBc
         hzbLFD9kHUL9cDPnnnGNAGSrx6hURiddU0au3oQEVX/BoTQ8KZdjmvERGPahM7Q86Gtz
         GGhFjL/cYDk4PIda48+czu3Mssr3n7ZJgLhlZmVWH4JrLEoclHziwZiyf0vD3rJSHRSy
         OdQPRc/ZqgJurD4LLsQJpJNlq+1BicYumRHQfyHFcPrak5o0Bt60lXzTNyAF+0gge4t9
         CwKBXIfHsFAvMaxkhsXTibMqQOQedG5iKAaqFJGiiHIxjlZo6Ta+B2ELisdpSSTUPWPA
         kd1A==
X-Forwarded-Encrypted: i=1; AL+hErEhDa5YW59u35+zoGtAGcDBudfixr4L7XQ8bNLI1n9IKR/UDTAyxI+CF0GukOgEagbABUCSAkpOXB4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlN8NoEEFYpDlx1D1AWCgi0fWjNamIm+ZwaDALvugPFr6Zox+d
	spRt/3c9RFtDpZRgpwTLNWt68P/aJWmfDqTwxKmgo40V73bJd6bCoTL8tZ0CfU0CI50=
X-Gm-Gg: AZFdTZd2WGsl7XVI1rYSp6EnMkEuoEZCX1R1dw+sT0BWnHhyg+o1N3DajVogUXUf7Di
	EIczOb5XC94VNJ+vv7YYk5TLCVoeShGW8PKkoK4K5UoXF+7wKi6AoAm0Bm3NShq2uBFoKspUXMM
	9CG/1rIfqP//yy92fx0kNBFNsIVKxdSfJrrKVFB8xHK/je6l1p4FrqzxFs0RW3a3gH0jNs3pUDi
	PhGYYB5EL0dLqnz8Ko447LQxSvInKk6MWB+9ex6DyO7J6EtcHLeOB2eqE1tBNkkRicQsyNP4gVr
	85qSq4NtrJ/FC0VLgahQpprgfFcmB0sXRmGszRfn5edn1p4srCmFC9txuJFPxBgkOHOyQ3NPypk
	V9P2g/h8eDqa7HQFUd7E0orcbVZL3uocRo3yHxfyDUVQjh1HIpoK0Sz1R9nSLRmDYzo5mlqqozv
	9QPxiuE+3BFT5vW/uqcItx5sE/gmN14+k9l8dvmou3vmBpWQ2zlu096JY133SGvaTfE65NgeOlF
	sa/W0dqxhNCmQ+n4iLzcjVCFvr6bSgmIvprdtciWQKHjcCMIUYDnIvB5dmo4WPX5mnweVMWe24o
	VJnH65aYgsuZX3tVNaHlbkwt6ConWR4cMaGcX4+jax2dj+Tc4EZYSt+W0nxGn6uFNJemnWpnLhi
	3os4Kpyf7ydp58Ts=
X-Received: by 2002:a17:90b:51:b0:3b3:fd13:683d with SMTP id 98e67ed59e1d1-3b946061b1amr1952156a91.55.1797418339199;
        Wed, 16 Dec 2026 02:52:19 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78f6sm9568079a91.6.2026.12.16.02.52.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:52:18 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>
Cc: Jan Kara <jack@suse.cz>,
	David Howells <dhowells@redhat.com>,
	Theodore Ts'o <tytso@mit.edu>,
	Carlos Maiolino <cem@kernel.org>,
	Dave Chinner <david@fromorbit.com>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/5] xfs: report the project ID and PROJINHERIT in statx()
Date: Wed, 16 Dec 2026 03:47:35 -0700
Message-ID: <20261216105146.1375614-4-adilger@dilger.ca>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216105146.1375614-1-adilger@dilger.ca>
References: <20261216105146.1375614-1-adilger@dilger.ca>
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

Return the inode project ID for STATX_PROJID, and report the
XFS_DIFLAG_PROJINHERIT inode flag as STATX_ATTR_PROJINHERIT.

All XFS inodes have a project ID, so STATX_PROJID is always returned
when it is requested.

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 fs/xfs/xfs_iops.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/fs/xfs/xfs_iops.c b/fs/xfs/xfs_iops.c
index d307ec97fa..aef1e9bb24 100644
--- a/fs/xfs/xfs_iops.c
+++ b/fs/xfs/xfs_iops.c
@@ -734,6 +734,11 @@ xfs_vn_getattr(
 		}
 	}
 
+	if (request_mask & STATX_PROJID) {
+		stat->result_mask |= STATX_PROJID;
+		stat->projid = make_kprojid(&init_user_ns, ip->i_projid);
+	}
+
 	/*
 	 * Note: If you add another clause to set an attribute flag, please
 	 * update attributes_mask below.
@@ -744,10 +749,13 @@ xfs_vn_getattr(
 		stat->attributes |= STATX_ATTR_APPEND;
 	if (ip->i_diflags & XFS_DIFLAG_NODUMP)
 		stat->attributes |= STATX_ATTR_NODUMP;
+	if (ip->i_diflags & XFS_DIFLAG_PROJINHERIT)
+		stat->attributes |= STATX_ATTR_PROJINHERIT;
 
 	stat->attributes_mask |= (STATX_ATTR_IMMUTABLE |
 				  STATX_ATTR_APPEND |
-				  STATX_ATTR_NODUMP);
+				  STATX_ATTR_NODUMP |
+				  STATX_ATTR_PROJINHERIT);
 
 	switch (inode->i_mode & S_IFMT) {
 	case S_IFBLK:
-- 
2.43.0

