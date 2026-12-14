Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280880;
	b=43G3R8Yf21+d4t4NeIvg43VKPg1tQw1sdzC+gTV4tHzHCBMTaTTg7Lnpmsns6zcM2XNc
	 ek/CQgUUS8PwTGR9ApEOFg2VsI5JTqllSjsNha1+abue6lvIBJXZHFsPNzMzqmBSRWTuh
	 P7NLjgdVpbwzAhw91RJDIxXSlhoMTI1Zn+YylPt9W9QmYDPF06SzPxoxe3MgQDDAisjS8
	 36bYJksMthpZcJyMPqHtTYBpJpWS1OQmZjumzLxz0HA6htNJeeLvMmB3hTtKIoLFAp8Im
	 0Usr5Vp0eIGOHUcSIyB3YHtsOAxqwUewlPoPcuFEIZGhxfjCRGLMzLVs/z2xWDm8G1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280880;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QRcg3AvjzZ/wAw4Qazc7ChKC4zzJUOBr3tdlK1ijAZU=;
	b=fQfjfLyiWPZ//WVatUVIzFbC8EWwsDKFBu/GgvDdp4V7hqdOYms35RFFP1NfupR2VvSI
	 sAPMZmI2icqGsPV9W5wRr29SnIJAR3yRfmn8u7b5q9hhh0qj7feSZgbLrZ0I+vjUPrPg7
	 DB8oTGEk3Jmj9ufK9gWFN30l2k08zsX8oPmLQosQPiegG9kU/xZKXFYFZWcsu6CW3BecG
	 PNhoZ0Pazc9O4GuqrO8FOl6iY0CJKV8p9IlR2fLnBRj6mAC4U7JBSe3vuI2Zkdw8tOuY7
	 GoIVnhM6vgT+ZbC8cQYObsyeBEpEDxQ4Gos8BA6mXDUv0idO84LoDRHPwSnc2kLF0Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LMxJrypP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09E09606A31D;
	Mon, 14 Dec 2026 20:41:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LMxJrypP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F5071F00936;
	Mon, 14 Dec 2026 20:41:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280879;
	bh=QRcg3AvjzZ/wAw4Qazc7ChKC4zzJUOBr3tdlK1ijAZU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LMxJrypPPtvSBy+mAKFhNklNfI1ByZqREUEg8QhwWcNRXaopwZysAJfJwBdbHjYo3
	 SntnLdHRbW61iLlY5LyWE2zgY9NR+A93Y9Pk24VJdCXIEVpWaZo4I8cecxKid1oZUa
	 iAqDpx4H/mYUuEwwu7QcEfBtHw5TGEZsvBRquleTUMznv5lCf4KTptIt03c+4A2sQz
	 HHhqfN9T0/gpQe21HV5Nuo/baurQO76FvJduh3KE/1F5vWGCH2t0Vamr6KsvgPvOrk
	 +xdzJQzRJkGSV/+TL/fHr5SLdrs6Qaij5psNw1YXOuQ/2S8FbzEEtWxhJ+5HyJy8Om
	 UyJNH7hURMgVA==
Date: Tue, 15 Dec 2026 07:41:09 +1100
From: Dave Chinner <dgc@kernel.org>
To: Christian Brauner <brauner@kernel.org>
Cc: hch@lst.de, djwong@kernel.org, cem@kernel.org, jack@suse.cz,
	hans.holmberg@wdc.com, Kanchan Joshi <joshi.k@samsung.com>,
	linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	anuj20.g@samsung.com, gost.dev@samsung.com
Subject: Re: [PATCH v8 0/9] write streams and xfs support
Message-ID: <ayBUZVZY3_BdfMtd@dread>
References: <20261125083313.106334-1-joshi.k@samsung.com>
 <20261211-werten-distribuieren-sagte-71f8def036c1@brauner>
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
In-Reply-To: <20261211-werten-distribuieren-sagte-71f8def036c1@brauner>

On Fri, Dec 11, 2026 at 05:29:01PM +0100, Christian Brauner wrote:
> On Wed, 25 Nov 2026 14:03:04 +0530, Kanchan Joshi wrote:
> > This series introduces a generic interface [2,3] for write stream management on
> > files.
> > It enables spatial isolation (at sw and hw level) and concurrency improvments [1]
> > in xfs by
> > (a) steering each write stream to its own set of allocation groups (patch #6)
> >     and realtime groups (patch #7).
> > (b) connecting xfs write streams to block write streams (FDP capable NVMe).
> > 
> > [...]
> 
> I've taken this now but I looked through it and the xfs bits are missing Acks?
> Christoph?

I haven't acked the XFS parts because the author has not been
responsive to requests to change the XFS allocator alogirhtms that
he is hard coding into the write streams interface. I have use cases
where being able to direct the write stream to specific XFS
locations are required and the hard coded allocation policy would be
harmful.

Hence both the userspace API for write stream vs allocator hints and
hte XFS allocator policy/algorithm for hints do not actually have
agreement or consensus for being generically useful.

I also note that someone recently posted a whole 'XFs allocator
policy via write stream control with BPF code' interface for XFS,
which largely smashes over the top the hard coded XFS
allocator/write hint stuff in this patch, as well as adds a bunch of
new XFS specific ioctls to manage.

Hence I'd say none of the XFS side of this series is settled code -
there are competing implementations, no consensus on allocator
alogirhtms, multiple user APIs, etc - and so I'm not sure any of
this should be merged at this point...

-Dave.
-- 
Dave Chinner
dgc@kernel.org
