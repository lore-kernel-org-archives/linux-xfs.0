Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360522;
	b=m17wQ9rHXH5n7HzZJbQJAEeytmbPDlPydJ6vD7qbeS7kLDIp6x8nRjjgMYUz0JmxR+CI
	 nFXSfBJ810dtG0W0P3yCQqvlSJOXhaATz9mQPCjAWXbaQyARxRFNGgOVP0FrdIohBHRuL
	 oaRtq4umLWxkkP4HVdzI3A0ThnTCZlwHqwsDR0Jb3hTJv8UX/wEUOCXVUSOr7jQX3f97M
	 D7I2BJDO/GfTMdgoLhCpkJB4BzdvuV/Oi3KNk41WT014q4IKawWcph/xD5rhhrwwnEAEv
	 f8Vex/V6Cg+Mo1uFUO96JuKTV5POuH6BRHorDwrMug3Q6aUSZ4iZDRyWi44Qqi5UBrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360522;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Bcu+LtWY8Ob1Px3R9OLHxBKb3frRjY42TRfOw7wey/A=;
	b=5lzwEaJkKeQli3rtSlMeowqyTcTjtLSyHOC27Q0NUuaRTQyivQWn8lx+ncO3Pz5VAdEc
	 LzvAvkoQR24e+DLaE5nB+aJ4CCL9PviBBjoo36/9Iu6apROGGmg/ASU3g8dxFEHbCD01C
	 RCM+qE/0c+2brSluieODDVK6zXC5XKCrwNQUVqGllYAsGwZcAgrUzhdq6um/0uESIm1BW
	 Ud8NaB+55XvxYs3fuhfoqlx+13KRhkCRYdMhZHUMovPS1arFGSOIIcrk4elNXnsKS0Ozo
	 Lfdm6/JtgKED98lKy5u8eDGyoW2F6FPMTRKmQd4mw/IdFNcLH1lMrL93Tx5+3Q2STJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=BXPIbkzx;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=jicfI1qN;
	arc=none smtp.remote-ip=125.209.209.22
Received: from cvsmtppost104.wmail.worksmobile.com (cvsmtppost104.wmail.worksmobile.com [125.209.209.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49E65606A322
	for <linux-xfs@vger.kernel.org>; Fri,  4 Dec 2026 05:02:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49E65606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=BXPIbkzx;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=jicfI1qN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796360519;
	bh=5g6kJyTWdReTVCs40bn/soTgwYaK8/1Qsa2VwXC91UA=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=BXPIbkzxlPvk41xVufjOzvn2BuJ/ErYWhVwiIQiyjB9hSIvnJqvHPDL5ignAgPM5C
	 4n5+VSgX13H7OSaCZ1pNegp/J9uoLVBee+sLc9e8jElCNddat4mgGh0VQehegCoFzP
	 5rfBdgnt9sAdAyuRxeYES+o/j+XsBQ5Eu9Gil/wqlzDLifxzxRmpztKxAt4fVfQq6S
	 Mw46MxVR3X3QFcj1plEs2R/W7nxcnfZJV9mIeEf5zTylALcxgZ/GLMXn5h/05njn5q
	 zW/1L52SQfHkJuXNQaMVdKT+5j6snDDsiSvpORWVf2x3Gqub1pKjckS9/xuKJrBymK
	 AT7PmmTBa3Hkw==
Received: from kr1-hmac-real-0 ([10.174.201.129])
  by cvsmtppost104.wmail.worksmobile.com with ESMTP id rmnbujXORfiVwJDI8EOvzw
  for <linux-xfs@vger.kernel.org>;
  Fri, 04 Dec 2026 05:01:59 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796360519; bh=5g6kJyTWdReTVCs40bn/soTgwYaK8/1Qsa2VwXC91UA=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=jicfI1qNDfAyGLGI5kAvalY11aw7OanDmQ0mcWnCUxoontnP1NifmXg0dOfozfPBh
	 2Eoy4JftaVblt3TU4D6vFTzNOLmWlwKm7iWCL0M5bqu/Yj4fi4aC6KSuFcgZM0AwlP
	 g/PknnB6grvSCAuiBXudjkG6hUF1YQmF2HlXAOSpYSbDUD1sZYUzw+HZF3j1e3oRm5
	 khSwCKV5uNTOKHb9eLxCScQFF7J6PRyK0+yjEeb2j3W2HSlAJBe3rAX+Oi5BSfGotx
	 XkXojghVa5DuRWBkkgegdG4ifOUZuFJmk0d5oMrNkOfFdwdF2ybrkAZHFFOq697gpu
	 UQ/B+ZdhjJfGQ==
X-Session-ID: 5G1qWXzyR-2pSp+xqMBk5A
X-Works-Send-Opt: w/bXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA3YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: YqnZKqMlFqJZ+Hm/Kxu/+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp103.wmail.worksmobile.com with ESMTP id 5G1qWXzyR-2pSp+xqMBk5A
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 05:01:58 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Carlos Maiolino <cem@kernel.org>
Cc: Dave Chinner <dchinner@redhat.com>,
	linux-xfs@vger.kernel.org,
	Dave Chinner <dgc@kernel.org>
Subject: [PATCH v2] xfs: reject totally zeroed logs as corrupt
Date: Fri,  4 Dec 2026 14:01:58 +0900
Message-ID: <179633801253.494204.1100990545060336375@skku.edu>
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

xlog_find_head() accepts a totally zeroed log and xlog_find_tail()
returns without a valid record header to pass to xlog_set_state(). This
leaves the in-core log state incomplete. Since grant heads started
tracking byte counts, the stale AIL head can make returned log space
underflow and cause later reservations to hang.

Linux mkfs.xfs writes an unmount record containing the filesystem UUID
to every new log. A totally zeroed log is an ancient IRIX format, and
there is no valid record header from which to reconstruct the current
log state. Warn clearly and reject it with -EFSCORRUPTED.

Fixes: c1220522ef40 ("xfs: grant heads track byte counts, not LSNs")
Suggested-by: Dave Chinner <dgc@kernel.org>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Changes in v2:
- Follow Dave Chinner's suggestion and reject a totally zeroed log as
  corrupt instead of initializing the AIL head without a valid record.
- Rebase onto the XFS for-next branch.

v1: https://lore.kernel.org/all/179621433268.2670992.10410960334637658373@skku.edu/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

A reproducer is available on request.

 fs/xfs/xfs_log_recover.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/fs/xfs/xfs_log_recover.c b/fs/xfs/xfs_log_recover.c
index 457617979668..32a6a6983a47 100644
--- a/fs/xfs/xfs_log_recover.c
+++ b/fs/xfs/xfs_log_recover.c
@@ -518,11 +518,8 @@ xlog_find_head(
 
 		/* Is the whole lot zeroed? */
 		if (!first_blk) {
-			/* Linux XFS shouldn't generate totally zeroed logs -
-			 * mkfs etc write a dummy unmount record to a fresh
-			 * log so we can store the uuid in there
-			 */
-			xfs_warn(log->l_mp, "totally zeroed log");
+			xfs_warn(log->l_mp, "totally zeroed log is corrupt");
+			return -EFSCORRUPTED;
 		}
 
 		return 0;
-- 
2.43.0

