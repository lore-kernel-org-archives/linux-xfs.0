Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951223;
	b=iRVp/tza1bMVlWZVfwMRyFRPFQ9inY0SWITRUBm4Ixlo5dXplaU4fp7McVXj1ZvXnMAF
	 Wj74KgX8ZvM42tJSY7bMcii4cPGRsUKbfXQ6k8lwBDtjFKovT37/vqxIhlRmp4ocytcPF
	 k/hkIGz69qXbQN1hnLLUOXfpzkyzqQZGHsNdQJqUlWl7PqJUEbKUiD7N+XAM3e8CuSxv/
	 0IfdCY6Sm36LHnc+xs6jAvV+gjH5Bophb4TXWdnFbGEpCQxG6Kf9HVBT/lYPkP2IsVf9N
	 +4DT8kROchVXEtvl5su/ZQpl13r5w1ZsCcN6zQScNjC3M6usS4BGMp62Va9PTN9kJFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FK2sruVdto8ESnPoAZs7Ilw+nw2gTYbX+SWE4MUcQhs=;
	b=f1IW+l3DhHTUhZ82/F6/oGxqxZnnpfEHzd7kOmGXqVx0y9BNw27/CuKPgNZA2+4YYfvU
	 PE7pb7XeFigX9n8yLe65DrM84quJmxDdQykzxMfHjDgaxf84e2hjtAwYAsnyLAb7jhMEr
	 I2p7FAL4EDG/Zny+3qEz25XH9xhVVSeGOaFRbpfNdFvkkcCaMz/3LG0XQ5XJeX6SymYqh
	 coDvLIH/lMbnOCLlC7/WBlxQFAoYY/gDonN+r0EnbSQBInmIfys6tFJI0Muql+06O2+tv
	 drm1y2cGIOUqf5D+9rhiTrL7G7SKeYFn2CHnLAulmTb+M4F1yxbZxQ7IK16AJLKEAtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=C9ls7tfP;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B000560A261D
	for <linux-xfs@vger.kernel.org>; Fri, 11 Dec 2026 01:07:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B000560A261D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=C9ls7tfP
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b315dd057bso2343867b3.1
        for <linux-xfs@vger.kernel.org>; Thu, 10 Dec 2026 17:07:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796951222; x=1797556022; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FK2sruVdto8ESnPoAZs7Ilw+nw2gTYbX+SWE4MUcQhs=;
        b=C9ls7tfPZeuIiJlji/rDm3+d0CHMaYtDlyNyoE1iG7Dz9m1Iu3WlaM98BYj72zi6Ei
         VZRNyHuKx2eZee3l/qjTRZhk/8EUkhwoQiYkwrSjMMUt3j/MRGybChda3S3pA0bmP0lT
         t90oO532Dj8XOlohmkmnCSCYnFdhzrbipbfNIvafpnrzFcwjTTzuR7VFGtsFMGLmO2/J
         pIhiF0cdqsr+ZWJzUvDuIdkFs4hYV/ylrlI6joKj1vU6FwkF8MIAOLm+wUyYyaTWsjlx
         /rlApOOgXmUOYsQkQ9igTKWWU8M9B5FrfWlJFma3Ln6KYMSIPEDqzUFEbwGKzuBwdx8S
         H5SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951222; x=1797556022;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FK2sruVdto8ESnPoAZs7Ilw+nw2gTYbX+SWE4MUcQhs=;
        b=JqyiE/FMvMc08Hlp72xlsh8dh/Bm5ZuWUCIXHTNvHtJdNKU+/RV91kb2EiQwFSbvxh
         V1amFJ6KwH3zMMR1mIzGOqO3xSQWsmHhUF4T56/pU7aymn8RwLn8R+tH4RfBFy/MF4D1
         YFqbRPPp73xWsDW0CDKGtvmrZUtVowQlhiykMWddFAbDd/MFCZHUk8WKAjAb6yum1tui
         GRX8567WxlEPwaWwC8oYDbYg5wSBRXqYgIDdtP24/XpWzdAxi6UkuYI6lVlbzB0/AF/G
         HThGNrjmDugfSxFF/U8hQ47GeiEBhRdZ72++ex1XcmwvYLZbm572I9cbG5sCcnhATXc3
         Mw4w==
X-Forwarded-Encrypted: i=1; AL+hErGbGHxuWUjD9GBtF4Pvi8vi5KG00UuA/0EE0LRv4gRJ9Xgx4VD0nH+bG0u8ayxkZVscxZv0quy5dSA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9uSDXDMSjKC+joQNj7R7gMf2c7ivgR6ZsXvXUuFzYqmlerLs3t
	ARaabN0j8bO9+altSwam552dSU0IHVz156deNFwd1XIWBKBGYcld9tcNZhz4HudxS5E=
X-Gm-Gg: AZFdTZcX78sy0s8x24GQhMzDB9nn1CAjg+3w5K00/99GGZ8BUH8H948iOYS0qA4CrnS
	U0CotaJZTp7JRWEirBK24FMtiz8AhBlwTLbkTQRplC28hf6ecj5Q2bgAyY315/GqHkJcx6IpBCc
	+/giaHkVqbLCrGVN+xUKFX1Dsup0ALKPudJ/v16Bz4TAtFgvlOzalZPQrDjoGMBRfXUom8vurgt
	JvKzuPAa1mQ4/bi6UW85aNmzmY1Q+cAne1oKdrVrOjDIZAQbAiH+dHNETSQfGUvQfXAVCABxwGO
	MYL2K2WEgW0GwtAQuUvqUkCXbsp2wYaP7krOI3Z039ai28D4qH1morhs2flBHiDzJw85G2ODH2k
	ujSCjMpSqlkRd4UBHTfxdeplII8X9+MnM52GbgajKiHcKVegAbeZTK0GColT3TI6W2n3nhxFXHS
	pl2Y4UH/D6G7zKQjm/Uil/G4X6IBIB7mB9NbEuZEEPg3cvM24C9luhAxpkAHqpAIJ/aV4T8Rwzf
	KMvH5AP86HeJ+t2tA4RYF0FFOunQysJ7GP6iivwtpeqBuzsv2et+ixessxWNYq479PE69AZZ8nt
	KR75f/wsjmJ/iAjAKGs+bTcV54un3L4uUkBVirOdFqnbQ7cXn2zIYWsafTc8o/nCUM3JB17gAnU
	uoMK3YOLoCjzx0w4kytd4ZKY9bSYkW0OmC68LWSnYobXU6iEFA37e5METt45oJTG1n7zfN9Q=
X-Received: by 2002:a05:690c:6e90:b0:8b3:73ae:f479 with SMTP id 00721157ae682-8b75eb581e1mr5837877b3.68.1796951221574;
        Thu, 10 Dec 2026 17:07:01 -0800 (PST)
Received: from system76-laptop.attlocal.net ([2600:1700:6476:1430:83bb:3d9c:7968:6970])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ec101cesm3744427b3.40.2026.12.10.17.07.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:07:00 -0800 (PST)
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
Subject: [PATCH v6 10/11] hfs: return -EIO from hfs_map_extent() if no extent covers the block
Date: Thu, 10 Dec 2026 17:06:32 -0800
Message-ID: <20261211010633.502503-11-slava@dubeyko.com>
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

hfs_ext_find_block() walks one 3-entry extent record and returns
the number of contiguous allocation blocks starting at the requested
offset. If the offset lies beyond all entries of the record, it sets
*dblock to 0 and returns 0. hfs_map_extent() ignores this and
returns success, so the caller gets allocation block 0 as the mapping.

This can only happen on a corrupted volume, for example when the
extents overflow b-tree lacks a record for a range that is below
alloc_blocks, or when the found record does not cover the requested
block. hfs_get_block() then maps the file block to the first
allocation block of the volume. A read returns that data as file
data, and writeback of a dirty page of such a file overwrites it.

Return -EIO from hfs_map_extent() when hfs_ext_find_block() finds
no extent, for both the fork's first extents and the cached extent
record. The iomap conversion later in this series relies on this
too: __hfs_iomap_begin() derives the mapping length from max_blocks,
and a zero max_blocks would produce an invalid zero-length mapping
instead of an error.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
cc: Yangtao Li <frank.li@vivo.com>
cc: linux-fsdevel@vger.kernel.org
Signed-off-by: Viacheslav Dubeyko <slava@dubeyko.com>
---
 fs/hfs/extent.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/hfs/extent.c b/fs/hfs/extent.c
index 6d8b9ac9a279..be99f4e27fde 100644
--- a/fs/hfs/extent.c
+++ b/fs/hfs/extent.c
@@ -86,7 +86,7 @@ u16 hfs_ext_find_block(struct hfs_extent *ext, u16 off, u16 *dblock)
 		}
 		off -= count;
 	}
-	/* panic? */
+	/* 'off' lies beyond this extent record; callers treat 0 as an error */
 	*dblock = 0;
 	return 0;
 }
@@ -378,6 +378,8 @@ int hfs_map_extent(struct inode *inode, u16 ablock, int create,
 	if (ablock < hip->first_blocks) {
 		*max_blocks = hfs_ext_find_block(hip->first_extents, ablock,
 						 dblock);
+		if (!*max_blocks)
+			return -EIO;
 		return 0;
 	}
 
@@ -392,6 +394,9 @@ int hfs_map_extent(struct inode *inode, u16 ablock, int create,
 					 dblock);
 	mutex_unlock(&hip->extents_lock);
 
+	if (!*max_blocks)
+		return -EIO;
+
 	return 0;
 }
 
-- 
2.53.0

