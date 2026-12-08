Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720626;
	b=BbaB6oRAtT0sImyBb4Uw+ADSo47DPxCazJ98ju052BgBMST4QsolU0+xeQQxJQLUcvwc
	 ay9yw5srwNrSRFskXoRSJ+WOOWkqeKJLGWU7NuisX7pUqfrx/A0pxBb64XveSa4pktc4m
	 BzuOTSmX+VrKIjXLO9IIl8fYnFcg1t0IwOMaSGlWxtL513elw7GVIOpwMGyCZ0mWKPNtG
	 bhjsbbjK1OgxSobLcNqc74etJvKNv8HOUaRlW2Kg+Pw7+uJhyNdhZa5P5HGEEuhmQiSxy
	 T9nLj4KT62xzg5twXv2vFIvMLAGl97uz+ib4hJEJCU7WVOhCaRLFZ7GWh/oB39B5LyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720626;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=r/BVmYTfFfdcC+ixygDByVTk23HaMnhyo/GkK6cIcLg=;
	b=4jK/dL0FyzF4VhcVVVvT6/hxte6wdBU7if4qyZTlpns5/V8t9AXh4K8sKm99UUz+Cmql
	 L3hKYcZVNDgWKLv10f+zbiJB4Eu1wDYlJjJuEUpa62BTjQFaO/g6dwy3kU+exCGd73UmC
	 jwFnaczjA+b9IXAdq9RMQiIq+o95NooPxf8J+/o2QJbjK2o25yV3ZIqOzN0s59oHGFU7J
	 s7kmKiRuVRScMilc+TPl4PCN6BSuBdJOh7uSsZTgbDdmwyjM8upnko05Y1zz56UXoeP2Y
	 dp00IeIn6GLwjsz8/Y3ulB7h+bYSsvmwD8TreydEky6TBMLaWF+owoNzUEdqJI5Y4Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KRSOwT1D;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59B04606A31D
	for <linux-xfs@vger.kernel.org>; Tue,  8 Dec 2026 09:03:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59B04606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KRSOwT1D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=r/BVmYTfFfdcC+ixygDByVTk23HaMnhyo/GkK6cIcLg=; b=KRSOwT1DY6z5y6iPB3Sl+7tTEb
	H1ow+y94+Ijbb21g41Bj5QecfDhr6qjMpm11Eb1amanCxa2lxbSAOqLzq29b4ZTYtAnJI1TdLkrmt
	i2M8V0QayQkH4yjP5hvmjGhpIeceex1LxBmaaMFOdxV+EgVjSiV7B5Vh1TgOEGSrCJE75AmI9l/24
	RqxG3AyE125yaGu9AFLdbbgdjv2XTdrEEjoCrYYsxEAfE2xyf3yilrZUt9DyiUek4Ajg4phqM6vx2
	dCW1oM5DyyKTaOPcXor/Rxt0AFmyvdm90/7xw+E3ezQWFkBLg7XeIQ9M4lSwClS1lCrHy1EnkUqgp
	qkX9PcEA==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xar6v-00000008Zex-3mZ1;
	Tue, 08 Dec 2026 09:03:45 +0000
Date: Tue, 8 Dec 2026 01:03:45 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Anthony Iliopoulos <ailiop@suse.com>
Cc: Andrey Albershteyn <aalbersh@kernel.org>, linux-xfs@vger.kernel.org
Subject: Re: [PATCH] mkfs: skip existing filesystem check when doing dry run
Message-ID: <axfH8YqccOBeX8PU@infradead.org>
References: <20261204135516.20289-2-ailiop@suse.com>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204135516.20289-2-ailiop@suse.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Fri, Dec 04, 2026 at 02:55:16PM +0100, Anthony Iliopoulos wrote:
> When performing a dry run no data is written to the target device, but
> if a filesystem already exists, the operation is refused and requires
> forcing.
> 
> Fix this by skipping validation altogether when running with dry run
> enabled (-N option), so that the default params can be printed without
> requiring explicit forcing (which also gives the false impression that
> the operation is dangerous and data could be written on the device).

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

