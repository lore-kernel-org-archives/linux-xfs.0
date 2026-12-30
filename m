Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619083;
	b=o7BlgpTyNr6eBmB5gk9vlcLvDRY8wT3T1I3VHQ8TtZ5ykHCJTlcxJdyYk1eqGzj6pOwU
	 o/F+epjlMBrYBKFfxpoAIrPo4y0J1rcCDpWfZbXKe8gmSHLbzemsGz2pl+YWvbhgZMi/a
	 JKTy4HJ+502ZgZ3atgCRhRLPDAoqjAFZcwni/02ZCeMXvPNzlTyyestnTUhPXusgyQoju
	 i7f4usDBBD/MZixZ5kBf7OrTHoEgYtMpHzEj6sn3Twbw/lTH7X10IkKEOSWgEttQSzwx9
	 AYbeaNVE/t3vXNy9qqzorTl3LgZ9ZiqLbSG9ibUjEFeBznIW+fX6nhJMYbciVfpt3vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619083;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XvbYhPlw2ibjnRBOWJ9kRzXR/eq3Owx2xRVSOj1jZMw=;
	b=0b4/7MowW9iXlEK7mMUT0U5xmsOz0rQ0J2+iVm7w8p6lqJPIQI8fDExmKrKOCoE+VkZE
	 eLx9qItrMk8coOhc7bHj4vf411qlhxw4QV7Lv1Do5BHuoNA5Nk6qanpvB8SLoPtuRc80r
	 CIrqnbCifCDRSB650Aer0RRtXzI5fcy+WEQVNe0IpRDyglURKR91tkZ+hY1Xf4RRCY8JR
	 TtYk4kL7H+mJp8q2JV+wNvY7GD3kJvGSuH2r5lmr1P+T+uG9pJ+mVt+T/4Wgcd9ATHcLn
	 gn8AFQi66PNz0AXkJVaKC/9jWNdpnuA/rYH4ZRbWaNCm8cGqJ3n0zaQN1dXgLh20VWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=AwcJNunX;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A54C9606A691
	for <linux-xfs@vger.kernel.org>; Wed, 30 Dec 2026 08:24:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A54C9606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=AwcJNunX
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so42888045e9.2
        for <linux-xfs@vger.kernel.org>; Wed, 30 Dec 2026 00:24:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798619081; x=1799223881; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XvbYhPlw2ibjnRBOWJ9kRzXR/eq3Owx2xRVSOj1jZMw=;
        b=AwcJNunXeEJ2gm9Dn3qzLqKPktsr8tp3+bjQ8ysBSGqCIP2XfYHN7Gs06A8BmY1jF2
         ibDO1vqQn4V5N+eh7YjQOktjTYszmFdnUhn6bvYobTu+CFEuWSAR84yJqiWCwRWq+3BY
         kiG+wH/iSy9q5ySrmCYphtAC3xINPbaAjOgSEkxZP/qgd4lzyoRdvFzOCASnV39MAn06
         /UbcPHJJp8REHs+tswYYf6V00Fbgj2bpaVKMq4ejVW+Kt7HSCjxojcV7kRUfRIjmzZ8R
         bxngd+ZtMI9U9BEYl8q0jTWuwrWSV9LPrBRUmoEuP+7KiKDo4LaG5417mREmrO55byg+
         W6Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619081; x=1799223881;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XvbYhPlw2ibjnRBOWJ9kRzXR/eq3Owx2xRVSOj1jZMw=;
        b=1Ds99wwGrd0MkMZWK9m6mdtJsslvK0y35ah8cfEuAYK4APFp8FnPxC7ryXbm3+bixn
         DS8ARqP6kval3vTCPbvu7ml8HG8GDIha+NUWM03geXNGRm/qd9n4oNZCntJjEPBd1sAh
         XvWrFH/xQta3fm+5eqjutLa+mt4yD9NrWxfEyzUZYLReQB287kIrCFwVmYxot3whLOJw
         q08yipi77yKUNpjeJBAB7QIXCwOtNjaTowHjQfMPdg4xKmKyK3vNvRdjYangUu6nON3N
         Kmo4kGQRA9mp+cpITlgw5fdZLvj8ln1BJpVgvQ7GBE0HWvSHIJzs3UHPOW28nx8OTKnj
         8K7Q==
X-Gm-Message-State: AB4q+uF4mSHzyxZSZoAAr2OSdVStnPyCbizIDqUf45b2EWAhI3+gaVCx
	ZoV6JNo36zng0VNJqhGmHCCnCEzlrVj9b4D3AyIU2cNlI0tTbF3wpu1FyBDppmP6DKi3joToGno
	TLfChcWk=
X-Gm-Gg: AZFdTZfuvT/lLcriAAyrvnpaeYmQJHm0rm18Al0UqoAFLSZUNhtNJJGGN4l6aGVMQbg
	gKsht7bEjnF0yB7sD1TNM+lr3CET2pS4qIUL9QB1dyqq3KnAtH2PXcEMKCyuz9KGimhX7etSlMB
	aV8awsPJaXnMIbNdIb8Ha1WwJVYQge0AcwA6wgm6vRtHwZDT6NXzg0pOoHyqMrlrwY5gL1yGjgk
	PTxkBFBM1hccduqRZBfPaofwHmB+04Ar1JQTgDq5G8IubOQ3KMH/4HHbFQ0a740VnGGfp0hryBW
	2/MctbbEsrEqKLdA4oiGhIyKnBhYDU68glL9kXl47l9Cc29jkwn8uoGfijrhS7qCO1+xULIcaHx
	LUbw1rzetuAfYhFoSOJPn3+xQ4U501Fwbo0S6vI6gwp8XIUDSpPyu/93fLBIQmFdFmJvc9q4tPk
	JlR6vWnB7WH6UuKsQV0lIZFzFw8f/tMFFMcQN+9guPZvq3WJqTQiF2+QmJKBLyIWYavzdE5rVyO
	W2xbdbzZ6ow8LOJWdVldlyQiBGQmy0kZCzuc5tsVzXydh9SvrwuBD7ccvTXLHiG6ysTgNNzlliP
	YvwAKLnGy5qcEgbUN63k03EQiA3ExTzRCuvxCxDatHGGtFVucQ==
X-Received: by 2002:a05:600c:e41a:b0:4bc:33bf:4a0 with SMTP id 5b1f17b1804b1-4bdcf85be78mr333085085e9.2.1798619080921;
        Wed, 30 Dec 2026 00:24:40 -0800 (PST)
Received: from localhost ([176.114.240.8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm907388035e9.13.2026.12.30.00.24.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:24:40 -0800 (PST)
From: Avinesh Kumar <avinesh.kumar@suse.com>
To: linux-xfs@vger.kernel.org
Cc: aalbersh@kernel.org
Subject: [PATCH] xfsdump: serialise inventory media file updates between streams
Date: Wed, 30 Dec 2026 09:24:38 +0100
Message-ID: <20261230082439.83590-1-avinesh.kumar@suse.com>
X-Mailer: git-send-email 2.98.0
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

From: Avinesh Kumar <avinesh.kumar@suse.com>

Dump streams are threads sharing one inventory file descriptor, so the
flock() in inv_put_mediafile() does not exclude them from each other.
stobj_put_mediafile() does a read-modify-write of the end-of-file
counter, so two streams can get the same record offset and one media
file record overwrites the other.

xfsrestore trusts these records and may then skip a whole stream,
losing files while still reporting success. This shows up as sporadic
xfs/301 failures.

Add a mutex around the update.

Signed-off-by: Avinesh Kumar <avinesh.kumar@suse.com>
---
 inventory/inv_api.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/inventory/inv_api.c b/inventory/inv_api.c
index d31c9ae..bd404de 100644
--- a/inventory/inv_api.c
+++ b/inventory/inv_api.c
@@ -31,6 +31,7 @@
 #include <assert.h>
 #include <string.h>
 #include <uuid/uuid.h>
+#include <pthread.h>
 
 #include "config.h"
 
@@ -434,6 +435,14 @@ inv_stream_close(
 /*                                                                      */
 /*----------------------------------------------------------------------*/
 
+/*
+ * The dump stream threads call inv_put_mediafile() concurrently. They share
+ * one open file description, so flock() does not exclude them from each other,
+ * and two streams can be handed the same record offset. The mutex serialises
+ * the threads; flock() still serialises against other processes.
+ */
+static pthread_mutex_t inv_put_mediafile_lock = PTHREAD_MUTEX_INITIALIZER;
+
 bool_t
 inv_put_mediafile(
 	inv_stmtoken_t 	tok,
@@ -477,9 +486,11 @@ inv_put_mediafile(
 	if (isinvdump)
 		mf->mf_flag |= INVT_MFILE_INVDUMP;
 
+	pthread_mutex_lock(&inv_put_mediafile_lock);
 	INVLOCK(tok->md_sesstok->sd_invtok->d_stobj_fd, LOCK_EX);
 	rval = stobj_put_mediafile(tok, mf);
 	INVLOCK(tok->md_sesstok->sd_invtok->d_stobj_fd, LOCK_UN);
+	pthread_mutex_unlock(&inv_put_mediafile_lock);
 
 	/* we dont free the mfile here. we always keep the last mfile
 	   around, inside the inv_stmtoken, and when we add a new mfile,
-- 
2.98.0

