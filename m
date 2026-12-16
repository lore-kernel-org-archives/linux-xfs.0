Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455674;
	b=elc/FYlucVvRXFcUDw5XRKkhYtPdeM+ARdOm1n6tes6Tz04Devfgodl5ued7gfWwDGCb
	 rbSM9pUS+aa6utlo8suTXHc0rxdK6ffEaBXgN9Zlc7iAM71fBwRJTUTC2YpVi+LdP6aOb
	 4xYw05W67oKG8UsyVGPiIOrzxfkgphG+7N/PfBDXeTXYQS2fd4g7uvB7Cs8fV9wGvAEAp
	 pytjDyPLWMywZEBvqmavF97+e3AZrhyvUrEMw8gBKqK2Ax0s6t4aQfy++t/FmR1/Mtlh8
	 tr/c7wssCDHaLBOWgdujCuvIvovwFykssGmccAs607hZl1t0w00JHKgSrFDNhUrsO/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=901JUpQZbRAefhFG7evN43KhvkQrH41XRNh/gnZmwqA=;
	b=LA3zEaqR8zPBCBYANupRdZ5DVbHPvb78AULzu4cOICNp7MfJIbqfEXjPAwlhz8j8Dyfi
	 slQVqRa+lVo+r5qA7Fqzftof3ehVoD4O0cedJ4lnigF/U5IR8pR2kaR/JF1alaWLao/fu
	 L0ulO3Tn8BeusZ701moqSml8vnOXkfdKVqB2zZmiNC/n1IiHVUH/ROmarkcP1odCvBk9k
	 gbEcBJUBJFs292bJ/TS0m3CO8rxNHwQXaXVW/N9RHN+k/3OVO1IDtEm5YEFaufGHLkidc
	 08RFA3IC55g7s3IbBVacFwMIIHg5dsEZ2CKK1y6eAqr2rMsaAtsVCitOPPla+zNMo7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=lbVZcAYO;
	arc=none smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC639606A324
	for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 21:14:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC639606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=lbVZcAYO
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-58041c193fcso28545b6e.2
        for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 13:14:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797455673; x=1798060473; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=901JUpQZbRAefhFG7evN43KhvkQrH41XRNh/gnZmwqA=;
        b=lbVZcAYOVssicwZDXPf1XwSUNDgzp5wrq7zOE3q8EO7VNEstbRmyc0L/X901Ss/jhS
         6XO2x3024LUpzfvEUn/kieDRK6MB3jFjl3wqmNsGE4GR+I7lskiLqc1cRuDURVEvlbph
         pobdGUsdOhQduQN3/KZ04aDdLs7CP1hRomyll/lWCUm+SwCyEK8ukGkMkI9XKP3EwOYg
         HZHGjtiBh4Gkx31mM+c3xIG/pfFcOi+Q3daaqLX2IknPwciWXceGGXMIIxYcwbiEchby
         ziVNGkTCup1CT1EreC8IpSGQh3gnVClidYMMTXs/eJHCMpOrmWJYZ/ynkh8hjDNBUVYy
         h4Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797455673; x=1798060473;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=901JUpQZbRAefhFG7evN43KhvkQrH41XRNh/gnZmwqA=;
        b=ts1KgtPrDmK3m2rBnjdnAmxOHebiiIptchOoq/O7DOhaqDgYAZVIhGEqGsLNAbCrGD
         755kufDXcPwGOWzUpN1tOmNmVlmJMV+0tyz/ev6Cc+hx/7MMwDn0nXVTQxuhSKtf+QoR
         +KjjV7GYgoZGymfJlvozhnuIwvw/obrwENSbdqkZH4xcR/OMaSkuc4zrccuDJnE4eyco
         xz71jkRZOfCoX/tNIQgy4Z6X/gKxX5/wk2ux0iMe25rlUpDcMH0MJHpeESTzPLvsR31j
         /C9oG9jwNNKkBJZ/6aVCFj++tRXFIyvRJPXsB6oqQ/Wl/ejkBdauSj1njacG5sTgiWiI
         /phQ==
X-Forwarded-Encrypted: i=1; AL+hErHoASzrXEdQrK+CW7egGo2x9bq52u2mD2P9e/OxcX3feYujoZ64BohKfaUJON1YNQ7RhB5Pd9nsJ0E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnVqBcpGvpEcLf3nS7DOOixJFWFfyRFWor6vtqZ5Nc7UwIvqel
	k64mKQWiZbPRHW5vAGmlmi0JRJXqWKjdSHMM236kRdWMVoOL+fJ2kyiY0dRG25lGzBM=
X-Gm-Gg: AZFdTZf2Gjb+2bRQmbRuoym/pAgek92xwRxScF4RFzeHGCSkx5dUqOTVtjYUHMcTqs4
	82dK/jAbaPZVCg6E3eX7+c3s7PbBNnH/Z1f+q21uTUmgbXVvzM8R9lsr3RjcDHEJeAj4vKgPHpp
	3LY4UMV1uG61+zovUbkIKNCa05SadSzw+t2PbTQ6EsMIPOLQVRkLi/ryUuv41Hl4PKZCuXeJGBx
	yal5JkluNJs3lG8iJ+6bnV4VcaGc5WOdJS1xavuvbHeog++HiNXfIJvPjmIozxvNwwyD+diMH6U
	pjjNlFugPe1eLZGNmjZwoIYP+LfH+kZ/60JERcBhMrpFGihVNBBa4Opkz5CnV2XrhYrGdhRmgKA
	Ez8mvy5P0mWIL9IL+U5tAUgSeOsCGL+83pzcR+rLwNI+eVLr/53rsjxLe7BbpsKzKxIWqq5KQzh
	2Ss5oAOI7JCHIDIfJ2zenlSP3Y9PRaSmZS11ZvbD94Pz5+yi0jI+/hH9PFodvQEsJ5MFJQsqqOt
	Z8QfEQViAF7gNxWDa4RuI58J60kZ5F69qkhlT59BnZidyxRx348QSDHjkARH6yG2kQdR4Op5K+I
	IVNmN96i9mfmnxYUtzA4zxY7rWT8IHcb8BIx3qlG1CAwEdAEk3hSSNcqBneTLqk3ktmmkzr+TkX
	K6KHs/w9EbDBfzBp/NHOruEkfVKi+Esp1PYDTql3l+oDaMEdQboy9IQ1YzTzs4YwLge45
X-Received: by 2002:a05:6808:1b29:b0:57e:b7c8:b14 with SMTP id 5614622812f47-5824260868emr3007393b6e.34.1797455672642;
        Wed, 16 Dec 2026 13:14:32 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043d496c0sm4945357b6e.7.2026.12.16.13.14.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:14:32 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Christoph Hellwig <hch@lst.de>, Ming Lei <tom.leiming@gmail.com>, 
 Damien Le Moal <dlemoal@kernel.org>, linux-block@vger.kernel.org, 
 Chris Mason <mason@kernel.org>
Cc: Carlos Maiolino <cem@kernel.org>, "Darrick J. Wong" <djwong@kernel.org>, 
 linux-xfs@vger.kernel.org
In-Reply-To: <20261216185153.1409-1-mason@kernel.org>
References: <20261216185153.1409-1-mason@kernel.org>
Subject: Re: [PATCH v2 0/3] loop, zloop, ublk: don't return BLK_STS_AGAIN
Message-Id: <179745567107.392978.5060655846824914466.b4-ty@b4>
Date: Wed, 16 Dec 2026 14:14:31 -0700
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Wed, 16 Dec 2026 15:46:41 -0500, Chris Mason wrote:
> This is v2 of the AI generated fix for blocking I/O that ends in
> BLK_STS_AGAIN.
> 
> The bug first showed up in XFS, which corrupts data when it retries a
> direct write after a stray -EAGAIN.  Christoph pointed out that
> BLK_STS_AGAIN is only valid with REQ_NOWAIT [1], but loop and ublk
> return it without that flag.
> 
> [...]

Applied to for-7.5/block, thanks!

[1/3] loop: stop using errno_to_blk_status()
      commit: 85845dd5074652a5777b8e3c6901b50b91f90077
[2/3] zloop: stop using errno_to_blk_status()
      commit: 254289ad68da4ac347e9164f740352f4419226c1
[3/3] ublk: don't complete requests with BLK_STS_AGAIN
      commit: f8d8fbc25e945a5aa4aaeabe828fd28fbe86b4f7

Best regards,
-- 
Jens Axboe



