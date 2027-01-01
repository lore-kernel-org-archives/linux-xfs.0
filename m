Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798779375;
	b=1MVZ3nH1lbfzBYJdEv2FwPa40oJtwU+oGCdUbt9T5CXtS5wEZNZMS58s1kFOgugIYv4d
	 xe4U4QKchNzXa5TlVw3Wx1x8OAqJmSRCrm4CUiNuyaJtGT+AXVejzxloIRapz9iagEi4/
	 GYD9rMUsjhTFb0YFW7GZmJpIFZ/oxHsNbZ3Xnyk6QpnemLcOnatw5vfx5G8QK+YW6jWeo
	 Cybnzyyq3+hm1JU25/usWCpYdgU0lwqXdFOkG/UX0B0CWfyEnJk30RiM6pHCmmIrUFzeU
	 LNSd6i40fOxDpBBNdEEsCWohIVQGpBr3IGog0hYIqGrhOmjUU3AW8G2+BtCSeSCld4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798779375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UT2thzSlKlb3qO9WtoxfNS/tY20+IFpPG7KBJMXgUhI=;
	b=FGoOBt+/KxWzvKkyNaSPnBdBBbRhx92cVXmBghDMf/7ix1PZ9jaqntXiJ6eTc0s+DBmp
	 7gwtGv142hTW/C9bvUxEFDQ9uhaXa6/CDNdoXN/VBKV3BGyp//Gye4z3jpsABx6r72ja0
	 t05m5Qlg9j0ur1RDJlkDnxLhjTUvRmXeicbKuwXtjHTw3ooVbhF84YkwCUmKszbzdRU8t
	 jyURxL6kJ0n0kgsQEFOeBQMu4UZIO7G+i42BONGMVgMIpeJ9qhNkU+LqtGxgYVcNPCQnC
	 B9jpEZ6fhxuoIf4l3noAq51fwWTNPc9Qq5QbC1p0QJocuCgPh46vTusO0elQoYXMZ0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oq2DK8Rr;
	arc=none smtp.remote-ip=209.85.215.193
Received: from mail-pg1-f193.google.com (mail-pg1-f193.google.com [209.85.215.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEBF6606A31F
	for <linux-xfs@vger.kernel.org>; Fri,  1 Jan 2027 04:56:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEBF6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oq2DK8Rr
Received: by mail-pg1-f193.google.com with SMTP id 41be03b00d2f7-ce490455db2so1959137a12.0
        for <linux-xfs@vger.kernel.org>; Thu, 31 Dec 2026 20:56:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798779374; x=1799384174; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UT2thzSlKlb3qO9WtoxfNS/tY20+IFpPG7KBJMXgUhI=;
        b=Oq2DK8RrgKPNJK17UZHqwhpQ80mfgUGICCbTSxsZ1BKWGTuTo4Ltia8ClHbdTFZYzm
         XHBXlLNjZbTW9AVjHLh7BuAPvUqluy5v5jA4bQPBj2XYsbWldH2fVqQcUGlX1Ywo7qNV
         7JJOLdxSZrBwoKDYdEXDA87crHPyVKoYoyGI/Y8ZUQboaGG8BgwV31LQZAgFg1heQwX+
         2WCxwb9wCgFesYOHcX1OvgITpOkQ3K6iIzgcpwA418TEoo4p6J150KXeykao7eZewIFG
         L4tMbHbo4S0vgOTQxgI5cPK8j0eWOoSV3+OJdGBN/7FbGRCBya7fgYEGtN8POWmksZLg
         bU+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798779374; x=1799384174;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UT2thzSlKlb3qO9WtoxfNS/tY20+IFpPG7KBJMXgUhI=;
        b=y9EH05ruB+13Y1eeLENBmpPa97Va5DepyEMYh5cRn8tG5C4q4VphKvj/lJsEhjcwRY
         PRGyidzNG0y0/ZLTDCdBRjBipeJUeCgfH0nQZ1KxrF6f516tExDkYeGOkuAFS5jDBRG5
         /Kbfljet2mmh+qg8+YNz9Z+xRwb/T83cvSO9JWaDv8APA6iygbpb71nqtFIN9M6EwdDR
         6s2vmuU+NpNgRFtFSb70v74wMntebRNZ+D4DgcdmHQ+kFmFm5ygsLvVMtvLkaYL9axtB
         W6+wryY0uo7Gx1ykfNmBHyNjb8lCKRrDAuissstEYXSW8XanVxAAHrO6EC/nAk6selEo
         ZfHw==
X-Forwarded-Encrypted: i=1; AL+hErEXZ6+j5POPVAk+mgVgszK6BPO23BrLtCThKurchH3os1YGf0TV1SW9/O8LczGgVexj+Srl6+dFjmg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFV1OR9vp82oArs961gc/j1nSlXu4NF4Eo7l0y1XlfcLdKg7puK
	Om6namdbz8LllrsEuRGfZvxAb1ZFSlmCLMci/nSN+HDSI/gepb7b1gKr
X-Gm-Gg: AZFdTZewzZuHbMt2KbR0DWuIlVSyRnAUsxfqF7YGhLGffpGiTrSyquv6XA8B8bDH5Ip
	RE4D1VAsn9e0S3sqXo6SYs8TC9y9QYl7LQgPLGUFcWtcDpo+b/OnldLvciVKAlXEbzq4xBbmopQ
	G/cE3BSd35274eFYo6JFKVs9zScVuDJIG4KaytqUZVYjvYRHs/gaeTYJkFyQb/MvejvdYV80fL/
	VDiIgtLp/1St5X7IfnIbd7lNu0GpZ4MGzONz+k6qnix/hp5JkfuvhuIkP8g6BWCyu/xrvfyaTgn
	dq+MM9mUNJzfJVhUvs7adFmFfCGQvXvkIfVaHu831JlDYyADdq0i/EGeIyIdrB2g7O3Id7Ohhll
	gr9ayhrmLb5BfU4HvnYfgWnUC6SCb6x0TdgowF8f6JMD9GBHbjLblP17SNcvLG4CRL6sq54oeLW
	bJ+2VxM7NCu4bF9ZcuuseVFeD5iQD3j1o0urMgP33goFcgPra/39KJ/eHT12so7fTLehG5/9Ybs
	mvQR/tZtoKObpoRru8V8lQtZ60QejsLGiSOL8wbRsB91uK12NL/OJCD+CmsOXLuZs8USYtekFIv
	w1rRRhTd7QlWrfxnt4bg0OFho/yS9Zy7QANTWugY20T6QxwxhLNRRuH22ex5ozs6ondXe3ylDsJ
	dRlDxZlY5TT0bawvgZ378irzgkU1zhRxM0esWG8/dtB24cB7YNR6CL/L4Urb7w8xpV0m0fjdC/m
	hmoELXZrVPApzuXQwYd/4424t/yRJWOg==
X-Received: by 2002:a05:6a20:7348:b0:423:dd37:affd with SMTP id adf61e73a8af0-4306d379aa6mr22556927637.50.1798779373674;
        Thu, 31 Dec 2026 20:56:13 -0800 (PST)
Received: from r2fuzz.b903.lab (172-232-164-72.ip.linodeusercontent.com. [172.232.164.72])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce465f05a12sm13013972a12.26.2026.12.31.20.56.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 20:56:13 -0800 (PST)
From: Yifan Deng <cucdylandeng@gmail.com>
To: Carlos Maiolino <cem@kernel.org>,
	Dave Chinner <dgc@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>,
	"Darrick J . Wong" <djwong@kernel.org>,
	linux-xfs@vger.kernel.org,
	Yi Lai <yi1.lai@intel.com>,
	aisec@cuc.edu.cn
Subject: [PATCH] xfs: avoid forcing log under dquot buffer lock in xfs_qm_dqflush()
Date: Fri,  1 Jan 2027 12:56:08 +0800
Message-Id: <20270101045608.3857910-1-cucdylandeng@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <ayGosJK44xCPLMzX@dread>
References: <ayGosJK44xCPLMzX@dread>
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

xfs_qm_dqflush() calls xfs_log_force(mp, 0) while holding bp->b_sema
whenever the attached dquot buffer is pinned. Commit d62016b1a2df
("xfs: avoid dquot buffer pin deadlock") moved the initial
xfs_qm_dqunpin_wait() out from under the buffer lock, but left this
xfs_log_force() call in xfs_qm_dqflush().

When xlog_write_iclog() hits a synchronous pre-submit error (for
example, flushing an external rtdev returning -EIO in
xlog_flush_data_caches()), it invokes xlog_force_shutdown() and runs
shutdown callbacks synchronously in the same task:

  xfs_qm_flush_one() / xfs_qm_dquot_logitem_push()
    xfs_dquot_use_attached_buf()   [acquires bp->b_sema]
    xfs_qm_dqflush()
      xfs_log_force(mp, 0)
        xlog_state_release_iclog()
          xlog_write_iclog()
            xlog_force_shutdown()
              xlog_state_shutdown_callbacks()
                xlog_cil_committed()
                  xfs_buf_item_unpin(lip, 1)
                    xfs_buf_lock(bp)  [down(&bp->b_sema) self-deadlock]

The task permanently deadlocks against itself on bp->b_sema. This also
explains the unanswered hang reported in Kernel Bugzilla #222024.

Forcing the log to expedite unpinning belongs outside the dquot buffer
lock:

1. In xfs_qm_dquot_logitem_push(), check xfs_buf_ispinned(bp) right
   after obtaining the locked buffer. Because we hold bp locked, its
   pin state cannot change while checked; drop the buffer and flush
   lock and return XFS_ITEM_PINNED so the AIL infrastructure forces
   the log instead.
2. In the non-AIL callers, force the log synchronously without holding
   bp->b_sema so newly allocated dquot buffers are unpinned before
   flushing: force once in xfs_qm_quotacheck() after the usage walk,
   add a pinned-buffer drop-and-force fallback in xfs_qm_flush_one()
   returning -EAGAIN, and force once at the start of
   xfs_qm_dqpurge_all() before xfs_qm_dqpurge().
3. Remove the xfs_log_force(mp, 0) call from xfs_qm_dqflush() and the
   now-unused xfs_dqflush_force tracepoint from xfs_trace.h.

Tested on v7.4-gf69035c81d74 with CONFIG_XFS_DEBUG=y,
CONFIG_PROVE_LOCKING=y, and CONFIG_KASAN=y:
- 10/10 runs of the dm-flakey rtdev quotacheck reproducer now fail
  cleanly with -EIO instead of deadlocking (zero hung tasks, assertions,
  warnings, KASAN, or lockdep reports).
- Normal usrquota,grpquota quotacheck, multi-UID writes, sync,
  drop_caches, unmount, and remount pass cleanly.
- 15s concurrent 128-UID quota stress with sync and drop_caches passes
  and unmounts cleanly with zero warnings, assertions, or lockdep
  reports.

Closes: https://lore.kernel.org/linux-xfs/20261215122947.1588943-1-cucdylandeng@gmail.com/
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222024
Suggested-by: Dave Chinner <dgc@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: Yifan Deng <cucdylandeng@gmail.com>
---
 fs/xfs/xfs_dquot.c      |  9 ---------
 fs/xfs/xfs_dquot_item.c | 12 ++++++++++++
 fs/xfs/xfs_qm.c         | 28 ++++++++++++++++++++++++++++
 fs/xfs/xfs_trace.h      |  1 -
 4 files changed, 40 insertions(+), 10 deletions(-)

diff --git a/fs/xfs/xfs_dquot.c b/fs/xfs/xfs_dquot.c
index 6d22ead56..0129aad8c 100644
--- a/fs/xfs/xfs_dquot.c
+++ b/fs/xfs/xfs_dquot.c
@@ -1441,15 +1441,6 @@ xfs_qm_dqflush(
 	bp->b_iodone = xfs_buf_dquot_iodone;
 	list_add_tail(&lip->li_bio_list, &bp->b_li_list);
 
-	/*
-	 * If the buffer is pinned then push on the log so we won't
-	 * get stuck waiting in the write for too long.
-	 */
-	if (xfs_buf_ispinned(bp)) {
-		trace_xfs_dqflush_force(dqp);
-		xfs_log_force(mp, 0);
-	}
-
 	trace_xfs_dqflush_done(dqp);
 	return 0;
 
diff --git a/fs/xfs/xfs_dquot_item.c b/fs/xfs/xfs_dquot_item.c
index 65a0e69c3..41b2a0ac6 100644
--- a/fs/xfs/xfs_dquot_item.c
+++ b/fs/xfs/xfs_dquot_item.c
@@ -163,6 +163,18 @@ xfs_qm_dquot_logitem_push(
 		goto out_relock_ail;
 	}
 
+	/*
+	 * If the buffer is pinned, abort the push and let the AIL
+	 * infrastructure force the log rather than issuing a log force while
+	 * holding the buffer locked.
+	 */
+	if (xfs_buf_ispinned(bp)) {
+		xfs_buf_relse(bp);
+		xfs_dqfunlock(dqp);
+		rval = XFS_ITEM_PINNED;
+		goto out_relock_ail;
+	}
+
 	/*
 	 * dqflush completes dqflock on error, and the delwri ioend does it on
 	 * success.
diff --git a/fs/xfs/xfs_qm.c b/fs/xfs/xfs_qm.c
index dd5011f57..8d587d34c 100644
--- a/fs/xfs/xfs_qm.c
+++ b/fs/xfs/xfs_qm.c
@@ -25,6 +25,7 @@
 #include "xfs_error.h"
 #include "xfs_ag.h"
 #include "xfs_ialloc.h"
+#include "xfs_log.h"
 #include "xfs_log_priv.h"
 #include "xfs_health.h"
 #include "xfs_da_format.h"
@@ -203,6 +204,12 @@ static void
 xfs_qm_dqpurge_all(
 	struct xfs_mount	*mp)
 {
+	/*
+	 * Unpin any dquot buffers before purging so xfs_qm_dqpurge() does not
+	 * force the log while holding a dquot buffer lock.
+	 */
+	xfs_log_force(mp, XFS_LOG_SYNC);
+
 	xfs_qm_dquot_walk(mp, XFS_DQTYPE_USER, xfs_qm_dqpurge, NULL);
 	xfs_qm_dquot_walk(mp, XFS_DQTYPE_GROUP, xfs_qm_dqpurge, NULL);
 	xfs_qm_dquot_walk(mp, XFS_DQTYPE_PROJ, xfs_qm_dqpurge, NULL);
@@ -1465,6 +1472,17 @@ xfs_qm_flush_one(
 		goto out_dqflock;
 	}
 
+	if (xfs_buf_ispinned(bp)) {
+		struct xfs_mount	*mp = dqp->q_mount;
+
+		xfs_buf_relse(bp);
+		xfs_dqfunlock(dqp);
+		mutex_unlock(&dqp->q_qlock);
+		xfs_qm_dqrele(dqp);
+		error = xfs_log_force(mp, XFS_LOG_SYNC);
+		return error ? error : -EAGAIN;
+	}
+
 	error = xfs_qm_dqflush(dqp, bp);
 	if (!error)
 		xfs_buf_delwri_queue(bp, buffer_list);
@@ -1545,6 +1563,16 @@ xfs_qm_quotacheck(
 	if (error)
 		goto error_purge;
 
+	/*
+	 * Newly allocated dquot buffers from xfs_qm_dqusage_adjust() may still
+	 * be pinned in the CIL. Force the log synchronously before flushing
+	 * dquots so we neither force the log under bp->b_sema nor wait on
+	 * pinned buffers in xfs_buf_delwri_submit().
+	 */
+	error = xfs_log_force(mp, XFS_LOG_SYNC);
+	if (error)
+		goto error_purge;
+
 	/*
 	 * We've made all the changes that we need to make incore.  Flush them
 	 * down to disk buffers if everything was updated successfully.
diff --git a/fs/xfs/xfs_trace.h b/fs/xfs/xfs_trace.h
index 2508b2872..a9993a9b8 100644
--- a/fs/xfs/xfs_trace.h
+++ b/fs/xfs/xfs_trace.h
@@ -1458,7 +1458,6 @@ DEFINE_DQUOT_EVENT(xfs_dqget_dup);
 DEFINE_DQUOT_EVENT(xfs_dqrele);
 DEFINE_DQUOT_EVENT(xfs_dqrele_free);
 DEFINE_DQUOT_EVENT(xfs_dqflush);
-DEFINE_DQUOT_EVENT(xfs_dqflush_force);
 DEFINE_DQUOT_EVENT(xfs_dqflush_done);
 DEFINE_DQUOT_EVENT(xfs_trans_apply_dquot_deltas_before);
 DEFINE_DQUOT_EVENT(xfs_trans_apply_dquot_deltas_after);
-- 
2.34.1

