Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951214;
	b=RU+Ki2q9sluH7IT4aUXmqxdO8o0BKpIU2livq3tRv7igGP5L9JH9MaHJklr1y3aQkWaz
	 MG4bJncIhQTR1RQOI933PgWiM342hk6Y2W9gotT9ilPltUrs2ZOT4jSWiZKg6tX3yR4IA
	 WWX2yw7/dxt00YhQQS4GZpJGegT7/F7ZqN6y2LYuXD9LYtlhAuPc/105sL4BOQenDQCs5
	 YARCiEF0H6t5vaGIg0xC6GLwaxxwxKc5ck/Pc4E+EIXBCaBNCC/FCSd0tt8XInZymSssR
	 23gUzUzceM2PdpyjzmCzqYuZitG6eNhGwNtPWK47s9zSs/vq1eRBLbyfJdx5nY7+/5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/8fy+RZzhCRcpbZuuXkAcdOrzJAPKdita2ybi7qnXXk=;
	b=hX+ADtNb9MXwYro5nEesU2k2GA3nekOXNXW6XoLSa97/YPrRGeVfno2PpNL4Y94jR6u8
	 u5L31i0HObVhkKSWv41h65P6yGmSKhs5mgnUZb+fT01I2w4w4PkYjLykvrDIeQ3TASxrL
	 +jEjS3bR7X+hLPOS20756jVjesDbNEUcPcOXVrR7es6ZFbNzXdv5OerDvCd9I7MEoIvQY
	 BMBI0EYQ8joImTdbG6/3iCTfokEwEXsXCullSFcqWwq53ILJbHoOc6DIxrgCFNbMu6Ek1
	 fa3bRXNgSfCMbhYB7ANG8XngwrLiVlA8x4HqNTn0PcyrAemH2Rtygb3UC4syh0PSAXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hRYfkX5y;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A839606A6AF
	for <linux-xfs@vger.kernel.org>; Fri, 11 Dec 2026 01:06:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A839606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hRYfkX5y
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b3402105b9so3149767b3.0
        for <linux-xfs@vger.kernel.org>; Thu, 10 Dec 2026 17:06:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796951213; x=1797556013; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/8fy+RZzhCRcpbZuuXkAcdOrzJAPKdita2ybi7qnXXk=;
        b=hRYfkX5yRIrqraniP49UL0F31AynMXU0CHWryavNofsXHk4Nc9WwYMywMmPbB7FSxF
         k5pYWzAgYW8MS/+h3R8AyrVgrXb6Rbg9GzQkUKGIvbyzgtSgmYR1wJ5K7dqGWM5Ic+vx
         I6IIiWWLqkPa5BzbIduh3iQsoW/kzvxE9uy7Y03lauOcNrPbN/z6Ti9uulBf9E4GsvhB
         Ke7gFJMmsNrkrcwLxJuz6prhsq894cSsjmY+eBNE4nvDM354m91dc12Bzi4VnXfhYjP0
         RBqKNgNNAYdK/d+MhPwtuv6aEzc68FYgIEWThIzVqq61J5BfFgi2RTmHdumYQudRuDYc
         lLiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951213; x=1797556013;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/8fy+RZzhCRcpbZuuXkAcdOrzJAPKdita2ybi7qnXXk=;
        b=kLkQr0KkQZlHy4hzk1ezv/kCCtdpJMPX/Fo5z3jmfTdWu99n3C3hBkgVXCpsTlz853
         bC10lwua9lyojOOf7+UkqN5H6KYelb362KB4wOy4GL4BWSOV/aMvEU5i+GjqLQReugka
         Viy46S8qKmyAcRejvOrPheYt8+4jca2NcgJKpoyfjXaW5zjI73kos6YlL2jz1q2lExyg
         uFCVBKlXfE6y2gUNEpJ/St63Xy8RnN5UPXSuQ4LJjqrxGYvrEATc9aDuI/Kzmd9tcjtR
         8DdPJkRjPZ0quruFq5sWXdXDgkddJ5/IIfwQy0nkOISyIeI5G2rhi6YhI+c4n3pasIHL
         ktvQ==
X-Forwarded-Encrypted: i=1; AL+hErHTx2KbeonICmgnFESawHFFfyzIg4mL4OrDUsBaD7y8ltY7Dx7PXAqmnStkGvEB/fc4yD+BCX5HmAQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+YGFZHqD8A1vabYyRTux8hqz3rFbe4jP0uc2X89BUyM3kboRwb
	GbWw2CsHUv76nBM9sU7Mwidb/UNqhXRKJ2vISilsdJWVzKEWT79XaM9oCT9UZe5M7pE=
X-Gm-Gg: AZFdTZcZnpXLnTtS8WDZupsqVpiwI8qclhO8gtaOUiKNbJvA7o7/m95S/rCMv2AOgfO
	tTO1IW4fUjekmaxQ9j2rHU2ZQcOVEfNi/L4Lz3G4HFUekNj7prf2cuma4Q8hwWOOcgx4yV7AZZO
	f5AuaYyrXmVgD8TZpWcJW30aoZYQNAoB9pWnhYhHFa8Q+luKmN9/QeZ49olQmVLYeXROUAVfp8l
	CtZvemgJR4nfM2+a4bOrQaAIBqf4AFSOLPRFR7SeTgroPQ7C6Ox/nGYdQLD7n53yzmjkghz0UbA
	jEjwsdut64z6wjfuVFmTWl3dJn/VQXtrIqPji3X7LVhnkZhcPJt0J5A6KqpLHmG93XUHU4qBFtE
	9ojpSEcPTR9SVJg7h2+T335W/lyg11HxHAvBOVGQps78m0yDe8wVs+Dy/nbsNbgQDR2HN8Y4//1
	UPWH2aOy0zfochcp7SjsI+RAsHODP5uWGzAhznlADxge7x016lem8l5Y0XfplZgMYYJ9EIrxiaz
	/RdYf1vaSpSoqowgqvQ/cBkKuTwxJTaJI1QB1eGNYr8oEzgrcp6kEh/o9ZmTZ2CMjtYNjNbEGzW
	TjO2XxKGJEMPpItZZoa5CdGL8dlLGxABERKpjO1YfiBXcKAVN1CJVQc3J0Gxvr07bXuuCpfXqME
	TUMURy4QqGsomIjpQaR1KmgabkU+dkI4452OjB6t02y1R+nHkG3T3qG4CHerGqe9zsxAeFBH/sP
	iqub3EkGjpz+kp6a+k
X-Received: by 2002:a05:690c:6610:b0:8b5:bc5c:4f8f with SMTP id 00721157ae682-8b75eb08f76mr4534887b3.48.1796951213182;
        Thu, 10 Dec 2026 17:06:53 -0800 (PST)
Received: from system76-laptop.attlocal.net ([2600:1700:6476:1430:83bb:3d9c:7968:6970])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ec101cesm3744427b3.40.2026.12.10.17.06.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:06:52 -0800 (PST)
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
Subject: [PATCH v6 05/11] hfsplus: return -EIO from hfsplus_map_extent() if no extent covers the block
Date: Thu, 10 Dec 2026 17:06:27 -0800
Message-ID: <20261211010633.502503-6-slava@dubeyko.com>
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

hfsplus_ext_find_block() walks one 8-entry extent record and returns
the number of contiguous allocation blocks starting at the requested
offset. If the offset lies beyond all entries of the record, it sets
*dblock to 0 and returns 0. hfsplus_map_extent() ignores this and
returns success, so the caller gets allocation block 0 as the mapping.

This can only happen on a corrupted volume, for example when the
extents overflow b-tree lacks a record for a range that is below
alloc_blocks, or when the found record does not cover the requested
block. THe hfsplus_get_block() then maps the file block to allocation
block 0, which holds the boot blocks and the volume header. A read
returns that metadata as file data, and writeback of a dirty page
of such a file overwrites the volume header.

Return -EIO from hfsplus_map_extent() when hfsplus_ext_find_block()
finds no extent, for both the fork's first extents and the cached
extent record. The iomap conversion later in this series relies on
this too: __hfsplus_iomap_begin() derives the mapping length from
max_blocks, and a zero max_blocks would produce an invalid zero-length
mapping instead of an error.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
cc: Yangtao Li <frank.li@vivo.com>
cc: linux-fsdevel@vger.kernel.org
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Viacheslav Dubeyko <slava@dubeyko.com>
---
 fs/hfsplus/extents.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/hfsplus/extents.c b/fs/hfsplus/extents.c
index 7410704b9fe3..f2e2a2dfbc31 100644
--- a/fs/hfsplus/extents.c
+++ b/fs/hfsplus/extents.c
@@ -67,7 +67,7 @@ static u32 hfsplus_ext_find_block(struct hfsplus_extent *ext, u32 off,
 		}
 		off -= count;
 	}
-	/* panic? */
+	/* 'off' lies beyond this extent record; callers treat 0 as an error */
 	*dblock = 0;
 	return 0;
 }
@@ -375,6 +375,8 @@ int hfsplus_map_extent(struct inode *inode, u32 ablock, int create,
 		*max_blocks = hfsplus_ext_find_block(hip->first_extents,
 						     ablock,
 						     dblock);
+		if (!*max_blocks)
+			return -EIO;
 		return 0;
 	}
 
@@ -415,6 +417,9 @@ int hfsplus_map_extent(struct inode *inode, u32 ablock, int create,
 	if (was_dirty)
 		mark_inode_dirty(inode);
 
+	if (!*max_blocks)
+		return -EIO;
+
 	return 0;
 }
 
-- 
2.53.0

