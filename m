Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454966;
	b=1rRK94PuWGo84KMuyOTduFb4fRezf+aAJmR0gTmIxT9IridP/ahiTV7U5tkPjuX7l/yP
	 KlkDwt/5nZCbmTATsaPuI8xY5n/4W8aHNPVQOhxgg5a9CaLJ/ZdtfLsDsIAtBIKyCm4sR
	 29Xn6NlfvA43tjcrkAOL4pM84MSRE0nWkJq69Aw4FCwfs7pp3g9Wzd35Y0Mhu3qreMmL7
	 siNjo17Oqclb4kF2lXeGTDH1/vwDtXpSPqmnCOvfb8GENXWofRtTwCqCqeG2+y3QxQO04
	 0ccEe5ydLqz8wtZbM0ZMxf5irzl+ds1BPlUq5xtFeoxWEcBTjdRs0iSMIrrHVDafV0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454966;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=G8xCkPBVPNxHJmksgbRkaSR/RCXZEjI3CkYmBs6KbQ8=;
	b=ulgIVeyxlzK4XJiyKTKCvRUHQLKkdN9j1NBVXOZY3nIuCPt3F1X4rHr2iluIdO/2BHg0
	 RTh7eZJKtsS4i0fUYooCHZ67LjeXcej/UaRmPyNE9xEQO0PdW2csF9qbLm0ysFT6F+Smf
	 UntoRBzSfAPxj7EMFDQBIkPDZqtcI5bFiPGknSDQRt4p8jdLYj70ZPhPNBTO7cMjyqDZa
	 w/OGrMNDLCENMRExNRsypauvkRmu5VwWmv66PJ7eFbeOTGRNpb/SN9j2zc0LD6y7Ohelz
	 dJNWKXBZshTdGQ7JUVJ5sxehSEA58iQCK0JSxg+UvWMk0zN1D6AH3HDMEu99ACDzlxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HmwDT09M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32D1C606E5F9;
	Wed, 16 Dec 2026 21:02:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HmwDT09M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E98A1F00936;
	Wed, 16 Dec 2026 21:02:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454965;
	bh=G8xCkPBVPNxHJmksgbRkaSR/RCXZEjI3CkYmBs6KbQ8=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=HmwDT09MYk9XEx5liT6zLSCAMT4WeAIIKIiwywldV3o8rnLw5sbH7dJ57WqasFZDh
	 gkoFlk15ePj70mpxF1nnX4Zaz8VcbKMBKDZ4WnXvpE5mPb5QWXiZQ6b/w+otMVWIe4
	 rKN1PgtaYhWb/t0NASNvvFE4VUSUezyRpc9n+F5h7lwBzpmuOLkPM5uykTanKKkhab
	 5DVGJQR41CUXd0K2ICblPVeoBsaTu708P7UpSs1X3pAyIvd/ZDm3qWD4aNB9uuFX2R
	 WbevR8jDN9Z1GQCSuzuJLYdLYdmDrMelqIacRD16yvJZt9B+F7ZrlA37flwrjrROOH
	 vC1MnWIzNI4xA==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 17883780043;
	Wed, 16 Dec 2026 16:02:45 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Wed, 16 Dec 2026 16:02:45 -0500
X-ME-Sender: <xms:dPwiazh22TEPPSkpMUjMHsP3aOwwTWoTVnu-_BTVdsaStQrUSj9xkg>
    <xme:dPwia615_ABFcX0igeoQ90ho6mEWKusuftY0fFvI_1osMV-8YV_5zlbl2jbTy8aVa
    cNWtM7jC-dEgt-e-gXuv7IUCPD57HlLiSk01wjEiGdrYUZl3ZLOkqA>
X-ME-Proxy-Cause: dmFkZTE+0kAbW92mp5iwgaFDKkjXvR1HHsJaQM7CSFEPIb1tCkBJtzxo9KPoTkB2PgPm1+
    nS22AJIWL1G6qp0wmr01KDmiU95vvjQiM6jU1cel9dFUSJ0c2hWst938qkG3nhLqIfW8IZ
    97zWa4UEjGghF8VD8QO210WbWbXeOTcvdM89Znw1v54rE8O93E08cDTq3qsu0TdaVTXBhr
    JrrOl0or5IqaXb/FfOZnqRTbHdlGNbP9Xa1X7hpwJ1oWs4sQfzt/LPakwZEYoJREGyFfSa
    QS2QWUjZFSofiDmE2DXHmt34nKfhUJTlxlkjLha2PJt0fdDhTLGd2GTS7SfZxd/ORfx9Kx
    qipgglv7BXca6kV1e91n6ZCyubAs6s6eXljEg38JcMSLnNYcVWrGEppBJQG09ZYqdvw9D1
    8K+HGE655QCoTUD7s73CjnsZTStR+jPWbVQsE5/012R92c+dk8jMa1wyGU/0CbE7TfnfYU
    WF0TiFBXxv4G9ZDpPB+KV0QObZ8t1YpFuTGdtlN7T2WXJqDOn6ggz+Cs+zgOiUugZ6/Ii3
    VYeb9mqG9EA+nPXf6lKs+f//IKFwo3MFyOL3rVFsk6RnF+ZRT9fyhUiLmDJaLmwHJq9eUa
    f01z5mh3iTq4FbQsilszZWasRt67rjU9owrhMetKPKsvOYjoAjFR6K/o/qOw
X-ME-Proxy: <xmx:dfwia1Z3Zd4FiZP-QQuYCT0QkDaR7cEEwk8KbeZJNYwIeQIdksSuiw>
    <xmx:dfwia0jlsZzwYAse60I2KrgxIM4lL003tNb3pg0HfBI6N965_2VMcw>
    <xmx:dfwia3ddtiMz4rWwnjB59vOEICXwGTMi9xeY7he99CW1MfT-TML0uA>
    <xmx:dfwiazk0vbqpiTin86ayAiuI5c6dPslq54hJwlmlYhuUmAqYngiG5w>
    <xmx:dfwia8yT9o6tRLa6jm-OLbh76KPQzQc0LHnsimIQSt6mXxRuE3EY49za>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id D13FAF6008E; Wed, 16 Dec 2026 16:02:44 -0500 (EST)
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
X-ThreadId: ASwDAVbeNHj7
Date: Wed, 16 Dec 2026 16:02:09 -0500
From: "Chris Mason" <mason@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "John Hubbard" <jhubbard@nvidia.com>, linux-mm@kvack.org,
 "Andrew Morton" <akpm@linux-foundation.org>,
 "Matthew Wilcox" <willy@infradead.org>, "Jason Gunthorpe" <jgg@nvidia.com>,
 "Peter Xu" <peterx@redhat.com>, "Mike Rapoport" <rppt@kernel.org>,
 "Christoph Hellwig" <hch@lst.de>, "Carlos Maiolino" <cem@kernel.org>,
 linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org
Message-Id: <1797454734.1.2.0@kernel.org>
In-Reply-To: <0905a1a6-a05d-4cd0-a58c-ce338ee9c667@kernel.org>
References: <20261216185153.1391-1-mason@kernel.org>
 <b2427dbc-1fdb-423c-9da0-215983a0942c@kernel.org>
 <1797453046.1.2.0@kernel.org>
 <0905a1a6-a05d-4cd0-a58c-ce338ee9c667@kernel.org>
Subject: Re: [PATCH v2] mm/gup: don't return -EAGAIN to a killed task
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 16, 2026, at 3:42 PM, David Hildenbrand (Arm) wrote:
> On 12/16/26 21:34, Chris Mason wrote:
>> Strictly speaking 3779fe1637ab made it possible for XFS to hit this in
>> the more common aligned case, and that's a 7.4-rc regression I added.
>
> If it fixes a 7.4 regression, then the fixes tag is incomplete I am afraid.

[ ... ]

> I can ask Linus to pick this directly, but then the Fixes tag and the commit
> message really must describe why this needs to be in 7.4.

There's an XFS patch that fixes my regression, and that one has the Fixes
tag for 3779fe1637ab:

https://lore.kernel.org/all/20261216185153.1450-2-mason@kernel.org/

That's xfs 1/2 below.  XFS has one path for block aligned direct writes
and one for unaligned.  For a killed task, here's what fixes what:

    write       broken since             fixed by
    aligned     7.4-rc6 (3779fe1637ab)   gup patch or xfs 1/2
    unaligned   6.3 (b2a72dff85fa)       gup patch or xfs 2/2

-chris
