Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798048766;
	b=GTnKgoi5QeQROpkvzG3hqDIjfnuTyM67ihX8QEM/UmJrFiNTBT59jac1OQgMRIu8yQa6
	 4CMvAFK7PWGYFo8zDsul4YIiIuDzq5/aBOzWih7NpLWw+Gti7F3HD8+A13eVCGrskQZJN
	 LYSlSi7xQ40ySip0dlf2yAdMWjCEoCgeG1yhhRplMrYDTsC5pE1H3taJl+WoJdeBPYHC/
	 gAyh7iPeBZesDLBgW7ltnXAvzGbMFKOCLs2RpvBM6LqJF9j9/nti7YaaHbN8OQet574jM
	 jDhj2DYgIdEcAKDNJF3ZEQd9euqeeTWY+Z/QUMgIbEws2rnOwbTF0O8NRgh4Ywc1CWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798048766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LMusWRsivHD03eojSAviqlsweyvGkTlnbUoKVMB/OMM=;
	b=0GPvLWQywKRmOCA7ER087Oft4s0aeMg35MzY09y/8mga9F1Jvf7xlvEuaTYL9XQ8Sa8O
	 bMRqdbQdSc8tceOEWr8RszG7f/jQ3HqgFJr5KW6QN8/I7qiw7qYz8TZvjQR+LqfmOFtvy
	 ZMr94MvUVQKuowv/siJI88tIKaKZX19B6sFUYaU3S7Fld2VzUTY80/7ErQi2jW4lbgira
	 CtXM85YlG9HmHkI72pQEEf8/X8RAp3ywqAlpfMJnMMEHvewYZQMdPZd9urgN55YDQqikE
	 qw7eboNnXXk4T0u3BamMqZSx9iit4IQdlaOaqXGmCblE2vnRWlOKkOmt3bVfRCQEFFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R8fx78ka;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 653C4606A31F
	for <linux-xfs@vger.kernel.org>; Wed, 23 Dec 2026 17:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 653C4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R8fx78ka
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38aa699ce1cso3700247eec.1
        for <linux-xfs@vger.kernel.org>; Wed, 23 Dec 2026 09:59:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798048766; x=1798653566; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LMusWRsivHD03eojSAviqlsweyvGkTlnbUoKVMB/OMM=;
        b=R8fx78kaGB6vI80Qr01ByHLYnS1KkxGQhTANNg9X94lLA3Jfo0wf1GxIVqx4+nykQl
         tv7xmrna8uUdfqn0MFVudgd0N9sQ3ROk1LQoJHZtERd7czYjYxnsZ2F+1Q9qMoCGET4t
         /rVMZsZ2w2HKHk6ra8ch1x6pXxXM0REKDoFX1yPO+KSd5JGHhnJ7LygHlIyNVV7AwBwo
         ZpfOlwiGhjXW1pOfhNJeHMKwDkOF2dNgXgSDcrb3E1UnNhi0Yx00cFZG0+/+xblzXG+Z
         ifcAgEentKBTuYIZ/PwbiFIxw+dbZHdrGiTqmcG3nyrhRRrKGZ0DFQYFSSgSkPHio1uG
         q3Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798048766; x=1798653566;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LMusWRsivHD03eojSAviqlsweyvGkTlnbUoKVMB/OMM=;
        b=gUzIQSqtXmG/wLpg8eTTsvpv/0pP2Vp+yNGsTWsl8XX0DDHorGwWYd6aQlb4Fto4YU
         LBolC2JQ+bsGKx733iLDRrVlUB676hJkbUT270qxggRfBFTHjfYPFUXj/p0EOdGmCW4t
         mtFdJ3kZ711AYY/Mw62fsjDARhVYmIQtKekQsfVps5Eas30/1ETTod9m47VxMD0XbmO2
         I+/5sK+PV4XWOoj6heLxE2x1bfuR48ZZ5E+EZ6X7bgTn6Qar6tj4H3Mb88q/tyrBR5Af
         oID/aU6U1ymz1N9/jqBl6BukUVm8+kIdHzVWLxzDOQ6LO1qU55x+YokOSBlyTPqwUAqE
         +P6A==
X-Forwarded-Encrypted: i=1; AL+hErHTjo3a+LG8XQprnDfCsLwRD/ZQaH7sKeWpMcw1hrEIsco7DzGKWxQ6SQUOymSomuIHnWx3XbeF4+Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrOQDBsgpyr4fvisKScU8+vzdg3BHo+iPf+PaPWkW//vBs61y/
	W2TSqmGfK/0RQf/JoiRO593GYQuP7pnfuwCVOJHExk/2EEA/F9DZFQMN
X-Gm-Gg: AZFdTZeF1KZCg2FIY1xWuKR5m31EWy26op06h1mpIFCqyuZQgiNw9BLGVrXMUdy0n6e
	AAkz1O9BcsYMN2sRVya41igUq4T9T/w5Scg4WibYVLgnhTO9HhRC3gmBt84u2sSQyp2A4qGPXVM
	0vIYP0OAhrZm6HTDV1hm+yujJ698vnG230Igg6Gd9qOrvnLvw4BejnVgmB5Mtj7uAaPDzAMph64
	6AiSltAYOZZjAKl/xmi3SMOHHees9mu6bOSxuMd8h7nUvhVLIu98UZQ6Lz2Lp7Dm6bxag/kamBd
	rxSq0hn+uckH9ld5udFiUarNnDn01ok0Ro9kH2EI/3BoieFfbhCv7q1WQjyYDsVea88j7a+9V0D
	nlRuY+MOD4uaplDynKF7ORZKWEUS96lBlvWKTVRaK9JCnAVXX7hMBdiwabaJcCgTrGScVGg9uFH
	azJyjGT1wdf8NFrWyoWgRbk+ljtkcK/YLsPpqEoPub3vKn3TyQ/gMsoDuXqB7u8Ld29dt9J0bP3
	S4YRCLp3N2nfrLioJY2mDzYY1qX6JWjtQEZ1fsL5OyjfwRvGyO6g3AVmt792iJyWilZOlTHmUOK
	nK6pFVwPO0BYeBAvS1/nDE7b3PkYNRdJcoD4OzJyhgwsOHb9VPusK++M+mV9Z15lEjd4ONrmQRS
	QJhKWxKX2fE0UnY8=
X-Received: by 2002:a05:7300:dc11:b0:38a:3cd6:10f7 with SMTP id 5a478bee46e88-38b181e6befmr7397230eec.4.1798048765556;
        Wed, 23 Dec 2026 09:59:25 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394451sm46524603eec.26.2026.12.23.09.59.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:59:25 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] xfs: drain zoned writes before realtime flag changes
Date: Thu, 24 Dec 2026 01:59:22 +0800
Message-ID: <20261223175922.94711-1-zhuruofan.zrf@alibaba-inc.com>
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
the realtime flag can be changed.  Zoned buffered writes drop their
delalloc extents on submission and only record the real extent on
completion, so xfs_inode_has_filedata() can be false and userspace can
clear FS_XFLAG_REALTIME while the write is in flight.  The zoned ioend
then completes through xfs_end_ioend_write_zoned() on an inode that is
no longer realtime, or takes the non-zoned completion path and loses
the write and the open zone reference.

On a zoned filesystem, drain buffered writeback while holding the inode
lock and MMAPLOCK before changing the realtime flag.  This waits for
all in-flight zoned ioends to record their extents and blocks new page
faults before xfs_ioctl_setattr_xflags() checks the inode.  Empty files
can clear the flag once their data is drained.

Fixes: 058dd70c65ab ("xfs: implement buffered writes to zoned RT devices")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/xfs/xfs_ioctl.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/fs/xfs/xfs_ioctl.c b/fs/xfs/xfs_ioctl.c
index c76e36d..ded56cc 100644
--- a/fs/xfs/xfs_ioctl.c
+++ b/fs/xfs/xfs_ioctl.c
@@ -815,6 +815,22 @@ xfs_fileattr_set(
 	if (isreg)
 		xfs_ilock(ip, XFS_MMAPLOCK_EXCL);
 
+	/*
+	 * Zoned writes drop their delalloc extents when submitted and only
+	 * record the real extent on completion, so xfs_inode_has_filedata()
+	 * can be false while zoned I/O is still in flight.  The VFS already
+	 * holds the inode lock across fileattr_set, and the MMAPLOCK blocks
+	 * new page faults, so drain buffered writeback here to let all
+	 * in-flight zoned ioends finish before checking the flag below.
+	 */
+	if (isreg && fa->fsx_valid && xfs_has_zoned(mp) &&
+	    (!!(fa->fsx_xflags & FS_XFLAG_REALTIME) !=
+	     XFS_IS_REALTIME_INODE(ip))) {
+		error = filemap_write_and_wait(VFS_I(ip)->i_mapping);
+		if (error)
+			goto error_unlock;
+	}
+
 	tp = xfs_ioctl_setattr_get_trans(ip, pdqp);
 	if (IS_ERR(tp)) {
 		error = PTR_ERR(tp);
-- 
2.50.1 (Apple Git-155)

