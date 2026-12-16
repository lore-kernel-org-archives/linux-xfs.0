Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454439;
	b=nIK7OhMlZrqiFiRoa19NfiIJ86nGaPEcvu1xnhmEiUjk0OteWTC5B3bF3qW4svzt/YXt
	 Wzz19DDNveQyeAqIvctw/TWC5JuVupkN2HfzS4DsU4zZIQUDhRrrRMYwLB/04k59XCMom
	 4HhRxjK/8bXVlREjEEn/s4NNYQaOhU2MKUbwR16SuYYro1JTFA4PbPK8zzdaX5pcrfoXR
	 HwKrBxPgzJfr2OM4L/B5aw5fWOS06HzY0G+Me0a2NNCN9VUT0QE1j93S0nGRjaVTgKrKT
	 aOyUNRfF5J9qR0NOtLOFZd3IE2zjF4GAHlUIMajzKiMGdYFX8Q+qjH2d/VaRkXAHBHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454439;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=rjwI3R7GnGueesgcnREmYrHe5vBdMCerISnpkrWcsSs=;
	b=I1s90FW9mEFhkuoGl6j+UresjN4TBbIrWy6WmgvzEXfiUo2Jb9VcsRtbIR8iGtl59whN
	 II8V9ufGUOLxwNc/9AoB0tv3VR61Lcdxva0e+wdyo9eIylppVh4BZ1/hqX0U8Oja7bgA5
	 C+3kpZ9NegQmnGBf8YB0OjXD5ahJPwYBSyyd0AqoDAFhhNGHpUj5nQl68NcvcDf0xUIxl
	 7ZScD4E3YG18N6YOmd79clA2yadg7e+buZVvE+GsCj1Tf7qxNry7tomjZFdChSaXgDqkl
	 ksgiQnOE0d1r+wR8/u7NBE7xu9eQy++r1bj+gKzyhmRdSD++txgJDDCm5icewd1zqWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kwNEO9kl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 424F5606A68A;
	Wed, 16 Dec 2026 20:53:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kwNEO9kl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3CEC1F01569;
	Wed, 16 Dec 2026 20:53:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454439;
	bh=rjwI3R7GnGueesgcnREmYrHe5vBdMCerISnpkrWcsSs=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=kwNEO9klgasYTqfGCwDA/SyOA2IQi60xTgWLRc4x5uFaZ+Ji1kEjQCcytpZQ85AMS
	 zWlqwYsilIuNkMz5ZEjOdbHTi+4jA54fI/Sf3AvS1jB9QLjpzfmSE+/2xAnLUROr17
	 Ka0qeUcGMeFZRf6KMwPkKHXNIiBwXL+5YBCED3ugx2GmP9d37TtEE4JaSYfDvE07u6
	 /6L7xA4Z6OSh0QraVCJ4iLxE6126OsEQcrNhtLxSDRN7TWUY+tE4+SXGwssyhs1mnz
	 3Q8lekZkLm8EpjIA+TRV+VelfXRbRbvA6vSyFnZPpNYTukpJczYKiyninzM3NQ15X8
	 rsKrOO2zgzTMA==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 0A553780043;
	Wed, 16 Dec 2026 15:53:58 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Wed, 16 Dec 2026 15:53:58 -0500
X-ME-Sender: <xms:Zfoia3jYgH3G_EI4e5PboQ-UILs-0YJEd8jJdJtkpJOimBFfLhDTAg>
    <xme:Zfoia-3OhqzKvRR9OrmZzqgCM9krpHE8FF9uXtp52lYb82khbwx5DggdnYdj_lAOz
    LXcG52dVsv0bKicc_GBxw_W4yI-pccrCKjuyNPHuDh4ABjf3b9Mp8I>
X-ME-Proxy-Cause: dmFkZTGUkLFnUfvBz42RaUZCLhC9yHSPxZRkTxNh8qwQkhOV3eKJx4owe3pL3GyFplwQjV
    TYkxyMEW61jwqroBjDRFCcnhoH2EDhsxmekKnQjleT9w47fcfMn6ZQsvITJhYTcGd9hWIh
    VH4r/ebpWfsMfhuoDZjNDkshNAftY0PAiKWarSx7Wlo30pj7ay2lf0MOiapbs881capcXP
    4XIsJqXCQSNH9Ou7X9m1pdoBA0wIfRPwiOALOwxDZRMO0wN63DTmZsIM1vSvihUGHf1OB1
    D5c6ezC3U5gCF3ihP+JKNZY5Ao6kl7LZIsVA9Ha1KtfbYNLRkEJWsUkNZvZDZX6mVl/IpX
    PqthlZHqnUpH6K7FCBMSLzIMVJhb3y/TxzfXVDoZGMTfSLcVVozsQ4jA+fTDRrnYbGeIDB
    qMAyV2AHlt9GZcLXsPTJCuIEB1KFYyubqonJmMvnvDkOQeGXV/GZGKCQyyyh8dxYf7iGXz
    /FY2PSQQiLxdKKlUyPwNEn/SAX9SkkHY/0gMiJ0SBwJsWBTSnjX/t2KKU2Y5Lns210iQot
    Ci3jnF1tvMUaCvAm4Ke4Pivl1qcNIXkr2OqOGS+/dQ4BumgwzpVGcRqKQPQqUt0p2XinBn
    klWWzuU5HsFL5VJm1ipVOLVKCRX56hjZBpVEPhwTCCBh5pim9v1PkavrW/JQ
X-ME-Proxy: <xmx:Zfoia32DJvp_KQGzJTkJlBlzuITiYeG52PMBtkdk55dM6XslF7AsQg>
    <xmx:Zfoia3ics2vk5PcOoRSZDUDGSFlTGPkK6WR8ukd5RonUO5BxheKsjw>
    <xmx:ZfoiazSnY63ZhjcRLk-SIBwgSbmdnekWaXOChklmGiYN_C4xJNdBqw>
    <xmx:Zfoia57d9bF-GPW3WsGT7mgpbLGBXewqsIs2PFUodxGOg4kS-kpszw>
    <xmx:Zvoia7wnRXnlnqKgk7otsLDH9AnkCw_ALKf9soFb1UTbsvs_OJgvcWSM>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id CBC79F6008F; Wed, 16 Dec 2026 15:53:57 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AnGefZkeHgAJ
Date: Wed, 16 Dec 2026 15:53:37 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Christoph Hellwig" <hch@lst.de>
Cc: "Carlos Maiolino" <cem@kernel.org>, linux-xfs@vger.kernel.org,
 "Darrick J. Wong" <djwong@kernel.org>, "Dave Chinner" <david@fromorbit.com>,
 linux-fsdevel@vger.kernel.org, "Jason Gunthorpe" <jgg@ziepe.ca>,
 "Mike Rapoport" <rppt@kernel.org>, "John Hubbard" <jhubbard@nvidia.com>,
 "David Hildenbrand" <david@kernel.org>, "Peter Xu" <peterx@redhat.com>,
 linux-mm@kvack.org, "Matthew Wilcox" <willy@infradead.org>,
 "Christian Brauner" <brauner@kernel.org>, "Jens Axboe" <axboe@kernel.dk>,
 "Ming Lei" <tom.leiming@gmail.com>, "Damien Le Moal" <dlemoal@kernel.org>,
 linux-block@vger.kernel.org, "Andrew Morton" <akpm@linux-foundation.org>
Message-Id: <1797447114.10.2.0@kernel.org>
In-Reply-To: <20261211065803.GA27134@lst.de>
References: <20261210190441.31702-1-mason@kernel.org>
 <20261210190441.31702-2-mason@kernel.org> <20261211065803.GA27134@lst.de>
Subject: Re: [PATCH 1/2] xfs: don't retry unaligned dio on every -EAGAIN
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, Dec 11, 2026, at 1:58 AM, Christoph Hellwig wrote:
> The XFS overloading of -EAGAIN is a bad enough and we need to fix it,
> but gup randomly returning -EGAIN and propagating it up looks like
> a real problem.  A killed task should not cause -EAGAIN and this probably
> create problems for tons of callers.
>
> Can we please revisit that design decision in the core gup code?

This got spread over a few threads (apologies). Here's where it all stands
now:

1) GUP returns -EINTR instead of -EAGAIN to a killed task.  v2 uses
   John's diff:
   https://lore.kernel.org/all/20261216185153.1391-1-mason@kernel.org/

2) iomap doesn't report that -EINTR to fserror.  Christian has already
   applied this one:
   https://lore.kernel.org/all/20261214091555.2643-1-mason@kernel.org/

3) loop, zloop and ublk stop returning BLK_STS_AGAIN.  Christoph wasn't
   sure about a check in the blk-mq fast path, so v2 fixes the drivers:
   https://lore.kernel.org/all/20261216185153.1409-1-mason@kernel.org/

4) XFS stops overloading -EAGAIN, with one patch for aligned writes and
   one for unaligned:
   https://lore.kernel.org/all/20261216185153.1450-1-mason@kernel.org/

On Monday I said that the -rc6 regression from my 3779fe1637ab didn't
need an XFS change, but that relied on the blk-mq check.  Patch 1 of the
XFS v2 now fixes aligned writes.

-chris
