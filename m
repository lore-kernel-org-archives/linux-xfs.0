Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797916470;
	b=Ph+vWKDY/9AImXQuhWDvqoFlkgAL4z+/6rikijNVGwGi9JzY9DslC5es4sKhku4Q+27+
	 aNKW4Z5qHFOCKcREmZDvn0Wqb1m3ur/uylbnRIljg+skcex3Cnh+W4zxRnP34XUJ0sYye
	 RViJCmp17sFA3WS5Zs/uVmarzgSqjEzR9dltt/e5XMurvWTgou+9IvWK21HIBqH5ztbLw
	 lC7/iNIef77l3qVuBkQfcFIM7Y7RgZaNYREOvLu2PVrh48oZUX1Ppoih7tJb5b03bztH6
	 SNed8MIodtPCEJKU+SpKgRZJCFCT70A4P9DmpDdORtXX7Br09NmM2w9h0uczX+kax4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797916470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5Qg6qwYRVcWY5Bgal3Z6kYCdyX4GQUsOJJOZoy96h3I=;
	b=u2HPA67YnIkjfjyuvOX9lH+7c7oKgvbShW+GzLXpx5bWqew+5YNyEpKHxT4EtHUHjAzh
	 q/Olhtxsm/h7HQSHo8sx/zZY77PEOD+O2zqlOiVC3Hv950rd1BvmnBUk1vYcyqj5xuCwi
	 6V+wFA06Xth292rOG9tmhaQTmPi4T6z8FN+6rSo3PkxqPqvhj2HCUgzlOMg5UJrHanrvd
	 etIaAIiQJ7A0OwYZkP3lWEExi2diA4u8SKy7czcL5NzsT32ImSEmqqM+joPypxWwVtFXN
	 Abkc7tJ/nRjmSlNBecySTz0qg/iOTf6DhaHmSxBjxgXCh5CHtarfVoF4cnKL8RsbooQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NVP7EZkr;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EAFE606A334
	for <linux-xfs@vger.kernel.org>; Tue, 22 Dec 2026 05:14:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EAFE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NVP7EZkr
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so209965a91.3
        for <linux-xfs@vger.kernel.org>; Mon, 21 Dec 2026 21:14:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797916469; x=1798521269; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Qg6qwYRVcWY5Bgal3Z6kYCdyX4GQUsOJJOZoy96h3I=;
        b=NVP7EZkrpR73kQpG7thch1bgDud6weJMiMJrQYFvlK0N9Epf0C3Y9DCGqKgD3R9H+4
         6ZVpJujiPUQ3690G6JpXhEfpTnVAp3MkkB6NcjvjbgdK0zUTQuEwI0lZ/xCq+N5m40Mh
         p3AfpRxehPqszIbzOdGlRJ38QbRM8AFydFtbDLcNjXbvJzl9Iyad7HoTAaUH5Iyi0EGS
         eSeeufQ7fSRkBLSPNzeWDTMSQyXTJvqmoBDW0yFA0exKgl51lwPne93vPbtlnQple+Bx
         1NB17QYx6BB3lMGi+Ae4//+lbYX3S6gbDRTIrJ3ac7I/zG9jFFi4013WiahyHzMuUEl9
         FoIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797916469; x=1798521269;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5Qg6qwYRVcWY5Bgal3Z6kYCdyX4GQUsOJJOZoy96h3I=;
        b=I1/3UT3js9l8uip2XWIhkRM5vuhDwlph+zUw2s0qJm0aDG7lp0PB8JCjNCLLgHyaz4
         mgAvscKr6muszOnKxPeih1g0Q0a4noY3WvQo8ZEq+tFDy7kgQic7S9Ecy4R5owxlzNWy
         7NMECCUl6EYtQNM8F3i9aqjQXCx0nDcjY579OsjFNBeXDjzr1rZKjUSMkp2Fg95uzABY
         8e05jrZK0VKkRZKuYULwJfSJXSAZLPjXFntXOACDqx4Wl2kAS5ZOQcTTPCpEdzU0eHdQ
         onSj+Zr+7XqyNDHO6oixJukn1WoTqgUTEWJjHENEKlz0Foq7NPyI71cRBwPxM3qa/l/M
         YgUg==
X-Forwarded-Encrypted: i=1; AL+hErHvpVDz7WmW5z14ruCX3a09lxgEor7oHWwDiAlCN+rq551cb6JFx3PS6hRq4wOA4ISOXhimzceuXbo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJKHNK3aAEh5kyymbZtzEPMbe6r1lpOOK9/3BpDQvwZROHIQiQ
	nkIxtiiShjd7gcSo2DKlS1gBgZW/2Gqcv3DFOT75JJjX2etwlgJ8ijFN
X-Gm-Gg: AZFdTZft9yKwfd2z+8+I6khkKq3YIcd4QEQUEHBcO2Q2TO4HP3yXhOb6cU7Dy8dODeA
	Uc7CbkgVpm7iVTAYb+rpV9Uq5DkWMRZVmXX5ZlAnXxCfAsmJfgkTr9crfI8COKM4oMhqkmfF9Is
	PBD14Xe6j8QJQjpKN/wwZbbGww2G5+8CR2yKNwHMazsJ5n0+Z6OlAK14Yj5yFO0cD2SJEf0iK0t
	KqSuQf+Ob/q7A9qLVvHWKgyJgdDo5uYtdoBoaNICHfxi6THC676oNGvgmrGtKZHw+eabqSINxIv
	4fTOFEm2T1oNwWFO3C4AoxuCbOYMqXs7JLa+WHiPGrteFkW1fT7TnDvaDL/W5YKUYu2tG8vAvfi
	U4bZfQ9L05IZ8D6El5qoplSW+LekM27+KLOpxw25BFxSyqK7QOiSGJ/3JB5YZUdnwWZpq8PTj20
	cYOrhEmHo9l37o26vec+03CmNUpdKdJxvcSV/IE2jRy5lyPVSeJaMdSWBgow40+v9/fJHuB5CKU
	veLYznaxrsZ+bgrBNIUKNcsTPR6wfrO9I0Y5hszsPPcF38/lz81snVKO3y3yUprcVVCluKORfbl
	o+aE1/lG9EA4M4w9vikmzd+KsDleiujEUTmFLkxYeC0MRkqv44hWNo2Byqdpz3RER+MwMFGBqo3
	TyYWHJIk8NJXiFHyH+aI6QLq9h3ulvTk=
X-Received: by 2002:a17:90b:3850:b0:3bb:c456:a8cf with SMTP id 98e67ed59e1d1-3bbc456b1cfmr385580a91.62.1797916469400;
        Mon, 21 Dec 2026 21:14:29 -0800 (PST)
Received: from localhost.localdomain ([14.116.239.33])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba3ab9bf0sm2846887a91.2.2026.12.21.21.14.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 21:14:29 -0800 (PST)
From: Ziheng Zhang <zyhengzhang@gmail.com>
To: Carlos Maiolino <cem@kernel.org>,
	"Darrick J . Wong" <djwong@kernel.org>
Cc: Allison Henderson <allison.henderson@oracle.com>,
	linux-xfs@vger.kernel.org,
	Ziheng Zhang <zyhengzhang@tencent.com>
Subject: [PATCH 2/4] xfs: bound trylock retries in xrep_orphanage_iolock_two()
Date: Tue, 22 Dec 2026 13:14:11 +0800
Message-ID: <20261222051413.1429075-3-zyhengzhang@gmail.com>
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

xrep_orphanage_iolock_two() acquires XFS_IOLOCK_EXCL on both the
orphanage directory (/lost+found) and the scrub target inode using
nonblocking xfs_ilock_nowait() in an unbounded loop with delay(1).

Because down_write_trylock() never joins the rwsem wait queue and never
sets RWSEM_FLAG_WAITERS, a continuous stream of shared readers (such as
concurrent FIEMAP, read, or readdir callers) on either the orphanage or
the scrub target prevents the trylock from ever succeeding.  Without an
external SIGKILL, the retry loop makes no progress while holding
mnt_want_write_file() (blocking fsfreeze and read-only remount).  Even
with SIGKILL, delay(1) sleeps uninterruptibly and xchk_should_terminate()
only checks for fatal signals once every 100 iterations.

Align xrep_orphanage_iolock_two() with existing bounded trylock helpers
in scrub (such as xchk_dir_trylock_for_pptrs() and
xrep_dinode_trylock_directory()): bound the nonblocking trylock retry
window to HZ jiffies, sleep with schedule_timeout_killable(1) followed
by an immediate fatal_signal_pending() check, and return -EDEADLOCK on
timeout so xrep_attempt() can retry under XCHK_TRY_HARDER or exit
cleanly to userspace.  Also update the stale comment in
xrep_orphanage_iolock_two(): callers have already dropped sc->tp before
invoking it; nonblocking locking is needed because the directory
hierarchy between the orphanage and @sc->ip may be corrupt.

Update xrep_nlinks_repair_inode() to peek at the observed link counts
under @ip's XFS_ILOCK_SHARED and xnc->lock before locking the orphanage
so non-orphaned inodes do not contend on /lost+found or abort the entire
NLINKS walk when busy, while preserving the ILOCK -> xnc->lock ordering
and avoiding the transient zero-parent window between rename's -1 and +1
dirent hooks; retry once with the orphanage locked only if the inode
becomes orphaned concurrently.  Also mark XFS_SCRUB_OFLAG_INCOMPLETE in
xrep_attempt() if a XFS_SCRUB_IFLAG_FORCE_REBUILD repair gives up after
a second -EDEADLOCK so userspace can detect an incomplete rebuild.

Fixes: 1e58a8ccf259 ("xfs: move orphan files to the orphanage")
Signed-off-by: Ziheng Zhang <zyhengzhang@tencent.com>
---
 fs/xfs/scrub/nlinks_repair.c | 53 +++++++++++++++++++++++++++++++++---
 fs/xfs/scrub/orphanage.c     | 28 +++++++++++++------
 fs/xfs/scrub/repair.c        |  5 ++++
 3 files changed, 73 insertions(+), 13 deletions(-)

diff --git a/fs/xfs/scrub/nlinks_repair.c b/fs/xfs/scrub/nlinks_repair.c
index 09e097e16689..ec5c16c920b7 100644
--- a/fs/xfs/scrub/nlinks_repair.c
+++ b/fs/xfs/scrub/nlinks_repair.c
@@ -95,6 +95,8 @@ xrep_nlinks_repair_inode(
 	struct xfs_inode	*ip = sc->ip;
 	uint64_t		total_links;
 	uint64_t		actual_nlink;
+	bool			want_orphanage = false;
+	bool			tried_orphanage = false;
 	bool			orphanage_available = false;
 	bool			dirty = false;
 	int			error;
@@ -108,11 +110,44 @@ xrep_nlinks_repair_inode(
 		return 0;
 
 	/*
-	 * If the filesystem has an orphanage attached to the scrub context,
-	 * prepare for a link count repair that could involve @ip being adopted
-	 * by the lost+found.
+	 * Peek at the observed link counts under @ip's ILOCK_SHARED before
+	 * taking any IOLOCKs so we only contend on the orphanage IOLOCK when
+	 * @ip actually looks orphaned.  Holding @ip's ILOCK preserves the
+	 * ILOCK -> xnc->lock ordering and avoids observing the transient
+	 * zero-parent state between rename's -1 and +1 dirent hooks.  We
+	 * recheck under @ip's IOLOCK_EXCL + ILOCK_EXCL below in case the
+	 * file's parent links changed after dropping ILOCK_SHARED.
 	 */
 	if (xrep_orphanage_can_adopt(sc)) {
+		xchk_ilock(sc, XFS_ILOCK_SHARED);
+		mutex_lock(&xnc->lock);
+		if (xchk_iscan_aborted(&xnc->collect_iscan)) {
+			mutex_unlock(&xnc->lock);
+			xchk_iunlock(sc, XFS_ILOCK_SHARED);
+			return -ECANCELED;
+		}
+		error = xfarray_load_sparse(xnc->nlinks, I_INO(ip), &obs);
+		mutex_unlock(&xnc->lock);
+		actual_nlink = VFS_I(ip)->i_nlink;
+		xchk_iunlock(sc, XFS_ILOCK_SHARED);
+		if (error)
+			return error;
+
+		want_orphanage = xrep_nlinks_is_orphaned(sc, ip,
+							 actual_nlink, &obs);
+	}
+
+retry:
+	orphanage_available = false;
+	dirty = false;
+
+	/*
+	 * If the filesystem has an orphanage attached to the scrub context and
+	 * @ip appears orphaned, prepare for a link count repair that will move
+	 * @ip to lost+found.
+	 */
+	if (want_orphanage) {
+		tried_orphanage = true;
 		error = xrep_orphanage_iolock_two(sc);
 		if (error)
 			return error;
@@ -183,8 +218,18 @@ xrep_nlinks_repair_inode(
 
 	/*
 	 * Decide if we're going to move this file to the orphanage, and fix
-	 * up the incore link counts if we are.
+	 * up the incore link counts if we are.  If @ip became orphaned after
+	 * our initial peek above, drop our locks and retry once with the
+	 * orphanage locked.
 	 */
+	if (!tried_orphanage && xrep_orphanage_can_adopt(sc) &&
+	    xrep_nlinks_is_orphaned(sc, ip, actual_nlink, &obs)) {
+		xchk_trans_cancel(sc);
+		xchk_iunlock(sc, XFS_ILOCK_EXCL | XFS_IOLOCK_EXCL);
+		want_orphanage = true;
+		goto retry;
+	}
+
 	if (orphanage_available &&
 	    xrep_nlinks_is_orphaned(sc, ip, actual_nlink, &obs)) {
 		/* Figure out what name we're going to use here. */
diff --git a/fs/xfs/scrub/orphanage.c b/fs/xfs/scrub/orphanage.c
index d8e1457f0d5e..6cd62d820adf 100644
--- a/fs/xfs/scrub/orphanage.c
+++ b/fs/xfs/scrub/orphanage.c
@@ -241,31 +241,41 @@ xrep_orphanage_iunlock(
 	sc->orphanage_ilock_flags &= ~ilock_flags;
 }
 
-/* Grab the IOLOCK of the orphanage and sc->ip. */
+/*
+ * Grab the IOLOCK of the orphanage and sc->ip.  Returns 0 if both locks were
+ * acquired, -EINTR if killed, or -EDEADLOCK if the locks could not be acquired
+ * in time.
+ */
 int
 xrep_orphanage_iolock_two(
 	struct xfs_scrub	*sc)
 {
+	unsigned long		deadline = jiffies + HZ;
 	int			error = 0;
 
-	while (true) {
+	do {
 		if (xchk_should_terminate(sc, &error))
 			return error;
 
 		/*
-		 * Normal XFS takes the IOLOCK before grabbing a transaction.
-		 * Scrub holds a transaction, which means that we can't block
-		 * on either IOLOCK.
+		 * Because the directory tree may be corrupt, we do not know
+		 * the hierarchy between the orphanage and @sc->ip and cannot
+		 * safely block on both IOLOCKs without risking ABBA deadlocks.
+		 * Bound the nonblocking retry window so a continuous stream of
+		 * shared readers cannot livelock online repair.
 		 */
 		if (xrep_orphanage_ilock_nowait(sc, XFS_IOLOCK_EXCL)) {
 			if (xchk_ilock_nowait(sc, XFS_IOLOCK_EXCL))
-				break;
+				return 0;
 			xrep_orphanage_iunlock(sc, XFS_IOLOCK_EXCL);
 		}
-		delay(1);
-	}
 
-	return 0;
+		schedule_timeout_killable(1);
+		if (fatal_signal_pending(current))
+			return -EINTR;
+	} while (!time_is_before_jiffies(deadline));
+
+	return -EDEADLOCK;
 }
 
 /* Release the orphanage. */
diff --git a/fs/xfs/scrub/repair.c b/fs/xfs/scrub/repair.c
index 99bc47f5a688..40b45aef76a9 100644
--- a/fs/xfs/scrub/repair.c
+++ b/fs/xfs/scrub/repair.c
@@ -103,7 +103,12 @@ xrep_attempt(
 		 * We tried harder but still couldn't grab all the resources
 		 * we needed to fix it.  The corruption has not been fixed,
 		 * so exit to userspace with the scan's output flags unchanged.
+		 * If the caller forced a rebuild on a healthy object, flag the
+		 * repair incomplete so userspace knows the rebuild did not run
+		 * to completion.
 		 */
+		if (sc->sm->sm_flags & XFS_SCRUB_IFLAG_FORCE_REBUILD)
+			xchk_set_incomplete(sc);
 		return 0;
 	default:
 		/*
-- 
2.43.7

