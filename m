Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975350;
	b=FaXnxAPuOq2GE6RO36NYFPqwecV1xj7JIAQ0mzRGBdzpDTfQgRwZYi+raxh8r/wJ/yUm
	 3DHpzTaACvKgijFS8Tedz88sk2mlAQ5Txj9wGHTQnguw0R6z5gEc/lPJYR4mZGjfbbwOJ
	 f03hRocwId+iJJQeaxOqZJoA8nFyrOYcQqYHoryV8H5ReXpVJOTY7spZ6g3a6RX4z55Xv
	 GNXXmuQQVEi/McHi4f67kULZkZU6x0uYAW/+akuBMETtNUvePrEUIWwRySo/iCAVGD310
	 3LYnnLTxdV5Rj968r+FzHIzekLz8LeklywHi2PIiXYtbkJ1Hm4zLIvCyAPmTLUPfm8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975350;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GO7FP50x3FvzN9nBDgCTunhVedt1Ha/XeJjduM7zAZ4=;
	b=bJ2cEMSTj66i8M2NZnkiwEbZrK0w7worrAR0kst1EPK154pv1rDGdkRtRUA56D3+cIML
	 z80Kr5p4lTGNY26eKZkydJwtFY1/M0jcwVm/9LzyjmO+rbKH+ddbn/3oWrpyfXDSa00a6
	 63L1FwagF+k0movLCRUTLX0susuhe0XIXln8vwImHHPLwzKp1Ni8biLB5HueM3E5+QDTT
	 jHDdLSsljOQyxakqWicHJdoKLzpZnMYIb/Gi9bCfWn8DMq0cBeCFmSVKBWmkvqCJo4cD6
	 3e5mxatOGxtgXhZqstih+60EvEvz4SICSyYKwOWx64vDD+xKTGObqwZ8wtwc4DY30yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TXISlM3u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18472606A33B
	for <linux-xfs@vger.kernel.org>; Fri, 11 Dec 2026 07:49:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TXISlM3u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A57D31F00A12;
	Fri, 11 Dec 2026 07:49:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796975349;
	bh=GO7FP50x3FvzN9nBDgCTunhVedt1Ha/XeJjduM7zAZ4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TXISlM3uuzcWEWXtAxMV5C6T7YgLiGbsorqbqYz0hFTEgDbh7gfArIUIeuAMgzfdV
	 Ion/hZIZ9UQC3u9JefGl+0p41/qwIqmP01jKgdxKlFtNvgBhT/1ca2P6IpYGaAS4js
	 ceFTPXhFE3gLk2Fvgiwd/ZvclwT22SKCsVe5b0y1Se4gmPqpyBLFW4lzpf2AGa6FNC
	 kkKRMcvBbni3pxo2X8+qTnZXi5F1iKW3TCwhuKUy1vAi2UJ7VFw2UMVNUBZAip3r/J
	 4SSJPe1K/sHuJm6Fpw99zykN2zNkuaibT3JmISYT69di7CjlGXscuftyO0GM2qI73F
	 y8A8VMmiez8Gg==
Date: Fri, 11 Dec 2026 08:49:05 +0100
From: Carlos Maiolino <cem@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: linux-xfs@vger.kernel.org, hans.holmberg@wdc.com, dlemoal@kernel.org
Subject: Re: [PATCH V2 2/3] xfs: define a new xfs_zone_gc_chunk_class
Message-ID: <axuq8RDMXaM4Y7Du@cronus.toxiclabs.cc>
References: <20261209141256.327679-1-cem@kernel.org>
 <20261209141256.327679-3-cem@kernel.org>
 <20261210145611.GB6812@lst.de>
 <axrMzon7ERoPskpO@cronus.toxiclabs.cc>
 <20261211070132.GA27360@lst.de>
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
In-Reply-To: <20261211070132.GA27360@lst.de>

On Fri, Dec 11, 2026 at 08:01:32AM +0100, Christoph Hellwig wrote:
> On Thu, Dec 10, 2026 at 05:01:18PM +0100, Carlos Maiolino wrote:
> > So, well, if I understood you correctly, this is more or less of what I
> > want to achieve here with a new class.
> 
> Ok.
> 
> > Defining those 4 traces would add lot of code duplication that could be
> > fixed by a new class.
> 
> Maybe just all of them now?

Yes, fair enough, I'll add it and re-send. Thanks for the reviews.
