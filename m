Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797481360;
	b=Aa1Ihc2Q6RlEqfb9Pwo4UgdcTsiv68WSqkQvvF3D8RIkKXuKEYJk+O9IAkKMhQmuHuaK
	 +Bc0sep6ty9axDKavOk448myTd//qBCRnJBZ7I7GSpSVJHo2MwfyX9fJofkhG1RxCwU+c
	 dVRLzvrICwWeNxakuIghTDJf7guyOMku63igCd1HeEpXUIriHDGBT6XbkTzqZruhj9pO5
	 fcueva48N2gEHH+T3Gq0MWsErkJD2a/F0DMfg3YXp3hop4f+wPPoqRXeeDhYgCMkGjYog
	 OgNIEOGoOoM3p/HvQ/wRyA3uJM8TCdGjyC2BLKIQMaiMMviqLqcgrm0OP4b9wwmVWuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797481360;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:Sender:
	 X-CM-SenderInfo;
	bh=iwC5rlXTa1uZKtYHyxhGAaRza0QsDREpazLiHtL+D9Y=;
	b=hO+GxT0YLhSiGmrN8hKmzZK+1+MCwe7ljw0E0zwDGJGr8WKKC8a0XcZY8v7ORV4bUGIZ
	 Wdtvxb/i/DbXrjiWDn9ILRJw7eQLyuhTnE3m8mSidAZQAH2e9IHd5xZzmzdPK70AgCb+z
	 n2iVArP2cckQQ1Pfd5MejFlYZ8/BN2zw2O891pBvq+Ee39A7+RKDZ+dLqABWxR0WGA5+C
	 W9VslI3L1sK3URejXdgjm/zuK6Ji/X34rh2xPR7eQA65mLtozAirz/ARaVc4ctcwR7lTz
	 i3POD3EXj0Nz9iuDbK2ZmwhX+//0qHpmDMSRZ0k/P7POmDTKSYPIGVE3FaxWhsWjJCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hN+56IF4;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD781606A320
	for <linux-xfs@vger.kernel.org>; Thu, 17 Dec 2026 04:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD781606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hN+56IF4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=iw
	C5rlXTa1uZKtYHyxhGAaRza0QsDREpazLiHtL+D9Y=; b=hN+56IF4PmdOpdHU0e
	R66LzoajC9gnvwAIcmW3OhoKifBOsvEaBMex6pTXb+0AJDhomasZAKoRBvsj7BER
	QF3YR6hHoJEtcuM2dFfZtsjkEiPwixpVAmRofkaGZNzPjYbZWNXv2UxwJiDE9/xZ
	tR4//TZ0Ok/aQ1bquVcES0jE8=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3nyJeYyNryxcsPQ--.25966S3;
	Thu, 17 Dec 2026 12:21:51 +0800 (CST)
From: Shida Zhang <zhangshida@kylinos.cn>
To: Brian Foster <bfoster@redhat.com>
Cc: Shida Zhang <zhangshida@kylinos.cn>,
	Eric Sandeen <sandeen@redhat.com>,
	Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	"Darrick J . Wong" <djwong@kernel.org>,
	zhangshida2026@163.com
Subject: Re: [PATCH v2] xfs: optimize getbmap with a cached refcount cursor
Date: Thu, 17 Dec 2026 12:21:50 +0800
Message-Id: <20261217042150.2327083-2-zhangshida@kylinos.cn>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <ayKTizc_aFDw40ai@bfoster>
References: <20261215140236.1182707-1-zhangshida@kylinos.cn> <9d14ce6c-63ef-48c5-ae29-662a1c375af6@redhat.com> <ayKTizc_aFDw40ai@bfoster>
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
X-CM-TRANSID:_____wD3nyJeYyNryxcsPQ--.25966S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZrW7uF4rGrWxGrW8Xw4ktFb_yoW8JFWrpF
	47tF42gryDJFyxAwnrA3s29w4rZwnIyrW7uFyY9ryxZ345XrySvrs0krW5ua47CrWxJw40
	qrs8Zasxu3WkA37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UC9aPUUUUU=
Sender: zhangshida2026@163.com
X-CM-SenderInfo: x2kd0wxvklvtasqslqqrwthudrp/xtbC5x+Tn2sjY1+DwQAA3C

On Tue, Dec 16, 2026 at 09:35:07PM +0000, Brian Foster wrote:
> Fair queston.. Personally I'm not opposed to it provided we can get to
> some minimum level of elegance, have it reasonably documented, etc. What
> I think is kind of interesting here is whether the general mechanism
> could be used to benefit other cases outside of getbmap over time. If
> not, at least it's fairly isolated use case and can be revisited if it
> happens to be problematic, etc. Just my .02 though..

That's the interesting question, and I don't think it's a universal win.
The mechanism itself is general - v4 puts the walk in libxfs
(xfs_refcount_find_shared_walk) so any caller can use it, not just
getbmap.  But whether it pays off depends on the access pattern: the win
comes from queries arriving mostly in increasing physical order, so the
cursor steps forward instead of re-descending from the root.  getbmap has
that - file offset order is roughly physical for fresh or reflinked files.
A caller that queries in random or backward order would just reposition
every time and get nothing.

So I'd expect it to help other forward-walking cases (other extent-map
ioctls, perhaps some scrub walks) but not be a win everywhere.  If you
have a specific case in mind, I'm happy to look at whether the locality
holds there.

