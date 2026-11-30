Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795998044;
	b=02acdxuAMvVCJUGXHi0zBGaWVxWvTsTS21zsTFu42SK7MMMJZcl8ugUe/N4buMF3Popg
	 dje/Bg4cTWR3lJnLaM99BUIW6fDnGfmzLcbw5OGTNl/sCsuK6R3XNr8clWjipLxESTjB4
	 e0LE9sOtfTBsn9gMTiARJE6zc3sFkfgAmRDlg8LvlzzCbsvboESEzg8kHYjmcb0f/npdc
	 E1xK4WKcM1G30Ms/YwTejYKpF6EUsCcYhD1LGemUePpVZmxQ71YaQVJu07eOM0BXkqHWJ
	 J5Xg+Rq0y9VRrY+Hn6spJB4y7ykM6RV5l3SBNNmNBpNHl7cCnuvl2dTmY5XEmR8FzkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795998044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gVfEy7rWVIB3V0N1gTo69WNZS89I1BktryH8RlLJ2fY=;
	b=gZzBB5BVluTKZHgKPVDlT9WRIvo2J9xfMfokUS6mEbDVYlk4kgneeBP7/ecV4gs1MITr
	 DO1DZ3gIKJLbbeLVTgEF+aRMyurS+IaY9PUGG19aNTMH4u+6Rc4Yw+IJjjjjIE65PjP/R
	 Nb0aq+4KTLZgLbvWv6+To0Y5x5v+Kd5BnI6iD3/+iOvFB4xdDWI5KoNOYua83DEw2zikw
	 OzOwTb6d63A3joiKBzCahDFt5hjQLVleREndicGdLDpzoepTCJPa5L8mk2WOvERiBoPPY
	 jHwJP1GjyEdLOZnBkDijurz66LWrM8qy6q32QwpRbe61sVazPvUt0PvHLPN+TaBFjEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BgByBxgQ;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53C67606A31C
	for <linux-xfs@vger.kernel.org>; Mon, 30 Nov 2026 00:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53C67606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BgByBxgQ
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so381603a91.0
        for <linux-xfs@vger.kernel.org>; Sun, 29 Nov 2026 16:20:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795998044; x=1796602844; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gVfEy7rWVIB3V0N1gTo69WNZS89I1BktryH8RlLJ2fY=;
        b=BgByBxgQIsGz1eYLW8NLTK1HHG62Y67l0/c4ex+vIQHoWYVvtnrxfw9BIKxzakJd/q
         JvKTXWVwEi9U9UEoL0c23FHu6yV0Q41EQj2YN3WpMTUvA8VKS6xP1BA0NhlSzqqgrEku
         idTFOz2k9k+cnEoSK2RmWjWknCgUP9qupcEanbJ0YZbR5ZZqNTf1/epFOm0CF3jOnvLt
         ABf1miB8jo+sVl68M8wRjNlWv0DxvX5S3WtEjrh8rNwLDCGyA+BfWrdbroNUpXzEV7Z9
         5Rq+Ba/NNfb8imakS7p6PUhu3UKkvSyTymiMzsVQ/dvdeCAjK2RYO66Z3okM+/oohsPL
         eBxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795998044; x=1796602844;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gVfEy7rWVIB3V0N1gTo69WNZS89I1BktryH8RlLJ2fY=;
        b=07TY0bbTBt9CECNfNe9vyNjQozc9gWIZK2NaqgpDiz/mUkSqkkAtWlvWYBOpvgCMgw
         oF6r/QXfZ4DmHbgfIDQpPIWbMVd5a6lqkZuRVztN7UJNcve9sJUhv5TNi0Qzqyhgg/vD
         Z/QCf1C/30qO/sT8d3Gh0MrEpDE1ZNaE8VkB/Mf/KHl0KeS7ZnmYI2bjf8OXhyD+RaMO
         7/an+RmbP6k140okUs0FB/PVQruFnPvkOzid5I3OVWJaDvfCAHil8CfZfMgJeuAFbkS+
         8nMXSV36TI+TVmdwG2GEaId/WNKbwMzdaoNlYqoky8aMV8lr1WA7FD4EYLT4nC53D6YW
         vBow==
X-Forwarded-Encrypted: i=1; AL+hErGe8HEhTg+iK/oc5SNF32d2YLXDr0brdwiuDUT8eWnD0NE4CGA+tqSkaaH37UWN6aMoenEwJ9PFeFg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Kac7PFVWYKA2nipf4bPkJ1tD1FVX1kDi34AMMGjiPwFQdVwna
	VUl/hjkVRFVN41dBSTsNYiJvktgea2+oilLJRsWzHtE98lxIJx/mmT7Y
X-Gm-Gg: AZFdTZeBuPYzs/LVUZNS290mxhFvh4fW+wr9WS2RaRh4Tgk8MHuIMSwPA8IVk8SZXIB
	WDatjHDpw0Y81oMe/gHnTJwGNQsWyqkNzaUU2Iu2o/w1AXsXyFEclpDylvwSQot1VOcb9z6f1zm
	BCSnCxfjNQpW0M+qA4A75PoAVzNAQHllHF/YIKIM19iG0HlinuoWYWYGd0mfEOoO7rL+k4UXKUv
	VdrWEpAMQIgaBFt1VztHcGMmP2CxmJmIwoLcyhfHDpkL8MnlTwJoKfgSje/s1E7IY8K0dmff0jP
	7kmfhpk/zGkTYjZOSty5II5z+BXkPLQ1AqHP3Qp14mPvmTNmxfPZvPykP56blc+HJnAsjVGzo9J
	1F4YZvp+BkQnaG/DoRscxXOwAvPQX+GFsDeSmebhcXoBs7a8FfPIJ2BT3GfQ/PF7DJeHpz+hrR+
	8XPoYyhuoi+stVp8IfTNfQd73ScoivPUfIUMzBuLgIHEJXqavv8yWrcggKM6Mqb38M7gTQvbaM5
	ZVIWtWWaGFS82W4VQlEOZGmFc2WsjD1oUiYlA1VA+iK5xHSlqNC4a1No7in1SNVT1ZpZCbuXJfQ
	K8uMHrk+rFTj6k/Npw0GZsuV7iacHP2mfZ50OxaSRFvlZ0iHtWxSxvRF7wTvyQvAUH1cpydLoqU
	EpXWjchs2Zt1jSMctgT2oZHLaJPaaf2BfG5h9/2vibjjSe9+cCYKqLBHtqmgkOAZJ5Ff0z4fxTP
	IYeW+rDN437blxW6U=
X-Received: by 2002:a17:90b:2f8c:b0:3ac:b867:81df with SMTP id 98e67ed59e1d1-3b41c959e23mr29906097a91.39.1795998043640;
        Sun, 29 Nov 2026 16:20:43 -0800 (PST)
Received: from localhost.localdomain (ec2-16-76-95-95.ap-northeast-1.compute.amazonaws.com. [16.76.95.95])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d96bd3sm52527173a91.12.2026.11.29.16.20.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 16:20:43 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Carlos Maiolino <cem@kernel.org>
Cc: Ian Kent <raven@themaw.net>,
	Christian Brauner <brauner@kernel.org>,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH] xfs: don't drop inode32 on a remount without inode32 or inode64
Date: Sun, 29 Nov 2026 16:19:17 -0800
Message-Id: <20261130001917.56901-1-evanfengff@gmail.com>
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

xfs_fs_reconfigure() compares the mounted state with the options of
the remount, and those start out as inode64.  So a remount that names
neither inode32 nor inode64 switches an inode32 mount to inode64, and
new inodes get numbers above 32 bits:

  # mount -o inode32 /dev/vda /mnt
  # mount -o remount,noatime /dev/vda /mnt
  # grep /mnt /proc/mounts
  /dev/vda /mnt xfs rw,noatime,inode64,logbufs=8,logbsize=32k,noquota 0 0

mount(8) hides this when it is given the mount point only, because it
then passes the current options again.  Before the conversion to the
mount API the setting changed only when one of the two options was
given.

Start the options of a remount from the setting in use.

Fixes: 73e5fff98b64 ("xfs: switch to use the new mount-api")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
Tested in QEMU on a 4 TB filesystem with mount(2) and with fspick()/fsconfig(). fstests -g quick plus 178 tests that remount give the same results with and without the patch (XFS_DEBUG, xfsprogs 6.1.0).
Found and written with the help of an AI coding assistant.

 fs/xfs/xfs_super.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/xfs/xfs_super.c b/fs/xfs/xfs_super.c
index 2f6999b6947e..bdab50bce3c9 100644
--- a/fs/xfs/xfs_super.c
+++ b/fs/xfs/xfs_super.c
@@ -2319,6 +2319,11 @@ xfs_init_fs_context(
 	mp->m_allocsize_log = 16; /* 64k */
 	mp->m_read_bounce = XFS_READ_BOUNCE_LAZY;
 
+	/* A remount without inode32 or inode64 keeps what is in use. */
+	if (fc->purpose == FS_CONTEXT_FOR_RECONFIGURE &&
+	    xfs_has_small_inums(XFS_M(fc->root->d_sb)))
+		mp->m_features |= XFS_FEAT_SMALL_INUMS;
+
 	xfs_hooks_init(&mp->m_dir_update_hooks);
 
 	fc->s_fs_info = mp;

base-commit: 822ba3a89c7896b26e4beb70e2ebffb881924dfe
-- 
2.39.3 (Apple Git-146)

