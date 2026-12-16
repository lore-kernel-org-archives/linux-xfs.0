Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418338;
	b=aHAqFqvqGUwKFrHk6jUXKxi8LxHzcMmM74SgpGqWzmX1y0aNYBLg931jWnjqNErmenfn
	 IcIxxJOJ45qNntbtP2nUuIfdSxsLp7v+wbIyzYsshG/yNfL9bUJuDUTg/z4dzOLSLRZR8
	 0QqDdci3Zlk7eM6I9mldLjrYYXPUPnSdQZvlm3D92/ZJ7yzP0J7UCOxqW7d21Em4wvjK1
	 4UHMh1rFaVBn+pP5Mdo9z1v/K6Ur8q7RjDFX6LkV/W0xCB10mXNrjOsVgPDm7SFUKGMEC
	 tu7k1yub8oWAEORJjKrUCYH0HIyILGS+wcMC8uepDT++VieUyHzMptoGCBQWZwcN6hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/m0dW0JgZqwGKDpOP0wLG8dQW4A0mV/nToEiemmFGoo=;
	b=rFoZ9Be4pHFv2QwVsn87JcS1xfIQlV0DGevqf0JLq91Bfke7J5xNLaffuKZnIT3hIE43
	 j31kiyYRafx/abCB6i5B2Pvs3c+28Yw7Bq8UoGQc1mzk873kae7xStwjeYozxZwQiZtf1
	 4jEbRYzq80TkGNsw4nk7I59vB0c52XijP8kys33pW8yJnW4M0Gjo/xTyPoCXoAcpTzbeK
	 BhRU6WiQlspQPFaYEgJ5reYcwcypJmseFrer3nJZOvsf1RgryE7c+2uc1tXuuHE5/6egZ
	 jp3oVIfG6NAW791M10tEZFTxvHQpKQzkOSkUrNpP76m2dVd0eprRwv+uMhLW437IagQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="iBNy6Ti/";
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A146606A33D
	for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 10:52:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A146606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iBNy6Ti/
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8f156ce1844so29730b3a.1
        for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 02:52:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797418338; x=1798023138; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/m0dW0JgZqwGKDpOP0wLG8dQW4A0mV/nToEiemmFGoo=;
        b=iBNy6Ti/prp+We26ZrOm+MG2WuFpRk9eaRtlECqokXq7WQHoNcWu3hfezW7zHkXaCD
         2cyFu99uRo6Xx34gG+9in3raPFm0pakHxrxBszkt9K0kLm6/BqnAVjR7BugSyBJ/bje9
         bVFwPqWr8aTa+2fR9wm29VvfgvJjWw2/HkF1ayJ4/t7lrY42b34o8/BKft/+lcf5213i
         ShDeXp9P+6mMuFi88le3AfcELE7yXueSdYFZgqtEj/mlg6OYq0fKJxxYyHONv0NkZ7kt
         Yka+7Qf/VplTvpkmfTZpHsN0sHjMtTNyo+CA3dkVKbxjxNISipkJBZ1ejqO9kMsXsRsf
         r0lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418338; x=1798023138;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/m0dW0JgZqwGKDpOP0wLG8dQW4A0mV/nToEiemmFGoo=;
        b=Y0mIlUTp0Y7woDpFIKbW/k83DCJYSVEOmUkWvFK878xpbBU6RfT32fRPiHeh96i4iX
         ZHr+qp9kFziCuxVXbTaPxIf6lriLnzuI3flX/CS+QBfyJZBUAY/l3uBoENL+MkXUw08x
         59rO/QRjTe0NUNIlWZtL7SKX0pMRiqEPu9AFlUXCwWWu3xAuffpOuC8WYtgudMd1JmLF
         Zrs/ChyVO0x6x1VFWrEqQWcLfB7uSvzrCOyPYRw07NfHrVU/izrZy8pxAj/8z2kN4883
         kgtxyggvy5DvegVVeKEBpytshsC3t7Wd0OCDCqEZtEfjToYEqKNikZEW8SnZ2AY51KCA
         Serw==
X-Forwarded-Encrypted: i=1; AL+hErGzpqCQHbRa9en4Sth/AbcOpB5hIInTLswUN+4zZK0qTaSW/CdcRT7BVv3v9PN2ChqZfPjfV51rscQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbT8lg8hxC3SPoaBKTidjeBcV83NunnzCHXgwk7Cgl03DqHLdH
	2xSa/X1ZJGl0Sj5xngGF8mWENhdFjtaXoRCGR8Oc+waHY1QpxJFxgcBlDg1OmoecjWA=
X-Gm-Gg: AZFdTZfyAS9cMHsTskpm6E+aZYkauKh+ARktJNXJT1fs8axEN0Y25ejzV3lpmg5SoMB
	ZE6EhZ7Q8BUnXU3RFCMIHIZ2MHEA3DrwuoFBWw9t0UlybsZ9TWmb8UTruLmnu9bxmmruHRnUeBO
	2dBA3ZSx9ajxI7tpIvu4FPz4z0280BuoFlqR5nDUdM/SbUs1HMhUBijUWatGXedrPrhkgzN/yUO
	TV1kAa23grNADCRC5Fbon+JLPA0bAQolsvtch/yFgZ88WBC19BFrqU0QcH0n90dkTrRDnRiakhR
	RHGDE67chafhVp/xU3dgCBrlbdMQz23aGQC62XB4bPI9sGjgdqJPEkjQNIWA3wuwo7cDA25Z1PS
	M4qPWaV5q0VpNmBOuEzpu+T9Y9DzNauKMkDyCw77Yy0nK603bryvGaOzjNYx0v0fI3FuC0IC0Xk
	AglQgzf9IWJO14XjEdu8WlglqvU2HQCeAveit9XTv1P4fjlobTgJYOlIiPp4VXz4x8MoputIx0g
	WP3x3bAcVGkNizZ3UfKonbv5R7VkCjFjfuxREItYJVblTrn5o3gRTRGcjgPVRJeDWbX9WxGeaCG
	RbupJapywAyPorUYV4b1qngMKz4i7FyKBf/p+kLDhrJfc6pEZkFOgwGzi+s09G3t4Ewz+7j/ycn
	JhrAqWJZ9M0IPGnOXuIZD4Gl3YFjCoJXAXLpF
X-Received: by 2002:a17:90b:2749:b0:3b5:a3:4433 with SMTP id 98e67ed59e1d1-3b946181500mr1936903a91.34.1797418337814;
        Wed, 16 Dec 2026 02:52:17 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78f6sm9568079a91.6.2026.12.16.02.52.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:52:17 -0800 (PST)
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
Subject: [PATCH 2/5] ext4: report the project ID and PROJINHERIT in statx()
Date: Wed, 16 Dec 2026 03:47:34 -0700
Message-ID: <20261216105146.1375614-3-adilger@dilger.ca>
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
the project feature, and report the PROJINHERIT inode flag as
STATX_ATTR_PROJINHERIT.

Without the project feature every inode has the default project ID 0,
which cannot be changed, so STATX_PROJID is not returned in that case.

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 fs/ext4/inode.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 10cd85d4c7..2461a901d7 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -7218,6 +7218,12 @@ int ext4_getattr(const struct mnt_idmap *idmap, const struct path *path,
 		stat->btime.tv_nsec = ei->i_crtime.tv_nsec;
 	}
 
+	if ((request_mask & STATX_PROJID) &&
+	    ext4_has_feature_project(inode->i_sb)) {
+		stat->result_mask |= STATX_PROJID;
+		stat->projid = ei->i_projid;
+	}
+
 	/* Return the DIO alignment restrictions if requested. */
 	if ((request_mask & STATX_DIOALIGN) && S_ISREG(inode->i_mode)) {
 		u32 dio_align = ext4_dio_alignment(inode);
@@ -7258,12 +7264,15 @@ int ext4_getattr(const struct mnt_idmap *idmap, const struct path *path,
 		stat->attributes |= STATX_ATTR_IMMUTABLE;
 	if (flags & EXT4_NODUMP_FL)
 		stat->attributes |= STATX_ATTR_NODUMP;
+	if (flags & EXT4_PROJINHERIT_FL)
+		stat->attributes |= STATX_ATTR_PROJINHERIT;
 
 	stat->attributes_mask |= (STATX_ATTR_APPEND |
 				  STATX_ATTR_COMPRESSED |
 				  STATX_ATTR_ENCRYPTED |
 				  STATX_ATTR_IMMUTABLE |
-				  STATX_ATTR_NODUMP);
+				  STATX_ATTR_NODUMP |
+				  STATX_ATTR_PROJINHERIT);
 
 	generic_fillattr(idmap, request_mask, inode, stat);
 	return 0;
-- 
2.43.0

