Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316030;
	b=4CSA3zP7VmOAKXjris2/D/Sa2N32h2LReylA5UPp9sWnAKrvW67C/EB7tsCnFhJPFc9S
	 XYNz07cc0zDhbeRhDOB+c2CBINhZXfDIdZvWFZRpadcu91ELffamp8wg2Zyj4nBGQDmVn
	 ETQe1uW6472K9NFhjWicJBIs3oF9PXtR5NFl3zvQoCMQJw/bWAM9e7zTbNvoVcyGkLv4X
	 zRq3Iu4dCt+rRT8I9r62sWXgnWmTzeA40Dp0LE83AqBt+Y7v85djWDNEDPSVheRm9icrQ
	 JTrJpqbPHTBhRkUP6uHzVx/RN9I2dymR1otsv83OlxR8iW3PFZRyhmdIwEO77klpbBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316030;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IwLSuz0VTvyrw1MoQ/UoEaVljwR3HVvXyvgB2Ilv8xg=;
	b=RcanWJs3FGTvzCKFCipYKgZ9TijNjCDeyb6znmg5ILSXaqnuMWptDvSjKGaa+qIBbfdR
	 zJnJZOnHFjUiFS663SLSR5QYL7EU3RPxTs6tPnsFUkswGLci5Tx6GNSGzr5PRZuJEYdDt
	 D7r4LlGufuZEhmxh9VX44FsynYMB9TPQhyr4JoQQFa4UcGlIZUTBhthAV0FtQdYXPqqwO
	 r1gKMVllJCO3PGAja6pvY7ZXm1/AN6keNiInUzJR2sgB3pKaatG85va5XMEXELjfZ/lN6
	 3lfUvDELpyl3n9lDNh5CJYwf4Go4O1MwpWJ9THW6iYjLwezW1mdjfNKO7Qqyn6Ee/1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=aDxrYscH;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=Lam4Izs3;
	arc=none smtp.remote-ip=125.209.209.39
Received: from cvsmtppost101.wmail.worksmobile.com (cvsmtppost101.wmail.worksmobile.com [125.209.209.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96153606A322
	for <linux-xfs@vger.kernel.org>; Thu,  3 Dec 2026 16:40:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96153606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=aDxrYscH;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=Lam4Izs3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796316022;
	bh=k/Hr4jogGoG5v5S4Ms/eprdWL49fqQ4ks6b6Gx3CjXk=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=aDxrYscHm2+I4I52X+p1C49T1dlDAqzWm9wfdgQ3S5oV+o6q+mXdPi8ASQ5MRO1g7
	 fL6J+uEN6fCheUjxkYvoL02t6Ui04XJ83zbO6o77/7N1GpadSDMewwmRejheZaUlcV
	 lr/q7vB8cEq4cjWUtDDWVhE3HI9PlPJbC+3iSr41uXYpuFHldSnBgzWkEQCV8iqgjw
	 K9j4U6IPLsR/xdrNV5BCTBAiUqtRiml+j6o/RvQ+KUvbgY2VMRJ575CHB12VKFhVRC
	 i/ItyEaDwDP0Br02V1SFVotjFyrEaIwIZNUoJwHWmwrSrMuU9Q6ByKSZGhQXYX/iLX
	 SomQSlqTjy0zA==
Received: from kr1-hmac-real-0 ([10.174.201.129])
  by cvsmtppost101.wmail.worksmobile.com with ESMTP id YbX0a+MlQ0iDqJIYDfDySA
  for <linux-xfs@vger.kernel.org>;
  Thu, 03 Dec 2026 16:40:22 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796316022; bh=k/Hr4jogGoG5v5S4Ms/eprdWL49fqQ4ks6b6Gx3CjXk=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=Lam4Izs3W0uNXkwXVRSL2L/yL6izPffqx+kykrxnlj0DRhvFVEC2sE0p+8ebx/bWR
	 45ZljWHX/JyzM8nPkXLoyGDhEZ0UVFZYKK3v9umCCUo7B0K+3P37mrkjmQkuXuZnjo
	 ze4as+cARlbKMhyqpzV9FZ9fOQ/rViDxJ/BLnElph+KoNxwcdExtZhYF7DIrhmYrtI
	 /XPBjzHGJ6lmWYhgMHtCjkCdqdCkzWu/Tw8MLUw9/ePR1ykK8siDh+wW4KvKxR24Mj
	 1ZjDutSRaetmHi7tH0DrFs4/B70K6DfFPREKoS2GUFI2Z/6dUqabqNex4rn0LjYI5e
	 FvTaeMfvrNIJw==
X-Session-ID: 6czk1vrMQ9uGfno2cGVhQw
X-Works-Send-Opt: w/KXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAFYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: IZK/KoMlFqJZ+HmwKoMq+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id 6czk1vrMQ9uGfno2cGVhQw
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Thu, 03 Dec 2026 16:40:21 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Carlos Maiolino <cem@kernel.org>,
	"Darrick J. Wong" <djwong@kernel.org>
Cc: linux-xfs@vger.kernel.org
Subject: [PATCH] xfs: validate intended file sizes in recovered exchange intents
Date: Fri,  4 Dec 2026 01:40:21 +0900
Message-ID: <179611520882.292090.10012268204235409105@skku.edu>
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

Recovery validates that the intended file sizes in an XMI log item are
nonnegative, but it does not check them against the exchange offsets.  A
corrupted item can therefore describe an exchange starting inside both
files while setting both intended sizes to zero.

Recovery applies those sizes after exchanging the mappings, leaving
mapped blocks beyond EOF.  A later size change encounters the resulting
folio and warns:

  WARNING: fs/iomap/buffered-io.c:1710 at iomap_zero_range
  RIP: iomap_zero_range (fs/iomap/buffered-io.c:1710)
  Call Trace:
   xfs_zero_range (fs/xfs/xfs_iomap.c:2393)
   xfs_vn_setattr_size (fs/xfs/xfs_iops.c:1011)
   xfs_vn_setattr (fs/xfs/xfs_iops.c:1171)
   notify_change (fs/attr.c:556)
   do_truncate (fs/open.c:68)

When an intent sets file sizes, reject it unless each exchange start
offset is at or before the corresponding intended EOF block.

Fixes: b71ae66863e4 ("xfs: actually recover intended file sizes in xfs_xmi_item_recover_intent")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
The issue was found by an LLM-guided test generator that we are
developing as a research prototype.  The reproducer creates and logs an
exchange intent on a fresh XFS image, shuts the filesystem down after
the log write, changes both intended sizes in the XMI item to zero and
repairs the log checksums, then mounts the image to replay the item.
Recovery leaves mappings beyond EOF, and a later truncate warns in
iomap_zero_range().  With the patch recovery rejects the malformed
intent and the warning does not occur.

Found and tested on mainline fe6ff8d5d675 (v7.4-rc5); the patch is
against the XFS for-next tree at 1ebd141a13ae.

 fs/xfs/xfs_exchmaps_item.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/xfs/xfs_exchmaps_item.c b/fs/xfs/xfs_exchmaps_item.c
index 23381cb264c4..5b39085d5371 100644
--- a/fs/xfs/xfs_exchmaps_item.c
+++ b/fs/xfs/xfs_exchmaps_item.c
@@ -352,6 +352,10 @@ xfs_xmi_validate(
 			return false;
 		if ((int64_t)xlf->xmi_isize2 < 0)
 			return false;
+		if (xlf->xmi_startoff1 > XFS_B_TO_FSBT(mp, xlf->xmi_isize1))
+			return false;
+		if (xlf->xmi_startoff2 > XFS_B_TO_FSBT(mp, xlf->xmi_isize2))
+			return false;
 	}
 
 	return true;
-- 
2.43.0

