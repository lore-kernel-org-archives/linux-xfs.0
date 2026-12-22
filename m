Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797916475;
	b=g8SF/t4ZUJ0/lS2G9sWPeN07Dt3hEjr7vfk9MBgItMe4Et0Z1NlzrX5FUQtK/Q3EfjaA
	 HRtTszPWvP5J9WhsX2uqSAlZZ0OJx8gIoCIPPZb78gSof5I9Ji4inRsmLBMgs2CPRvx5U
	 bBBx+KA9sDKdwa1VazhFYsZoJ8rk9qrwMNRG22MSpXiMf0SWZliXFZEbsCZmWxgSmI4K7
	 g1oLYgaOIUETxBtchLUVfEqOKeMB/4d5hMDbq+VB5Oy9h0yp52ToynLZd3rwojN425kv9
	 iNwLhTVz5qHMT29QaX0eYiqyfsnW/hxRmqKgSs0Erlmh0WtU5csJqnNsoPJysErNyhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797916475;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bmHsFg+G9WzZxWaHphjv9CrPsSm3GC2xYUAauNoRKG0=;
	b=1Q738YKMQGkM+iul/hVz1ypfdNFGzJsxYuu+lkqvgPAqEw8DjFTj67SEprGwr83Smdsg
	 xIwnOQnBYHFi6+N9qPsvKy6+0KCJQR7w+bhygGTrZ1mD3SrAVVQx7ARmlzXW41dajz5XE
	 ud3bHetsIvZppMInT7cNiqYWR7eIesx14vjad6XWQtxOqF3nrKTVxNTJW8s7vwPkA0F9u
	 DNF+2m3Mz+DyZSYW+Lk39W8pRnilrJ2Pca/hKkkwJnObbSRncKg0m5K+DEkVQd4ky5/Ws
	 csPRvx+Uk2CPbInjGouBiumtV9K8bOFTsnNzanpbOXyal0+xyKpBq4xWnOCDqq+IxcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NxkbpNHQ;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B918B606A333
	for <linux-xfs@vger.kernel.org>; Tue, 22 Dec 2026 05:14:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B918B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NxkbpNHQ
Received: by mail-pj2-f5.google.com with SMTP id d9443c01a7336-2f7376b1b29so4309545ad.1
        for <linux-xfs@vger.kernel.org>; Mon, 21 Dec 2026 21:14:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797916474; x=1798521274; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bmHsFg+G9WzZxWaHphjv9CrPsSm3GC2xYUAauNoRKG0=;
        b=NxkbpNHQg0K48l+qiMXWqTFgJm7knl63sgxHB4Z2cappfu/bbmFOjmORC33nKORzeF
         foUhypgNEtfwJL7pTVUDqY5PhW/Odo0Og5Tyif7o3k6/j3fFUQBUohe5gc57Eqf0lrJm
         YOBmptCl8cpaWDxDiyIKPEfLhekAEt2p0BjDZAgfnhec5fU5wr18LwekpNtnc6PUfyVh
         ddEYYEYV7lhiKq20u76IzCiNEjERXnb2ORS4pi+DCkfgPjU4fI8yYBP+qwN3fCH3RKHk
         nDQguCM9FcJDo/CoWmrQyKQTS7BM8mSGPaRc4gzLHrnIo6qXwzmEGP/mD1m5i0H8Q6UL
         WYbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797916474; x=1798521274;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bmHsFg+G9WzZxWaHphjv9CrPsSm3GC2xYUAauNoRKG0=;
        b=jaUZXaNhQ2e5d6lxEO5v6z3QkHcUbZBkI5uLRVBisJBPbXB3SDHOZsODJ/8DJceyhP
         iTO3sLAd7RaBfadzY/8KOFF14KO7fG7pS4P8CiNsNyFlXHfTbYy1g8FSv4FSnDJXw2+H
         GACLJIpQRVqdegOIsjbyyaXUuOOoUr5XjMqQ91u8VkJtVyq/Dv5rmRVWeHhSwaw5+NjR
         +GPuOPnkrVgoyU7OlWu8ixDZcbyKIhLDMzH1X3llo2kEVSXJ7Jyvu5YQCYHqjJjjB6FN
         liJh7kNbs7msNcxhNCTIySaH8xdIaj1O6SPf+j+vvNv6+SsVk5hO5oSY+8DDfqslUpao
         vWNw==
X-Forwarded-Encrypted: i=1; AL+hErEVFpT10Kw48gYhkeN0pGPAwzBG/fEnpG1PSji5eGB4fYurN7HQYfClo194Dkm/cYXJNbu1T2ftyqk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKbecT7kCTIRanwCNut4qXc/06aGQhZa5KYAoMjYmwDs8ZxT4q
	xi1G1AYoa2SqM1aO/EjOxeIoA61mJUEuDkc3S7ZwKvBlRp5IYvrT7QAvv/lxydXXmYXfBg==
X-Gm-Gg: AZFdTZclEOIifsvU1P3Potc23EVbUpx8/Od5ivdZgjgkZs37oOX0ghptk8PecMZSj9T
	YJ95c/9AdAHv/H9Xb0L5ImT6DlhlxlQ/ZxE8ID8RH7itruxyYpeFMWvpIodJbUVO2LtZaSx6aRE
	H5kAYxTI6F3xBNIxXGh2XYQrjmy2p6raDBVqP0BmEgVHt3IeN6hx0W0IgcfCFVz5ZHPXGMPcJbG
	PoKn/9dDKJp2O+8vIx5xNhDfAiqq3wNROydgLqX6pSpfpjEpKgu9qjgq5E8lmnxv8Vbm7isUf16
	bLH68zNhDBB413SzCyLmp+T+Vd4XDZfpMWN8WLlpdA7phSbbPkX1HxiVm3Sy3rJ+WdmW4RAckNF
	PCGhMyDF40GR6GLslUG24E3+YAYqoySn5Rhedzjou7EMHVkbRlfLiy8m7VbcShg327sB3/yqYz5
	cX9ubqfO2t8fge9SGGkQXvuA3AHyuGDdSNtZpTJuOa/8R/F/CDCx0TAIsE5DgfXmSvbtomLalhq
	iPR/XMZMDGkl/wqbNt3TPTx4/AKoV5vDwaU6NkiIM+3wvONo0GQf5nuavNAMeRG/4xrJxoU9wch
	zFkEKaYVapvuWiTf7SJ2hNqRl+N1rSqEgPqM9mFqMdNFFE+/seNTx2FFmXuHaD1UDrMY6ZchCFk
	O19JxEt3jfA==
X-Received: by 2002:a17:90a:eb03:b0:3b3:cae0:2b6c with SMTP id 98e67ed59e1d1-3bbbb7c28ddmr653675a91.34.1797916473904;
        Mon, 21 Dec 2026 21:14:33 -0800 (PST)
Received: from localhost.localdomain ([14.116.239.33])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba3ab9bf0sm2846887a91.2.2026.12.21.21.14.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 21:14:33 -0800 (PST)
From: Ziheng Zhang <zyhengzhang@gmail.com>
To: Carlos Maiolino <cem@kernel.org>,
	"Darrick J . Wong" <djwong@kernel.org>
Cc: Allison Henderson <allison.henderson@oracle.com>,
	linux-xfs@vger.kernel.org,
	Ziheng Zhang <zyhengzhang@tencent.com>
Subject: [PATCH 4/4] xfs: bound trylock retries in metapath ilock helpers
Date: Tue, 22 Dec 2026 13:14:13 +0800
Message-ID: <20261222051413.1429075-5-zyhengzhang@gmail.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261222051413.1429075-1-zyhengzhang@gmail.com>
References: <20261222051413.1429075-1-zyhengzhang@gmail.com>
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

From: Ziheng Zhang <zyhengzhang@tencent.com>

xchk_metapath_ilock_both() and xchk_metapath_ilock_parent_and_child()
lock the metadata directory parent ILOCK_EXCL and then attempt
xfs_ilock_nowait() for the child inode's ILOCK_EXCL in an unbounded
while(true) loop with delay(1).

Because down_write_trylock() does not place a writer barrier on the
child's i_lock rwsem, a continuous stream of ILOCK_SHARED readers on the
child inode (which in xrep_metapath_try_unlink() can even be an
arbitrary user file pointed to by a corrupt metadata directory entry)
prevents the trylock from succeeding.  In the repair callers
(xrep_metapath_try_link() and xrep_metapath_try_unlink()), a permanent
log transaction sc->tp is already allocated before entering the loop, so
prolonged retries also pin log reservation and mnt_want_write_file().

Bound the nonblocking trylock retry window in both helpers to HZ
jiffies, replace delay(1) with schedule_timeout_killable(1) and an
immediate fatal_signal_pending() check, and return -EDEADLOCK on
timeout.  Note that HZ bounds only the trylock retry window, not the
blocking ILOCK acquisition on the parent mpath->dp.  In xchk_metapath(),
mirror xchk_directory() and xchk_parent() by marking the scrub
incomplete and returning 0 if -EDEADLOCK persists under XCHK_TRY_HARDER;
repair callers propagate -EDEADLOCK to xrep_attempt() after cancelling
sc->tp.

Fixes: b3c03efa5972 ("xfs: check metadata directory file path connectivity")
Fixes: 0d2c636e489c ("xfs: repair metadata directory file path connectivity")
Signed-off-by: Ziheng Zhang <zyhengzhang@tencent.com>
---
 fs/xfs/scrub/metapath.c | 37 ++++++++++++++++++++++++-------------
 1 file changed, 24 insertions(+), 13 deletions(-)

diff --git a/fs/xfs/scrub/metapath.c b/fs/xfs/scrub/metapath.c
index eb987f8c994d..b10bb96c3de3 100644
--- a/fs/xfs/scrub/metapath.c
+++ b/fs/xfs/scrub/metapath.c
@@ -267,16 +267,18 @@ xchk_setup_metapath(
 /*
  * Take the ILOCK on the metadata directory parent and child.  We do not know
  * that the metadata directory is not corrupt, so we lock the parent and try
- * to lock the child.  Returns 0 if successful, or -EINTR to abort the scrub.
+ * to lock the child.  Returns 0 if successful, -EINTR if killed, or
+ * -EDEADLOCK if the child lock could not be acquired in time.
  */
 STATIC int
 xchk_metapath_ilock_both(
 	struct xchk_metapath	*mpath)
 {
 	struct xfs_scrub	*sc = mpath->sc;
+	unsigned long		deadline = jiffies + HZ;
 	int			error = 0;
 
-	while (true) {
+	do {
 		xfs_ilock(mpath->dp, XFS_ILOCK_EXCL);
 		if (xchk_ilock_nowait(sc, XFS_ILOCK_EXCL)) {
 			mpath->dp_ilock_flags |= XFS_ILOCK_EXCL;
@@ -287,11 +289,12 @@ xchk_metapath_ilock_both(
 		if (xchk_should_terminate(sc, &error))
 			return error;
 
-		delay(1);
-	}
+		schedule_timeout_killable(1);
+		if (fatal_signal_pending(current))
+			return -EINTR;
+	} while (!time_is_before_jiffies(deadline));
 
-	ASSERT(0);
-	return -EINTR;
+	return -EDEADLOCK;
 }
 
 /* Unlock parent and child inodes. */
@@ -335,6 +338,11 @@ xchk_metapath(
 	xchk_trans_alloc_empty(sc);
 
 	error = xchk_metapath_ilock_both(mpath);
+	if (error == -EDEADLOCK && (sc->flags & XCHK_TRY_HARDER)) {
+		xchk_set_incomplete(sc);
+		error = 0;
+		goto out_cancel;
+	}
 	if (error)
 		goto out_cancel;
 
@@ -578,8 +586,9 @@ xrep_metapath_try_link(
 /*
  * Take the ILOCK on the metadata directory parent and a bad child, if one is
  * supplied.  We do not know that the metadata directory is not corrupt, so we
- * lock the parent and try to lock the child.  Returns 0 if successful, or
- * -EINTR to abort the repair.  The lock state of @dp is not recorded in @mpath.
+ * lock the parent and try to lock the child.  Returns 0 if successful, -EINTR
+ * if killed, or -EDEADLOCK if the child lock could not be acquired in time.
+ * The lock state of @dp is not recorded in @mpath.
  */
 STATIC int
 xchk_metapath_ilock_parent_and_child(
@@ -587,9 +596,10 @@ xchk_metapath_ilock_parent_and_child(
 	struct xfs_inode	*ip)
 {
 	struct xfs_scrub	*sc = mpath->sc;
+	unsigned long		deadline = jiffies + HZ;
 	int			error = 0;
 
-	while (true) {
+	do {
 		xfs_ilock(mpath->dp, XFS_ILOCK_EXCL);
 		if (!ip || xfs_ilock_nowait(ip, XFS_ILOCK_EXCL))
 			return 0;
@@ -598,11 +608,12 @@ xchk_metapath_ilock_parent_and_child(
 		if (xchk_should_terminate(sc, &error))
 			return error;
 
-		delay(1);
-	}
+		schedule_timeout_killable(1);
+		if (fatal_signal_pending(current))
+			return -EINTR;
+	} while (!time_is_before_jiffies(deadline));
 
-	ASSERT(0);
-	return -EINTR;
+	return -EDEADLOCK;
 }
 
 /*
-- 
2.43.7

