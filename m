Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115529;
	b=rV1EQVrngifjEq85sFUAfWekZZQecFYgDJg94e+07IpxIpnw6hWThdJpgZHS1oF3go7f
	 Yw4qH/dZoBHtr2ZH7sI0Ei3ZWGsS9KDierhqJwAo03HfHNp0RBOOeT2BtBIpGF2UW+GoX
	 4lcsCIDnuNRGeVjCE4SMhWXuQ86nw/REcG63Jc8+3po4G60QjTW1Als8II552A9nQulyJ
	 1d1VhBl08DLeSA7vlEmzQ6/OMfqElOPDLRq/orV/i+E2ETBZ+SKPcQj0Bqvh9A8HLTUqC
	 5LOBWOZXesf1YX0lDTZ8lkxVFh8rIP2OpzufBSEqD6EkfTzf0leTX/09DntqW8DwsVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115529;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=y/TdksymQo3CZNjfjWsHWsW9/hUb03kWQ5JrQOqphlc=;
	b=SU6IKnEmta2LULY4aprIBKoaY+8vabWYakkTOHmn1CwozxtKtwBrfCI1pQq1MCD2flTe
	 9K4RovSfavEmVnco7ROxEJtGVXBfd0ecs5DES6bSBRsnZqTbMOuJFHZnNB+TI7c4A5xYl
	 d6MENUiD3YPvMatcKlUi4JGMquhxTSLGcVR4R147mJ2UaudXUOX3GlzKaDQi4N3DnEp8/
	 WVowrYhHPihZhZKZcUPIXatroARyWBeqmBTHTwG/BZljqO68DRp64wtBxbxeqeeWM7CuK
	 8l9h6sFRVtz40GIRjW1zEC6kAvo1zJY3fY8H9SeQ2DIOHwFLhmFqMq+ePsUTRfbYa6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=none smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z2puNonB;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D93606A320;
	Tue,  1 Dec 2026 08:58:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4D93606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z2puNonB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=y/TdksymQo3CZNjfjWsHWsW9/hUb03kWQ5JrQOqphlc=; b=z2puNonBnUQx/Ur4+B0M3JgEol
	0Os2H4oppAFn4GlkQTlKd+/0SjAWAoSRHbHUPNvkaNv6mxXqXmgCvt+DOXMQNw+AXTcFtJoqHIGh5
	O2x5k6cbyqlp3dYJHofBXr+/KXiQ6fEUdZ355mfaNlXhiEOx1S+ZNfyfQ4bAzoX2T3Os7xAdvTPFz
	1knAxkGUf/0/A/M4n2Bm1Xo/UP0+RhuaQbZkhw998gkX/m/fringeWft7AncL3sqQl0JlwJsc1kTs
	w4beNg8fNnAg8zWg8x+/IaETFavTi4ypMpL8ktwcD1e+PQkyKM8ZOVjThurwMyWpVGtGXN5gjAyVg
	zdOds8Xw==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJhI-000000077d6-08Bh;
	Tue, 01 Dec 2026 08:58:48 +0000
Date: Tue, 1 Dec 2026 00:58:47 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Zheng Shuhao <viennaoffh@gmail.com>
Cc: linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org,
	Carlos Maiolino <cem@kernel.org>,
	"Darrick J. Wong" <djwong@kernel.org>, Kees Cook <kees@kernel.org>,
	syzbot+e7f24354da9f7915bc54@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] xfs: fix slab-use-after-free in xrep_newbt_free()
Message-ID: <aw6MR-oAfzOE5HTg@infradead.org>
References: <179594961807.35052.14164978078383342786@gmail.com>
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
In-Reply-To: <179594961807.35052.14164978078383342786@gmail.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Sun, Nov 29, 2026 at 06:53:38PM +0800, Zheng Shuhao wrote:
>  	list_for_each_entry_safe(resv, n, &xnr->resv_list, list) {
> -		xfs_alloc_commit_autoreap(sc->tp, &resv->autoreap);
> +		if (!xfs_is_shutdown(sc->mp))
> +			xfs_alloc_commit_autoreap(sc->tp, &resv->autoreap);

I don't think this is the correct check, and the commit log does not
describe the situation correctly.

A shutdown does not free deferred items.  A failing
xfs_defer_finish_noroll just happens to call xfs_defer_cancel_list
AND shuts down the file systems.  So the condition here is not
"is the file system shut down" but: did a defer_finish fail for this
chain, and the logic needs to represent that.

