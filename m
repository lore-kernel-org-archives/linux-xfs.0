Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798263835;
	b=IVSvCL9XJ5ech+XG55yuLEOaYwnu3G3YZrqnfzhbQuiLiaiYIsrU+PKslmfm8DqlVEux
	 Z/dB7PWgzoXuSoecNBNoGU7F8n6qXnmlOPBqw/xh+OOrh5pzgp4UrUf1iteVXLMhQ8Oii
	 LJiy+a4QdFGi9fsK7eVFvNjgz5IXeBc75XGWG4LD2fMT5aQpFfaazYFEZ0Jvf+XMCYPU1
	 8mysAm3kZFRvY45QofCSPjGm4+vIboT+Nrj1z/h2OZR2rOX/wDfRtMz5pLpEiTRAf+ADm
	 vb/MeDbM1uz2EFlpRvi3nJUyCm9E/w5hV/EWZyPt0g7K5QhBKexweV213I9F2PONUyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798263835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IMjohLbocFDP41O6LW4j/kb32Kwi4Db/XwagoMoJXHs=;
	b=hujybYmTIhiNy09v78GdbMIJWgnaoxlg9+3xMjkMTAhd6Vc7cQuwNNNvTXI5V/UhkNx4
	 vd4xK4ihuxS1pFbx6RT2Eb9c3Tc/w6gbhMIAI26REnyhKAZpnwPxN+q5SR3KkVbgpDCHH
	 I23p+d5KFhjYpDQldXyN2jlG45zmWOQ0S8A3D78qc1V0fOzA+1FOxCHlwaRH5xIJOlMhG
	 gVTdJStIaR8mB0lUkfCLuO3ye3nImbO+Y0wWYhKxTIhoHqndOTHvP3PVAo1kpUuIEBERi
	 qdBGpPSSCZ0aaPn/F8ERLNTAIghvYa8C+MkU+DIm7ilPEbHtb1cIXTrnGoKlhwD/yUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uvdx4V3y;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C0AA606A326
	for <linux-xfs@vger.kernel.org>; Sat, 26 Dec 2026 05:43:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C0AA606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uvdx4V3y
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38ab58f2d41so8999158eec.0
        for <linux-xfs@vger.kernel.org>; Fri, 25 Dec 2026 21:43:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798263833; x=1798868633; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IMjohLbocFDP41O6LW4j/kb32Kwi4Db/XwagoMoJXHs=;
        b=Uvdx4V3yuQjclyVF2HoJtChmcOrlDepSw/ZGV2nY7dLmgT70roJDDakUX7ZPqovQ2Q
         lVkIK5TKaN/bLeqgIsynJcmzEvHhbruD3Jo0gKT36T1ZXMPr0lgj8Xa9Nwu3+PIMn/5i
         TR/yuCy4KXBk5IMBIABxA5Nzi1gUmz1ZB74c2PS1pGCOaZwIrOuQ8bneYoX6x4ENqF1m
         A7CYOFLFTpP3cGJHp2af2qOnyR7FgKLjKPjOOCTgiBrWgapyJ08t9DAlCZ+LgkmUvLey
         CvXcZ2U9sjTulkeFpA/0qdQm39x81w80RyEawgIJgFWzxeeOMEMmIS+Qv2qzgV4eBy5V
         qBFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798263833; x=1798868633;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IMjohLbocFDP41O6LW4j/kb32Kwi4Db/XwagoMoJXHs=;
        b=R9LYPMA/b/j4JLYb3x76msQihBr77VPsxeMxLNE4gPOUg0/A7kY0+Y6dNyuhIshUB0
         XvG4V5Xk6DjYiEgBNXjcxs6TXm9istO4gChXsLHpc+6P6DdvnURTHtVTb9sMx0BKz668
         fvbyoatigX0GnMRcYDAZ+kcfp71wB9vTD/M3sCFo2j6v9zaiRORr8FAWJ75yA8a8QCmL
         J3xI/XiVmGSoDyOh2RyyA+4yCNG1cAnBeollO4GA7IQxRZ4sbRBQnaLlUoeShxeqFcPr
         KjDUoPt6bxD0KDQgqPTAUWztTiZlCKkD1Nu+lq/cRo9K+ExwJLV0CYHg3mK66YXyb0T0
         Z9lQ==
X-Forwarded-Encrypted: i=1; AL+hErFGAxNoKzzGUsT42o+Dlma5QROAXPhVGp3XUgv5mGQFDFZXDR/BPJ1JyvE8/kgUUmKvX/mUYtPZWIo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQZcErqnP2aUjEWTmW3cSPy72PrZTp5NdcwDHGbSAn2apSFVpD
	3eBYHzoBodUxCA1kusj18SM4rcnnXht8vzepTaTgqSFZxCdr0fOF1LRw
X-Gm-Gg: AZFdTZfURS9izunjHcU/cGGka5EaLBY+iMNUnBSWlO3DocgZAy15vD13ny4hdYLcaiQ
	Ceq2a9PLRu8vO9eGMi8DgJkrYNOQZ8ruCc46N1w1yQxpubh5mWpYBOHD/TL4ANATHtuE76AWNiz
	rpf9A3gyv5QcBGgDCMUw2BYpnjTGivy0j8oRrMa5m37+QFuITTw0v0/cWZB+O5w+vTl3HwZbzdT
	FKhZS/j5T+JBXGSmfADT5UVAZOKT7H1bT4j21IAXeE4X8V7X1wIl9F/TrubxoM8UpRb6iDBnK3a
	unmmSpyqlhwg7WsP6ArnaJpVYHoWrlNzTOsaidsYIzuqn3EmJXWfq4rtjs2cP5MDI6AWRALM05h
	uC0vSIFSnMNR1CHi5BTQ1m3j+1mgvigGy0IGswuWbwWQTYaLznrd1oQLfetu1cKOwFUPAtZ1Dot
	lKxg9G/GcWelqByCGB6sNEs57iYtFPQPtFRB4ouctfsqpmPenTKWRo43PjCp6mGPAEMgETWFvrn
	ZuJ4C5wyWLMIRwDTk5tf731vSbIlKRQbbEXnYRE0/82sPhwOEMhYganr7x1+2fUt6u2EMMF+qFn
	SVoXM3gcFUkgvRW3GH3jCAFraAKQ9BDYnKzWCuf+BkycI49pIO+g7R0/n3RkDYRZN1PxtAycVyV
	5pOHP3w3YlCK+IizCBl1ISdTniZQ=
X-Received: by 2002:a05:7301:2f85:b0:38a:abc3:9e67 with SMTP id 5a478bee46e88-38b27967bf8mr20830825eec.27.1798263833404;
        Fri, 25 Dec 2026 21:43:53 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm21069515eec.2.2026.12.25.21.43.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 21:43:52 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: Carlos Maiolino <cem@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>,
	"Darrick J. Wong" <djwong@kernel.org>,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] xfs: flush zeroed page cache data on synchronous fallocate
Date: Sat, 26 Dec 2026 13:43:43 +0800
Message-Id: <20261226054343.55369-1-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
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

When fallocate() is invoked with FALLOC_FL_PUNCH_HOLE,
FALLOC_FL_ZERO_RANGE, or FALLOC_FL_WRITE_ZEROES on an O_SYNC, O_DSYNC,
IS_SYNC, or wsync file, XFS zeroes partial unaligned edge blocks (and
full ranges when forced) in the page cache via iomap_zero_range(),
leaving those zeroed pages dirty in memory.

At the end of __xfs_file_fallocate(), XFS only calls
xfs_log_force_inode(ip, false, NULL) when xfs_file_sync_writes(file)
is true.  That neither writes back the dirty zeroed page cache pages
nor flushes the data device cache when the log force is a no-op (for
example, a partial-block punch whose metadata is already durable), so
a power failure after a synchronous fallocate() returns 0 can resurrect
the pre-zeroing contents on disk.

Call xfs_file_fsync(file, offset, offset + len - 1, 0) for those three
synchronous zeroing modes so dirty zeroed pages are written back with
per-file writeback error reporting, metadata is forced to the log, and
the data device cache is flushed when the log force is a no-op.  Keep
xfs_log_force_inode() for the remaining fallocate modes.

Discovered and verified with a KVM power-cut crash-consistency harness
on mainline (isolated unaligned and sub-block O_SYNC
PUNCH_HOLE crash-recovery tests plus GCC/Clang W=1 =y and =m builds).

Fixes: 3c2bdc912a1c ("xfs: kill xfs_zero_remaining_bytes")
Cc: stable@vger.kernel.org
Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
---
 fs/xfs/xfs_file.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
index f55a2de84..416bf3e5d 100644
--- a/fs/xfs/xfs_file.c
+++ b/fs/xfs/xfs_file.c
@@ -1702,8 +1702,14 @@ __xfs_file_fallocate(
 		break;
 	}
 
-	if (!error && xfs_file_sync_writes(file))
-		error = xfs_log_force_inode(ip, false, NULL);
+	if (!error && xfs_file_sync_writes(file)) {
+		if (mode & (FALLOC_FL_PUNCH_HOLE | FALLOC_FL_ZERO_RANGE |
+			    FALLOC_FL_WRITE_ZEROES))
+			error = xfs_file_fsync(file, offset, offset + len - 1,
+					       0);
+		else
+			error = xfs_log_force_inode(ip, false, NULL);
+	}
 
 out_unlock:
 	xfs_iunlock(ip, iolock);
-- 
2.53.0

