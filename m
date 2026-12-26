Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798276479;
	b=Rs7SfuP63YUPRca4TXwUvR4wbek0LMzRCmx39XQoW0lGUtDoMkXHFEQmd5NBYshz5V+K
	 GDHqyvzqCXsEItomtzaxAkAmnnGCPilVMNxzUYkCcm0G8Jjs2biEN1cmpyjtbb/+etx/u
	 YYM+PIrXs9TH96nBG6fqt3VgBWnClZSqyjsusGpZphSKqAC9e14JDPcrWJw/3vJ9oZCAb
	 4Y/udeGYPbXJtTpQWxuTTvDVVmXiktsWcOiSBKOvoJfsslI/Vd/G/A7vUI/ptf420NSRr
	 6dKDOLX7NUaOcuMvwP7gl8L5cUD/rry3Rb362g/IX7FK0G02nVmfBrZp7ze77M8x8jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798276479;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=6M7zCMdGZXZ4wd5Br6wpP9xZ05bEy9iYTP1snOABr3U=;
	b=eC3F1yr7rHBwvyCXDOuy8WrUAscXRqAmQU/hjPm/UOwUz08To2uOkObl2H03iSG0mr3e
	 TmYiL/JiPcB0H7GDb6BUmwm/vrfbHA1ns9qv7LPSxLkCahgmgCTiJhlM8nBoO/jPpvqlJ
	 xzgZEyXpWVqu6UTnyTQOvhr2AS9tZG+y1NPhtDaScHdl76HTOKj8Fq6twzDnscPYTixfe
	 +PLoI0fSNE4uEEWkTyYoksRzqipWhhmq/HXgKNx2N+xEOZn2AEPAzfZB/nbtZpr2O0q1/
	 2/RZzsEqAxSA3ibyXab2eAH9PwgLM14f1dJk82GTwOBf3s9ZDQ4djDMvqcE25JQUypw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=TNIkR9Bb;
	arc=none smtp.remote-ip=160.30.148.35
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55FFB606A31A
	for <linux-xfs@vger.kernel.org>; Sat, 26 Dec 2026 09:14:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55FFB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=TNIkR9Bb
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jxH3w5Xfyz8Xrnt;
	Sat, 26 Dec 2026 17:14:36 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1798276476;
	bh=Zjqk1sumU4RTa1gHwm1RfS3U9vZBQEwBy1740Y/H5pk=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=TNIkR9Bb0sO78XT34KfsUPlzmBIWnkzQPBeBK9OPvTpj03QY8LBYfDHmtlrZfuXcS
	 moFvgAk9CM4y8RmXM4YxBpqwu5WdOHpxgt5swsNaSyX0Tc6fa5kZAp3etGQzFm8bLc
	 7H3EqMP6+EeE9gc55LdyAXqy4oknOVOpXNm1IlbjhRp+meS9Nhc9O+r7Q4I2V3ykrQ
	 HJojBIZJH/GsheiVk3eeiBSiBRR5SQZFuqBLggb+fGeMTMtYqDKZAIvnpieEOo/CaT
	 euvz1f0yK3at5ALPxVlLwOfgI28lxkZAQlxZc1Y3B2yiFSnZiY4DTTUnAJtWhjX3S3
	 iVdSnjCkL6Grg==
Received: from xaxapp02.zte.com.cn ([10.88.97.241])
	by mse-fl1.zte.com.cn with SMTP id 6BQ9EVEn066397;
	Sat, 26 Dec 2026 17:14:31 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp04[null])
	by mapi (Zmail) with MAPI id mid32;
	Sat, 26 Dec 2026 17:14:34 +0800 (CST)
X-Zmail-TransId: 2afb6b2f857a4e1-85de9
X-Mailer: Zmail v1.0
Message-ID: <20261226171434334Izmpg8NL4vmTeEhNqzozq@zte.com.cn>
In-Reply-To: <sashiko-outbox-288198@kernel.org>
References: 20261225193247602ZB3D905hxfP4pNsivJgwQ@zte.com.cn,sashiko-outbox-288198@kernel.org
Date: Sat, 26 Dec 2026 17:14:34 +0800 (CST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <sashiko-bot@kernel.org>
Cc: <linux-xfs@vger.kernel.org>
Subject: =?UTF-8?B?UmU6IFtQQVRDSCB2NF0geGZzOiB0ZXN0IFhGU19JT0NfRlNDT1VOVFMgZnJlZWRhdGEgdW5kZXJmbG93?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6BQ9EVEn066397
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Sat, 26 Dec 2026 17:14:36 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2F857C.000/4jxH3w5Xfyz8Xrnt

As expected, Sashiko has returned further feedback.  This time it
concerns the change introduced in v4, so I consider it acceptable.

> [Medium] xfs: _scratch_cycle_mount can still strand negative per-CPU
> fdblocks deltas

Agreed.  Mounting the filesystem takes per-AG metadata reservations that
can be subtracted in chunks below XFS_FDBLOCKS_BATCH and left as
per-CPU deltas if the mount task migrates.  In v5 I'll create the test
filesystem without reflink, finobt, or rmapbt so that mount-time per-AG
reservations are zero and _scratch_cycle_mount leaves clean per-CPU
counters.  I'll send v5 with this change.

> [Low] xfs: unchecked _scratch_mkfs_xfs status with redirected stderr
> in xfs/843

_scratch_mkfs_xfs() in common/xfs already wraps the call as
_try_scratch_mkfs_xfs $* || _notrun, so a mkfs failure exits with
[not run] before _scratch_mount.  This was already raised and answered
on v1/v2; no change is needed.

Thanks,
Shao
