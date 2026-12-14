Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797223886;
	b=P1T/QXgJDADygQSGjvlEQ7AYvmjnCC86ucPvoQxHw3MxDDgtBXh6tRaUur2sDzgnKchq
	 kWy0uwHkGVJCavqK6Fz68snq+36o8od2cfdQmskIQaQEYLiliGlAnwqV/Aiw1h4bQ1QV2
	 sDIyD2sHPKAGO96lz7bcxeKIxxuVxDaUT3Yhv3naRL0xOIe3ALvJAR9Qai1eY6CP3PfYN
	 Xsjn0MI2x0Ifb+wgM0R89HB0ePwv4KXq0DokUpZpAYqj1x9fH/muwaITqYuGoHfZisJh1
	 zUmb/bVKhfpD0aA2KIYYCWLjJnIxE04I++4t8Rl1A/U3Hvo3rMH5dMVqX8QAfe1FE/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797223886;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=WccyEfFe9l8ls8e1naoqieiX71JjdjTMRkDcMHNW1gk=;
	b=uxx8nXqtau1HwLzwTyII0gwBblDAbTvz07S0BYs7O5QicA/TranKfWgcyLhUPtBXIeev
	 tNXkMz3pLY6BRyC0c+7/xUbv68Vjq9utn+OHCseESsswCSUcEU5QXSgptRSXCuwccCEch
	 Rc/D4pxZ1C1yogB7v+4HKCkO9GgWdzxEDFQK4hfZ8VS2dq6kEpx1xI7ceIYBDjkGdTHlw
	 1mGPN38mqRNT1joj3s2MusW8GP49wXLRAM45AF+ANmE8c1k5qSztuRJvG7gx0c15q0TEK
	 25O6uxnkCDwVJ5QW02WUOCrsQGw+G7AAWdqxJh0ysq9z+HSMfKX+lziPYgJYinp/FaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aEyA2wgq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07B8F606A327
	for <linux-xfs@vger.kernel.org>; Mon, 14 Dec 2026 04:51:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aEyA2wgq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E95E31F00936;
	Mon, 14 Dec 2026 04:51:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797223885;
	bh=WccyEfFe9l8ls8e1naoqieiX71JjdjTMRkDcMHNW1gk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=aEyA2wgq/FaqkrZMuOfe3f9XQKFnbrVpKaqTQySUmnh43lNRpdD1sSOd5TaRxZj/h
	 5Q22sBLWv4JDI4LA3qPhymDzi22w64P/LbIG76EUH1NYClMmI7o2evccz1qgEPZcQd
	 zfNmjsUcO3dm/2bYWBs6/Rv6+DQaI58gPpJdTolHHczqeUPjU3njN8pZta1u74BjvR
	 7wtSjGp9DmjXWczeuGTqHtWrqYT0y8NKgoz+yDEsOAj+W+3eQ4ZL733pn+ze1CW7lg
	 7XMwxkFq1EYTQln1IJbfkbMF4nsARCKVGOHecgYyWGRq5xK88b7YKe++d3FAqO8f7B
	 /7cXgkkUe1+NA==
Message-ID: <33d4f587-b770-4827-9e16-8c862829eb55@kernel.org>
Date: Mon, 14 Dec 2026 13:51:23 +0900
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
Subject: Re: [PATCH v3 2/3] xfs: constify xfs_refcount_extent_class record
 argument
To: cem@kernel.org
Cc: hch@lst.de, hans.holmberg@wdc.com, linux-xfs@vger.kernel.org
References: <20261211132703.430929-1-cem@kernel.org>
 <20261211132703.430929-3-cem@kernel.org>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261211132703.430929-3-cem@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/11/26 22:25, cem@kernel.org wrote:
> From: Carlos Maiolino <cem@kernel.org>
> 
> The tracepoint won't change it and in places where we also have a const
> record pointer we'd need to cast it down to a writable pointer which
> gets ugly.
> Change the pointer to a const so we don't need to cast the parameter
> being passed to the tracepoint.
> 
> Signed-off-by: Carlos Maiolino <cmaiolino@redhat.com>
> Reviewed-by: Christoph Hellwig <hch@lst.de>

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

-- 
Damien Le Moal
Western Digital Research
