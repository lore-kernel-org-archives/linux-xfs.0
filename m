Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796090350;
	b=nrWJNmgqCTBXpqCgnUzvzlZctatVnolLBEgMwedn4jwplf79T2Labf4cssXPqfDgqDZB
	 LgVzlu82xhHHEgIdoAvClAPnvEDX3+rTm2OQfPRxmEBqV6lr1ykdrEx7ZVTFSCyKKmqvB
	 CoFE9Da0/f1TEVb7ZaudZFSCK98Yd6740hR5SAOSgjwOVQ6tMD+pO0ZpEGQF/Xc4HNCSX
	 OQ7R/vpmsDuOigVxaLVdAkFhZU1g9SoXXX/grBJvWKBdq5e7JU6VwiMV98kp/fsJoHHcN
	 FetzkqKjG5DizUYFqf6ffvbH5a6M1ZyN5QppMHhhjCm1j+IL9n6SQdb4im1ADRTO3gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=eK2oWrdxGzVG5mxn7boiLYhCdAOFHnA+BJUeyOm4aQw=;
	b=kiN6W1uc3tAWdfZV+/Pqre8o0hiPmpLONFmXbT9QBN7URc2TkNwOklxXaM0ViPepTPOC
	 dIv/xT5wQCeEz6czjL0ndfKk4mbktUHR5jl9lXdrroLAW7hzc/YsGgqPutUwSSovzEFHY
	 U4hvlt2MoIJgXORYhp/w7fuyZlPgCpBavPA1Gfj8G6unr/N322mHPajq3vu4syJwD+Vt1
	 y+uOighS7AYfd//E7avsupvH34P7Lb7OUF2hcZeATG0jUyrKMm6P2c+RJod9EOmvEbutY
	 eUol4nVAdGCgH9wdky9D13pHSZ92d8IPGxaYQcE/5HSYREi7MYuvUDu/4MPWLDcV9OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NXs72Zvx;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D4A9606A31A
	for <linux-xfs@vger.kernel.org>; Tue,  1 Dec 2026 01:59:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D4A9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NXs72Zvx
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b509dc9d79so1010222a91.1
        for <linux-xfs@vger.kernel.org>; Mon, 30 Nov 2026 17:59:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090349; x=1796695149; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eK2oWrdxGzVG5mxn7boiLYhCdAOFHnA+BJUeyOm4aQw=;
        b=NXs72ZvxLnjr1pdlQfSP0qYPX+Kb0iuq+OQAmW7uZpAqcfMf3dobp1WdvZiwRQjTna
         uCPjbkOagq7TtGDrSLrNQv3atTX1XEphGMtwCgxp/r5oHCutzNlHtRqWVAdTG1kCtbOB
         UHAnKPAXyCzlaFMa26I8TYmRELDzKKOdXGuBle3bP4DUSc969U0idPWw5kUyiuv5YNJy
         xayXD5G6JGvjk92neq1sOGgBUZmo7KKeyzNp5X+4UTWl+cs3973PZZqELVGbZx24FNAo
         RO7AgC/eC9JdWDxM4BsblFFXC+c75nAqpi8W4X2BgjipMKDGNtdWcRPakowGi8dEdvab
         rAow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090349; x=1796695149;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eK2oWrdxGzVG5mxn7boiLYhCdAOFHnA+BJUeyOm4aQw=;
        b=K7MQBDJ9Rs7qDQKZhLsM/hLQ+YYbKXvrB4XygmUN52Vu6UThtHZPBoHK5NHYw4GL2e
         Hx0jgNiXmKdr3OUn9UMopTputCiOSRAHVh+QqQd2vhCan0Zt5wgnRvMszoweprz/VIo+
         d3Ps4SY6829IusDY7IuU0L0h6htShN6Nrv9FT4ArJcCMZ6TuebKGeIVbA/gWOJmy6Fxs
         Xk8J/ftnB+PY+ZECMoltrhfmM4iWaRH3P+OIJxPqp0CSLNWUmwyeEfZJ++W+s/sSInEw
         BUbMWyN3HFL05zqhqu5/YWDWxFwl7VyqQJwqeAceMrEbNLPDPmeNI2i+EcRMfXYY9v2z
         /LqQ==
X-Gm-Message-State: APuU4Z/GlhEypqM8NLDZ5WES00Mjof++0sIyQf+oO2yIm2e9ksfopydc
	Rzb58cNvPLJ3H9E3FP2bKz6y7KZDdzPC1WbXLWM5MRQuEthtIXciiFKP
X-Gm-Gg: AZFdTZfxGliuNnoEDhxS7o4oJwOlOoJe9hOR+c9Hw/VG4QpUso3zBHL/tkcSXz92ZxM
	RoEJ2bbjg/9c/HFJm0TUFDVS5SHQBuZJmJzyduf3LqroaVEMyT2KlWKvSlg5OR/drbFtNiCOhNH
	io1h0SyL0XEaiHWn4QNH4TuE84whLg4vwPpxYXdZquGH/qmtpWMyZ6f9I0CL9qszPn00I2svY2n
	14FR4jShm48ze1PeiP9pAquhsDaVp0OktsW6Iw/FkuaV2rQfeJCAqn4mfp76Bm6xOA0Z3eCVfbP
	yfMZTPAHv/KtOh3mfZJra4edpbu2NRAiuHk+dJlx6bRJ+UxXq5WAb3pFY1MBi1Yueu33MZ8L4y7
	1LBmVwtpTbYia5Au//C3xNvKL2t/i0Ska+AkDD+0x5f2D5EGX/0PByPI99noL4Yi1GE9MYzIliS
	Ix9di3wC2uwPlyY0G55l/Rl/9/Y7wwuYAu1VfnDbxWYP5Yajgt6QQ62w9AJbtJQIUpj35AHifg1
	TAfbV8G3LJ3e9U2mmtMyhJ5jjbQEH1wd1/SQBEHlRPXFtzqRmXEbNuNi1/cKBVEBLz8TdWyRG1y
	x5y5hag2x9wnJaXmcq888+l1XxsqgrZwTTRnozViaYEcEJMuRsw3lA4cCORRgfJxD4psjSASQ2o
	MVGCFCugJuTsvFtvHg9vuJtsoV7jjsCc4RguIi+0Ea2BfIgZNe2L4YskAKvBWKK8BmyFxI1BBBQ
	==
X-Received: by 2002:a17:90b:5109:b0:39e:6a7e:ee18 with SMTP id 98e67ed59e1d1-3b41c9157acmr35068838a91.36.1796090349362;
        Mon, 30 Nov 2026 17:59:09 -0800 (PST)
Received: from localhost (ec2-47-129-205-121.ap-southeast-1.compute.amazonaws.com. [47.129.205.121])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm56793909a91.3.2026.11.30.17.59.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:59:08 -0800 (PST)
From: jianyungao89@gmail.com
To: hch@infradead.org
Cc: linux-xfs@vger.kernel.org,
	cem@kernel.org,
	djwong@kernel.org,
	sandeen@redhat.com,
	bfoster@redhat.com,
	ast@kernel.org,
	ishiyama@hpc.is.uec.ac.jp,
	linux-kernel@vger.kernel.org,
	jianyungao89@gmail.com
Subject: [PATCH v2] xfs: remove redundant ASSERT in __xfs_bunmapi
Date: Tue,  1 Dec 2026 09:59:07 +0800
Message-Id: <20261201015907.9782-1-jianyungao89@gmail.com>
X-Mailer: git-send-email 2.34.1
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

From: Jianyun Gao <jianyungao89@gmail.com>

The ASSERT right after checking if_format == XFS_DINODE_FMT_BTREE is
tautological.  Remove it.

Signed-off-by: Jianyun Gao <jianyungao89@gmail.com>
---
Changes since v1:
- Shorten the commit message and drop the Fixes tag per Christoph Hellwig.

v1: https://lore.kernel.org/lkml/20261127084016.18418-1-jianyungao89@gmail.com/

 fs/xfs/libxfs/xfs_bmap.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/fs/xfs/libxfs/xfs_bmap.c b/fs/xfs/libxfs/xfs_bmap.c
index dcd5faf3428e..f2627ec2dd24 100644
--- a/fs/xfs/libxfs/xfs_bmap.c
+++ b/fs/xfs/libxfs/xfs_bmap.c
@@ -5166,7 +5166,6 @@ __xfs_bunmapi(
 
 	logflags = 0;
 	if (ifp->if_format == XFS_DINODE_FMT_BTREE) {
-		ASSERT(ifp->if_format == XFS_DINODE_FMT_BTREE);
 		cur = xfs_bmbt_init_cursor(mp, tp, ip, whichfork);
 	} else
 		cur = NULL;
-- 
2.34.1

