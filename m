Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238897;
	b=x0F486+oNXD5TloOjp31e+RRo7bPNMIsUCspThOa0pAT07e3QPRJQeTW1N0gB8XWaO3D
	 am3+vWbeuj29oZNY5A9PClBt/lmsg3lkt3XS7GVyuAk4JR/Vp+QAcoM3LUdvpem9MpcZg
	 fyhCwxASJFD6N1TJ4VuNmjTiMaGRz6LTRoU2YcFGCv8poKPazAOcXEl+75JCgQVlgScMP
	 xOtphgc142knXhvcTnRGQYdcdbIc/+gfOFCywRT2Mb5E0bGuIsVUbADH/F0vNuSbZgING
	 /rbpEjb7DF+c7etB56gFWTgJTH7ncXrsen5O8ymL5LhPpkzSr/fWDhsDNMGouxfOMmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238897;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gZD9aqPpjJ+FtdQ+DHhpupLvMrYoXHnJImd1xeVvaHk=;
	b=1ud4BV/f9Gd6mD+xEn1IF5aT4FB9Xww4G0Mzvk4W8aYNQJq+0tuu9HstF6NvtzeyqFis
	 qty/sfnGtH/zbtljT+4ZjXKH624WUNrbcyI+PU13S7pD+nD7lWPKAAZutpylZ0irtMBWF
	 rtDRnBYc3wRMIctpTtqh5J/WYtaZWE9xqn3JKcuKJJUuD1TIC9gHD64VbmRBw+XthE7/L
	 4iR4ty+nLjqxtC4UWZm4ue83JQB+eOlnXkeasB/Jpvw9c0efqgECPi5B7ODeEaRFPvjD/
	 lBjaPoeotlCZvMTKOYoNV2IfEs7+nm/0AcPRG1VyWGXzRuGlMw1SHhhPWsrTVqL+oIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gu2TTpnX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E267606A31D;
	Mon, 14 Dec 2026 09:01:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gu2TTpnX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FE231F01563;
	Mon, 14 Dec 2026 09:01:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797238897;
	bh=gZD9aqPpjJ+FtdQ+DHhpupLvMrYoXHnJImd1xeVvaHk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gu2TTpnX+/DgNdZF2IkNm91mxlnG3zXIA57VpEJYemd2i5tJnZxPm3vwos3tOhK45
	 HyPwpIExCdSrq5F7scPPNJLDiD5wVu9kjik9fuxfkVgWdSC/gK8/LpJWAjPqCipwlZ
	 03F0r0NkKTwKiLVHmwJxHv0M9cYivZ0CstH4nDaLnKkH/efbXJCiv3eAziZDhWOebg
	 rqRrXfnAzOheZW2eY1JBEk0+53U8g4NxA42noSw/QcOZrXw/uqNBX6eh4VjsGV+IqB
	 yUQAIc+cQVeW4MMBZ1ul2VQkIFJnAeL5kwES2tpUwaQ+nZ8wknkXemFvEAJ3AwukXL
	 Z8jZ+wCVz5btA==
Date: Mon, 14 Dec 2026 10:01:32 +0100
From: Andrey Albershteyn <aalbersh@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: fsdevel <linux-fsdevel@vger.kernel.org>, 
	linux-ext4 <linux-ext4@vger.kernel.org>, linux-btrfs <linux-btrfs@vger.kernel.org>, 
	linux-f2fs <linux-f2fs-devel@lists.sourceforge.net>, Eric Biggers <ebiggers@kernel.org>, 
	Carlos Maiolino <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>, 
	linux-xfs <linux-xfs@vger.kernel.org>, Christian Brauner <brauner@kernel.org>, david@fromorbit.com
Subject: Re: [PATCH v22 04/26] fs,fsverity: add I_VERITY_BUILDING inode state
 flag
Message-ID: <ax-wZBbDs6GPM1o0@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
References: <20261211233232.76047-1-aalbersh@kernel.org>
 <20261211233232.76047-5-aalbersh@kernel.org>
 <20261214074455.GA8589@lst.de>
 <ax-kdI1FrU4IVEkL@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
 <20261214084929.GB10118@lst.de>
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
In-Reply-To: <20261214084929.GB10118@lst.de>

On 2026-12-14 09:49:29, Christoph Hellwig wrote:
> On Mon, Dec 14, 2026 at 09:45:07AM +0100, Andrey Albershteyn wrote:
> > Yes, but make sense for me to still have to return early. On a large
> > file calling enable() again would return immediately instead of
> > waiting for the original enable() to finish and then just fail. The
> > early return here is probably a much more common than the race found.
> 
> True.  Maybe add a comment that it is intentionally racy?
> 

sure

-- 
- Andrey
