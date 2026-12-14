Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797224042;
	b=a80azJbI9t+W52lsZ+NorbwH0i5fnO3cUfzA/UNort3DdoNaVMZ9OLxvYEzaXNBLL6XS
	 HvkIYNLQzxSDIXQNlTmxah6m8RpBn4Nw7Ltewx51pvSMtIwiSvmNK0/pM66+YBZhKIeuF
	 R6I6wxl3uS22gi3RtP6I5zi9SrLbkggqCs+XgxLhrjTXVgWczQeRfN1Vuojnkn0gfQwmg
	 0AqNo7Y/XUxTJOcr9Rt6C8zK7VjrRWlVacq3KDAvnkEV7iXp8MlaMyvb3Dc4RSkCcQzbW
	 BLZQXKqMFcTtjOql6XeVSZR6t0FPcoOAEGcFIhOO+EpqNCTzr9HSSWcNquvlG4uH+oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797224042;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=n4fFPbA1PnZfEszuenJvMLWkpPfJCVzPHYCGWZEgHH4=;
	b=GHXzrbbJNjsZao8JmK9djf/AmiaXhvma+Vd5rr9zuPyLW+lM+/1DT943t6SU3U8UnF8f
	 nlpNlSlOLqcIXlv1dHCYYx7AjnNbowFyz/xmTZ4uBImxQnfJdgq8ZS+nB+frCxT8OL/Xh
	 Kxramu7tMv/mAzSpm/nvh+c50vwllpE/sR5e4WFRxkVajKzUu1tZQXc/4DfTyEghgJitj
	 GtAzoBHVZWeHn3UJRaaP7hXIKpQpF3FRuBwHFzUPAu9aB2X0oLplfGeXMAUkpGk0s4+Z6
	 nSbVS2oM4xc3E/VE4Zf65uUPoh8ZCkRGeVvBBTXhgxVJf3hP5/m80jiVNvHF5TGX9Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ir0QfNaV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4CE2606A31D
	for <linux-xfs@vger.kernel.org>; Mon, 14 Dec 2026 04:54:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ir0QfNaV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D89AB1F00936;
	Mon, 14 Dec 2026 04:54:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797224042;
	bh=n4fFPbA1PnZfEszuenJvMLWkpPfJCVzPHYCGWZEgHH4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Ir0QfNaVrRPIjeAIG04WhGnH0QngJ3RNwMJ/LZbJqbH6XKtzKX6dr3E5pi0Ii2+nK
	 iS08s1XdRq5Zp4nDWX3E+aae4P9Z7YPYZw0BRDd4V/QNKkOtXB5yZL3QFbaED7PGQk
	 9JSypoaLIz0LhnwnpQroKKQ7MiCH3EkHNcXXfLF6E8ef4kaskbhO/xhOuGGMum0jtv
	 TKuWUgRKef7mdQrKi/lRCzZmAXRABD15KbkrOy02dvCMg4Uu0rvElwzJzx7Ijovy21
	 mM2Ov6rfkJUnZJS+XZcbKD1uEBQXLbaGqVZ+jJibmOnUQXvbWe3oiDN9SvoPHc4Uzm
	 mkEGfVOw826jg==
Message-ID: <aed6f199-d145-47e0-b85f-1c89b135cf35@kernel.org>
Date: Mon, 14 Dec 2026 13:54:00 +0900
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 3/3] xfs: define a new xfs_zone_gc_chunk_class
To: cem@kernel.org
Cc: hch@lst.de, hans.holmberg@wdc.com, linux-xfs@vger.kernel.org
References: <20261211132703.430929-1-cem@kernel.org>
 <20261211132703.430929-4-cem@kernel.org>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261211132703.430929-4-cem@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/11/26 22:25, cem@kernel.org wrote:
> From: Carlos Maiolino <cem@kernel.org>
> 
> Implement a new class to enable tracing of zoned allocator's GC chunks
> throughout their lifetime.
> 
> Also create the tracepoints derived from this class.
> 
> Signed-off-by: Carlos Maiolino <cmaiolino@redhat.com>

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

-- 
Damien Le Moal
Western Digital Research
