Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418341;
	b=e3b49+xoiVL35M+A4DB73g9QHgNx/NtNeipfF8mUJ4chz87FaTGf43tqv0WSURzupiw+
	 OWbbWfIOJ/WSeSQVOUC4TbrXhbHBRE2iVL2k9EkLHyqaC/4hk5Qudt7ToRSkZwV+oA2fA
	 iXag+eSDdT8FmZl0DFxpLhwpiZP2PFhlEPXURR5QTXNvyk6+cKkyEqLjjqeU8vEFbZ/8z
	 N0NbEvPNraCzFVGEXP5rbZ6vfVB4tDntxvwF0OHN5xlS9T5C+yyDQqtQ9iymm2gTYGKrO
	 wlwfUi+neKUbGISprE0GsQ9C8btfEBk6JXdZXzRdV8fetCmrPLC7JwoPlkwX8sBZW1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gQpbzpMjRdS+Y+xEdbYdl7prPa1ZZSlqjXSwN6W8KZU=;
	b=0WaZIWYNXHY4qq1Sp1eO09l4+14kRftApjJgz9BSS8I7GcJuANK10XzvbRwvTSZliTD0
	 DnJuOwpzlcx5eg/e3x9lydMNCF1pjagPoi2pb8ERExJQxoVxbfdzkL7xLWssBrrssF9Y8
	 mBfuTVAR7qmXWEOOPpbIWil+R3d7DDk5adSGefDb4odGTBm9dDENIbxMyOnUQ1gy/KjMe
	 xXze0JUnxAfGqASGuaw13/yiQtc/PjvqZtNO7j4C3nxsFOIlnA6OwHDwNj6ZH+9Nhy+yv
	 6kY1mrvp1IsU5wzJ2djay8QYze+HeKfw5Jd99Dei7XvplkiMmOyqbCeZoKngxCH9QLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pFYI7vvL;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01D46606A6A2
	for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 10:52:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01D46606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pFYI7vvL
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so838209b3a.0
        for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 02:52:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797418340; x=1798023140; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gQpbzpMjRdS+Y+xEdbYdl7prPa1ZZSlqjXSwN6W8KZU=;
        b=pFYI7vvLgjyEbEAmpokp6A+l04EG4zefo6KpUQiTFNsMT5diJITE+C/VznUD3SlLyx
         vL7srQ/pQ988COEafxL5KARxlV6b+5vnQ/Xz591DIY/kaT2oCqoiT1R9u4zHYWn0l2aE
         itg2umd+YTU3nNtxRl+gcsbDJ20fcgbNo0HBVsVjPsB8ailCckUqrtFCY5M5/FU+cKNF
         CXhG8LSv1jE46vXDYKZV/oVwmaT+KkL9t7yRjXx0qY+fUads3rQmBEEytIzy3yNT+x18
         6cx9kmhSoAYLLElsux2rt02kDL5lVhqx4XR0Lm76N8eEFxEktMiQU6/9b096+p1JPK9R
         2/wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418340; x=1798023140;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gQpbzpMjRdS+Y+xEdbYdl7prPa1ZZSlqjXSwN6W8KZU=;
        b=fXgr6WbZzAMZHpVT/Wj7+VV1ftbip3fHFxhu5/3BUEzEWjM5D6Mu6fjBpkxDQ+IkPK
         4aN75686QeAznjv5BRTAXeHpNnavOtwGodwGTzpODce6efF9+JUD2bCoqPiH0sqA1Ttr
         SdblyQdzWfzTAx9RZoVs0wWj8B1ukVHsaTA9si3NZz3bfjJFQQ0Stao/+yZ2elMvXH00
         6G3V2+xHYu/Fbwq4X9D0waiAKFuTK++u7WEWBz3nOrttwIoUZBgQLVqV0MTczzm9rKXZ
         h/DPScjkRfRtZ5zyewtpBSnkoZGR6wBn70tyXWwrgcRvQoErC0ahCQTQkelDX1BxP1QI
         gUhg==
X-Forwarded-Encrypted: i=1; AL+hErH3Tlny+s2F9x+Po0TudpE39wlSK9tLhy98wJHTXm5IiyqBEUDt2gLjhhDpqVBId3eEKDK7bFI2/EU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGwJYiVZy5GFXn01t4rkcbZuMFpxgjVLCAaVZSzv4rOxDGtGM6
	d7DPqPH3aH5/5JidFQXIMd16KXo7QzYU8bAcfjArB/EULJlXmdfaZkZOC8liqKhrp5E=
X-Gm-Gg: AZFdTZdT4Nm2+kvHZqrTC27Noj2kWd3MUC/+G1nCd+YZ+cqtyHUPaRM1p8b8VZAX/HG
	HEpKHv16rbwtNpdwxvghziGkBDw6D0HvU5A8wH4WfS2tQNgFbgvBn3QtIlZKIwR37hbbMpJo/zP
	3rXpN2jVQg5V2QnpTvKThj4XNpizpYXwoIBbRbTyOT5gSOl3ILzcowciIgdRTzR2xEks7NaZZqT
	T5KiBR+8qsA2F5mDsnuDIpQzn4ISzWDfPANFmGLYrKOBhq66unIOLwSeYbGXmM6WmkyzzN4rfWk
	5ruNH//kqydvy9Ok9dW6Q3xfUc/bMBJdHXIQs5P7ispBeLWFbOJtVpUmhfA9zGU3P0VQX+Kn3d1
	5iggVSFQ6utKbZMGBCjlIm53ZpF4CCseJT5Suejf5YAG6TbtKa4KnblM2n4dCDPK8GZ5ko+hrIY
	rmLU03mF1U++vGItgntTqnt/7jtcdd0c8jOfEdUmhvjNTGWVcENmEm+ZlrRAzHrwRp3BANWIicQ
	npsaOfSsm0lKGiYmqz8Z7zvuKNr2Q0mTlCDMJcKUudijayurfZJUJk1fOvggt7x3BkaWTHvpKFz
	TdFc7jqa8NYxsNIIKvbo2VMwPeamxhfAh94d+VpT+HKv3d6ANdPrU2zvS3Vsq4sNGUGivILtYIQ
	vsqksA0K04B1/jBE=
X-Received: by 2002:a17:90b:3850:b0:3b4:12a9:2dc with SMTP id 98e67ed59e1d1-3b94c74275amr1552901a91.8.1797418340264;
        Wed, 16 Dec 2026 02:52:20 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78f6sm9568079a91.6.2026.12.16.02.52.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:52:19 -0800 (PST)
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
Subject: [PATCH 4/5] f2fs: report the project ID and PROJINHERIT in statx()
Date: Wed, 16 Dec 2026 03:47:36 -0700
Message-ID: <20261216105146.1375614-5-adilger@dilger.ca>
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

Return the inode project ID for STATX_PROJID when the filesystem has
the project_quota feature, and report the PROJINHERIT inode flag as
STATX_ATTR_PROJINHERIT.

Without the project_quota feature every inode has the default project
ID 0, which cannot be changed, so STATX_PROJID is not returned in that
case.

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 fs/f2fs/file.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index e2c0f50833..6bf9cee444 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -1060,6 +1060,12 @@ int f2fs_getattr(const struct mnt_idmap *idmap, const struct path *path,
 		stat->btime.tv_nsec = fi->i_crtime.tv_nsec;
 	}
 
+	if ((request_mask & STATX_PROJID) &&
+	    f2fs_sb_has_project_quota(F2FS_I_SB(inode))) {
+		stat->result_mask |= STATX_PROJID;
+		stat->projid = fi->i_projid;
+	}
+
 	/*
 	 * Return the DIO alignment restrictions if requested.
 	 *
@@ -1087,12 +1093,15 @@ int f2fs_getattr(const struct mnt_idmap *idmap, const struct path *path,
 		stat->attributes |= STATX_ATTR_IMMUTABLE;
 	if (flags & F2FS_NODUMP_FL)
 		stat->attributes |= STATX_ATTR_NODUMP;
+	if (flags & F2FS_PROJINHERIT_FL)
+		stat->attributes |= STATX_ATTR_PROJINHERIT;
 
 	stat->attributes_mask |= (STATX_ATTR_COMPRESSED |
 				  STATX_ATTR_APPEND |
 				  STATX_ATTR_ENCRYPTED |
 				  STATX_ATTR_IMMUTABLE |
-				  STATX_ATTR_NODUMP);
+				  STATX_ATTR_NODUMP |
+				  STATX_ATTR_PROJINHERIT);
 
 	generic_fillattr(idmap, request_mask, inode, stat);
 
-- 
2.43.0

