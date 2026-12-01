Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115473;
	b=q0I+FKK6WSkuyP7tJEil8TAvtyLm/+0ponLlr9MCAQ8FemxGlGmhARgoXfeDMonF79ma
	 znh6NG2VQxSk+59QX4r+2hkiS9+HKWXnTLqN+zFFPr9RFAnFm+F0w8D4NoNzMGLL6yQFU
	 Ed3tBbVRwVJGMo1124krGy+L3rWeZEUBHCEGGXvjYqbG8E0nokf0kzLhSDmcNRRfqLqJ1
	 pmm6UVevjROw7NIvIC48hhuHeeffVzfoOxSL0La6NKcqCqsFjnwEpRhr1jLRVnfm8Hdle
	 XL+nr0/ALYpJCBxtFZSZwf8jK9E9l+jxAyRcSnwroomIkQu81yETHOlA0AyCLp3bF9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uGh/bwX+9KucBi2DTlI0qNWh1kJOSSYbXzkInShhU30=;
	b=Q3rLxwOcTVYdGevaTRtptvcMWEHJcxNbpyvlif2tw1leYG8TVHiCONPFMxtRsstVENFg
	 snkhxzF0sfURuZG9u9mcGI+qOgtlRE2yWdmwKXQKb7ip5BQr87hvUrXxML3EXg1qqJyQY
	 FRTt4+4WukTKNNIWX0nlIJRoJ+pobH4yc4clPxHIekrLqTSeDqL32u+ZggBij3YesUqlY
	 ZRs4nMvao3VCIwgJMShSRc+I4TMXIRLo6vQYMshOulYGbnFIc+BulKYXUgmF7mzxc3mql
	 KEh2IHecohdHO8H5l/TVJ0eo7tSBV8nTqwpRaxzy4STt5qNprxeAd2+iZEI0/m8gcDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nfgEqQx3;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12F50606A325
	for <linux-xfs@vger.kernel.org>; Tue,  1 Dec 2026 08:57:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12F50606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nfgEqQx3
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-386e226acaaso1555804eec.0
        for <linux-xfs@vger.kernel.org>; Tue, 01 Dec 2026 00:57:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796115472; x=1796720272; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uGh/bwX+9KucBi2DTlI0qNWh1kJOSSYbXzkInShhU30=;
        b=nfgEqQx3Nz3Rk4jogx8xsUolH/wuyDntII5DocteHXY9UkfVYRBJ8TmXVroTR8862E
         127d0ZRlMR8Zh+VU/JsRpu84kvVVocog73bcQHWLTvS0StPvofvXpVmWfTKhl471OBPS
         TBDrsAGWWtjPWuIPW+c72XvzaVVyq0DMtMDKvbhRro+955jaX10AFFdNhSzkl2xLK6MS
         JHxmqWZB4HCPSVQFsiugVvBS1BndgSn2HSoQ79pO0tBy0Qiyd1d+DCwDsRpez24rFkly
         38epK3p0zZa28gn/Cyvkaxtp50V0CwEPKgBHd+uJKdGJW8tRQc8xEHteYQRBu2CbV1ah
         3Yfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796115472; x=1796720272;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uGh/bwX+9KucBi2DTlI0qNWh1kJOSSYbXzkInShhU30=;
        b=C4LQvh0wJaV2IlG+a7rEdVuyxLKndeSgtzSq3qkemZo06Cse1sPyXtgEgBnMueCB9x
         wRNwd+EYGCDBRyWbfRcpS4ns1jv/+5WIji6L1uVsJu9IjmXhsEVWvD8wNQ5Xflt053fi
         LcWCKypANH3rO2hm9sXXGfhz2FK1mSEZiBccFkBvtrPVXXiWLX9/ORPoIRyOKDkqwG0q
         CYrlT2y+JzLvN2f3hsnjMhAmOvbmiUyO1Qytz6FZ/QZWRCnfh+Rigjw1DaDUMXrFT6k2
         mQYZ+z4j44Vg/GPHWMdfRGj7xUr59cI0RKTONu6Sg5pOlzucyH3HIP1/l9AsoMTnxoRJ
         x2Xw==
X-Forwarded-Encrypted: i=1; AL+hErHUvJvylSumtIHm5o6vE/Z5sFociH5nC+rZ1L3CwviMOcLSsAE1tKKOCJrRzWCk2ExW/nYNllkmR08=@vger.kernel.org
X-Gm-Message-State: APuU4Z/qS5XXE9m/CufS6MmPCgJN+BBf+5VMsWmK6TK9Yx1nwkMVoRJ6
	ZC9CEoteUFIGqfQBMsb4Hy8VcnqO+UwKZ5KO/BQsRZcAeAVCWn8e9BCPmqN4YwE753wC/wOs
X-Gm-Gg: AZFdTZc1OimxmAnEfA/oXGSVwFUNNi5saQf01ttAC+kFexUMGpJLES74zEymzlEgVy2
	dOHJ81H1qUFEJZnSqykSHc275N/BoasdA77g00Ccf68zoJjVTnPDAqw2EDChgFjbZXlXLURgCYB
	7se0Rvd/djgllSv6udnH+xRnBz/1+5ZNE9fZbzVZv9lvI9vIe3Q1/ESrIomqg/QTuL7s8B+20ng
	X5iyV1HpNoX1Pg51rU4iIfW5qJyzIhnABSFCIFa19U1ARO6UvLyhgVA2DcLZG3RLQ5n3vwtgk/+
	UCk7xuUMFvv+X/ENEg1A5lat6EeIrPbtlz0XyQIJ6fUZGAlrKvrbvgbSAM1JZGj7zxdLNfpHx1y
	MIXF4g4vOcyTloLXtf/F+SKQov8AY1Zj0lqI3W71taQz8IoQqAh9OgRllTY+GRkodvujbRp4F4Y
	QUaCDw0NRzANIVhWPP23lnyqxosfCP1wdI2o80vGvoaHbmIviz4pY8SJQ+fZWHuNzRhqcxdWhLB
	IyuwszdVT2xdOWB2fE7t8T3u0EOcEw9p7ctKpZ/JmrLF9ViXCF3s3sm42nJLcrOY6UDPmoYsRZ2
	8dNf8aU69PQHU2hrIuUAhwmp8yCVk4U8WKbrlpjOoRK6YO113XRvfDpfNBNlqagFUa4RYyu0Bj1
	Fw7DaH9Hzsbb07GCU9KBEQxfNA6OSSpX4auCo2IDfXYFmCgYEE21fF0gdh4rDwVX5ZBYIQ/cJDv
	xbiDG6hjRh3dZqiOXy
X-Received: by 2002:a05:701b:4555:20b0:187:c940:21b9 with SMTP id a92af1059eb24-1b5568d53d4mr35420636c88.30.1796115471864;
        Tue, 01 Dec 2026 00:57:51 -0800 (PST)
Received: from localhost (ec2-35-78-239-189.ap-northeast-1.compute.amazonaws.com. [35.78.239.189])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567e2bd1sm81210536c88.3.2026.12.01.00.57.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:57:51 -0800 (PST)
From: jianyungao89@gmail.com
To: linux-kernel@vger.kernel.org
Cc: Jianyun Gao <jianyungao89@gmail.com>,
	Carlos Maiolino <cem@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Yuzuki Ishiyama <ishiyama@hpc.is.uec.ac.jp>,
	linux-xfs@vger.kernel.org (open list:XFS FILESYSTEM)
Subject: [PATCH] xfs: fix typo and wrong terminator in xfs_attr_remote.c
Date: Tue,  1 Dec 2026 16:57:44 +0800
Message-Id: <20261201085747.1855-1-jianyungao89@gmail.com>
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

Fix 'Ox%x' typo in alert format string and comma-terminated
assignment in xfs_attr_rmtval_set_value().

Signed-off-by: Jianyun Gao <jianyungao89@gmail.com>
---
 fs/xfs/libxfs/xfs_attr_remote.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/xfs/libxfs/xfs_attr_remote.c b/fs/xfs/libxfs/xfs_attr_remote.c
index 7cd3f2de1a80..5e3e06d17d61 100644
--- a/fs/xfs/libxfs/xfs_attr_remote.c
+++ b/fs/xfs/libxfs/xfs_attr_remote.c
@@ -314,7 +314,7 @@ xfs_attr_rmtval_copyout(
 			if (xfs_attr3_rmt_hdr_ok(src, owner, *offset,
 						  byte_cnt, bno)) {
 				xfs_alert(mp,
-"remote attribute header mismatch bno/off/len/owner (0x%llx/0x%x/Ox%x/0x%llx)",
+"remote attribute header mismatch bno/off/len/owner (0x%llx/0x%x/0x%x/0x%llx)",
 					bno, *offset, byte_cnt, owner);
 				xfs_dirattr_mark_sick(dp, XFS_ATTR_FORK);
 				return -EFSCORRUPTED;
@@ -536,7 +536,7 @@ xfs_attr_rmtval_set_value(
 		ASSERT((map.br_startblock != DELAYSTARTBLOCK) &&
 		       (map.br_startblock != HOLESTARTBLOCK));
 
-		dblkno = XFS_FSB_TO_DADDR(mp, map.br_startblock),
+		dblkno = XFS_FSB_TO_DADDR(mp, map.br_startblock);
 		dblkcnt = XFS_FSB_TO_BB(mp, map.br_blockcount);
 
 		error = xfs_buf_get(mp->m_ddev_targp, dblkno, dblkcnt, &bp);
-- 
2.34.1

