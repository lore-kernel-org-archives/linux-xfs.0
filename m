Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951217;
	b=YcAE/XXqRVRYHGQ7NIAb1mKQuFamnJdpjJZ1hrnhYtZTbWAs008R1VILS+Zr35P/6G2N
	 sTNAt+vCwG9eF0Ipb17b0ld1U2P3RYGFUA4Jy5Ph/5VIvO72jcn8WZD/Zc3pgW9Op34zB
	 Lb5k2+3yPZDtW5tqU6fprzxR45o/Y532hSmAvPLMHxfNAgmPPwDCRCvyl2H28Jqxw/UK9
	 hEkQDy0iNGQ5gYh91g5N3nXBbqREKIjFVJJUcet4nU1eTAwJQicvzcz2vTHCsAOIzlf8F
	 6ida+MqbW0HpjlcPvTWcwj5PI8wno+9AIev5ssEowrfMMohYxbfag7B/K6PomUORtug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wNeWkKJ5CsyUpUoqyo2clJWBoDMNPPaxe7wPypvrFic=;
	b=BSUNw8nZEs62fLOA+TdWgLUJhmJcKbcipPBLsmx88xOPZ9+fVvOzX3zdNkQMtFHYU6vp
	 PBXmF8ilUd4NkY4GT34ovO5LZFYTRWAs/647NVDvVnyZT7beDhFY0epbjSQgyaP13AL1k
	 QZg5yo16tQI0itEIKOyAAPvTZI530oq9zznDYXDV7rugmwrxySt7zUShJrec06ri7SlHh
	 0KlnzS/WSKBgL8a901WbqGkl6fyq0DxkpSLfb97dyrtiJCStOfGCxrSK2jZnll2hrm2bG
	 iNhOCyAassN7YOKCLbjoGJ+Dxt1rzVGWNdTW9glSbYPumErGZeXaJ5zjam9apY66BQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=L4r9nJrU;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79FD2606A32D
	for <linux-xfs@vger.kernel.org>; Fri, 11 Dec 2026 01:06:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79FD2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=L4r9nJrU
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b5981c4834so4051507b3.2
        for <linux-xfs@vger.kernel.org>; Thu, 10 Dec 2026 17:06:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796951216; x=1797556016; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wNeWkKJ5CsyUpUoqyo2clJWBoDMNPPaxe7wPypvrFic=;
        b=L4r9nJrU5A1R+ugRBKlMcfECNWSua3kOpHqwNp6PHqyLaPBw9Ddkj3nt9s4pofhLxp
         oIVMmPnlzrEOVbjHjY4Kvc/kTA+wseVE7VPGtgRukizMevQjNMqN78oIFffa7RRbE1Mi
         5aGDXC0bMog2ehro3EqmhTwnS1yYazivpvhLQknDPvH9VkLfJNnXxrzMhT0j3D4s0lDL
         YAkKS/I4ymGe8x5hxhbfTgJgbcwJ5ZmOP8Ait89W9qGPCdXt3rlZGCViRV23Q4rptU9P
         JB7IcvqLN7rAzOQLZjHdiTBb4JC7E4k9PrKZJZbQG1NZA16JEpGWCvD4PdcHDPPqmF0h
         hN+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951216; x=1797556016;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wNeWkKJ5CsyUpUoqyo2clJWBoDMNPPaxe7wPypvrFic=;
        b=p75+yOixAj9yBoxbsKWqpuHtShIWX5LYQeIsIXuscWdPNRwunfy8q/CvUYhReeIhE9
         OI14nvb34lYay0uQyXNu2++QQivUQEcuT2DN7g1HBkF2NWKaPH/nwNWEtsNJKokt72B2
         0b9H6XnytNy0TBS1Y0VTjJPioEjiTV28h2YEHwDpIDrbZAxW8VcaiXr06O4Z9dCIpSUz
         TAsSL2xT8rqpmU0lFqN52ELLbQVoJUvh7ifCkmE+Qz/bzW8baKBmswb4peBIxN6zUjUK
         307PH6TNRAEJOgrn3o+ldHa1FQqWkBWoFxknvIC0giwPp/xDd7TEMm5ys7dBDyGtSxQ9
         4U6g==
X-Forwarded-Encrypted: i=1; AL+hErFC6HNYbqRB8eBJET5PRpau+F4wRpc10NhmiD+CuRXSfTrfbK0qgU+yX6m/863dAzusU6FselsVODE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+FCOqnz/hjhAjxApxvsLNGEo16+1zQ1oCZbE55Unx/G3+bCmad
	2oXDZeKvS/0o5DzVok71DT0BFFhfkQSLnGgOWp8Uc7b36HvpseTViocu9ko0r4AvtRE=
X-Gm-Gg: AZFdTZcqfzpCjBvqUnwzLwzXOC0XUdiGISGWDmJyjMEYsw1g2MfLfJg6lj5dqhEC9i7
	hm1y7pHPnh7UOhLFtoI2309FTu7SocpFib96wkYNUsKsmUY0IoLBEw6TJjv48KRyOLn0S4sHxTe
	iQqNRZQAZAjlKN/Ty0LyjeeO9OFA7FSX4fbXLWXugSX6lkIiaDD9XpxTEH6dlamrNUE1ZK9jtRR
	jzI0b+b+4O6z83K37/qUiHpGRfTLA/rbS9OEDUeWZfzK5fjv1XmfIEpnZuqhLSEYkrvkIuPBgq4
	A300/y/wrLTxY4AK+yQaeF+cn+j/p7acu+80XblYrQM4ufuFD73ts8Vf3nkfmKxDyRYKTTkEdCW
	whc8OYrjgYQH8gR5sUlx/n7/klzyI41Ya8G+EgtbZSjq7n36mquMZ11fp9Abenhcp+X5LAwYUuJ
	OlJE0Uxo1bDDv8qbJmxzGQZ9Fi0Q08yd2LfqSpsUnvYeX4500DIL3ygjAYMg0eJf+Y2iiYVOqVs
	0pFvfKGWsvRYndLqGMgk29uCDj6dTkTxFOysW3pL8emb8YE2nd3NdNooaOk119SDPN+fCQOH41X
	BxGONeKSYPvv8wU7VJ8XP0Xh6mGKMuddnCPHWxpjVo3EDW4Q7dTU5uzIpTqVoGFm+90O1l8JlHK
	xPE4Dac+ceWc/cGbNi4YqNXsbg4TrnCoCN3oQ0fzg5cb4mYeZqwBWJYTuqAzpeB9aSuS798o=
X-Received: by 2002:a05:690c:3512:b0:8b4:dba5:f101 with SMTP id 00721157ae682-8b75eb32cd2mr5896097b3.52.1796951216686;
        Thu, 10 Dec 2026 17:06:56 -0800 (PST)
Received: from system76-laptop.attlocal.net ([2600:1700:6476:1430:83bb:3d9c:7968:6970])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ec101cesm3744427b3.40.2026.12.10.17.06.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:06:56 -0800 (PST)
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com,
	hch@lst.de
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vdubeyko@coreweave.com,
	brauner@kernel.org,
	linux-xfs@vger.kernel.org,
	Viacheslav Dubeyko <slava@dubeyko.com>
Subject: [PATCH v6 07/11] hfs: don't flush mdb_work from hfs_file_fsync()
Date: Thu, 10 Dec 2026 17:06:29 -0800
Message-ID: <20261211010633.502503-8-slava@dubeyko.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211010633.502503-1-slava@dubeyko.com>
References: <20261211010633.502503-1-slava@dubeyko.com>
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

The xfstests' test-case generic/113 triggers the warning:

workqueue: WQ_MEM_RECLAIM dio/vdb:iomap_dio_complete_work is flushing
!WQ_MEM_RECLAIM events_dfl_long:flush_mdb
WARNING: kernel/workqueue.c:4043 at check_flush_dependency.part.0+0x1e3/0x4a0
Workqueue: dio/vdb iomap_dio_complete_work
Call Trace:
 __flush_work
 flush_delayed_work
 hfs_file_fsync
 vfs_fsync_range
 iomap_dio_complete
 iomap_dio_complete_work
 process_one_work
 worker_thread

The completion of an asynchronous O_DSYNC direct write is deferred
to the superblock's s_dio_done_wq, which is a WQ_MEM_RECLAIM
workqueue. It calls generic_write_sync() and, as a result,
hfs_file_fsync(). The hfs_file_fsync() calls flush_delayed_work() for
mdb_work, which is queued on system_dfl_long_wq (!WQ_MEM_RECLAIM).
A WQ_MEM_RECLAIM worker must not wait for a !WQ_MEM_RECLAIM work,
since that work may never get a worker under memory pressure.

Make hfs_file_fsync() commit the MDB directly under mdb_lock,
in the same way as hfs_sync_fs() does, instead of flushing
mdb_work. If mdb_work is still queued, it runs later and finds
nothing to commit, since hfs_mdb_commit() tests and clears the dirty
flags.

cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
cc: Yangtao Li <frank.li@vivo.com>
cc: linux-fsdevel@vger.kernel.org
Signed-off-by: Viacheslav Dubeyko <slava@dubeyko.com>
---
 fs/hfs/inode.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/fs/hfs/inode.c b/fs/hfs/inode.c
index 388fe24bf093..d0a404f05fb9 100644
--- a/fs/hfs/inode.c
+++ b/fs/hfs/inode.c
@@ -855,9 +855,21 @@ static int hfs_file_fsync(struct file *filp, loff_t start, loff_t end,
 	/* sync the inode to buffers */
 	ret = write_inode_now(inode, 0);
 
-	/* sync the superblock to buffers */
+	/*
+	 * Sync the superblock to buffers. Commit the MDB directly instead of
+	 * flushing mdb_work: fsync can be called from a WQ_MEM_RECLAIM
+	 * workqueue (e.g. the direct I/O completion of an O_DSYNC AIO write),
+	 * which must not flush the !WQ_MEM_RECLAIM work. If mdb_work is still
+	 * queued, it will find nothing to commit.
+	 */
 	sb = inode->i_sb;
-	flush_delayed_work(&HFS_SB(sb)->mdb_work);
+	mutex_lock(&HFS_SB(sb)->mdb_lock);
+	is_hfs_cnid_counts_valid(sb);
+	err = hfs_mdb_commit(sb);
+	mutex_unlock(&HFS_SB(sb)->mdb_lock);
+	if (!ret)
+		ret = err;
+
 	/* .. finally sync the buffers to disk */
 	err = sync_blockdev(sb->s_bdev);
 	if (!ret)
-- 
2.53.0

