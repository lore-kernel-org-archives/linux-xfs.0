Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798074963;
	b=wEn2LMcb6w9taFQwgkA0KxtUCslkgO+j3WkrHK2/DgjgxCWhqEwtQwq5pZAGeUfTy9Uv
	 Kh2crFuwC6/13urDZN9Mw3EUR0wcSxsNy6Dxz8p4zyl0V3CYTLg4fcxFLmSg3s6DFr4na
	 PJYn3y1t6p8eR/MDV2Rdxf1LFPgJhgu28J1Uw5sDinP23ZBhTKBeYJmji9QsD6k7bzSbj
	 5WHT9J1FHrQtr1mq5JuOnV+N4R5XW+y/TjRwicMHy3KG9cgwJLfq3oFcEdPkDZf5UqtOz
	 VHaaCO6wySKGBRXRHvm3YnRkvvJu1WOpGDG6nwEHdYZvHOEcR1Qx/wcADG0G4sxQgFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fOCuiH/EjMBb2z6qzXPP5NRcsJ8cnTOoIGUjUbjsX/I=;
	b=MOEK3Sr8mvGil5aRtHdzaec9jsbAgfpZcePvX3i9oCPuqUkk7w/FFqOSV5LAB715omfO
	 Hy47c+C8E4/XqDI4LFnSb22LqZY4wTf0R0he6/dCM9ANChiXSiyrPS2L94opy3lt7Pa4o
	 ATQPTF0e3k/DOCPuWM0Tibecze50s2ewoJLUCTrvevRw6Aj5vaR1r2DxbpkhaTBrYpVDX
	 tGwRfIR33iN97qUvoYw1aNEHcho9GUmA2ghDxgGdbkQPOWU9rUChYO7uk+VaUOhqtD4K2
	 Nmu1v+id7wI5hYB/9dt0jpVcVmIjtTnXKVsaoRFT8Rf5tXej4H/+YYHS4XkXl04lR5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qL372Nft;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF717606A31A
	for <linux-xfs@vger.kernel.org>; Thu, 24 Dec 2026 01:16:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF717606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qL372Nft
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso2344913eec.0
        for <linux-xfs@vger.kernel.org>; Wed, 23 Dec 2026 17:16:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798074962; x=1798679762; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fOCuiH/EjMBb2z6qzXPP5NRcsJ8cnTOoIGUjUbjsX/I=;
        b=qL372NftOHhE1ITCaR/4e+WGGTcETQ+dS7C/zQRiWkmP/8F/+oT3C/7JarpdWy9nQd
         PhZJ8pKT6w0WgKUX//saiR6CylcHiid/fUkNtPKYb6sa+Dxrvn+NJyuY9gbVaTWphfpW
         2LJBAMqQCpp+t6amMyForpn4j8WIluz9AjYhu/qQvboSBfeyisgtW+PjJnZKtjXGxXPJ
         pV/vG4rG4xVU294K4M3Od3PZLj/sKELOGZ7zllJumHEazLg4XXIPDPTpyhcZL9WcTu4V
         UhjVwoW1JjlS5DjvZGuSEv3GPjaKLKEyBcHeI5b4iyqwZwv9T8VW9pV6/m/0hREhI99j
         Q9Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798074962; x=1798679762;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fOCuiH/EjMBb2z6qzXPP5NRcsJ8cnTOoIGUjUbjsX/I=;
        b=KIvQc2uwgMOADov1G+FU50JoKWr9CA9b1sbwiNnLQCdVnlR9+Cj8FVADfUKpPhqxbF
         b6N5ir0FEz9rC5jClKDgVnyT0xJSRwxxjwNiIrhowe4POKN3eEQDqnf8CPbRw+BkMH5S
         /JnmAOBctbfe4TJFjOiE4qt/PXRI6msU+4S9abYHnbQxUigYXtZPIEHxkYtleTBh7P+h
         f4UINCLSN+rJXQiAIcUUftR8BTu3CC3ohExE7uCNMlHCtmA2R6DU/mC8DFoWnY/gneQC
         64A5u7Ee/Pc/jY7LUSiBxDN8JcfhzFr4EyLTVll1cGDpzp68LaW3PU1st2jKbuKTFRn0
         ZdTA==
X-Forwarded-Encrypted: i=1; AL+hErHIaFspEHjjkdHWdQaUlpYUrQhq18xMzSeoWcseVDHdBLZ1wqX7l5nznMph75tJmejaksrNgom9pB8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFT8VZMDUwkoD6qc/adKLUP20DxwTTGUfNeEAfNonnVufi+n/Db
	b/MHt6I2/InTYcfOl9+uXYDkNAJfIVUUaubwmvDca6acd6/h8BqDusHK4ILbqm3XNP4nSnzv
X-Gm-Gg: AZFdTZeCGw1HOxyW+5c/qrY5bb2ioP7ceGwELpZJDNjbcdLoLMahBo/rVcEwdF+Soiv
	L4F7fX8o9vg43kH+Y2uTUi5E59zFPBUbOoWDotIYr/aJu/MhHt/AqbBhK8/1joUmmLtIVL9odOl
	BetrgloEnMHVrq/psj1CZb+eTinwN5OXXOtCYuOQh+8YqqSKtfYPgD9H25+ith+nnHcIqoGyXyD
	s5HtVENS+iXM9A/ClO+5A13Yhmp5HWRUH6eZywR4q9J5vv1Gp8PYYtDXTYkV4ng0kuv0w+8PllO
	R+QUnC3wZNuEjf4G9E00OD+el9g8y1Afmz6Hpd3YfY2f3ACYRLlmagHgdGNttfyvOktJ6KqBPio
	DE+OmO02145wqp44qzB10+P10ltVZhvDea4aueKJqUJafJnwXUAsQmDaNFGyld0ldykZ0TqopDH
	Q5mWScYBj/WunQmy6CzTMScTs7KA+XfgkEV2IWve1bR0SCzEGokdDtmnWmwgqlu8k72cG8eTyjG
	URiIY7nfcp750nbSKh33WHc1qxpiYCHM3O74WKcMc0I9RBDdj5yrMBC7rPDULfybTVQ3Oz2dT3m
	LMCjTUVOwpuGp+rTfjtS0c+0Dq/1yXCaSIM3ydJ0hbCCkLftFzfoKxjcnAjXbOw3otBsxk88wG2
	iLWbDoYSUfUnGPSU=
X-Received: by 2002:a05:7301:1484:b0:386:9d4b:9403 with SMTP id 5a478bee46e88-38b278cb80amr10257008eec.19.1798074961914;
        Wed, 23 Dec 2026 17:16:01 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.134])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm46542996eec.18.2026.12.23.17.16.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 17:16:01 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] xfs: drain zoned writes before realtime flag changes
Date: Thu, 24 Dec 2026 09:15:57 +0800
Message-ID: <20261224011557.59398-1-zhuruofan.zrf@alibaba-inc.com>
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

When clearing the realtime flag on a zoned inode with no filedata, wait
for in-flight direct I/O and already-submitted writeback while holding
the inode lock and MMAPLOCK.  Do not start new writeback from here, as
the VFS inode lock and MMAPLOCK are held and starting writeback could
deadlock with zoned GC trying to acquire those locks.  Empty files can
clear the flag once their in-flight I/O has completed.

Fixes: 058dd70c65ab ("xfs: implement buffered writes to zoned RT devices")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/xfs/xfs_ioctl.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/fs/xfs/xfs_ioctl.c b/fs/xfs/xfs_ioctl.c
index c76e36d..ff5a116 100644
--- a/fs/xfs/xfs_ioctl.c
+++ b/fs/xfs/xfs_ioctl.c
@@ -815,6 +815,25 @@ xfs_fileattr_set(
 	if (isreg)
 		xfs_ilock(ip, XFS_MMAPLOCK_EXCL);
 
+	/*
+	 * Zoned writes drop their delalloc extents when submitted and only
+	 * record the real extent on completion, so xfs_inode_has_filedata()
+	 * can be false while zoned I/O is still in flight.  When clearing
+	 * the realtime flag, wait for in-flight direct I/O and already
+	 * submitted writeback to complete without starting new writeback
+	 * while holding the inode lock and MMAPLOCK.  Starting new zoned
+	 * writeback here could deadlock with zoned GC, which needs the same
+	 * locks to free zones.
+	 */
+	if (isreg && fa->fsx_valid && xfs_is_zoned_inode(ip) &&
+	    !(fa->fsx_xflags & FS_XFLAG_REALTIME) &&
+	    !xfs_inode_has_filedata(ip)) {
+		inode_dio_wait(VFS_I(ip));
+		error = filemap_fdatawait(VFS_I(ip)->i_mapping);
+		if (error)
+			goto error_unlock;
+	}
+
 	tp = xfs_ioctl_setattr_get_trans(ip, pdqp);
 	if (IS_ERR(tp)) {
 		error = PTR_ERR(tp);
-- 
2.50.1 (Apple Git-155)

