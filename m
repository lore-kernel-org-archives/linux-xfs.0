Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316667;
	b=1YozC4Wmkkbn8gAXZ9WhLIM2Wr9S4Rl6aFHxn6t0XWE4z+j8RWSGT/qEETWxMtk7svs3
	 hMhEC6X9+Pn7YA7O1/Z0tU9PKxwN3xdO8AT0RD9U1Dm2JzeNCVJA30VocqOgEN+m3oaLG
	 X4vCBet/amtBuxarV6EvfEW2zs9KoZs6TVVeZJwSUyFK6WtR/8I/OjrCZqqlpYAkH9Ed1
	 J1/vaDs6d4oRXTBtw1iSEkZSSJ29JrT568lhqeugwCzJzyf5tnRJ0UVxd6V43Y/aAE2W8
	 iUBl1/tOH/8PojdHzSY3SfyfoyHsL8mhgc3fBzNjSS5opkPPDsL6K2pg54YDBTyk5ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316667;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wgRNdbkzjasvICBF+T97GdrC/54BNCMvrQTMu77M+jg=;
	b=CW0nvuh9whZ6dxDh6BtieswYkTBZtQherNHGmDZY735BVxrmSFVMpo3drBJ9w79ycguA
	 jnd9FgzY81hDqJ4mhNejnYhmzkQYD7FBiqSoDV2hT4aN/zdt6vmOv3v0FLO5CWbpqN/WO
	 /aJgOvhRgeNHrdEHdH+J7pjk7orxkccaM9bGivSH6umu/JX6lOs9uoe9QBahBiLWkfVkb
	 ioHtlTMZFYUIUt0Fa2/JBNIFA9p2OxJi9NsvTFp38HwuF+6c5dHAoNQNNhxSUpdtBJl1N
	 cBzM4QGrrfHgo79rWURSJTe9XaJG+60pFcOcy3MNCsxoyqcnGqTAEPhtBE5+RTsDZ3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b="S/pDBKiW";
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=wBkZuAs4;
	arc=none smtp.remote-ip=125.209.209.78
Received: from cvsmtppost105.wmail.worksmobile.com (cvsmtppost105.wmail.worksmobile.com [125.209.209.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 338EC606A322
	for <linux-xfs@vger.kernel.org>; Thu,  3 Dec 2026 16:51:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 338EC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=S/pDBKiW;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=wBkZuAs4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796316664;
	bh=sPrlsC1eLz+FiKcwA5JwqAQsKcZZsNOjjyvCj3PCgf4=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=S/pDBKiWNYFrPl8FX5IvmK5jQ5Ki6yghoTgxHzA3sWP3UjxW1+owJN4QwgmboHLqc
	 TZ3gpE3tK3N3nxC3Tn0wnZyvBdeyhnUBamfOoGjpFPUQOj1bKYVuyM/GMWno2Uk3tC
	 vgrJ0yXJFQvBrvrLttP85mKNby+TPIWi0/wxtAakPNzNShxSrPi08EsYKYLE8In8dK
	 xehPnQ334d4Gz3InKyYmTHhTT2EFf70W9uucw+GZwQcYWXXuUvKswceOdNTtnplMyR
	 LYjhxdmk9/yKnCYC5eGJETjIzHrj+Ed4g0h6qk2gI7g4I3oS3enxDDcvlVSm51l4sZ
	 o5+lK+ia1invg==
Received: from kr1-hmac-real-1 ([10.174.201.129])
  by cvsmtppost105.wmail.worksmobile.com with ESMTP id w9SxsPKdTuqFYUG8DsClGQ
  for <linux-xfs@vger.kernel.org>;
  Thu, 03 Dec 2026 16:51:04 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796316664; bh=sPrlsC1eLz+FiKcwA5JwqAQsKcZZsNOjjyvCj3PCgf4=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=wBkZuAs4uV2LKiV8ZTbLQ+t5z8R4NaumIr4D+g4LK6kSduMii2afLiF/HrenmySE5
	 EyouL8SFYTrY6mFh2SJthiuyKPpvVKyb8pUeTydKWopQ1g0XSWDzOgydYvH267j+PB
	 +u7EU6eG1CiovllDZQgh2eho+wr8EPKsm50ApYejO/bEK/SWOzTWMTvyPtG3BcyumE
	 bblaUNts7aYTynJn/zDl2PfctaD6LrVStk2Pv416fZ1HGlYbqke6T3Ldi4fkaYmGBo
	 iH6ZyciwujoebIGaNyK80xQSifD58lfvN56kopsA1LTu3kkr/irS/hiSKb85RTYXK7
	 5NuOy498Orm4g==
X-Session-ID: +BhODgltQOW5NjjX6WwXzg
X-Works-Send-Opt: w/KXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAFYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: IqK/KoMlFqJZ+HmdFoUd+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id +BhODgltQOW5NjjX6WwXzg
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Thu, 03 Dec 2026 16:51:04 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Carlos Maiolino <cem@kernel.org>
Cc: Dave Chinner <dchinner@redhat.com>,
	linux-xfs@vger.kernel.org
Subject: [PATCH] xfs: initialize AIL head for a zeroed log
Date: Fri,  4 Dec 2026 01:51:04 +0900
Message-ID: <179621433268.2670992.10410960334637658373@skku.edu>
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

For a totally zeroed log, xlog_find_tail() keeps l_tail_lsn at its
initialized 1:0 value but leaves ail_head_lsn at zero. The first CIL
checkpoint then returns the apparent distance from 0:0 to 1:N to the
byte-count grant heads. That distance underflows, grows both grant heads by
roughly 4 GiB, and makes later transactions wait forever for log space.

Initialize the AIL head from the already initialized tail LSN in the
zeroed-log path.

Fixes: c1220522ef40 ("xfs: grant heads track byte counts, not LSNs")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

The reproducer mounts a crafted XFS image with a totally zeroed log,
creates a fragmented file, and requests an online bmbt rebuild. Mounting
the image and requesting repair require root in the initial namespace.

The decoded trace is:

  INFO: task test blocked for more than 122 seconds
  xlog_grant_head_wait (fs/xfs/xfs_log.c:217)
  xlog_grant_head_check (fs/xfs/xfs_log.c:279)
  xfs_log_reserve (fs/xfs/xfs_log.c:387)
  xfs_trans_alloc (fs/xfs/xfs_trans.c:174 fs/xfs/xfs_trans.c:260)
  xchk_setup_inode_bmap (fs/xfs/scrub/bmap.c:100)
  xfs_scrub_metadata (fs/xfs/scrub/scrub.c:709)
  xfs_ioc_scrub_metadata (fs/xfs/scrub/scrub.c:813)
  xfs_file_ioctl (fs/xfs/xfs_ioctl.c:1537)

With this patch, the zeroed-log mount and scrub sequence completes
without a log-grant hang on fe6ff8d5d675. The patch also builds on the
current XFS tree at a6d9628b631d.

 fs/xfs/xfs_log_recover.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/xfs/xfs_log_recover.c b/fs/xfs/xfs_log_recover.c
index 457617979668..f61255094ef3 100644
--- a/fs/xfs/xfs_log_recover.c
+++ b/fs/xfs/xfs_log_recover.c
@@ -1264,6 +1264,8 @@ xlog_find_tail(
 
 		if (xlog_get_cycle(offset) == 0) {
 			*tail_blk = 0;
+			log->l_ailp->ail_head_lsn =
+					atomic64_read(&log->l_tail_lsn);
 			/* leave all other log inited values alone */
 			goto done;
 		}
