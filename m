Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392555;
	b=X6h44aG35FZdwyKRDrEMQJB2FrxdAtu7vP2pN+iLnyZW7pBwkZd6UnxzBVMLzUJRLFJe
	 wbZqNMn3Ycz9bQ8YvFxNlXPK/VaBNMKQ8GSYGkNaWbDFaCNFrOe8YSNWCvbq3w5h/jXkT
	 LUF7SqoM3DS+lwMetqmkrUBySz7RWCqjJh8iW3Hrh1V6pZZSlvln4ZADVN9vafuEZX9HX
	 3tACv0O0xgdDPTr43VUkXUUppphRaWtL25A2u/LNm51g8+cFycY7d4BTli4JQzM2I9+fE
	 sCDkSty+qqj3Aiqgo9NMXko+hy2WT1yky2y5py9MvaZpWqcZ5QOTxiffTCyWxleDEJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392555;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:
	 X-Spam-Score;
	bh=XjQc9e5VIuUzaYdmPh2AidNtD1YfD0aUkZj2UK7kUX0=;
	b=kxNEANkN0z7iAPiS5BUIkeNTFlGlaX+3ncgehr0ac87w/I5GK6E7OmUkV5ZOCXk8mNik
	 hiVMWQ+npvtrSjAKE3QW2HIBqq19sJPPZwhO3EfIyy3+8CTkFEUs/DPmBq4pIRXGXSm9j
	 O67FYjeE0YPmm9qxL8V4FTvOX/XROp2hjH6YOVzzESeqQQrC4YLoE/7UG1A/SF05om8Eo
	 h4pkX/cqVH04LCuaMGnSLLXfNwglGf7KlgdXIbCFwZNXkqRoEzgOxVERty3X7ygvv9HXh
	 iZ4mfQBWnGnLOXAN+7PxEqUciEpNAj3YNQxfRIYk0Dj9R2VGUPFNLbzJj07sGLqvxow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=KVD2qaSs;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=GTsX3SwB;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A407606A322
	for <linux-xfs@vger.kernel.org>; Fri,  4 Dec 2026 13:55:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A407606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=KVD2qaSs;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=GTsX3SwB
Received: from localhost.localdomain (unknown [10.128.32.2])
	by smtp-out2.suse.de (Postfix) with ESMTP id 851471F8AF;
	Fri,  4 Dec 2026 13:55:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796392552; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=XjQc9e5VIuUzaYdmPh2AidNtD1YfD0aUkZj2UK7kUX0=;
	b=KVD2qaSsoqubuSmWg5tZqs5mhQO6Q/ibI742ni1J7c9yOWLudk4GupTyBwspP/wa+Zo1op
	Ez9e9zwFbw0/v4hk/d8s69eS4jlTM7DQVzW9/T/X5gKmWrAkr/PEZIUW4i+h+Kwcc33Av7
	cgZ0+95dub5jW3Tc3FY/7dKgsQSw4oQ=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796392551; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=XjQc9e5VIuUzaYdmPh2AidNtD1YfD0aUkZj2UK7kUX0=;
	b=GTsX3SwB26y2somu7CvVMxlIIoqlp2WSDjnlwmc/m05970ad5u/a6c6mKdvfRQemWTaXoi
	jgtJ5xwnTuy7Gg4r7DeS49hcqbEElrpcsvItgiQ0x2WpO1mEyXxYsqE58XY5y4us7x4whW
	1pfgLXKWkzl6z0ZBUZlZKqK77cO5to8=
From: Anthony Iliopoulos <ailiop@suse.com>
To: Andrey Albershteyn <aalbersh@kernel.org>
Cc: linux-xfs@vger.kernel.org
Subject: [PATCH] mkfs: skip existing filesystem check when doing dry run
Date: Fri,  4 Dec 2026 14:55:16 +0100
Message-ID: <20261204135516.20289-2-ailiop@suse.com>
X-Mailer: git-send-email 2.49.0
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
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-11.76 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.16)[-0.818];
	MIME_GOOD(-0.10)[text/plain];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_COUNT_ZERO(0.00)[0];
	TO_DN_SOME(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[localhost.localdomain:helo,suse.com:email]
X-Spam-Score: -11.76

When performing a dry run no data is written to the target device, but
if a filesystem already exists, the operation is refused and requires
forcing.

Fix this by skipping validation altogether when running with dry run
enabled (-N option), so that the default params can be printed without
requiring explicit forcing (which also gives the false impression that
the operation is dangerous and data could be written on the device).

Signed-off-by: Anthony Iliopoulos <ailiop@suse.com>
---
 mkfs/xfs_mkfs.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mkfs/xfs_mkfs.c b/mkfs/xfs_mkfs.c
index 6d3d6cadc086..4c279604041c 100644
--- a/mkfs/xfs_mkfs.c
+++ b/mkfs/xfs_mkfs.c
@@ -6310,7 +6310,8 @@ main(
 	 * Open and validate the device configurations
 	 */
 	open_devices(&cfg, &xi, &zt);
-	validate_overwrite(xi.data.name, force_overwrite);
+	if (!dry_run)
+		validate_overwrite(xi.data.name, force_overwrite);
 	validate_datadev(&cfg, &cli);
 	validate_logdev(&cfg, &cli);
 	validate_rtdev(&cfg, &cli, &zt);
-- 
2.49.0

