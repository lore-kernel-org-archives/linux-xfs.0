Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589456;
	b=mBczBIIxWqWCyLBGrbCDzo9r3I/QnqFE2Q+n5BEEe41uOPsogLBKx/ZobiJfJuAiF/VS
	 5OVaJ9OJ0g6glgiFwPNwz3zQ7FfGWB1yGQ35OLChaJQr/9iaplrieIbEaHM+I2X7HiA8n
	 RVwDu8JLfzmAkdz3c9u5Q/vDHnYgP2iKcD2sBUU5BaDSptc9il9nToTtHO8D1E5OMgObP
	 W9IQkw98uIu8rLe1BgFO6GlCp2W6jLykUTV+01ES2C3wxkb032Lwi9g+DxAL6CYZxHNp/
	 s8gEg5HU05HWxtCDZ4ZFslEGPAzIPthA8NIGGhfGXZ6IeD++MtLlaJwHHbaENcr9uIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ar1KBIT1pjsIyGaL3NOr2lbhPIsGiKDyiCcQ3w/hlQs=;
	b=TwnUb2tQHwkqwZQG+hyMKxDq35qmxSqsXHJIj/hLYD7fZcs82qrRnN9eUvIEohZ/cqjY
	 A8orF7BWm2VfYM5j6LdVyevD5vAZiVsRQ2d/JmrMyYwy3td4SbsAICvkEVPXBhMj765Zf
	 B81uAlZ9kBQh35tgqNRbf0B8zz2075TrEKJD0W2TF0vV+fA0PIW62uFZsie62GvreHHS7
	 9PPyUnqroqHv2TL8nxMz5mXrrdP91V12RTBFr3GroModzxvAHVTzwQESXalpQoMLyH2GW
	 g8F4cGlKgVTKJ6xxTRPq0RyazPwfaANxBRmxukFKWipXekYanQKDBMV0ZzOGicRD+tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Edso3SOG;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5506606A32E
	for <linux-xfs@vger.kernel.org>; Fri, 18 Dec 2026 10:24:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5506606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Edso3SOG
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so409758a91.1
        for <linux-xfs@vger.kernel.org>; Fri, 18 Dec 2026 02:24:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797589455; x=1798194255; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ar1KBIT1pjsIyGaL3NOr2lbhPIsGiKDyiCcQ3w/hlQs=;
        b=Edso3SOGbOhVBubsVnyDT7UG7jd7gi0dE8YPlWOT2Wmd3hIMsKx0TGS1Mt4ZX77VTk
         3Vd7d6Ivsqp1+6Z1UUrkaibVTQZRTzx0N7lsbQYB6hsELmpg7NjXuFj8wJ60tsqPiRPw
         s5AOZ9KsU4Cpe/PdN4vLv6J0kXsnxi/AmZZKefZw9q4xgqDo2z7LXC2iYVPn8iMR9OaQ
         DdPXljR1+BuUTZ4OrFAsWPsO0RoXpnfPO0r2KnYd4r5oK8VRbFdfN647JHn3AflfHt//
         P0qqQa2fvVGAosn2mE4SXIL1GBXtD5FubRjBDXVu0iavyS0L/ij2eL/80FiXiOtjzr7f
         cI4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589455; x=1798194255;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ar1KBIT1pjsIyGaL3NOr2lbhPIsGiKDyiCcQ3w/hlQs=;
        b=Mropljf6GsoOouuTcANQ5ZlttL9TG43pT6qPFnHiuC9ypvHzehLYEPZIbI5+8dzpq7
         MZXmcOrv1saVgOtsJgyJVpkqP2eaC6wVHTf4fmtDO1YDVLg4kWNHrymhjG4+qn7EdACK
         4UnZG2CSz6mUTsVS99vzQnoFbxImE9HFbUB4YQABcwd1vx7CYVY6f7UoyRIwKEzXJ60z
         iQnvHa2H3gQHKY9IWT1xPslcIK95y5ypg3Vf5rzNUY2M6h9ejaYuokCCx6Y5QgGuhEEh
         0vi6QA1hUJ85g28WzBKyMza85eQtbMF3OTkcDRxU4jir/KI3mIpAsi2FA/8BGtKBsmMP
         kdMQ==
X-Forwarded-Encrypted: i=1; AL+hErHzbaRLCdDvo67V2uPOn2PN6/I9ujMyhqpUnfCGb7mO46EbiVTurkxXM2bbH+y17U8gqVOmH4wKoZI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQWVA6IGnOMHcz9cKTPG5SPmVFn8pAEA/k2e9oocQ7pBug/Kc3
	1p/FTg6IECpigIvKV/U36L3qw2zJqkBXN3XBilgZ2NdoAnSYZWf1eQsPiQk3DEQ+jbk=
X-Gm-Gg: AZFdTZdBd6Qy7mK/98ljBl+A7vVSKaRmuwa0zPu0aRyD4uDUdy6FnlNTuWOcYRNvwzP
	X5rvIgzBHCuIUmCemdVNnuBBHKeYJiRmHVuWqkd3T1SG+MJh4SfmDlCNM8gjrs5o2DIf1j80ijK
	HLNb/nUHm7T7tz7QnWvZzqV8LbgOvOcRoyAK3NM+x2PMoyPljvBUBSG3HmgglgypbGMuOJqpwUE
	IU5Pc/O+cAAQNH+x8wwgWYmihTQwctuqSdH+wNEZj563ZqpjNZiw/tBkoI9GoJf6PAl1Nx03DpZ
	0Xyas2iYe8BDpn7vBrI1nP4DvtbuCsGa6FzzckKoQm172w2RP2pwypAjA4sTwxYAOEwi7RRvne3
	NY/FzGUJkWz/siEltwmeThRA8gbiP555AJLE+5GqemLwXwCCdlUgKKv4aWlsRn0IzfkKd5UXf+3
	L/+aRLGvnYXgmDSWZQZXBQ5aNbH62GA4To7ZdUhHUH3M3P+yiltiP/1BIh8RYfJNrmdOMH/2spw
	BCLGc7ybFu0LDeSTORjiPOa520vhq68Ea9CmY7Rl3ac4YyORX8LIfGz+4f6QJeLQllz0KQNoFwb
	HwFS+faFkU7K0aJNYN+c27fYk26P21fF02pcI/wx6iOaq50d096xifg=
X-Received: by 2002:a17:90b:3ec6:b0:3a0:d7f2:5a58 with SMTP id 98e67ed59e1d1-3b96fac3cb8mr2720229a91.3.1797589454977;
        Fri, 18 Dec 2026 02:24:14 -0800 (PST)
Received: from localhost ([116.132.239.31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5339e13e1sm56502305ad.25.2026.12.18.02.24.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:24:14 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	adilger.kernel@dilger.ca,
	jack@suse.cz,
	yi.zhang@huawei.com,
	brauner@kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-xfs@vger.kernel.org
Subject: [PATCH 3/3] ext4: clear dirty folios in ext4_iomap_writepages() on shutdown
Date: Fri, 18 Dec 2026 18:23:53 +0800
Message-Id: <20261218102353.2641547-4-sunjunchao@bytedance.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261218102353.2641547-1-sunjunchao@bytedance.com>
References: <20261218102353.2641547-1-sunjunchao@bytedance.com>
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

Like ext4_writepages(), ext4_iomap_writepages() currently returns -EIO
immediately on EXT4_FLAGS_SHUTDOWN without clearing pre-existing dirty
folios, bypassing iomap's standard writeback-failure cleanup.

On forced shutdown, only return early when the mapping has no dirty
folios, letting iomap_writepages() run its standard error path to
discard dirty state and delayed allocations (matching XFS).
EXT4_FLAGS_EMERGENCY_RO continues to return early without discarding
dirty folios.

Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
---
 fs/ext4/inode.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index c1928102a492..0aa78edb3e37 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -4648,9 +4648,18 @@ static int ext4_iomap_writepages(struct address_space *mapping,
 		.ops = &ext4_writeback_ops,
 	};
 
+	/*
+	 * On forced shutdown, reads already return -EIO so dirty folios cannot
+	 * be read out for backup; let iomap_writepages() discard them so they
+	 * can be reclaimed. Under EMERGENCY_RO, keep them pinned for recovery.
+	 */
 	ret = ext4_emergency_state(sb);
-	if (unlikely(ret))
-		return ret;
+	if (unlikely(ret)) {
+		if (!ext4_forced_shutdown(sb) ||
+		    !mapping->nrpages ||
+		    !mapping_tagged(mapping, PAGECACHE_TAG_DIRTY))
+			return ret;
+	}
 
 	/*
 	 * Submit the pending zeroed EOF block range if the entire
@@ -4665,11 +4674,13 @@ static int ext4_iomap_writepages(struct address_space *mapping,
 	 */
 	if (!ext4_inode_buffered_iomap(inode)) {
 		ext4_writepages_up_read(sb, alloc_ctx);
-		return 0;
+		return ret;
 	}
 
 	trace_ext4_writepages(inode, wbc);
 	ret = iomap_writepages(&wpc);
+	if (!ret)
+		ret = ext4_emergency_state(sb);
 	trace_ext4_writepages_result(inode, wbc, ret, nr - wbc->nr_to_write);
 	ext4_writepages_up_read(sb, alloc_ctx);
 
-- 
2.39.5

