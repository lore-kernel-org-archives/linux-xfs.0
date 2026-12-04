Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392542;
	b=QWl/t8J4+uAPuFBnaWjJoIYOg0ai9E3SXdawqrC2UBVp1BDradCJwIfJagjXUsEoadLS
	 HD8H9iDhLW2o2qh4tgpByRn1A6dVwPLvuCSMhQkQ2OEGo39+jTgx0CDZblXp1t7/bS54O
	 EMW+J5hznTYrMMafd9ol7/yisOemvVOIPVbqYKbZ6UF4rd9gWkQ5k/ZQFOxq9kpaUA3hI
	 Z7llmJz6m2JRaDOGHW3ed9MyXW/DvobFHN2BaKUQAaVtjVs1qHIXtJ/GgP0CmOqe6/iis
	 HxxO/Nt4zOZYEHMpRMmdprPpYb9IhbSWoehFIbxz9UlRYRBfpsIiPxgQqMv88Vf2mhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392542;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:X-Spam-Level:
	 X-Spam-Flag;
	bh=VWZewWAZkZYGipZCvesUURY3lDZQwtrE2dv9D1C6qWU=;
	b=qHRawanvSY26hRCcUxCAYSwjLN4w9Aib05BlV2WfAYyxqgPFRb6bMn9rGdzgg0sdVNB3
	 dJkr0LW6ZXBwYaXpojG70Y+76tGg8C8m4np0DnWBZ4AU3h3MTbTHII1RHiO2xOw9K4Pc8
	 2j3Sq7XbczprRH0xAqmj6+qmwlz04qt/G4eU6XQvqQ85RlT1GORjug97bs/TVvez1Kw2g
	 vxyNH/19BotqV2Av8nMVk7WzPpZ9tmoh0Cg1svYRY6eAZGQabqz3ICDWiDSDNyFXGgrPs
	 ARsaPVkQS/1wqY05PvWjoXfTUBCKI1PRGTXfAAPd6PLlj9GGUxwoBrsFyieAIq3+C7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=RqaIf7Ff;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=RqaIf7Ff;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DBCB606A335
	for <linux-xfs@vger.kernel.org>; Fri,  4 Dec 2026 13:55:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DBCB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=RqaIf7Ff;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=RqaIf7Ff
Received: from localhost.localdomain (unknown [10.128.32.2])
	by smtp-out2.suse.de (Postfix) with ESMTP id 8875720B59;
	Fri,  4 Dec 2026 13:55:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796392540; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=VWZewWAZkZYGipZCvesUURY3lDZQwtrE2dv9D1C6qWU=;
	b=RqaIf7FfDElI+8pYPCFyaBNKR32ef2mofuaDaneE8goB9F3YDNeOUQtv+dtg8TBAQcfMRk
	N6nr8P8ZGkqV+Y2B39Nj/zpcIWZ8m3Z5EGVDYVk1JMSbfi8fHouhMFMqxPaH/P34tzGr+J
	mqellgpEUANkENqNiL9GZqbgC/NGLm8=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796392540; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=VWZewWAZkZYGipZCvesUURY3lDZQwtrE2dv9D1C6qWU=;
	b=RqaIf7FfDElI+8pYPCFyaBNKR32ef2mofuaDaneE8goB9F3YDNeOUQtv+dtg8TBAQcfMRk
	N6nr8P8ZGkqV+Y2B39Nj/zpcIWZ8m3Z5EGVDYVk1JMSbfi8fHouhMFMqxPaH/P34tzGr+J
	mqellgpEUANkENqNiL9GZqbgC/NGLm8=
From: Anthony Iliopoulos <ailiop@suse.com>
To: Andrey Albershteyn <aalbersh@kernel.org>
Cc: linux-xfs@vger.kernel.org
Subject: [PATCH] mkfs: don't use multidisk AG calculation when sunit equals swidth
Date: Fri,  4 Dec 2026 14:55:15 +0100
Message-ID: <20261204135516.20289-1-ailiop@suse.com>
X-Mailer: git-send-email 2.49.0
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
X-Spamd-Result: default: False [-11.76 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.16)[-0.817];
	MIME_GOOD(-0.10)[text/plain];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_COUNT_ZERO(0.00)[0];
	TO_DN_SOME(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email]
X-Spam-Score: -11.76
X-Spam-Level: 
X-Spam-Flag: NO

Currently mkfs.xfs treats any non-zero data stripe unit as an indication
of a multidisk array and scales the AG count accordingly.

Some nvme drives report the same minimum and optimal IO value (via NPWG
and NOWS fields) as their preferred write granularity. For example, a
single device reporting 128k for both is treated as a multidisk device,
causing the geometry calculation to scale up the AG count.

This prevents maximizing per-AG block capacity and can eventually lead
to an excessive number of AGs for filesystems that are frequently being
expanded.

Fix this by assuming that when the stripe unit equals the stripe width,
there is only a single disk member per stripe. In this case, multidisk
calculation for topology is skipped to avoid unnecessary extra AGs,
while alignment is preserved. Explicit stripe unit or width options
passed on the command line can still override this behavior.

Signed-off-by: Anthony Iliopoulos <ailiop@suse.com>
---
 mkfs/xfs_mkfs.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/mkfs/xfs_mkfs.c b/mkfs/xfs_mkfs.c
index e56efff6713f..6d3d6cadc086 100644
--- a/mkfs/xfs_mkfs.c
+++ b/mkfs/xfs_mkfs.c
@@ -4185,6 +4185,8 @@ calculate_initial_ag_geometry(
 	struct mkfs_params	*cfg,
 	struct cli_params	*cli)
 {
+	int                     multidisk = cfg->dsunit;
+
 	if (cli->data_concurrency > 0) {
 		calc_concurrency_ag_geometry(cfg, cli);
 	} else if (cli->agsize) {	/* User-specified AG size */
@@ -4211,8 +4213,12 @@ _("agsize (%s) not a multiple of fs blk size (%d)\n"),
 		   ddev_is_solidstate(cli->xi)) {
 		calc_concurrency_ag_geometry(cfg, cli);
 	} else {
+		if (!cli_opt_set(&dopts, D_SUNIT) &&
+		    !cli_opt_set(&dopts, D_SU) &&
+		    cfg->dsunit == cfg->dswidth)
+			multidisk = 0;
 		calc_default_ag_geometry(cfg->blocklog, cfg->dblocks,
-					 cfg->dsunit, &cfg->agsize,
+					 multidisk, &cfg->agsize,
 					 &cfg->agcount);
 	}
 }
-- 
2.49.0

