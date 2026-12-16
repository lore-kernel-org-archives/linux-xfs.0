Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797389944;
	b=W59KYvRwGLD+xvxU+buqeQiPtBJh1U6iUKvolGFti3AViM8nAidPNsg1rKzaEA8lBsuC
	 Qnkz2EoBh9U082kfMtct3IIGQImfmuUXZP88MQobz97evxrEs+H1GLternyX+Fok5m36K
	 Zkh+uU9rSopc/T8hVFWAn9HIe5pl/oxYNmWOUzHWLgUDWmxKa4ZhQX6VeriH4rP9WRhOY
	 1lFPUvT7EgEwuQ29ke4C5UHKDVUFOHWAUgLBavigv9uT0f52mIIk7WYH2NiU8eTxl3Ply
	 5sdGYCMpJsiOg9SKaRUBXk3HnWisT+1AzXwvr/o5M8l5/nbjMmou7iA4PHr76bWY3/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797389944;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:Sender:
	 X-CM-SenderInfo;
	bh=cl9560x5OhUhRIfGIS+nqRbP2S+H/Rth/HyrYngP8mQ=;
	b=DDbvT1v1LK+YIzmRI+1gwVZAJ+37meNVOU+L5uBNykn6iTTrHT4cfCn9erue5yPlEsnF
	 74jHP6HXzsvFLL+ix8fCDqsDYN55bZE5CYxfw0Q8Wp+oDsz+dkTohE3t8GtlvTC0IuTqZ
	 hc01jt3Gm9nBKM5Ih3c+GWzUn9/XOSefWRMjuJeSW+37vyTx4GGvPSpIIHuShdyIh8jlm
	 CfZVLFlXJbPmrZyGoJwe50dwXsQRe2Upj/aJK20FBt33bwCYZy307zLN+AbvC/UWXrT0v
	 EUXcccdufXAYH3QNTMo7DCRyNe6BIbtVO0Yg7mVVfe/fCaKSo98Fpr1YL6UByxDhRmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NLyC6XQ6;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8A9A606A31D;
	Wed, 16 Dec 2026 02:59:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8A9A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NLyC6XQ6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version:
	Content-Type; bh=cl9560x5OhUhRIfGIS+nqRbP2S+H/Rth/HyrYngP8mQ=;
	b=NLyC6XQ62pkMoMW1aMicQQT6whmHH27u8kdg+/tt+4lnrT/pY+GwxEJsEByvzi
	CokebDVnpBQ9GIHr4jxC4WOVsYRZYwLgL7Ap95299Sym7+jAyRuPGvViY6N7x/HR
	DEEuVoDOGdSUrxIzctm5DcsC16IGiBA3bL8drHkH5KWy0=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgA3faRP_iFrkXMwMA--.9553S2;
	Wed, 16 Dec 2026 10:58:25 +0800 (CST)
From: Shida Zhang <zhangshida@kylinos.cn>
To: Brian Foster <bfoster@redhat.com>
Cc: Shida Zhang <zhangshida@kylinos.cn>,
	Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Eric Sandeen <sandeen@redhat.com>,
	zhangshida2026@163.com
Subject: Re: [PATCH v2] xfs: optimize getbmap with a cached refcount cursor
Date: Wed, 16 Dec 2026 10:58:23 +0800
Message-Id: <20261216025823.1566848-1-zhangshida@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <ayGNYmsX3G9hVrOQ@bfoster>
References: <20261208084307.33860-1-zhangshida@kylinos.cn> <20261215140236.1182707-1-zhangshida@kylinos.cn> <ayGNYmsX3G9hVrOQ@bfoster>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:QCgvCgA3faRP_iFrkXMwMA--.9553S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJr48JFyUCrWUWw47tFykuFg_yoW5JF15pF
	Wftr18Ka1kKasa93s2gw47Kryag34kGrWUW3s0g34UA3Z8tr92yr18tw4Yqa4fur1kKFyj
	qw4Fg34Yqa98A3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UY0PhUUUUU=
Sender: zhangshida2026@163.com
X-CM-SenderInfo: x2kd0wxvklvtasqslqqrwthudrp/xtbC6BH2A2sh-lHoxgAA3H

On Tue, Dec 15, 2026 at 01:56:34PM -0500, Brian Foster wrote:
> Interesting optimization.. is the motivation purely fiemap performance
> or is there a higher level use case?

It is XFS_IOC_GETBMAPX, not FIEMAP: xfs_fsr's defrag walk, xfs_io -c
bmap, and xfsprogs' scrub/filemap.c and libfrog/clearspace.c.  The
workload that motivated it is a whole-map walk over a large reflinked
file -- what xfs_fsr does on a file with thousands of shared extents.

There is no production report behind this, and I don't want to imply
one: it is an opportunistic optimization of an ioctl whose per-extent
cost is dominated by cursor setup and root-to-leaf descents.  If that
doesn't clear the bar for an ioctl used this way, that's a fair thing
to weigh.

> One thing that stands out to me on a first pass is how much high level
> logic this function seems to duplicate from xfs_refcount_find_shared().
> That makes me wonder whether it's worth having two such implementations,
> or whether we instead could have this as a core implementation and let
> the oneshot use case wrap it. Hm?

Agreed, and done.  There is now a single implementation,
xfs_refcount_find_shared_walk(), with a small state struct holding the
cursor, the cached record and the consumed/eof position.
xfs_refcount_find_shared() is a one-shot wrapper that passes a fresh
state, so its existing callers keep their behavior, and the getbmap
policy (advance bound, when to reposition) stays in xfs_reflink.c.
There is no second implementation left, and the diff got smaller, not
bigger.

Eric also suggested splitting off the cursor hoist as its own patch, so
the series is now two patches: 0001 reuses the cursor/AGF/empty
transaction across the walk (3.0x contiguous, 1.7x scattered), and 0002
adds the incremental advance on top of the shared core.  Measured on the
series tip: 6.6x on a 10000-extent contiguous file, 2.3x on a scattered
3000-extent file, bmap output byte-identical, and single- or two-extent
walks at parity with the base kernel.

On the lock-hold side, which the batch size alone didn't answer: I also
measured an allocation-churn writer in the same AG while a getbmap loop
runs.  The writer's p99 is unchanged at batch 16, 128 and 1024, and the
tail is present in the control as well -- i.e. the hold is below the
workload's own noise floor.  That is what lets me keep 128.

Thanks for the careful read; I'll hold v3 for any further comments
before sending it out.

Thanks,
Shida Zhang

