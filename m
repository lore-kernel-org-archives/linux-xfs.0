Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798081212;
	b=uDLJKofas0XRF01Zbt92iPfKa1Awa5hyew46iW3r5yPPQfeNRJJ1olne60NO+sPNkMy/
	 JdlrItYn4uPGjg0acvqe9oDxpDwMLpvlbt/zv0b++UD3GWnwa/E/+7eF0fu9BG0BUDTGQ
	 pqDXuSeHbfRhd+8TCZRaPud9O3dZVW2VruqjjmNT+3AcUv7YO1SZ3u1DCU/okge+Uv6ct
	 QP5k8K+/Br3qCsFiGU1YXxjrgldnQsTAn70DgrzWxB53vvYPCIx9kSuEaUiIFHobC+1KS
	 pbmlytcMFEEwmzQStpcbO2NHzA+rSjjZwbo1cmyy+ohf3/ODVYA/ag6KJR4Nk0FGilw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798081212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C7ZVa1j85RYgSa4eyNbVPQ+gHyfL5UPm+h15/mtlxxM=;
	b=G6Y8L9+ZrqFCZDFC7yPRRBQZRKXiIaRvEzZOf/ZDWN8AErJRrZxpY1v9gf41No7wlz6D
	 cs5jTibCPUgJztSpKKZfmDs2tPPOYA2A8Aemkbd9+EBLwmerGrnFSZdCETYmtdwmWO4JQ
	 I0gldfzlO+x7rJizoZJJWDTTXcN1FWjgZwd6yw7Ch8XsiPg9Q0r/P6CgPb6FeRtqEU/sy
	 8iuOrp8nOo6DcRQ2XJXLTEXXYPyP8SjlCWKKsp4D5t+13oUuFF3gxuOrgqjTEZiyTOu1r
	 YyhgMEcpt2lauda65xImsaQuATZhkZm95+Q6OGOh/V88ChpZWOXXnM5aNgllUASaaWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y32ez10g;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1896606A31A
	for <linux-xfs@vger.kernel.org>; Thu, 24 Dec 2026 03:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1896606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y32ez10g
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386bd881d39so2141357eec.1
        for <linux-xfs@vger.kernel.org>; Wed, 23 Dec 2026 19:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798081211; x=1798686011; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=C7ZVa1j85RYgSa4eyNbVPQ+gHyfL5UPm+h15/mtlxxM=;
        b=Y32ez10gDnywPKhINDRTPiOa1dhl/wBUYHZZ/VR74k4T99RAXNJ5Tkf0empRIQplpJ
         0w7lJT3jG1Sroz3dP+rXK5GzO79Vbp/Xxb/Ua7Ya7zNImiy7rPsZM/9VxmiG1TDhWOPU
         HWRc/BagbiwcqH65tQJ2HwTO/vDv2nmOjIlh5aD4rldJZmmNaSsHHkZ8JozEPuNOiVHa
         9sRF9FLYhBv3wgB0gSfRWAFMqlBWYRqW7sQLaEKqJx3T7OKgx1Cd3wd49DKbFs9J5AFS
         7iL1enESir7aQe9T5cX/IvBNlT5J8x8tOjRPtsBvV45KiDcguU2XaVSEyEkXXYylvBz+
         COsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798081211; x=1798686011;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C7ZVa1j85RYgSa4eyNbVPQ+gHyfL5UPm+h15/mtlxxM=;
        b=NFH+BueyCbLjS1Olf3R98Zmrlsg14fcZeGOOc31rxeU/SMj7q36w1fUi6XzM7V/L0O
         Hkru7YvqlOwfMVNRxZkJVnM3PUJ7PcX5N3OU4SIrKVucrzJnYt5SOurql2IA0bVA8/ve
         faecLwDAHxMMCwiPtGOf62mnXLc64l2aFm53wWWq160q2+O3f2NKyVWowSDRinFmgue+
         8TjLBbs//ZpjS3lYolo0Q0+RD8RlgabkB+9Q2uFk0owqN2M6RV9YxYC1Eof4CSBYVqVU
         MtFGCdotdinpEAo5Yf+cqPsvXP+9ddyYjitpVXgvimjiGaS+7BvsrhKOlGr6uS189ofD
         9+dw==
X-Forwarded-Encrypted: i=1; AL+hErF2Zwke1AmKIc6OgVFeBfVTKD75quZHe6MNfqr19pIFOqfX9/57kXg+ey/C1JDaFDscN3zzh46UFls=@vger.kernel.org
X-Gm-Message-State: AB4q+uGijEIh0uD67ajjDWbNpU3ZN1WPoNMmZB2AyhsevQuR/BsyOjfS
	ATlyzUxYXmAn18zdX5Lum4RuHfcrmQAVZheqmnQe3v3UOECwQ+6VQX/t
X-Gm-Gg: AZFdTZcuq5iOFOFM0B/yQoeadxk/aWnMnnfp47geGkyK4Yj8qvihIbBkigPt/3yKf6L
	BxW4AkKZ2hY0omhrRG1ODCeOwXdsH8uuaekPutkklRYbmCWexQYAD8X7Y5cHATh5ML+z+TbWVoN
	El3gshWP4h0pmPfav4/CJy3eKFkdyxcNW5afUt3Efe84xrqMC+mk+2B3z9zC7aSnACRyirYEucX
	1YqT99QG+y8Gw58MVoQcfp4qFPYhoA4+5lUnujCKKtdRZya2Z9k7BEL9ySumJtRHOtVkhTVfGG1
	4tH6ynEGQ8x8fzkeQLuRUR2nMM0RlOhUnJvUatZvN8ESkTjJlxboOE6Fixq2hHqVwTocn13OO6h
	HjUFP+kPggK2w80RuUehvtX6PcAh0OWckC0Zcf7w2I3iRdvCIRn5ftBzejxWIHOcauqVr3D6QNJ
	fKL3x6gF3Ar9YZIDeifM0YLlSUv9fp5WNW0EKQoJnnS/TR3QW32tGfg1HdQhp3uj7oaMRYdXkDl
	ajYotIiPNP2yJOLnX+rvZfw2CqF5eQxTCrEd8bRetIxx/RjwQ8Bm1YVWJoss6LsAe1/SsmjUtDD
	nVnU7To2T6RCu0WBaOAz0eBol8+vQc7oZK/+pATRfKLktD1nVTX80Nu05ukAHJ+iBfyuqAMHhan
	e9pkwf/Wxq8y3nKZ5
X-Received: by 2002:a05:7301:4181:b0:38a:3d57:ad5 with SMTP id 5a478bee46e88-38b2785b111mr11422154eec.11.1798081210966;
        Wed, 23 Dec 2026 19:00:10 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm49954874eec.6.2026.12.23.19.00.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 19:00:10 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5] xfs: prevent realtime flag changes while zoned writes are in flight
Date: Thu, 24 Dec 2026 11:00:06 +0800
Message-ID: <20261224030007.47168-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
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

xfs_fileattr_set() checks xfs_inode_has_filedata() to decide whether
the realtime flag can be changed.  Zoned writes drop their delalloc
extents on submission and zoned direct writes only record the real
extent on completion, so xfs_inode_has_filedata() can be false and
userspace can clear FS_XFLAG_REALTIME while a zoned write is still in
flight.  The zoned ioend then completes through
xfs_end_ioend_write_zoned() on an inode that is no longer realtime, or
takes the non-zoned completion path and loses the write and the open
zone reference.

Do not wait for writeback or direct I/O while holding the inode lock
and MMAPLOCK: doing so can deadlock with zoned GC, which needs those
locks to free zones, or with direct I/O completion invalidating
dirty page cache.  Instead, in xfs_ioctl_setattr_xflags() reject the
realtime flag change under XFS_ILOCK_EXCL while the mapping still has
pages under writeback or the inode still has direct I/O in flight.
New writes and page faults cannot start while the VFS inode lock and
MMAPLOCK are held.  Once the I/O finishes, the real extent is recorded
or will make the existing filedata check reject the change.

Fixes: 058dd70c65ab ("xfs: implement buffered writes to zoned RT devices")
Fixes: 2e2383405824 ("xfs: implement direct writes to zoned RT devices")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/xfs/xfs_ioctl.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/xfs/xfs_ioctl.c b/fs/xfs/xfs_ioctl.c
index c76e36d..59427e0 100644
--- a/fs/xfs/xfs_ioctl.c
+++ b/fs/xfs/xfs_ioctl.c
@@ -562,6 +562,18 @@ xfs_ioctl_setattr_xflags(
 		if (xfs_inode_has_filedata(ip))
 			return -EINVAL;
 
+		/*
+		 * Zoned direct I/O submits writes before recording the real
+		 * extent, and zoned buffered writeback drops the delalloc
+		 * extent before submitting the bio.  Refuse the realtime flag
+		 * change while either kind of zoned write is still in flight.
+		 */
+		if (xfs_is_zoned_inode(ip) &&
+		    (!inode_dio_finished(VFS_I(ip)) ||
+		     mapping_tagged(VFS_I(ip)->i_mapping,
+				    PAGECACHE_TAG_WRITEBACK)))
+			return -EINVAL;
+
 		/*
 		 * If S_DAX is enabled on this file, we can only switch the
 		 * device if both support fsdax, and the zoned code does not.
-- 
2.50.1 (Apple Git-155)

