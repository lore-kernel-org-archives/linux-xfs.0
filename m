Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409150;
	b=Jls0f+Rhrrv8OyKeaH1YCM/3hn3C25LdyF4jwVWiW/jyT9i8XdTSnyqlwuiCicbccOQe
	 +KR2bRnRhuXsbdjb2pmUqtHl+k2HHsfQ8gVB64EbpVmfqBQZaQPVuQpDsyctKTr9+HSng
	 0CxCEY0Dz6DxkanNiKkkyMreYd8qdgrwGT1YbSJlhXkIixBJz2XNjKX+ITDHqOx/gQBb3
	 rNP/gC2PW5GXwD8mDlgDmiq/pNmsSaRyHoIoiz9NqGifRrQVRdsfGXv8T+IkztL+LQHY1
	 74CA22TNETUmfekAsa/39CbEhHeSQtKl86h2r1utH5cNjfPVyc/tBPnaO/bqFGLsUPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409150;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=wR65XIJf9naW8GX4k4tG737D04dnHgEz7EJNoFAxYzU=;
	b=CGYGlkLOfPhDajgkDIYlLGKVI6YGNHeOvg3VMY8tIwaiGGtCLVqVX3gz7HiDHRFS5cMF
	 slHzoiUYEpX30ksd7OlYQIzbP7JFptKQnMeGFtUOYr5B6FoKeUtDLseQUlkDwFmkAmhT9
	 8xRP7oY9ccNpnl0po0FzMvb3sRaJA+/rXd0IPp1mqr8YxOTMMqnKxLcF+Ruq/JBV1K9sm
	 hsdxiHVV0X1mVbUgEbuQGsAaF5hkwgkR17qcqiF6fs104Frw3pdnwJyGnDwTpRaDVCQ6Y
	 tFKW+oq+yyzZEwmeipBmIh4j8mH/JPtkEhS2RGfzwTaQOhaHH3Wd211TSFCkq8iJf0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BkGsZh8V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDBBC606A31F
	for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 08:19:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BkGsZh8V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B0141F00936;
	Wed, 16 Dec 2026 08:19:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409149;
	bh=wR65XIJf9naW8GX4k4tG737D04dnHgEz7EJNoFAxYzU=;
	h=Date:From:To:Cc:Subject;
	b=BkGsZh8VpQTLw4oDXxubXkUdPE0LPm/Ra+HzNxXq9Wub5XKkuPnGkqC4ffFM3lLng
	 Fsrp6LkwteM2YLd05pD5bz2w9yYvG5fOIUMO7KVyIo5lEGbxxEtxQH++zp6gXzlqsT
	 56phz7T9op87VHKxxfNtKeqbhtbMPBba1U/jm78ZBYZsi/TG7bjJLyPR9n24tm51+/
	 TVnrspii3cSiajC5A/sY7XxoP4MRb6sQILXkn9R+FYW7SBI5Q6Fj+js0f+WCuM84mQ
	 VjUwTK0ftw8CHPcBlAQJpLhWJ9tP5/VnAis/xAhBDAKedySXaD/kJimHs0yiGJfbt2
	 rekox6H/91l7Q==
Date: Wed, 16 Dec 2026 09:19:05 +0100
From: Andrey Albershteyn <aalbersh@kernel.org>
To: linux-xfs@vger.kernel.org
Cc: ailiop@suse.com, hch@lst.de, trawets@amazon.com
Subject: [ANNOUNCE] xfsprogs: for-next updated to 29ec67f10fc0
Message-ID: <ayJJXaaJeyLKJ7L8@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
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

Hi folks,

The xfsprogs for-next branch in repository at:

	git://git.kernel.org/pub/scm/fs/xfs/xfsprogs-dev.git

has just been updated.

Patches often get missed, so if your outstanding patches are properly reviewed
on the list and not included in this update, please let me know.

The new head of the for-next branch is commit:

29ec67f10fc01c1960fcb42699100135c8ea6847

New commits:

Anthony Iliopoulos (1):
      [5d6594350440] mkfs: skip existing filesystem check when doing dry run

Stewart Smith (1):
      [29ec67f10fc0] xfs_repair: count "." once after rebuilding a directory into shortform

Code Diffstat:

 mkfs/xfs_mkfs.c |  3 ++-
 repair/phase6.c | 31 ++++++++++++++++++-------------
 2 files changed, 20 insertions(+), 14 deletions(-)

-- 
- Andrey
