Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816725;
	b=cTthS/NMzfQST6s992ZoqDo3YOAL4bG7yGWqQA0XHgBsShvX9zZGtuBY0tO185yj5hKm
	 zPkQheOmAAeId+aK0ZvBL4kXAPlwdieuqCvGT5IuLeMuF4+p9ulT1/PzFo9w6qxXhB+j1
	 ReSNArATxU0G/JHGFMgNCpp3TEUAy1Ig1bBlfEkMzlakUf/JvpsAyttX7JQQ7ZO9C3ETd
	 ISRKBLyJmSOS1GPasgAXzW/ULUDMZrAphY0ZcxZuesJ1uOHWYTwHc8AcZ1RUSIFXJVS5L
	 SWp4Vx8p398TQ2cgPgwBAoNy/bZKD7QPqmuERW7dwrRp0V9fPOrHlwfk+bnMlBVLiwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816725;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Wy6glKFuvEdAHs1nr3GC4Gh97y6OCwBSrgsWU6uNg/M=;
	b=tWb/9KQrmgks3ie9pyAnQ8vom4MmJ3DOil6Cc4ANzDg0XrJ7XKsU+PedBLYPLVuG8ac9
	 ZaSDFbU/oDNk1U4p6jpIEhFpbcdblGfMlD2Aa96IANBgyW12q4AYjFrEsgiTbar5fzItx
	 Elgz86xs1JAuKRW1uD/oCNgXSeDdrTN6+imN1iMhWrxPI4K/NWdo+a6z4pQdbCmS/PZKb
	 JRdixqrWPnIClLxwadC3UFvrTtno2M8VVHYWjT8MOp+Iz/P23ywvPwJBHID7OJP5PiDm1
	 0aQXODh+p9fbTWMrFiswgCc7MvtA3Y9y5v+Dey4/oLEbCxxhM21t0+KkmAJ1P8vpohA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QSod2Hht;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8FFB606A681
	for <linux-xfs@vger.kernel.org>; Wed,  9 Dec 2026 11:45:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QSod2Hht
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42F0A1F0092B;
	Wed,  9 Dec 2026 11:45:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816725;
	bh=Wy6glKFuvEdAHs1nr3GC4Gh97y6OCwBSrgsWU6uNg/M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QSod2Hhtdr27u6p3lCyRvrw9JxKOzNCfqeFxyU+jkPuMuG7t1nmI9w0vLiNkwgcM6
	 FmFY32IRsXy2LT/oVRIlYn8eCnO9O0H2zMiYox7/zCPU8oUa1DlFcUNNDYeEyE+lSx
	 nEpHGYy7w/qqRxZNDKN9I7dop3hXma8qD00DIiGqo0ElW2nWZoHxrE2iVg2iz7CKAj
	 re8pXG40bThNZYqdNy9ufBIlIRACVtLRLX8ez2rPH9sscqg4mf43wxDi4+aPbXjFSf
	 L4FTv+ZMA6vq/+xRZnICdA8tiCiZLSW+fOMPRUzfcWYXhzx2wz32tNlgzNycJNj/9+
	 SG5EVYiUIs22w==
Date: Wed, 9 Dec 2026 12:45:21 +0100
From: Carlos Maiolino <cem@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: linux-xfs@vger.kernel.org
Subject: Re: [PATCH v2] xfs: define a new xfs_zone_gc_chunk_class
Message-ID: <axk_UQ8zw3yj-odx@cronus.toxiclabs.cc>
References: <20261208143409.264119-1-cem@kernel.org>
 <20261209072823.GA25190@lst.de>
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
In-Reply-To: <20261209072823.GA25190@lst.de>

On Wed, Dec 09, 2026 at 08:28:23AM +0100, Christoph Hellwig wrote:
> On Tue, Dec 08, 2026 at 03:33:42PM +0100, cem@kernel.org wrote:
> > From: Carlos Maiolino <cem@kernel.org>
> > 
> > With this class we can create tracepoints to trace different periods in
> > the lifetime of xfs_gc_bio chunks during garbage collection processing.
> > 
> > Start by adding a chunk_start event triggered right before
> > submitting a chunk for reading.
> 
> Why does it need a class vs just a single trace point?
> 

This is some prep. work for reflink support in the zoned allocator.

I didn't find any already existing class that would give me the
information I need to trace down the life time of each chunk from being
read to being written, and also I need something I could later trace if
the chunk is shared or not.

I did miss to send a few other patches together with this one. Let me
rework it and I'll resend so we continue the talk on the next
submission?
