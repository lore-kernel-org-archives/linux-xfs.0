Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227990;
	b=Gmq9la/gpInBhheFrhGraVmy63lX6SDNJ7sZ9lfiZKo6A0bkc1+vmuWsbIjom0BsHlb8
	 2n/PUAR61VmyfJN5KRHLT1rzbe3SGFUyynaF2TwuRpcR/94KH5Pz6bBk62QG+mHWbHF93
	 2hyWnfIV4lyDmXVcXh/rkXFNH6nSzAR8pXtupQ9ERKD7Uu+rG4VeFaHng0j6bt+7KcOiM
	 TclLAJH1vJe5wRJV1sqV8M356sXBmcU7ccc+CEr/DwTFFFH8jBwMnuHlIwm5CgfVJRIOL
	 6bG+CiCwsDfkfhtgAEdVzSvSJZMNYd/yRyzctsuxa8Or25wWHZ7Pu8IsiHYlZp0N3qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227990;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=TvvMvgyacj90blzl0KOOvcJemX4HdUrzO1gnl1wrf1Q=;
	b=Ok/6DosD+IOXxjc1D9VxzWYK74QxTGX4cLGSqv0MTDZbHw+opefCQ0XNTnoZix5g6Fx4
	 cvNpfZU2HrezCEBQd4bS9y5JNKQ1qR6rEK2PQ7IHHPJeSDvU/BMWGNwPVjly+syGON8iu
	 8i5msqKm1lqrPHy8RSIGCEZaF0SEoSi8e9VOjvQZR8JY9Y/CdIjLZan48WpYLJwz3vDnG
	 nOznRVHr91A1fI8cbuPnoesOOpnobTC9zwCHeM0hhD4F+tN+4XovUROl1uE4RC32659Rj
	 O1GIa55go1NDF8oojJddwqCtTN5zEL5OwOzJR3lrYLWascfpr5XKzsHjCAsHgrrCO2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=none smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=5CKMDeN7;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E46EC606A329;
	Wed,  2 Dec 2026 16:13:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E46EC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=5CKMDeN7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=TvvMvgyacj90blzl0KOOvcJemX4HdUrzO1gnl1wrf1Q=; b=5CKMDeN74WwiIdlR0gultOW/K+
	IMDbZkc9vpk/Tz0VZ44TEJtnHnc479OqeiymfDD+hHp//SC9n7W39nzAa1w74cvDrKpGMwvwMK5Ln
	+PoyF1KBhGJavgOq0xBNERzIoUZTbSctOJIoH9c3Dtzqa1opl2/6lhBAkG4qWiDvthIeoasXG5iWu
	96cyJsFPqGblPegdpJpYbSUC2+gkga7mowOo1pg04i/fHwtOt0GPWe6ntVNJOT30qmVU+E9zPKjtb
	6tK1A1mcHauBlgwgcOuBdp17taym3iNRTxLg4L3gaSdhnlKQt+R6RWtweg8Of/4ByUivCzpLbrjut
	IlQZO8/w==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmxA-0000000C7Au-0HGl;
	Wed, 02 Dec 2026 16:13:08 +0000
Date: Wed, 2 Dec 2026 08:13:08 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Stian Halseth <stian@itx.no>
Cc: Christoph Hellwig <hch@infradead.org>, Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org, "Darrick J . Wong" <djwong@kernel.org>,
	sparclinux@vger.kernel.org, Jan Engelhardt <jengelh@inai.de>,
	Dave Chinner <dgc@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH v3] xfs: fix unaligned access to rmapbt high keys in scrub
Message-ID: <axBDlPFDGUv3_idv@infradead.org>
References: <20261111103047.604541-1-stian@itx.no>
 <avSHkadYwEjnKF87@infradead.org>
 <637ac952837ebabd9fdd1c28bbff09cc5ebb83cb.camel@itx.no>
 <aw_Ist5fucVFQeje@infradead.org>
 <e3cee0f380b0c102aa41d2bc78c3435c7ae14a13.camel@itx.no>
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
In-Reply-To: <e3cee0f380b0c102aa41d2bc78c3435c7ae14a13.camel@itx.no>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Wed, Dec 02, 2026 at 12:29:24PM +0100, Stian Halseth wrote:
> I have now tested it on a SPARC T4-1. As I expected, a plain __packed
> fixed the trap, but introduced some overhead. About 17% slower when
> writing a file with 20000 extents.
> 
> Since every btree key on disk is at least 4-byte aligned, I also tried
> __packed __aligned(4). With this, the performance is within noise of v3.
> 
> Numbers from a 2 GB image with a 3-level rmapbt, mean of 3 runs:
> 
>                       stock    v3       packed   packed+aligned(4)
>   20000-extent file   3.16 s   3.15 s   3.71 s   3.17 s
>   200x scrub rmapbt   85.6 s   52.1 s   52.3 s   51.4 s
>   unaligned traps     23.7M    0        0        0
> 
> I suggest a v4 with the packed+aligned(4) variant instead of the scrub
> change. Do you agree?

Yes, that sounds great.  Thanks a lot for testing!

