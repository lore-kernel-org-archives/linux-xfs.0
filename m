Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551394;
	b=3srW/YjZsuwRcNccXfbidcLh72xLFU2irbmMoCdtRufEikiJ4Z/17q0QI9+4+RA+boUS
	 ax07hrwqV+zgRr5YUf3UAnUEiug2YFvIHswW6QnLIRM0vtRePmRKvpYiadHkKksWD12oC
	 zdjwUA2jlw5wDtVJ9PP+xn0ZUL7nU3CxphamZIz4VZL5QfO6mN04JAiJizu9hw5UEDXs0
	 Wc9ALkVOy5Br7uiDZWLWpJnFA9A8mZd8wIzk4c6DcCR1cdeTW9zjCQP7U8UP2AG0il15o
	 DQ0fieJIC45LHvL8xSVdtWgl29k1vOLtTlumslHEYfigp1OkwRp8GDUEbkCqWBuriQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551394;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=JnSvf3IDxSTLYkAihUO1rPWQgHfqlCjlh3pzTQv3UoQ=;
	b=kpy59zx0kWmKYHztCCt5odh4jxCS5iZnV8cPl57tZLqO8NY0RP3gX1gdF03S96pCnnFP
	 yR1LZsBTwRux/U6JNRvbX7nzXwVdYIs/PEE0cAVle2PBLOUsVbAeim2qiT2zKi9lt4zfI
	 7tWO5EcAjMFZy0i+I/o8OGEorYIbN1hGnQbXowcCnJ3dNXy6Ei3a65+GF9j5lAY9XiORE
	 +T+gjFgTzVRNweyucOfKVxTsrYXmD425Q9VpGzizSJ6n34reP/RMKajTcH5kO5bX1CWA0
	 lrk6h/iQE8zanQ+oWC43ojn8I9w8uwn25Jmx+4HhTjkZv86GNGD2WFRh4QYZnr6+b6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=Ym66i0o+;
	arc=none smtp.remote-ip=185.70.43.171
Received: from mail-43171.protonmail.ch (mail-43171.protonmail.ch [185.70.43.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15C1E606A6B9
	for <linux-xfs@vger.kernel.org>; Tue, 29 Dec 2026 13:36:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15C1E606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=Ym66i0o+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798551391; x=1798810591;
	bh=JnSvf3IDxSTLYkAihUO1rPWQgHfqlCjlh3pzTQv3UoQ=;
	h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Ym66i0o+N6R7UGGzq4sXdD6jujDeEH/el2M4wFKYQPqx5zz0MBVbdJxFhgDfUBJ3r
	 65DR99eGBFAEtAcbxjgYFbH/6ohxOKOQ1CutpgZv5bHisZZPTyouRbK+62tknEGOSk
	 Aets4tjYhUnsgSADx8xYUAf5gdwkIrcMLxMzf7TXxukkVM4ge6P/nQgIgVmT91FIEH
	 ypG9iZ/ANN67IiO3FkOaOwEMISisCE4F7vC7O3Mb/rmqIRhDpXeM6TvDno5mT6VbMt
	 hBSXMRSyi+4oo8Jyl8eHJ+QCG5t94ZiZOv9xKQmM513sO/OoDermBZ0VT3bjbse4C0
	 zGf5EF5hJETXw==
X-Pm-Submission-Id: 4jzDkh3FP7z1DDLg
From: Miroslav Cimerman <mc@raidlab.org>
To: Carlos Maiolino <cem@kernel.org>
Cc: linux-xfs@vger.kernel.org
Subject: [PATCH] xfs: check the iclog again after a wakeup in xlog_wait_on_iclog
Date: Tue, 29 Dec 2026 13:35:58 +0000
Message-ID: <20261229133558.115564-1-mc@raidlab.org>
X-Mailer: git-send-email 2.53.0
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

xlog_wait_on_iclog() sleeps only once. After the wakeup it doesn't check
if the iclog was written. If the wakeup comes from something else, fsync
returns 0 before the log is on the disk. The fsynced data can then be
lost in a power failure. A late wakeup from an earlier futex wait can
cause this.

Check the state of the iclog again after each wakeup. Check the LSN too,
because the iclog can already be reused.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
---
Found with FuzzyRAID, a fault injection tester for RAID.

I used an LLM for help with the root cause analysis and the patch.

 fs/xfs/xfs_log.c | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/fs/xfs/xfs_log.c b/fs/xfs/xfs_log.c
index 74b324f915a1..627170ac77dc 100644
--- a/fs/xfs/xfs_log.c
+++ b/fs/xfs/xfs_log.c
@@ -789,15 +789,20 @@ xlog_wait_on_iclog(
 	struct xlog_in_core	*iclog)
 		__releases(log->l_icloglock)
 {
+	xfs_lsn_t		lsn = be64_to_cpu(iclog->ic_header->h_lsn);
+
 	trace_xlog_iclog_wait_on(iclog, _RET_IP_);
-	if (!xlog_is_shutdown(log) &&
-	    iclog->ic_state != XLOG_STATE_ACTIVE &&
-	    iclog->ic_state != XLOG_STATE_DIRTY) {
+
+	/* If the LSN changed, the iclog was written and reused. */
+	while (!xlog_is_shutdown(log) &&
+	       iclog->ic_state != XLOG_STATE_ACTIVE &&
+	       iclog->ic_state != XLOG_STATE_DIRTY &&
+	       be64_to_cpu(iclog->ic_header->h_lsn) == lsn) {
 		XFS_STATS_INC(log->l_mp, xs_log_force_sleep);
 		xlog_wait(&iclog->ic_force_wait, &log->l_icloglock);
-	} else {
-		spin_unlock(&log->l_icloglock);
+		spin_lock(&log->l_icloglock);
 	}
+	spin_unlock(&log->l_icloglock);
 
 	if (xlog_is_shutdown(log))
 		return -EIO;

base-commit: 22d6f14a698a1c2d5cc96be523c466e928016272
-- 
2.53.0

