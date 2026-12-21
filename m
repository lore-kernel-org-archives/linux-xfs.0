Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797835894;
	b=P1tehOjLfrLFQVhNC3FzxAgibQtlHTiaWTk5/Rg2elLFMAYLUy/WAEmXZg2XcGBzxhOm
	 R7GLHnQC30cE8cFjX3xjiYwPs5HGN7IuyEY5Y15zSv3ryM0/k2MIdIEYmtzY7vL7T1H4W
	 gPFAd/hgBBL1DSJ4cfr2ApY1IaQFhkDb6HbDHtmyyKy3D9/wlDhAG0C1Jb7rTqxs3J2NW
	 LRz7PrHdffMkfbBji/nKaKH5pC7YzMKdISE+JZm7KHGGZ28C3694HsGMmsfLkx4umqPy2
	 sGNF4qXP9PRgKMj/jXLJV4mfg19RycyM8irXUWxH+tN6nPeoaRp1rLtOAPkDY0bqcOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835894;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+O49cJ1mltt0IgLqv3BhjAOy27RVab86Bba8aCd2yJA=;
	b=1MiCEgcF2VSh84i9r8Mhb7LXVtJzu/ttWNWzNwc5+xCH4Ew2fjUpA4gRwL79mB8wdVyg
	 zUdjv18y8LvxVRUfJ/N0XRggnxZQGxv6GK8XwaCkgUqajDcX9LzZ/f6/hVYKda6x8JkLy
	 LTEdx1L6D4MnInfJVk/ke4vtt76n7X8Q09gP1s4dl9YhszcVKYxFIfvpBa8ZH9OVCYTbI
	 ISuI8igQnGABnZf58A17DY6OpurNmBiSmHSRppljdnWjSzEbZN/pEd7gOjIPXM0xJqsU5
	 sqnzj3WaXBDJL1P/xZLwZ6RQgWRSEjUR4V4cfQ9O0pw8di1MyNiaW7w/dN1c63QGqNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BvEOjXAM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 322E7606A337;
	Mon, 21 Dec 2026 06:51:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BvEOjXAM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797835893;
	b=RdZQycEvDPb+GblrRUWCUwLygB7/7rI0BLDJgGobLiEnH9IMhWRKVdQb3EMlXLU+HKld
	 lw4c4LqudjnRQf9IdyAc4HLD1QYRQDsqjp3ezsY2CRsHN0Srgrn9idmIusB2A0WMAP57T
	 pXXouALufST+VV3GANHfsRt9cKvfF5A/4mvrC7JR+v2UPHTHxv1UA6IcKJx9Gnye2Po6D
	 PdcLKhRqKgYyl/snW71R9ys9CJG2mwt4LYivSapMOkIC44nqwHOPKrjOremKGWsSpeONO
	 u2xKpBlWziXrIkWOphaPKYUxaitBdydaB6MAEqzJ+n5Oz9rPqqNYTyiVLXCsGEXjfog==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797835893;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+O49cJ1mltt0IgLqv3BhjAOy27RVab86Bba8aCd2yJA=;
	b=KuYzyucZ1XTBSorJ4UOmkKwPERcVaDngFwx+IiC4h5gqGLGojf8WKaQVkjpaYIPthvKc
	 cGSPOj7EFZXp2mJIBvr9lXF6PmWVTArL+yj0HaYECby3pNwWkbTiZ/aOEULDkc7kLh5+o
	 H7nH8I4p/WLXOyzGjl/1mRRSIwiy6VKXfDbWmpjy+wZDEku+GDsIiMvi57GRJC+1Hh747
	 lMWFXEFFoLTW8PjfrD88MwX9cy25JArS9dTalXQEa+++HrBxrz+OpP2ORqEZ7BNIepOzF
	 fHFSuzaenWOoZLc/yFuD7iz5NTXb7y5Dpy/d4EJFBqjGpH4EiC+g68j1k3OH4TmMBJg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3C94E1F000DA;
	Mon, 21 Dec 2026 06:51:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797835893;
	bh=+O49cJ1mltt0IgLqv3BhjAOy27RVab86Bba8aCd2yJA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BvEOjXAMuMSaeFps3QA8crM3Blm4+3tVVlgPRuLcwY+QcvQVgE/Mo4pu9tWsHo8rz
	 t+SEuPHbHS/tJ0yBiA6II6xcAhsPsgxpZZ20QusyH1OfOdzTQ52aHiJKcTKWWxRiF+
	 46d7xiRQXK68rX77jeMlQHj9KjHAMlqgWlMZa3jXmr4T1vd1kviaoLgPXK/Pvv5I7z
	 gZAOxvyqYWerGinVnZ6O2PIVarjEOCL9Jtx7CeJ1gypsSuBs4vQ6fTAscJ48ad9XAj
	 Dlg57+zsAlhzw+a8H6FAo4sMHIJ+c5CO8/aYirdx/RcO42a2v3fW+YpEs0iMXTdLDr
	 UB0mgKwOuLP3w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C24E955F57;
	Mon, 21 Dec 2026 06:51:32 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Mon, 21 Dec 2026 15:51:32 +0900
Subject: [PATCH v4 1/2] xfs: don't requeue inodegc work that is about to
 run
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-xfs-fsync-flush-seq-v4-1-15a31f3d54ba@samsung.com>
References: <20261221-xfs-fsync-flush-seq-v4-0-15a31f3d54ba@samsung.com>
In-Reply-To: <20261221-xfs-fsync-flush-seq-v4-0-15a31f3d54ba@samsung.com>
To: Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org
Cc: Christoph Hellwig <hch@lst.de>, Dave Chinner <dgc@kernel.org>, 
 "Darrick J. Wong" <djwong@kernel.org>, Brian Foster <bfoster@redhat.com>, 
 Amir Goldstein <amir73il@gmail.com>, 
 Pankaj Raghav <pankaj.raghav@linux.dev>, linux-kernel@vger.kernel.org, 
 pdaejun@gmail.com, stable@vger.kernel.org, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797835891; l=3920;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=hMyPdrYHw3Ml9gSScMlH69+qHCEB750GzjsTQzPymhY=;
 b=4xLE0+O3GLtax6QHtopAtPw+VlUuqR/u1Y9yiI6mvxSiKdHMSHNbO2hB17R116JrKyZK2vHRR
 LY9LELJHoikA82Fc3iQkB2XX5xBSROn1+IC7YS7TPcxrYpI0T/ojVtp
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

A task that finds more than 256 inodes queued for inactivation on its
CPU flushes the inodegc work. The next task that queues an inode there
requeues that work with mod_delayed_work_on(), and the flush completes
before the worker has run. The queue grows without a limit, and unlink()
can sleep for more than ten seconds. xfs_inodegc_flush() can also return
early when another task queues an inode.

Leave the work alone when it is already queued to run now.

The worst case for this is a small log: dbench -t 30 on an 80 GiB file
system with a 64 MiB log and 8 vCPUs. Mean throughput and median max
latency of 6 boots, without and with this patch:

  clients  MB/s          max latency
      512  4208 -> 4414   0.33 s -> 0.42 s
     1024  4300 -> 4284  13.68 s -> 0.38 s

Fixes: 7cf2b0f9611b ("xfs: bound maximum wait time for inodegc work")
Cc: <stable@vger.kernel.org> # v5.19
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
 fs/xfs/xfs_icache.c | 45 +++++++++++++++++++++++++++++++++++++--------
 1 file changed, 37 insertions(+), 8 deletions(-)

diff --git a/fs/xfs/xfs_icache.c b/fs/xfs/xfs_icache.c
index de8be344e98..f99c00b6400 100644
--- a/fs/xfs/xfs_icache.c
+++ b/fs/xfs/xfs_icache.c
@@ -447,7 +447,29 @@ xfs_iget_check_free_state(
 	return 0;
 }
 
-/* Make all pending inactivation work start immediately. */
+/*
+ * Schedule the inactivation worker of @gc on @cpu after @delay jiffies. Leave
+ * work alone that is pending without a timer, because requeueing it completes
+ * the flushes that wait for it before the worker has run. Its pending state is
+ * cleared before the worker takes the list, so the worker sees all inodes that
+ * were added before this call.
+ */
+static void
+xfs_inodegc_schedule(
+	struct xfs_inodegc	*gc,
+	int			cpu,
+	unsigned long		delay)
+{
+	if (delayed_work_pending(&gc->work) && !timer_pending(&gc->work.timer))
+		return;
+	mod_delayed_work_on(cpu, gc->mp->m_inodegc_wq, &gc->work, delay);
+}
+
+/*
+ * Make all pending inactivation work start immediately. This also requeues work
+ * that xfs_inodegc_schedule() leaves alone. That work may not be on the
+ * workqueue yet, and flush_workqueue() would miss it.
+ */
 static bool
 xfs_inodegc_queue_all(
 	struct xfs_mount	*mp)
@@ -611,8 +633,7 @@ xfs_iget_cache_hit(
 	 * Do not wait for the workers, because the caller could hold an AGI
 	 * buffer lock.  We're just going to sleep in a loop anyway.
 	 */
-	if (xfs_is_inodegc_enabled(mp))
-		xfs_inodegc_queue_all(mp);
+	xfs_inodegc_push(mp);
 	return -EAGAIN;
 }
 
@@ -2004,10 +2025,18 @@ void
 xfs_inodegc_push(
 	struct xfs_mount	*mp)
 {
+	struct xfs_inodegc	*gc;
+	int			cpu;
+
 	if (!xfs_is_inodegc_enabled(mp))
 		return;
 	trace_xfs_inodegc_push(mp, __return_address);
-	xfs_inodegc_queue_all(mp);
+
+	for_each_cpu(cpu, &mp->m_inodegc_cpumask) {
+		gc = per_cpu_ptr(mp->m_inodegc, cpu);
+		if (!llist_empty(&gc->list))
+			xfs_inodegc_schedule(gc, cpu, 0);
+	}
 }
 
 /*
@@ -2018,7 +2047,8 @@ int
 xfs_inodegc_flush(
 	struct xfs_mount	*mp)
 {
-	xfs_inodegc_push(mp);
+	if (xfs_is_inodegc_enabled(mp))
+		xfs_inodegc_queue_all(mp);
 	trace_xfs_inodegc_flush(mp, __return_address);
 	return xfs_inodegc_wait_all(mp);
 }
@@ -2215,8 +2245,7 @@ xfs_inodegc_queue(
 		queue_delay = 0;
 
 	trace_xfs_inodegc_queue(mp, __return_address);
-	mod_delayed_work_on(current_cpu(), mp->m_inodegc_wq, &gc->work,
-			queue_delay);
+	xfs_inodegc_schedule(gc, cpu_nr, queue_delay);
 	put_cpu();
 
 	if (xfs_inodegc_want_flush_work(ip, items, shrinker_hits)) {
@@ -2315,7 +2344,7 @@ xfs_inodegc_shrinker_scan(
 			unsigned int	h = READ_ONCE(gc->shrinker_hits);
 
 			WRITE_ONCE(gc->shrinker_hits, h + 1);
-			mod_delayed_work_on(cpu, mp->m_inodegc_wq, &gc->work, 0);
+			xfs_inodegc_schedule(gc, cpu, 0);
 			no_items = false;
 		}
 	}

-- 
2.43.0


