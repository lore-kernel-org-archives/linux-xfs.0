Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258741;
	b=htM2rD9m+r6SbdedjCk/2dytkB0f4sludlxpmvnG4jBZs7nXJ6OmoohoeVTJVJR7riqb
	 mAASsmuCSbcKXevX6V8/aZOQryWK0HKmdPYjIi+OuIqYKl5B8f6XOcTLiGfuW1sH4VrxM
	 Crhf3tFmcWF4nLiN2l0g+ACZQJYJ6WQkX8ETS6vSBs18QHW95easXGqW3dxoI0CXcJop1
	 f6SwXAQZ69TjT2YnRa+pyaQB2wby1IIz9liPdDO7JxQDlqJ8DAxM+BifWaEbPxCl5EKag
	 duIErPQvgeF3I0f8aRqm6JGP5/C9XQpffJwXkg0g9VPLM4rGcUcMBHwTJQPlJ6Zt2Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258741;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=EjsYw814ZEFzzZ8FSRFEUr2t5Nijs3aD905a3ao/bp8=;
	b=jixk/V7D4NhvXGRJIqCnK1350jpE5PyQO+jUftRteBO5tJW0cXy8REW9/hh33ITFLjF6
	 t15b7VV6KWoLBdbAm+kMGQkULo06ZJMWeD2ZOJ9QyjZXw+uJ1yruOiw4G9ENBEcgQfBH8
	 cm5Poq3HAQM7l9e7GiW+h9nrMRzlaA/MA3jlS1fpPNh+7h3IQ8g2lXIKSN6MmnYPGt3LI
	 brRhvJ9O6X+tyRkO8d5LGGJkorIneCJxGLqwb9LTXNqZKuLiJiLOlpD9wjEg778i7yIHN
	 WxPI1Dd2LanywAbPcaBmqY9wNfoNWlooYXZgq3mieHPFF+nX+hZl21jStJtGUBBxiSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RkWKqnqC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C400B606A31D;
	Mon, 14 Dec 2026 14:32:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RkWKqnqC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A22E1F00936;
	Mon, 14 Dec 2026 14:32:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258741;
	bh=EjsYw814ZEFzzZ8FSRFEUr2t5Nijs3aD905a3ao/bp8=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=RkWKqnqCCUCPqbThUQtWDiPyOqNpUqS/MVMMOHBg6ZcDUzal2LVRBGJ0fQgqgYjqh
	 fN2YHnZQsSYEA3YOExprqBoelbRFpRwZ3un+pllJFK0rKWPSAqgvN0OdvRLpel26Ix
	 YXxNsyi69+cHB91xzEMoOkAhG63Z2CNPogXY/ahVj/49jnm++oGsjScM9S/5ib17Uy
	 fHRHCFaxitC3Ygr6++y+t19cln3XfOqsBU2FkYFlIog2XcciEmF9PFpKaIU5/X0b+Q
	 X+DP/Z+ki7E2u0h6VbLVD73elYXJSbtff0XFCgM/HQ2FyA4lYQOR/8c/tqtmUU7kYj
	 n2ofXnwENck6w==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 9F0C0780043;
	Mon, 14 Dec 2026 09:32:20 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 14 Dec 2026 09:32:20 -0500
X-ME-Sender: <xms:9P0fazCf8oC6HMowl_PZ7xl-zX2qZiZHbgFet2GBckdC-ENFsVANoA>
    <xme:9P0fa0W7IR7z4msEcTzNjRKiYoPI0N2wayMw30E9H052axUk_YNyL7kRebB2p4Kqo
    VC68EGfmNEf0_5qt0droDCo0Ib9OgOzWxCKLV3Cce8Fqf_OeMADOQMyXw>
X-ME-Proxy-Cause: dmFkZTGr48qwaKQ5m/icIHgmZo82UkzBFNYTmplzjRb5A92GZB7BXi7hp+hoL8TlZRQSls
    MqysUJtxfcuP9vjxepKoIMVvzk49+0QwfqdBU+gJNPJmq/jdQrI6cw+8sjdMdwn/vPYuAP
    +LI4t+kFBme4J7MbrWxNKD69FH/C9y+BMvW8396rrHak0k9TF4P3UaDe3wSsTZy2PYlzG/
    C/B88rV4V/CRx2LP940miWPzddOKTQUEQB7mUAt5EEMGycJfEp/g6JMl9Ymfn/1cPpI5/q
    /0IDb/r0Nf1nGoBn9y6ZUwEkK8O2nmfkXdMhc+dqkFlNRUWOw2ULUPsP/XuJOnWhK8nXk6
    yfNTRGjrNNIeQXwEhjBS4hpVEtqG+TYE7m9URL1SUV+3FXfoau5WEHT6QDB1I1S+AQdHof
    +fY2iU+L6yZ+k1gBSFdVppP6YZLgYV8bPi0ZE+byynJQGc2K3wWMBJg7kM0/eU8TeWhWUQ
    zglAz1ForpOzg40Ky2DaDQcSwwJ3aklQxrbMf1L1I9zWKwstFclzpEOdKB0FSNruzkhmbg
    Ylo70cdOZ3hH9UVIrI7mYBRmOsYwoUI3fjFFAOrSAsHnpCmVpo9Jo+/YXswfoBJn/tTcJ6
    0K8XlBHR9BSupkNZ1ALQLUu8RISAwphmxMHeoIGgi9Emj+1LyQduRoANuvqg
X-ME-Proxy: <xmx:9P0fa47_lAn8PNoAcELgHXuF8SjdwT9EYfLzTjfYxPc2qhjKSoIRiw>
    <xmx:9P0fayA18df3flWN4prdO2ydeBSYPHbWsDUpgUeVUQAyBWo7IdHHdA>
    <xmx:9P0fa29shypaE82IOx-3JR4l9117uIGLvdJULrUGOMneNeE-IJlAIg>
    <xmx:9P0fa9Fj01GZzmoCkfdjQ8ZqNwRONI8PDGEpOSQIN4Y5oAXbinVWVg>
    <xmx:9P0fa4RnS4KU2JGw-M3msyNrjLZkVM599AwLPLYloXWpfkfzZIOhg8pP>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 73A46F6008B; Mon, 14 Dec 2026 09:32:20 -0500 (EST)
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
Date: Mon, 14 Dec 2026 09:32:00 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Christoph Hellwig" <hch@lst.de>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Carlos Maiolino" <cem@kernel.org>,
 linux-xfs@vger.kernel.org, "Darrick J. Wong" <djwong@kernel.org>,
 "Dave Chinner" <david@fromorbit.com>, linux-fsdevel@vger.kernel.org,
 "Jason Gunthorpe" <jgg@ziepe.ca>, "Mike Rapoport" <rppt@kernel.org>,
 "David Hildenbrand" <david@kernel.org>, "Peter Xu" <peterx@redhat.com>,
 linux-mm@kvack.org
Message-Id: <1797240275.4.3102.0@kernel.org>
In-Reply-To: <20261214065427.GB7743@lst.de>
References: <20261210190441.31702-1-mason@kernel.org>
 <20261210190441.31702-2-mason@kernel.org> <20261211065803.GA27134@lst.de>
 <9603d0b4-ef29-4b14-a2e3-7f25a6a3462c@nvidia.com>
 <1797043635.1.22966.0@kernel.org> <20261214065427.GB7743@lst.de>
Subject: Re: [PATCH 1/2] xfs: don't retry unaligned dio on every -EAGAIN
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Mon, Dec 14, 2026, at 1:54 AM, Christoph Hellwig wrote:
>> XFS still needs its own fix, since
>> a ublk server can return -EAGAIN too.
>
> You mean a BLK_STS_AGAIN return on bio completion?  That's actually
> not valid - the block layer only allows that when REQ_NOWAIT is set,
> and xfs only sets this through the iomap simple read path which
> should handle that fine.

Yeah, but nothing enforces that today.  ublk hands its server's errno
straight to errno_to_blk_status(), and loop does the same when its
backing file fails a read or write.  This patch makes it an I/O error
for bios without REQ_NOWAIT:

https://lore.kernel.org/all/20261214091556.2677-1-mason@kernel.org/

And here's the GUP change as a patch:

https://lore.kernel.org/all/20261214091555.2661-1-mason@kernel.org/

In the bots' tests, those two fix the v7.4-rc6 regression without any
change to XFS.

[ ... ]

>>  	switch (error) {
>>  	case 0:
>>  	case -EAGAIN:
>> +	case -EINTR:
>>  	case -ENOTBLK:
>
> Yes.  Can you send that as a separate patch?

Sure:

https://lore.kernel.org/all/20261214091555.2643-1-mason@kernel.org/

-chris
