Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238174;
	b=eaAgC51kXjM+rs/e8CsRfkvOIcP1R+VyhPvJIvcqZCTmaURqJiYvChKks0C8dTSBoYqB
	 S6PjWrSImA8x0iTonzi72zHQ42rvH/Tssv2hLvqDWpxv9EJI0g5eFOfTrpws9ygpdM+GP
	 kHPw6GdREtOZ9E1Y+6T6wrRJa0oj3d3qNO+bIiHcftN7VHlkLTv20PL8hje2rX7+lTHlj
	 YZ0EvOUQObLXFRieNNXYQCP2GR5QGegeuWDTKXWBWJnXVLLflXFFVBVnVpbYrDyO58jLF
	 GRrPRMLE1h1WGP69fWfWvNxr8ZmhD8pRV4brpYiquLotpk6UASFP8lpqnfGLwspG0aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238174;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=RGLX25ylbTBRB3M8XqPsLO9yU8aQSXwX3kLnNwsok0E=;
	b=YESFBzjRFap7Ab0Gqpm3RM3H2TNQhlloyzntNgk2K2ictPMrBQFGiqIn06vTq16bhOva
	 rBqNK9tmgc2CqAyilb5vgZMSahI4L/2U4U1oZTHolw+EKERBMp15in49+W/vELKri1SCr
	 ahiYF+oDmD1/yug2U/W9rcYrTZqVQfvEttzKS37B56z/nJ4EQR+iH97DO8VjdF6KT7SBc
	 k5mC03CWk4i9xquUmM7ktJnFmuETWKDRmYtvvuH47YLo/xNMnqnXuwl2olNQzBD09N93E
	 SViR4Ek71seHi77RN/EJeSxeUgyL3tQFnEbdAM5CoJPPdw0uAOLe0PK+Nkvp2Z536Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89B6E606A31D;
	Mon, 14 Dec 2026 08:49:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89B6E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 5818A68C7B; Mon, 14 Dec 2026 09:49:30 +0100 (CET)
Date: Mon, 14 Dec 2026 09:49:29 +0100
From: Christoph Hellwig <hch@lst.de>
To: Andrey Albershteyn <aalbersh@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, fsdevel <linux-fsdevel@vger.kernel.org>,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	linux-btrfs <linux-btrfs@vger.kernel.org>,
	linux-f2fs <linux-f2fs-devel@lists.sourceforge.net>,
	Eric Biggers <ebiggers@kernel.org>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>,
	linux-xfs <linux-xfs@vger.kernel.org>,
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com
Subject: Re: [PATCH v22 04/26] fs,fsverity: add I_VERITY_BUILDING inode
 state flag
Message-ID: <20261214084929.GB10118@lst.de>
References: <20261211233232.76047-1-aalbersh@kernel.org> <20261211233232.76047-5-aalbersh@kernel.org> <20261214074455.GA8589@lst.de> <ax-kdI1FrU4IVEkL@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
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
In-Reply-To: <ax-kdI1FrU4IVEkL@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Mon, Dec 14, 2026 at 09:45:07AM +0100, Andrey Albershteyn wrote:
> Yes, but make sense for me to still have to return early. On a large
> file calling enable() again would return immediately instead of
> waiting for the original enable() to finish and then just fail. The
> early return here is probably a much more common than the race found.

True.  Maybe add a comment that it is intentionally racy?
