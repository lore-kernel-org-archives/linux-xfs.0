Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798197924;
	b=Rndet17BDDBLNrd1vkP6nJ21oa6dz3JRltCXrkp9vZBy01SrpFlkfQlLEOV6+B2Wzlhj
	 qdY+QNiKgIdBRBlfU+TZ/BkHuX4vKdCtPB09Ap2g6CMP9LyScriSPg+ZDs1+gyzCJgQj3
	 HO5SHPFpZIoAFwnCo9GpviOk3d6DwH7FkXaNEcfri1PjHWH0+pbPHhfqW7W+BzjoVK5vA
	 QQyHBlWjvczX9RWGKk9ugG7qpvbanqVpJUmEL9JdfjtmdQM8JFgwMoI7+izplhk43T5NH
	 xxfl2JZVNHWaMdjKsX9DmssZ9T6SnWQMwgXGV/34BZdeStvZhozAkeQR71Xp4xzyhdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798197924;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=xt04o802TDdK12xTi6mk2NCq14JticG06KEPiJiZ4MU=;
	b=glgqwDflNY7C8TC44JW8DyJrpP8SFVuNLQKwuHS0IysbMmPk6PLkmhFDgtycmfsCVmpr
	 MQvqL591oZpGO9uwwcjo/TNRxt1/8qyQ7DkuyK3itvICW8hiyokwgk8hLKPcoO/VzbKco
	 nv5o+vGWbUrW7KdhIadOBAt1n+nM14aNjfAPFaA8LAd1K53Vaie9NCqhIBrsyVMLbKcHt
	 YjRqJlUSGpHACbD2/mZj/uQ1sAIiIEjV45ltgM+d207MDip51vfQNZya3Bv9HatNzUJq+
	 zNe9Sh1gzTO6yZO6r4WtHUdTlhsJLIZo4sQnio4vlcCN+dq0bo1KgzBHyJTjx+fCH9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=TiORvBwU;
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F288606A31A
	for <linux-xfs@vger.kernel.org>; Fri, 25 Dec 2026 11:25:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F288606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=TiORvBwU
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jwk1C4G5Vz4yjjD;
	Fri, 25 Dec 2026 19:25:19 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1798197919;
	bh=S5Evu83Ev1z8+y4KQxuY3l/neUoQHE7xHbaunFq175o=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=TiORvBwUBUB3/sD3unjN1JPPpg8DNuoeiNR4Y+PGO3BzlFRYDiQKvKrhrZkqqX3hL
	 em49tslx0/l0zr+yfVut+be3T672l+iIFkmtwzu10OdoKgIYK/+XexXeH0rCWiTSAV
	 IpGaRwA+k8wR5k5z8JdmKc+a0lckUWQGZpbyYG5Occ6VszDkWrVvgqNQ/8PGzg1666
	 HdbOJzzJOA00Lkdu2zJR1QCQiT6GTGw1Ije1L+DT3lmCGCY/JL9AThtzQVjmP2DFMB
	 Ylj4aiplWEukmg7LQXWvSoYVpk/NXqLJrkA6Q0p/LE8lZpWAv/C5jQjQoNWnvucQ6l
	 hZvRtVclKXirg==
Received: from xaxapp05.zte.com.cn ([10.99.98.109])
	by mse-fl1.zte.com.cn with SMTP id 6BPBPA4r089630;
	Fri, 25 Dec 2026 19:25:10 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp04[null])
	by mapi (Zmail) with MAPI id mid32;
	Fri, 25 Dec 2026 19:25:13 +0800 (CST)
X-Zmail-TransId: 2afb6b2e5299ed2-acdae
X-Mailer: Zmail v1.0
Message-ID: <20261225192513714xXjUKseYm_XsszgWTOZH9@zte.com.cn>
In-Reply-To: <sashiko-outbox-287420@kernel.org>
References: 20261224220436747C_h2XuUG52yHlZtXRwQEz@zte.com.cn,sashiko-outbox-287420@kernel.org
Date: Fri, 25 Dec 2026 19:25:13 +0800 (CST)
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
Subject: =?UTF-8?B?UmU6IFtQQVRDSCB2M10geGZzOiB0ZXN0IFhGU19JT0NfRlNDT1VOVFMgZnJlZWRhdGEgdW5kZXJmbG93?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6BPBPA4r089630
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Fri, 25 Dec 2026 19:25:19 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B2E529F.001/4jwk1C4G5Vz4yjjD

Before the technical reply, I would like to share a comment on the
Sashiko review process.  While Sashiko occasionally reports false
positives, its feedback is genuinely useful and helps improve the code.
The difficulty is that each revision tends to uncover issues that were
already present in v1 rather than problems introduced by the revision
itself.  Will sending v4 simply prompt another round of findings about
v1?  It would be much more efficient if all concerns could be raised in
one pass.

As things stand, the review cycle becomes unnecessarily cumbersome,
even though the suggestions themselves are beneficial.  It would help
considerably if contributors could get Sashiko's feedback independently,
iterate on the code until no further issues remain, and then submit the
patches along with a report showing that the Sashiko review is clean.
That would avoid a great deal of repetitive work.

> [Medium] xfs: SMP per-CPU counter drift can cause xfs/843 to
> false-pass

Agreed.  Filling the filesystem can leave negative deltas in the
per-CPU free block counters, and XFS_IOC_FSCOUNTS reads only the global
counter through xfs_estimate_freecounter(), so those deltas can hide
the underflow.

I'll call _scratch_cycle_mount after the sync and before
_scratch_resvblks.  Unmounting writes the exact counter sum to the
superblock and remounting reinitializes the per-CPU counters from it,
so the reserve step starts with zeroed per-CPU deltas.

Thanks,
Shao
