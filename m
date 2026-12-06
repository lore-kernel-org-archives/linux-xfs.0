Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796544144;
	b=fUGCZPXyBSN6IjyyyEU0VS0lQegjWoGzbYTmQCniszLfHcX9O9WT9CAVJ67VRjzQKwyd
	 OLbBpia2Ah0AZsUld64uDj2C0D/+/ATwLt/Nmm2qpU/HZQLGxbeQVMmS3YgXmc4b7wgEV
	 2RcWG6gHEWe35eqdcP30todsqw52C8vMHe6BSHy68H0wV6mruzIJvxPMXxb0/prU91SBP
	 VFgcY8h+wME362F26fPiSbevkWndOKn5DJfYYX4RFQubT18jus9md4gKlqn6oH6H4xnUV
	 Yogw7c8oIvuuXhek3t6paDibqw4KUbwLkVQqHvxyOBqk8hsVQH0edjQTQDQ/qM+VbSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796544144;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d1viRn/3xiJozc6gq6TPC9w6CyASvlJb/E5OB9bd99E=;
	b=l1z5d57qf0717cYnEOfBgP1sxEYZ/jcfyRgGdpYAepjE+NiFipN7UCWylTuVtgrGiUnx
	 Z0CiONQZhcxdZA/l6jbcD3Vq+FhxVnGazzZP7o4v21GC4Lct0rH9ofxjC08EhfDFOfM/5
	 dTH5oMdLkeLIgovHWC9OV02rvFJYzle34fTbbe2knRhSiRROpQDL70VbqyMZI+ZGp+9yo
	 z26q0QlG183pvH/HUdZSbV45yScXnMGuMz6FI6MOvOMYpuPB3XVpn6jRFObS0R+Lc+LiB
	 XxGOX71YsTMqcC8hrccNM4uouvbiA3MSysiYidALOBe8oV7Whea8V/n6+WLdm1u2GGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=exafXNor;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=dLZ3snHa;
	arc=none smtp.remote-ip=125.209.209.46
Received: from cvsmtppost102.wmail.worksmobile.com (cvsmtppost102.wmail.worksmobile.com [125.209.209.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4FAC606A31F
	for <linux-xfs@vger.kernel.org>; Sun,  6 Dec 2026 08:02:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4FAC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=exafXNor;
	dkim=pass (2048-bit key, unprotected) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=dLZ3snHa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796544140;
	bh=9ESXBH9uHGoIXps4Ojfgh8zYlMsacP+ZE8UtSm3NDug=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=exafXNor0T7I2GKqMJdAL/T7O98eNVi0MzDex1IKGinToYPzfwniVyb3uhEKdXceY
	 wJD2V21ej8pOTrkXSICKCfcD8vtUZIYrMt4bz1VF1DbcbnEpwOJgXwB0bha2qJMgtg
	 uyuadJ4ogPRnICSATwv6aa7gjBRD9GCepTt9U+HbW28fkj04gk84hi+otGFzpk0umo
	 CbbZuX/JlYOb8dZc7hSnvYWCSAK1IqXxc15U6qH9dGXraf6gmLYw/5NlIdlnusWDpJ
	 3zINfupaS8VtLHRNqMjy1ZK5odMS1NQMi75NoEjzQEz7XsK0WcTRXYPzzY82MJFjMA
	 QsZJzfXv6A6Bw==
Received: from kr1-hmac-real-6 ([10.174.201.129])
  by cvsmtppost102.wmail.worksmobile.com with ESMTP id 7AA+ptvxT0iQjIf5MJXZvw
  for <linux-xfs@vger.kernel.org>;
  Sun, 06 Dec 2026 08:02:20 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796544140; bh=9ESXBH9uHGoIXps4Ojfgh8zYlMsacP+ZE8UtSm3NDug=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=dLZ3snHaLeOhvkvfVJTYlN2wAphUNSApIXG+GOa57JmgbDeMRUGfk1wfNn/hjZ844
	 DruQSMTML24ZktCUmqEAfAkdoWMvlwcFMKUc2u3vw3alLycdGmefVf253efaSmQuzL
	 ROhBEQE6Z57o+Vygwrxr7l/yXLbLtVA6J+eD6rge0OTOHZhkznsyGwqp9T+txvPmHN
	 lqts2fLfWgJax2suDcUN5o87ou4xg7GnfQn9hett7q3hau8QTX7UcS/mHHJrGRZOB6
	 epsh7C5VaQGclDesg3KS2g3SaY5V5r1J8V7GonkpPGkieTbyGApFuQYrxAs+NYtGKD
	 GH5TYIHtzKKNg==
X-Session-ID: ZOOLMBXWQOWqSzpFRL4Ibg
X-Works-Send-Opt: wlbXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjACYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: edKwFxMlFqJZ+HmlKqbw+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp103.wmail.worksmobile.com with ESMTP id ZOOLMBXWQOWqSzpFRL4Ibg
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sun, 06 Dec 2026 08:02:19 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Carlos Maiolino <cem@kernel.org>
Cc: Dave Chinner <dchinner@redhat.com>,
	Dave Chinner <dgc@kernel.org>,
	Eric Sandeen <sandeen@redhat.com>,
	Eric Sandeen <sandeen@sandeen.net>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Chandan Babu R <chandanbabu@kernel.org>,
	linux-xfs@vger.kernel.org
Subject: [PATCH v3] xfs: reject totally zeroed logs as corrupt
Date: Sun,  6 Dec 2026 17:02:19 +0900
Message-ID: <179653694340.214440.11811679133529038009@skku.edu>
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
log state. Alert the user that the log is corrupt, recommend xfs_repair,
and reject it with -EFSCORRUPTED.

Fixes: c1220522ef40 ("xfs: grant heads track byte counts, not LSNs")
Suggested-by: Dave Chinner <dgc@kernel.org>
Reviewed-by: Carlos Maiolino <cmaiolino@redhat.com>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Changes in v3:
- Use xfs_alert() for both messages and tell the user to unmount and run
  xfs_repair, as requested by Eric Sandeen.
- Retain the posted xfstests regression test and Carlos Maiolino's
  Reviewed-by tag.

Changes in v2:
- Follow Dave Chinner's suggestion and reject a totally zeroed log as
  corrupt instead of initializing the AIL head without a valid record.
- Rebase onto the XFS for-next branch.

v1: https://lore.kernel.org/all/179621433268.2670992.10410960334637658373@skku.edu/
v2: https://lore.kernel.org/all/179633801253.494204.1100990545060336375@skku.edu/
Review reply: https://lore.kernel.org/all/179643157804.1720722.4849926977923821555@skku.edu/
xfstests: https://lore.kernel.org/all/179633873703.536110.2864894262131983957@skku.edu/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

A reproducer is available on request.

 fs/xfs/xfs_log_recover.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/fs/xfs/xfs_log_recover.c b/fs/xfs/xfs_log_recover.c
index 457617979668..b370346302da 100644
--- a/fs/xfs/xfs_log_recover.c
+++ b/fs/xfs/xfs_log_recover.c
@@ -518,11 +518,9 @@ xlog_find_head(
 
 		/* Is the whole lot zeroed? */
 		if (!first_blk) {
-			/* Linux XFS shouldn't generate totally zeroed logs -
-			 * mkfs etc write a dummy unmount record to a fresh
-			 * log so we can store the uuid in there
-			 */
-			xfs_warn(log->l_mp, "totally zeroed log");
+			xfs_alert(log->l_mp, "totally zeroed log is corrupt");
+			xfs_alert(log->l_mp, "Unmount and run xfs_repair");
+			return -EFSCORRUPTED;
 		}
 
 		return 0;
-- 
2.43.0

