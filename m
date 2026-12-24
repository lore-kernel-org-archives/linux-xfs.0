Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078411;
	b=0AGQttL+939SojdBuSfHvoo6SuyMkb4LJoya5xJLnljomSklHhicx2Qj8qpMNbPlJvhm
	 vJmh0vvNSmk78QSpgNVzP0bsiM481xiaJfUVZpmFmGlsE3H1/Q08kBSK8XC6244TexEHn
	 2jAbrYcqhGXcnWFysNM4fX4s9Is9dTf07whNSX9Ogk08z3dsnGbYjfOa/AsLGhV8NTWY4
	 kMhV3yEJ7rv7ZAn5i+VxSA5Y7q+IkI+VpKzWtjtycljVpAli2WBKbSgCOMxNuTEvUajYL
	 1pcjAcqPydn5GvTuglQIlxTqTpAls1MdEEBnsMm4RJHbi3Of76Kc4AO4KQB/sHtXmBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fneJohRJPXtlnrveK6+jI0wAcYVzoU9WqWCSqab0FSs=;
	b=z06TyE4xHEJ1MEiRI4pRz5UFMaBSTM4qFt4L/vOaFWTFfSKtY2wc4vOJ47FBzTXcEvVS
	 SeGcRIRG+zWOS7S9OQZ+h71Vgy6Gk5Kq0OMuE3GGU1PxtLYdteDOPuuzdFSOLNVru9RpR
	 AbfN2NuAc42Jr6lIpbR4bio0sxpp7Ft/Y2fjc9r2ggBRKNeQoNyruGUX2CDHeryJ508x5
	 Ba+Mv2gNTgCKObRTxeZrep+toXSHCUEU+JxySmfJltjrT16eAI0xG7LpJe3RwsqvtCF8/
	 jseX+RjeVeF/mv2qFI847PIRlaiehhRRGwbAo9yNWXaCjCb8AB/PqytgbvVuqMIVKhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iE06RKxZ;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AE7F606A339
	for <linux-xfs@vger.kernel.org>; Thu, 24 Dec 2026 02:13:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AE7F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iE06RKxZ
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38af265f23cso4790243eec.1
        for <linux-xfs@vger.kernel.org>; Wed, 23 Dec 2026 18:13:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798078410; x=1798683210; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fneJohRJPXtlnrveK6+jI0wAcYVzoU9WqWCSqab0FSs=;
        b=iE06RKxZtbskuLNYwlIy3oTRc1UDk3g0F8nomXxuTVM8Goy9d3QdWPpLCZaQIzviUm
         2zgCfrZzdutYl2/R70R7b95uLxcVRpPU+vME9J+l45Ytqf+vD3hIhB3mni/zsxkNNju9
         LRr11U8YirrJHRr4zx6xhPxN1Dsda9ADzU8w0F+sSikcZr3Row7mPhfOOnpgWsYct2CQ
         r/9HFP7oaIsed6vX1mRZY8EvcgLKvHUWkkWW5/U2EFD5a1/vpqLdFh9V0Y0tXQKAlANL
         Ei3MhCgRwICy3hpK2ZIO86TAjS1GPSnWZk4cvzK3qDDouMx3jjUz4M19g9RtVLJqPn5P
         ntiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798078410; x=1798683210;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fneJohRJPXtlnrveK6+jI0wAcYVzoU9WqWCSqab0FSs=;
        b=SgrClP/9roBJVu2a4gaAESN9JXIg83I87h44sDM5aBnj9Ki+nfAeJ4+KsLJAb0Epjk
         pd6HunPAwAx3Jif45nQpoNzRqhW7b/IhmMJdBLsFM8U7yoSsSzBtZtDruPl/9fFmEyd9
         XjfWiiV+6IhiVaPV1xgeXj/uvof1SPxhvdY9bFPc6bzKSYyemZ/YjyXCeLL1kYVFRsWI
         aKMFgiPJ7J27HCgdO+08C0SI5ty2P+5x5TP87z6cilk/phRqpOwGl6qEZQiRwtb2KxDc
         Tqr9h/GnoYe7UhWYycmXoNdMJvwB9CZDWwpe8M7+jx1DPGsuZqaf2C3tXhcHQ7C5UABU
         9Uhg==
X-Forwarded-Encrypted: i=1; AL+hErHa7lCeNbKcXql63jkB68fA20BnzL+IRQn6oaZ6LXw3NiRfh6Qt6qpJ7XNPvpMksEeD3woOlgjeP0c=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1WSjlCbC6ZfBot4Xdc462jjeODWV+HH3EeSXqiP79gOe9SPpe
	w3148W53nhFdbBqbIjCsPgQ+o/YudTJwZWwc9V2y3b9pyoLAH4ELFE6b3Z7PKAKaEOQQYOO7
X-Gm-Gg: AZFdTZdydkWasmdy3pa3hDp6RiviWUKcWXozEBFrVovE7gWpH/IN5+3vHuK0MPfyEHz
	lJqJB6NhJCzHTug5O3Rbx3fV7JzaCsyub4iEb5gv1QWvCLGZsNZ0/Mgj6ZfkvNffmjetKX00KLD
	tb7DAiqomCBn9ncDNl+xD52LV0k6Cq5AoRnNOdVM/1Z6b2sX3IwwJgogoIQmVB97HntU3ku8hUk
	K3aMi0NdaFURMeHxTZ172n0ubxQ9yXbO+FxAH46TK2btj7sYirl4JDen7/t1lsd70WLO7rSt7RR
	NX18FPH/4qzi6lZWEMNwDDGhBSw+zgbABJmYzKA4H4ZImD15th/9boQL29r7hPsnPRh/fD8YB7j
	zA54kew7Z7hDGz0dTsdsFsW9mXf/bWlwkjA4xtzsiUDEN5H7L1IUXFkPK4JUPixwwj+kLu24aFG
	2lRgzqP15hraAA0QgzYnpmp5TvgoEk0iPccN+r+VbfAXdeebUL7SAL8x9HmWpxuccVDgJt3W5U9
	m1TRw3/6M4WoobogZC0sj51Yj5c4Vr9HFNfuPyD2K6iP/qc1/1VBn66pjozcZ6iEiLE5Oa8oa+d
	B8gvcUI1aytI4Dk7TlPKirwEEuT40eo4mTK9GIKrPXhFdytS5J+2KQ9Rbapnp6wI0jHPYrqPaSa
	Ak9K6r3hOmksazCc=
X-Received: by 2002:a05:7300:6da2:b0:38d:d75:c300 with SMTP id 5a478bee46e88-38d0d75ce71mr5264255eec.32.1798078410335;
        Wed, 23 Dec 2026 18:13:30 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.133])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm57846101eec.24.2026.12.23.18.13.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 18:13:30 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4] xfs: prevent realtime flag changes while zoned writes are in flight
Date: Thu, 24 Dec 2026 10:13:25 +0800
Message-ID: <20261224021325.57820-1-zhuruofan.zrf@alibaba-inc.com>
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
extents on submission and only record the real extent on completion, so
xfs_inode_has_filedata() can be false and userspace can clear
FS_XFLAG_REALTIME while the write is in flight.  The zoned ioend then
completes through xfs_end_ioend_write_zoned() on an inode that is no
longer realtime, or takes the non-zoned completion path and loses the
write and the open zone reference.

Fix this without starting or waiting for buffered writeback under the
inode lock and MMAPLOCK, which can deadlock with zoned GC that needs
those locks to free zones.  Wait for in-flight direct I/O when clearing
the realtime flag on a zoned inode with no extents, and in
xfs_ioctl_setattr_xflags() reject the flag change under XFS_ILOCK_EXCL
while the mapping still has pages under writeback.  Once writeback has
finished, the real extent is recorded or will make the existing
filedata check reject the change.

Fixes: 058dd70c65ab ("xfs: implement buffered writes to zoned RT devices")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/xfs/xfs_ioctl.c | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/fs/xfs/xfs_ioctl.c b/fs/xfs/xfs_ioctl.c
index c76e36d..ff7679f 100644
--- a/fs/xfs/xfs_ioctl.c
+++ b/fs/xfs/xfs_ioctl.c
@@ -562,6 +562,17 @@ xfs_ioctl_setattr_xflags(
 		if (xfs_inode_has_filedata(ip))
 			return -EINVAL;
 
+		/*
+		 * Zoned writeback drops the delalloc extent before submitting
+		 * the bio and records the real extent only on completion.
+		 * Refuse the realtime flag change while buffered writeback
+		 * for this inode is still in flight.
+		 */
+		if (xfs_is_zoned_inode(ip) &&
+		    mapping_tagged(VFS_I(ip)->i_mapping,
+				   PAGECACHE_TAG_WRITEBACK))
+			return -EINVAL;
+
 		/*
 		 * If S_DAX is enabled on this file, we can only switch the
 		 * device if both support fsdax, and the zoned code does not.
@@ -815,6 +826,25 @@ xfs_fileattr_set(
 	if (isreg)
 		xfs_ilock(ip, XFS_MMAPLOCK_EXCL);
 
+	/*
+	 * Zoned direct I/O submits writes during submission and records the
+	 * real extent only on completion, so xfs_inode_has_filedata() can be
+	 * false while direct I/O is still in flight.  When clearing the
+	 * realtime flag on a zoned inode, wait for in-flight direct I/O
+	 * before checking the flag below.  Buffered writeback is checked
+	 * under XFS_ILOCK_EXCL in xfs_ioctl_setattr_xflags().
+	 */
+	if (isreg && fa->fsx_valid && xfs_is_zoned_inode(ip) &&
+	    !(fa->fsx_xflags & FS_XFLAG_REALTIME)) {
+		bool wait_dio;
+
+		xfs_ilock(ip, XFS_ILOCK_SHARED);
+		wait_dio = !ip->i_df.if_nextents;
+		xfs_iunlock(ip, XFS_ILOCK_SHARED);
+		if (wait_dio)
+			inode_dio_wait(VFS_I(ip));
+	}
+
 	tp = xfs_ioctl_setattr_get_trans(ip, pdqp);
 	if (IS_ERR(tp)) {
 		error = PTR_ERR(tp);
-- 
2.50.1 (Apple Git-155)

