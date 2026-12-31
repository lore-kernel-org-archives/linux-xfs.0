Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703461;
	b=bybkAnFgDZ0j/bSAmmdKXQR9LBinFKFVW8LWVWmEyZo8XaBkOivGVAin2G1IOFxO87T+
	 eTtHEhO3jCYMtmJ/Ti5yIReu4rB98o1+e4Yd0vu2INMERxt7dXI9zKfIvYrI1yGr6EiRG
	 hrlpKfyiPxDdu0l8P2qseEjZY4ZUE1dagWKX0Pnw63sZIx5V5VbpId8iO/jNyGLTGghBA
	 HKWSQkAcOvCitUL2ZA7W0zrdS3vDaOiq9zQyb0dPGD/BkL853Cb/tFV6ZpmMAtBHfEtrC
	 BZ+MhXLuUX+GG4SgLW7ckM9Nyb2XzXvvoJNGcf2LNqehXKs15M5FnWsEXK612v7HCyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ItnnoYwGGQ02R4oKxTac6bG2zH1Xi4Ju1uUSEj4x2tA=;
	b=wYtF2gtpfoY9b0vzIeEbXjxo24nJcJ/vWE8kl7HDX0kj7FEZdooxm8UYg0+PcHEVAWAC
	 bV6ct60hJdJaLRDKqW45DggEFalgBnGvvf8C2DL3d/BrGEDEC7uWlfnWe68+35NuWQ4NF
	 eSYC1HRn6hDvFHmf9o+VrNbpkAj5XZCS+miGa4+SEBKHm81WgzekrDyMgoX126mD8hgKn
	 x9jSjYpB5a3ztxMewhH7HDbhHfr3odst5JvCt1fq8kph62fV2DNdSGV9sZdfZVchjA/0T
	 DMyQmr6zc9GyybYMyDyDA9K20nNA/c5H39EsCIX4StMtV1EaOriVarKronT3xv8T8YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=openai.com;
	spf=pass smtp.mailfrom=openai.com;
	dkim=pass header.d=openai.com header.i=@openai.com header.a=rsa-sha256 header.s=google header.b="BKT/4ed0";
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D493606A31F
	for <linux-xfs@vger.kernel.org>; Thu, 31 Dec 2026 07:51:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D493606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=openai.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=openai.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=openai.com header.i=@openai.com header.a=rsa-sha256 header.s=google header.b=BKT/4ed0
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-952e8420bdbso817051685a.2
        for <linux-xfs@vger.kernel.org>; Wed, 30 Dec 2026 23:51:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=openai.com; s=google; t=1798703460; x=1799308260; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ItnnoYwGGQ02R4oKxTac6bG2zH1Xi4Ju1uUSEj4x2tA=;
        b=BKT/4ed0ReoNIC6kU7c45AsFkUlCGbJ9an4XgWVQyWYCYuMGnf8SgBNAo3zW3S4uzX
         lg9In+EWc9rqkN6kO3SGraw7y7oOOj0b4Xg0IFD6dFPd+PSTsluDxydcG5Ekvw5s0ced
         KjHUcv/5QxX67EUKjzUcRBufucFgwO2bBqLrg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798703460; x=1799308260;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ItnnoYwGGQ02R4oKxTac6bG2zH1Xi4Ju1uUSEj4x2tA=;
        b=ih9CfRzm0kmFXEzTbrZxZOnKsTuHQxBQVTe9pHqR0nVI6Mlh25TARuzRf3YrUOsYnB
         FKzQ9Pa482a+pUh83rJBtGr04sOwFoz3rEs7jdiloInSkZEw/70QDVAAinh3GMNultbi
         yFYOopsCiUKrXSWv2U+MzqDei3sO61K2gKNEv+GHdHjHBgGkKaf+EZxQpseEVc8rHp8h
         7jN+dWxMVM3b+H0WE9GS8/F3VpuBbwKQbCidHO7ODq94ikyh7ToIdCqsX0xfNZdfufDa
         C8VPRisQJsfUoxhQTgMcRBVr/Z6cYtSM5k6w6KAAXgh3//rd4UlVSci9V8+cUKYDA4Xj
         Risw==
X-Gm-Message-State: AB4q+uHSqu5i2wud4KbcS+ukqy0ym6uBQ12K6/Ixxk3br+QpoUMOVxVU
	MDGHF6TregbXpdlIFOTEQ/mL/fj5HuNPPLcjjh520CDsuQOnFwnZWL5G8UBElz3uzcI=
X-Gm-Gg: AZFdTZc0NQA4ojwxkBds8FMdIqUt89wTiNruTWrkdD526kkmMF5yrTazntodmOpi2dJ
	Xvm/5krzET29kW8Qt2PnGqiSjqVcsucdChAA3pWyK6DuwkU86aJRxT7IsFJzfF333hzNDyvlE1P
	Nv0tVEAsVQkqzW7akfs01FxS1e2sY+Y/rfRh5QvCy1+443Sxh0c6zKvPGM37gkq/QbaGe4eCna1
	rzSmwwzXsxJQD4y809AtSEIy/ONtFJrF9hXMUo17Be5n3Xrzcdmdr/tL2hcZYzhjnUtfBraOgHS
	LbcOZ6IERxYV7EQvTdzMsqMrpdRGpE9ixCXLo735V5tKf8MPANtKX3bnYYl/lSOuHwqNUexWIcu
	WY2WxVrI0fhryd/dlrd8BfNtETlaqCu+LhU5lxqC4wZFzpqidZ8jerfDYc5I4BBdjj3NSk5XG62
	5CZ1CZnfT0sAcLd5fwA+/Y8S3CGScdVrOb3qvmk1XRjW/2RlniXVHLKOz7Kw2qX3dxRycGIAvjf
	M0aQAb4w07IVhsZwJxMFbNOmU2QdwcmWJ2mw8Hw/J+2aU0tu39+K7Nj1e+ALQRCl2RLEXvxi36O
	LK6rnAByD4vi91OTxG5OCJSoy55A/9Zi8L6Tb7tI6sm0fj0BYNvBXGFrlplYVUz2rVksP+XJsJj
	RZ3g0fegXfAijD2xwZF/MpCV5lr6poqCbOsXyWTQth/8f1Yy+GjRhLwp9OHND9hzRPGHrrnfDaA
	IHscllwVQ=
X-Received: by 2002:a05:620a:1a1c:b0:94c:94f1:8425 with SMTP id af79cd13be357-9562c9bdbb7mr5436805585a.55.1798703460018;
        Wed, 30 Dec 2026 23:51:00 -0800 (PST)
Received: from com-75606.corp.openai.org (vpn-eastus-01.tradc-corp.com. [172.190.114.39])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc350e64sm2793385385a.5.2026.12.30.23.50.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 23:50:59 -0800 (PST)
From: Kyle Zeng <kylebot@openai.com>
To: Carlos Maiolino <cem@kernel.org>
Cc: linux-xfs@vger.kernel.org,
	Fedor Korotkov <fkorotkov@openai.com>,
	Anthony Vardaro <me@anthonyvardaro.com>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Kyle Zeng <kylebot@openai.com>
Subject: [PATCH] xfs: revalidate COW mappings before writing back the next folio
Date: Wed, 30 Dec 2026 22:50:56 -0900
Message-ID: <20261231075056.70167-1-kylebot@openai.com>
X-Mailer: git-send-email 2.55.0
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

From: Fedor Korotkov <fkorotkov@openai.com>
Date: Sun, 20 Dec 2026 10:14:50 +0000

Writeback reuses a cached COW mapping if it covers the next dirty
folio. An ioend can complete and move the extent to the data fork
between folios. A subsequent remap can free those blocks. If another
file acquires them, writeback can submit the first file's data to the
second file's blocks.

Look up the current COW mapping after locking the folio being written.
This can revisit the allocation path for an already allocated extent.
The safety check is independent of sequence counter wrap. Leave the
non-COW mapping checks unchanged.

Fixes: ef4736678fc3 ("xfs: allocate delayed extents in CoW fork")
Cc: stable@vger.kernel.org
Reported-by: Anthony Vardaro (Anthropic) <me@anthonyvardaro.com>
Closes: https://lore.kernel.org/r/20260820-b4-xfs-cow-wb-revalidate-v1-1-8a19080799ea@anthonyvardaro.com
Reported-by: Fedor Korotkov <fkorotkov@openai.com>
Signed-off-by: Fedor Korotkov <fkorotkov@openai.com>
Signed-off-by: Kyle Zeng <kylebot@openai.com>
---
 fs/xfs/xfs_aops.c | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/fs/xfs/xfs_aops.c b/fs/xfs/xfs_aops.c
index 51293b6f331f..50c4e669bb33 100644
--- a/fs/xfs/xfs_aops.c
+++ b/fs/xfs/xfs_aops.c
@@ -304,12 +304,12 @@ xfs_imap_valid(
 	    offset >= wpc->iomap.offset + wpc->iomap.length)
 		return false;
 	/*
-	 * If this is a COW mapping, it is sufficient to check that the mapping
-	 * covers the offset. Be careful to check this first because the caller
-	 * can revalidate a COW mapping without updating the data seqno.
+	 * A previous ioend can move this extent out of the COW fork.  If
+	 * those blocks have since been freed, the cached address can belong
+	 * to another file.  Revalidate after locking each folio.
 	 */
 	if (wpc->iomap.flags & IOMAP_F_SHARED)
-		return true;
+		return false;
 
 	/*
 	 * This is not a COW mapping. Check the sequence number of the data fork
@@ -359,9 +359,7 @@ xfs_map_blocks(
 	/*
 	 * COW fork blocks can overlap data fork blocks even if the blocks
 	 * aren't shared.  COW I/O always takes precedent, so we must always
-	 * check for overlap on reflink inodes unless the mapping is already a
-	 * COW one, or the COW fork hasn't changed from the last time we looked
-	 * at it.
+	 * check for overlap unless the COW fork hasn't changed.
 	 *
 	 * It's safe to check the COW fork if_seq here without the ILOCK because
 	 * we've indirectly protected against concurrent updates: writeback has
