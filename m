Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797916472;
	b=E1bMrPhbgZ5GALvnu5rlZPhcRaScBshpbGqEPzm+ReZNL3p+D28Rq7NbSRWa6IqwQe6N
	 vgL6au/MrHITM2D8uzR1xc/YppjY1mF4lwiy/kXpB1m/e019QaLbsG7zukabrvzZ3A08h
	 xi5lsU/Rqc/sh3eejD9NTSY9BevwUJg7gLXgdHq7bpYXdnHBNs1U+w1ApZRFjPDfWhQGk
	 IQoI3GSkr73JlV7HLW/O7X6N/tIx1UwCajdDdlMYbngRPUZD1bXqnAkLwFUfZuUIxmLC4
	 bvdnz2SZjEiIkb+GXHboShyaTrq8Mhx5X9CzJwuTG7EW92BDXv3jXqECWyuw17FFKxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797916472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8ndNUTZIRqRV98LMURlhBr+U2FOj1veJ8X5maaVAMEU=;
	b=zAUlssClZ+oWaVxYS1eQd6lfKMskzC0y1SIEKk2P2/VNHzvRXnBbGg3lXPuJwBeCV3Nw
	 cny/f5Z3jQ/RNKypN9D5XRvyobOYH33w5Jg4OS0oBOar/qEmF1Pz61RkKGxSMt3pgFp5J
	 Ok3Gzm0lrFG0JCMxuXIzuUZgIsqLpoB9M3DsxPPls8hqYiuUd8YyqAMmNFMLowkXUKPGk
	 nluCaPM+6X6OfwKWbwjkL4bZ6mKqpdwKzlMf7XEX+QZ0mVJx8KFXYciCol4KnG5Rnoy3G
	 1kodcsgPemmXleoTR06oh7oiBrMxVSZcBRLtIc7b4jnpka1cu/kKFdRIrEvPFNYqJTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h+KNN3jQ;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39AA1606A334
	for <linux-xfs@vger.kernel.org>; Tue, 22 Dec 2026 05:14:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39AA1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h+KNN3jQ
Received: by mail-pj2-f10.google.com with SMTP id 98e67ed59e1d1-3b50fdbb269so90383a91.1
        for <linux-xfs@vger.kernel.org>; Mon, 21 Dec 2026 21:14:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797916471; x=1798521271; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8ndNUTZIRqRV98LMURlhBr+U2FOj1veJ8X5maaVAMEU=;
        b=h+KNN3jQPlNl61K/UH9aZEFmtYfnm+ehnyR0A+ydJDa16O1ycxP5xm3+5awuY0dqxb
         0qczZKtY/m+O1AzAdVjq6al4OGag+PmhvX5SG2b+Ey4kRkmFWCh2kKx4V4zyq55fxfQs
         HwE39EU4NlAiqRIhDG9yFrgQ79pBRyWhIiG4uYxqVbLVxJ0Bnk5ZjF0JPf0+guMA+TXv
         nGWccv+H/mR6ZIr1XTAzPE/IqCT0KV2lUwtrBDBDP/Eg9aZYordp3HCi6zwFE/K+be6e
         +HCoKevB+LIBSLrZKXUt6FKdQSOdHnygr+dl4cxOSgHMdjkbmOEZXJy9vhJ91H+m/Eap
         PV3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797916471; x=1798521271;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8ndNUTZIRqRV98LMURlhBr+U2FOj1veJ8X5maaVAMEU=;
        b=NiTKU2hFaqQUqG8/XM2JBmMkcn2PvkOo9oK4plDnwDe0S7q4XxwIrV/J0uYVNGFFF9
         vBm1yghkLv+Shm1ihQIE8mLufRgkZSRgj8s/1e29gGcz/EwwZuMI0sDKWaANthif4IF8
         4suZyBs4xNwEVuXtJkH0ef7lIxve+fESQcKZa9Z9NR9nGkf+/G2p24goa2kgiSmiwgQ4
         hKB5v2hmiUvwMLckM8CP/LWNgyHiYOtXVxuXT4na70f/MdYhSn3BhtcLO/TtRSQYuwM+
         8GOjiT6QTTaDSh0ln8WhCIR2Kt12FiUOmbLLDgfFLwCICJv5cv1j3rs7fT+sVF5kr0ut
         0lLA==
X-Forwarded-Encrypted: i=1; AL+hErEQOPjZBXT24Y3id8BFZ9H8CVeD4ZEdQr5jP7W79oLQnjoMGXGpbLLZ2G8CkzsohpQFSp5ZDJmfhYE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEI5sfleQDqaxpOrxjjXNQ55yd5fBR9f5u9aSdgkWbwwRyht2ja
	NGoYS3j4Lp7wyzrHHw/YsuqqSEUU6/9QzCnLPBH6BI7nnrkuahuNfAVI
X-Gm-Gg: AZFdTZc5geXjlqDyhNLN12eBKzlRV9s/OP5FQ4V3xr13fJEoasVI89NA8URYtZ9F+PL
	9GTxPBB82ivF7PUniIqjguC9kuG4DjjdGwH88RXz/+SOQscKzbnAzssjybmW++HO06fZD+U8VUC
	YnC2qAwLkmG94TmRkCYIRiTjbbtFclgkbFA0LUR2dPB6OGzI0CPPAoNzpoPNGXXBriBYHbqgiLG
	zFvimTWEsKpY2v2UvgBRSvEqrtioWHM6hRuW3H4ZJsyNgSdzl4s7z3pyGuR3XPMlP0a8B1xax11
	iJkwAv2Ypc8lrz6uiiASRTa8gbfMRTtJV2Bs5GA4Xi197X+ksXAanH+jO5edCwlHFVTsNXAyq5E
	aNB/Gww8QkxyMm6eV8NAT4gzsRy1YgXY1Mc0L7XMZ+bj2Xdp7P4a7x55tramQRinoZfrIAnYlg6
	dqRM+5I3F4+NGMZN8d23qqpqAOD/i99zX3qmL22kv40vJbsThcf4No87dLsVkbfalM+s+/q4vIE
	IshDrjYZ69K4lqmziUNpmC/koWKXgLTeUgzJEUsjQkuv7pra0M1uiMrVPw3vfPRLIc1+uaDw6jA
	C/NTHSHaIgeAc9gYA3c3mANkVq9ESlYyqy2z5JxAZo/niTaWqKRtOjG1KpZ7xyX6hwEpyvPhE77
	3IJiIaiUDBsnTdYse8nmK9QgeTsYsrbE=
X-Received: by 2002:a17:90b:5110:b0:3b9:9dff:b5e8 with SMTP id 98e67ed59e1d1-3bbbb6b8c81mr871642a91.48.1797916471347;
        Mon, 21 Dec 2026 21:14:31 -0800 (PST)
Received: from localhost.localdomain ([14.116.239.33])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba3ab9bf0sm2846887a91.2.2026.12.21.21.14.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 21:14:31 -0800 (PST)
From: Ziheng Zhang <zyhengzhang@gmail.com>
To: Carlos Maiolino <cem@kernel.org>,
	"Darrick J . Wong" <djwong@kernel.org>
Cc: Allison Henderson <allison.henderson@oracle.com>,
	linux-xfs@vger.kernel.org,
	Ziheng Zhang <zyhengzhang@tencent.com>
Subject: [PATCH 3/4] xfs: bound trylock retries in dirtree repair iolock helpers
Date: Tue, 22 Dec 2026 13:14:12 +0800
Message-ID: <20261222051413.1429075-4-zyhengzhang@gmail.com>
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

xrep_dirtree_unlink_iolock() and xrep_dirtree_adopt_iolock() drop
sc->ip's IOLOCK_EXCL, acquire the parent or orphanage IOLOCK_EXCL, and
then try to reacquire sc->ip's IOLOCK_EXCL with xchk_ilock_nowait() in
an unbounded do-while(1) loop with delay(1).

Because down_write_trylock() does not queue a waiter or set
RWSEM_FLAG_WAITERS, a continuous stream of shared readers on sc->ip
starves the trylock indefinitely, keeping online directory tree repair
stuck in the retry loop while holding mnt_want_write_file().  Although
the comments above both helpers already referred to failing if the locks
could not be acquired in time, no timeout was enforced; update both
comments to document the -EINTR and -EDEADLOCK returns accurately.

Bound the nonblocking trylock retry window in both loops to HZ jiffies
and switch from delay(1) to schedule_timeout_killable(1) with an
immediate fatal_signal_pending() check.  Note that HZ bounds only the
trylock retry window, not the blocking lock acquisitions on dp/orphanage
or the blocking xchk_ilock(sc, XFS_IOLOCK_EXCL) before returning on
timeout.  Keeping that blocking reacquire matches the existing -EINTR
exit path, preserves the caller's IOLOCK -> trans -> ILOCK invariant
(xrep_dirtree_delete_path() and xrep_dirtree_move_to_orphanage()
unconditionally retake the transaction and ILOCK on error), and cannot
be starved by shared readers because dp/orphanage has already been
unlocked and down_write() queues a writer waiter with
RWSEM_FLAG_WAITERS.

Fixes: 3f31406aef49 ("xfs: fix corruptions in the directory tree")
Signed-off-by: Ziheng Zhang <zyhengzhang@tencent.com>
---
 fs/xfs/scrub/dirtree_repair.c | 52 +++++++++++++++++++++--------------
 1 file changed, 31 insertions(+), 21 deletions(-)

diff --git a/fs/xfs/scrub/dirtree_repair.c b/fs/xfs/scrub/dirtree_repair.c
index 1de4d9f1b616..58757548bfdb 100644
--- a/fs/xfs/scrub/dirtree_repair.c
+++ b/fs/xfs/scrub/dirtree_repair.c
@@ -351,14 +351,16 @@ xrep_dirtree_purge_dentry(
 /*
  * Prepare to delete a link by taking the IOLOCK of the parent and the child
  * (scrub target).  Caller must hold IOLOCK_EXCL on @sc->ip.  Returns 0 if we
- * took both locks, or a negative errno if we couldn't lock the parent in time.
+ * took both locks, -EINTR if killed, or -EDEADLOCK if both locks could not be
+ * acquired in time (leaving @sc->ip locked with IOLOCK_EXCL).
  */
 static inline int
 xrep_dirtree_unlink_iolock(
 	struct xfs_scrub	*sc,
 	struct xfs_inode	*dp)
 {
-	int			error;
+	unsigned long		deadline = jiffies + HZ;
+	int			error = 0;
 
 	ASSERT(sc->ilock_flags & XFS_IOLOCK_EXCL);
 
@@ -371,18 +373,21 @@ xrep_dirtree_unlink_iolock(
 	do {
 		xfs_ilock(dp, XFS_IOLOCK_EXCL);
 		if (xchk_ilock_nowait(sc, XFS_IOLOCK_EXCL))
-			break;
+			return 0;
 		xfs_iunlock(dp, XFS_IOLOCK_EXCL);
 
-		if (xchk_should_terminate(sc, &error)) {
-			xchk_ilock(sc, XFS_IOLOCK_EXCL);
-			return error;
-		}
+		if (xchk_should_terminate(sc, &error))
+			break;
 
-		delay(1);
-	} while (1);
+		schedule_timeout_killable(1);
+		if (fatal_signal_pending(current)) {
+			error = -EINTR;
+			break;
+		}
+	} while (!time_is_before_jiffies(deadline));
 
-	return 0;
+	xchk_ilock(sc, XFS_IOLOCK_EXCL);
+	return error ? error : -EDEADLOCK;
 }
 
 /*
@@ -647,14 +652,16 @@ xrep_dirtree_create_adoption_path(
 /*
  * Prepare to move a file to the orphanage by taking the IOLOCK of the
  * orphanage and the child (scrub target).  Caller must hold IOLOCK_EXCL on
- * @sc->ip.  Returns 0 if we took both locks, or a negative errno if we
- * couldn't lock the orphanage in time.
+ * @sc->ip.  Returns 0 if we took both locks, -EINTR if killed, or -EDEADLOCK if
+ * both locks could not be acquired in time (leaving @sc->ip locked with
+ * IOLOCK_EXCL).
  */
 static inline int
 xrep_dirtree_adopt_iolock(
 	struct xfs_scrub	*sc)
 {
-	int			error;
+	unsigned long		deadline = jiffies + HZ;
+	int			error = 0;
 
 	ASSERT(sc->ilock_flags & XFS_IOLOCK_EXCL);
 
@@ -665,18 +672,21 @@ xrep_dirtree_adopt_iolock(
 	do {
 		xrep_orphanage_ilock(sc, XFS_IOLOCK_EXCL);
 		if (xchk_ilock_nowait(sc, XFS_IOLOCK_EXCL))
-			break;
+			return 0;
 		xrep_orphanage_iunlock(sc, XFS_IOLOCK_EXCL);
 
-		if (xchk_should_terminate(sc, &error)) {
-			xchk_ilock(sc, XFS_IOLOCK_EXCL);
-			return error;
-		}
+		if (xchk_should_terminate(sc, &error))
+			break;
 
-		delay(1);
-	} while (1);
+		schedule_timeout_killable(1);
+		if (fatal_signal_pending(current)) {
+			error = -EINTR;
+			break;
+		}
+	} while (!time_is_before_jiffies(deadline));
 
-	return 0;
+	xchk_ilock(sc, XFS_IOLOCK_EXCL);
+	return error ? error : -EDEADLOCK;
 }
 
 /*
-- 
2.43.7

