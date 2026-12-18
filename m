Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612594;
	b=B34aexVhMCXEMUfvqskRs2YLfOK9G/fmkMklMXLzk/OBrqHYdbZYtFB095MoPJIy7V+s
	 7PZbBPzWCKWb7m86HTSSDjHxIgoAQfC+8RFDXPw1qgzOyUOKcHSsCfjQJqOnQ+AS1hn6t
	 Rvp4WOPoo9MejEelFol2f+CPDdz2SD1O8unkbgUoFspol6j/bVwr3eegzMh23UHLyKMOG
	 Wvt89MdNGysOQdBR9QL1drMRlWc2XsKeUKjyhgSyWVOhgPTJuF8PbRhGUmPltemA7SEEG
	 X6ED9pCQ0eeywPjriItlUjKI7khMDN24g8s/5X2XnP40YcSLF1cALTbj60zly85cd0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612594;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=wtOm8MPmfopfAV2SahMNpBaRu84lpiqgVqzJi2Rd4yo=;
	b=2j5PbHZh+QD607/QdX+tVXI7XkXR1ke/R7Sy6SNkFVhZchIL445dn0ahD0s/g+PKOBBC
	 NT4F+yf2aoCIGUGKjycesetmtfkGTsledulKhoaDCCHsRXASh+afhmwXhtl9mjq/fRHdG
	 OIh6xVouE4gMBQpUgbvpv78YvfQLda4vMbRJczXE4K+O3lKzGg61zHxKEqVfaNQlpjn/q
	 vNETnOf0/GOi7iA/O0ALzzdUX/aIwatC4zn8W/j+1t32aaqKr5L0wM2ZGpq1ABurV8x8R
	 L4f5kBoMtixjUdZfmCzXvWCrsm5S3mlvvu6JKYFaRZELnMH64rnhu+PKtcL4RBEe54Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mHJ7Pnqr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC844606A699;
	Fri, 18 Dec 2026 16:49:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mHJ7Pnqr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC0411F000DD;
	Fri, 18 Dec 2026 16:49:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612593;
	bh=wtOm8MPmfopfAV2SahMNpBaRu84lpiqgVqzJi2Rd4yo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mHJ7PnqrXPiJb46wExWjB7vbwk7VV7V1h3dEEz0pD9y72zyGRJGFdLjVC5s4UdRYM
	 HEy/oKl7BMWBVZN5ImsAIv8Lg2lwFRjs1h3bO4Tn+34kFsFTjXu9UHmF+WMamMXjun
	 HzNje8nASmKWurz4OUTYVEL3XQlQRhIOIcTKZr7nxRgZ60pcIo+gr0SQmrvEJUHUFE
	 LsTjCY3q7wqdvGC8PidLf7BpVGb515hPuIsCtD6a/cE0D8JcPl3ii4rOdxWUSHU16j
	 MwqG7XIC+dLwkrx1PjB1To6BYvVmUwIV+sdKX5ETF5LlSBj6g+/t+6YABJ9DvKaoBC
	 jiy6P4R1BYNXA==
Date: Sat, 19 Dec 2026 00:49:49 +0800
From: Zorro Lang <zlang@kernel.org>
To: Christoph Hellwig <hch@infradead.org>
Cc: clusk@northecho.dev, fstests@vger.kernel.org, 
	linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, Zhang Yi <yi.zhang@huawei.com>
Subject: Re: [PATCH] generic: kill a truncate just before it zeroes the EOF
 block
Message-ID: <ayVjrX2GwUX0FuTb@zlang-mailbox>
Mail-Followup-To: Christoph Hellwig <hch@infradead.org>, 
	clusk@northecho.dev, fstests@vger.kernel.org, linux-ext4@vger.kernel.org, 
	linux-xfs@vger.kernel.org, Zhang Yi <yi.zhang@huawei.com>
References: <20261212-generic-kill-zeroing-v1-1-8d0a02d26aba@northecho.dev>
 <ax-dfyQpJSoXOJGA@infradead.org>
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
In-Reply-To: <ax-dfyQpJSoXOJGA@infradead.org>

On Sun, Dec 13, 2026 at 11:40:47PM -0800, Christoph Hellwig wrote:
> Looks good modulo the sashiko nitpicks.

Hi Christoph, do you mean you're giving this patch an RVB, or do you
want another revision?

> 
