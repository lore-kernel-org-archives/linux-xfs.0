Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917851;
	b=iiec6sn4cCN04TXW/QIxBPzTpgAoIVbGznatg6J2VJ9MRfQ0p40ok5Jshivk84A5FQTp
	 bB49L34rmQUzl8S+WBeYdE4ChfnFqBjeWT53I4+pEe85NhLD5rygvzbNVfx5mnxkJ5FYn
	 i902Mdgz3BhxUah6bXEHDyTwxFs1nY01QT3uGM87iGJjTSD6433BJwxUESeu0Je7tlu67
	 S/GGb2SuRjL+2IVfasn4pfydz+cdS+DdMbODgWpe3l1P0PEmtWvg2SoLL0KkuPnVUahEE
	 HUd5DMyUL5QIhitS5h2/z4qJkLSYl4RumgcKGOLIUMThkVGAcXFkSkaFQBB9bN9iKbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917851;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zbkY0Xt9JRj9yBPKgETamXwfYURPs7U65jQQg8hh+vw=;
	b=n0Dh9yhoZQg4YQZQk2rXRDryBWgeOQ5kVvfSDM7X87gVN0gijVUiAIEjFcAvgy/USUEL
	 pQbn+MKm4PsDueI+QSXHtUdE01pxgsI8aiTwlJuMsasgvPtKeReD6F16OU97QC2gPNQjH
	 kxuepivD82Em4/ePIdm4sgzDKCNlCa/V0ncX/SrpDvqw00wGEb43IGN5OcWrl2wnhcsh3
	 /ZGr6b0uf3ZHugIES+JbOuZjqTFkHtxBG5eOjVQUgUdy89UVXBfj425J7Degvvc2TT4W0
	 cRx/hKykui5qO1k2eqR3Q1lxuoE1ShT/4OVLee5jgqjvQt/jMon55rxitS+Um8zmwNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kmzeU7WS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 338EE606A31A
	for <linux-xfs@vger.kernel.org>; Thu, 10 Dec 2026 15:50:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kmzeU7WS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BACF1F0092B;
	Thu, 10 Dec 2026 15:50:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796917851;
	bh=zbkY0Xt9JRj9yBPKgETamXwfYURPs7U65jQQg8hh+vw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kmzeU7WS7s2H+VuJRl6nhoBgYG9uiypnvmXbIq7uY01lpAXxzHyeZmKe23nNETbPn
	 wYLz/adoXhuVyJq1NSGrHbEgqVVzAPhtXWW6clTMmg3SsoQG2liZH90aqGT47/4gai
	 nWrtfQW4A2Ne+TO2aIro6cTZ+5bWMtvt6oy5ydC9Xqgh4xnLDcsmnk0dDgp200vGzo
	 nek1c9LJelWjWSxkzuaMMWJH/r3Y6ooaT7e53L2qRyUMjuOko016HHPFpC6ZWrCdVc
	 zwl41Y+bOnjX+OrFD3ZxJZaZOoGDD8sF51P0JjADa0qYeu/xF5bq2qPOnf41XUSsbd
	 2iZ6QMPYP0qqQ==
Date: Thu, 10 Dec 2026 16:50:46 +0100
From: Carlos Maiolino <cem@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: linux-xfs@vger.kernel.org
Subject: Re: [PATCH 3/3] xfs: constify xfs_refcount_extent_class record
 argument
Message-ID: <axrKVmJv6UXYfy57@cronus.toxiclabs.cc>
References: <20261209141256.327679-1-cem@kernel.org>
 <20261209141256.327679-4-cem@kernel.org>
 <20261210145752.GC6812@lst.de>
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
In-Reply-To: <20261210145752.GC6812@lst.de>

On Thu, Dec 10, 2026 at 03:57:52PM +0100, Christoph Hellwig wrote:
> On Wed, Dec 09, 2026 at 03:09:00PM +0100, cem@kernel.org wrote:
> > From: Carlos Maiolino <cem@kernel.org>
> > 
> > The tracepoint won't change it and in places where we also have a const
> > record pointer we'd need to cast it down to a writable pointer which
> > gets ugly.
> > Change the pointer to a const so we don't need to cast the parameter
> > being passed to the tracepoint.
> > 
> > Signed-off-by: Carlos Maiolino <cmaiolino@redhat.com>
> > ---
> > Note this has little use right now, it's just sitting my queue of prep
> > patches related to other work which I think Christoph thought might be
> > useful to send now together with the other tracepoint changes.
> 
> Looks good:
> 
> Reviewed-by: Christoph Hellwig <hch@lst.de>
> 
> In general it might make sense to look over the trace evens to see which
> pointer arguments we can constify.  Tracepoints should never change
> state, so const is the right thing conceptually everywhere.   In a few
> case we might be calling helpers that require non-const arguments,
> so we can't do that, though.

Sounds good, that's a 'quick' change, I'll work on it on the next few
days.

