Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839032;
	b=Pm8a1oWfhS4tDBzGjuwRget2ifXuUYoChdLj0Q9UB7n0iVHM04nyNKS92XGiVlfVHEBy
	 CJfN2pZlp2imc+rLeTX5tvwfIA33Yo0egfmkAsCTN+3v3MaPbtSNCWYro1JQwLlVEYKqX
	 x5hgeqlRo+jdX8q8YNRsyIEJde6gQbQ3BKdBe1YPnSQhC4ViG1fgQPtGh2ZRYEZB+d2Jd
	 B/7N2An+DHlSvM+w64IYp/KKvdxSQKzy4NKwDZj2nJv3vf4AxSO360Ddv5OTCwWxchTs5
	 2p61efBR74cvqH92+cbqOZS+3clEabMLCxEuBBSXV/YT16r9VnysJY07iS+eqsCEFUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839032;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jSpyyRTvmpW902z05JLwzfsUbkoIqEFWxokbIEzB+F4=;
	b=wZLAfXP4fmAn5EE0YgF6mlTmb0d/MtjO8inb7Nm+b4poD8UgySIiggToGtyrAqfPTxBS
	 3/vv2PKXF4nia7P5qgh9YGC4A0F8NMcH3ZAmf/b2J42i66Vkcor5rSH8Hbh0Nme9ZlmIj
	 XRWcLJvORmDBlO9jcO75wRdE6EErZG15aquT71c28rO9pn4xIDyEYz3et4J7WytVLNLEV
	 lZ8HwuzHyDCG2bcppiVZrKyzK45DWmufgrynU1fxqC8IsQX7GFxNiOjuDtoZtcXytlfnl
	 zNSkkF4R0QZrpDPauNLP+EAvJeNCeB+UpM5zkRICaZaBPY4QJtnEdYO5ujqknnL5NGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MEOEw3T+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D88D6606A31A;
	Mon, 21 Dec 2026 07:43:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MEOEw3T+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C6361F000D9;
	Mon, 21 Dec 2026 07:43:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797839032;
	bh=jSpyyRTvmpW902z05JLwzfsUbkoIqEFWxokbIEzB+F4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MEOEw3T+qwwVmddvpoKYgeivUBf6xTEfq5IYzgH98c5nHcIYA0i20cdjXFc8wRuTu
	 rFmHt3yKNhVknrxmYewUNQJSuLRIE5WhfJKdoUVkKQ7oDTSyZTOgeik0n1WQdpHWtN
	 EOw4t2mGoT8/S3Acu+DvLzD/hJPhUTVOAENIlPFeLtaTSEakA5VP3788lNpk/w747S
	 CGquuX9EAf3gYF/7RCxQUxWBlur864knzmf8jhJ237Eb6HMmBBiVDVghivgvqfn1P6
	 /B9ovWNvT+nHwSjKfgQGosRD+gHveqiZLLDg1oLEFaV1vcANo9ptuUNQYdkGbY/4rr
	 uzyvoeOyE61+Q==
Message-ID: <sashiko-outbox-281118@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 00/20] ntfs: delayed allocation accounting and stale
 data fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261221-b4-ntfs-delalloc-fixes-v11-0-b474fb252ff4@proton.me>
References: <20261221-b4-ntfs-delalloc-fixes-v11-0-b474fb252ff4@proton.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 07:43:51 +0000

Sashiko has finished reviewing this 20-patch series:

- Patches 2-5, 7, 10, 12, and 15: no issues found.
- Patch 1 ("iomap: punch out a run of clean blocks in one call"): 1
  potential issue (1 High)
- Patch 6 ("ntfs: release the delalloc reservations of an evicte..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 8 ("ntfs: punch out the delalloc reservation of a failed..."): 3
  potential issues (3 Medium)
- Patch 9 ("ntfs: zero new delalloc clusters even when writeback..."): 1
  potential issue (1 Medium)
- Patch 11 ("ntfs: revalidate a buffered write's mapping after it..."):
  1 potential issue (1 Medium)
- Patch 13 ("ntfs: zero a write fault's new cluster before the ru..."):
  2 potential issues (2 Medium)
- Patch 14 ("ntfs: allocate delalloc clusters at writeback only f..."):
  5 potential issues (1 High, 4 Medium)
- Patch 16 ("ntfs: write through the page cache when direct I/O h..."):
  5 potential issues (5 Medium)
- Patch 17 ("ntfs: zero a partly initialized cluster before raisi..."):
  2 potential issues (1 High, 1 Medium)
- Patch 18 ("ntfs: check and reserve free clusters in one step"): 2
  potential issues (1 Medium, 1 Low)
- Patch 19 ("ntfs: zero delalloc clusters that a failure left par..."):
  4 potential issues (1 High, 3 Medium)
- Patch 20 ("ntfs: zero the clusters fallocate() adds before the..."): 2
  potential issues (2 Medium)

Detailed reviews have been sent as separate replies to patches 1, 6, 8,
9, 11, 13, 14, and 16-20.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-ntfs-de=
lalloc-fixes-v11-0-b474fb252ff4@proton.me
