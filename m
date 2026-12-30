Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663508;
	b=zInu3dbAomAUHr2UURm4vTSIv+mYnbzc0t3N4s/8ua1mIyMfKSt+ZL1XOresDAmp01vB
	 lsb9A5nn7rz/wolIIm3PodHEHQGsFPcNK5FWEsBjfr0NbrJ4XeqGs8XkKFZWunsRuumWf
	 0sckABEe0tBTgdVOjrNe4cFpTH2xA3tL7Xc8eNHuckiAkL1DHC6gZJaoKszZ91DfETx/X
	 /qor8HuXY4Y00i0JrALpqvMoAL403LM+pdvM7uI8QG/8jab1PvitaVj6FWllQuI6Z2Var
	 FoLM7lnHfzjxkc3jHzdSvK+XBgGUepXcffzFTz3Yd+kpHNM+EIEXDT6dbXXNn967N+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663508;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2K+pcgYt64+KW3IiY2ZUuKaMfw7YKWEsw0JH5jVL8GU=;
	b=Wlwae+eMnDoJJfNu1KLJu91QwJuNQX4X0aTxHkZUIvrpEuj7o4NAVgkKv2LOfngGOUc/
	 aC95PaJFZe1DaQ3K+bpAR34lkz3lUilHsjhab1MQsh9iNnWC5H6BCJwsp3nXOutmybFKa
	 aX0MVHRl07LNuG0bkff78aWy3BHZHoQe2/66fZ6US7pR73coAc+v6hOR1XpJ4zfSph0mb
	 BngWEicY+O6Y/Oe9OLlr9qPmscrY9/1EAJV9utttQaKexd0xBpAF22z/WuFSnmGw2d1xp
	 6dMeTkBtW64mtUalQx3gWJ9hUJBZ767meT9c0zyHXTraHF+nqgvMqs+fSu9sumDmYsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZclL422b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5109D606A684;
	Wed, 30 Dec 2026 20:45:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZclL422b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E25FB1F000DA;
	Wed, 30 Dec 2026 20:45:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663507;
	bh=2K+pcgYt64+KW3IiY2ZUuKaMfw7YKWEsw0JH5jVL8GU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZclL422bIPuE0OP5nqq3nqHp8WkoRkDvq7xGO8Jn6M5CfzLMt3AXpf/1KNuCeTVos
	 2k9TV1NneEjNMjkFpUtTKMOa6OendjujPvSmZqrqK9tvX26aE2ezxYYZbxyaV8/Uje
	 vivOCiEv4ZY9oX41l3jGX8TbebLYFLBDrGE8SFpuDNM1mIYrwDGzF99ZTQtoR1/8Lk
	 EQDns7GuBdZr5aAZAJ1rBTulmGMG9XCyMSHrVE7AF5W1jgndBAXeIR05NBMP/ZpdPQ
	 sWD3CXq9FkJNgIXvsnCS0/Q03YkMuwBVf9BovnvR/1jJ2uMP2zx3bdmhigpoMu9PfA
	 gDey9AJbngxRA==
From: Sasha Levin <sashal@kernel.org>
To: Valerio Ruggeri <valerio.ruggeri@gmail.com>,
	leah.rumancik@gmail.com,
	djwong@kernel.org,
	chandanbabu@kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	hch@lst.de,
	cem@kernel.org
Subject: Re: [6.1.y, 6.6.y regression] xfs: file system shutdown in xfs_iomap_write_direct, please backport 21255afdd729
Date: Wed, 30 Dec 2026 15:44:36 -0500
Message-ID: <2026-12-30-1-daily-reply-0004@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAEhxtxZRke8OZdQg6_6arv+qPaMTWXFiPmJkRPTUJ+MLbXMuTw@mail.gmail.com>
References: <CAEhxtxZRke8OZdQg6_6arv+qPaMTWXFiPmJkRPTUJ+MLbXMuTw@mail.gmail.com>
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

On Sun, Dec 27, 2026 at 02:38:03PM +0100, Valerio Ruggeri wrote:
> These three commits, in this order, apply to both:
>
>   9d06960341ec ("xfs: don't open code XFS_FILBLKS_MIN in xfs_bmapi_write")
>   2a9b99d45be0 ("xfs: pass the actual offset and len to allocate to
>                  xfs_bmapi_allocate")
>   21255afdd729 ("xfs: do not allocate the entire delalloc extent in
>                  xfs_bmapi_write")
[...]
> Please take 7e51399bf330 ("iomap: cap DIO reads at the last block of the
> file") together with the three.

Queued the three for 6.6 and 6.1, together with the iomap commit, thanks.

-- 
Thanks,
Sasha
