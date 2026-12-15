Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797299802;
	b=twNs9Sgl3mkIhvU9BXgjdXbDX4p0y5vIF5TetGxoOYYR7LBqoy9HGRXa34HjtED1XkFy
	 NIyEBwTTKX9WWgfHp5zxeJEDSHBWuS6VnEDK20fZtA6VZBfNFsSgT0VI6MJVhvKGRdWNW
	 cP+qxY6FeiMp91ILqlNG2UdwLPh/V2uDRfWT8K26/AQa+GGygyLiu6YmRPhT2BqqxsKvs
	 ji8QuJzfmZWaYhAvCPUklWXonqGwvA7kmfDtHJ3GVR+JLzhNyvBIYfMT7l9RbNnYTfrOb
	 Qh3e++o2oU1jaXjrQVxEnoL5S7PEiG/1L4R0neNUMe+vKJcgRKfPmxnJelCY44VltJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797299802;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3XZldNmQin6toNRRY6NmEknIdQUyLWLn4yMwlQvYT2g=;
	b=nlIXowGV82N6y8bfzqmnztIgV/r48x+xlsHv7tlBCxMgfA606/mYUPvtuQvKmBLcCj/S
	 lD25h55Ge/ah1wF2+W97dBTPY+ReDNzk7IU9FsMsHOb693x/57ao4JwSVpxJK8f6R5KtC
	 C9PFxO+huvd0x22wWb+p6/qro1uk3jhA4gf1cXCiIv7LhHXFdhPEKDOomLagbQXzCjFah
	 nX1P5q4KfF3Swdku2XD8U/ruS2Tp0jxCKXbls8miPR7gTtsrOuTspt2e0bZ3GaFMvIe6s
	 a0cKE/46lNH9YGZpd93YJEkyWEppZ3GHmWuu1CDdkmtWR/rgEndMWcUk70eEsLrjMug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bqJkeGSg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 274E4606A322;
	Tue, 15 Dec 2026 01:56:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bqJkeGSg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB8171F01565;
	Tue, 15 Dec 2026 01:56:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797299802;
	bh=3XZldNmQin6toNRRY6NmEknIdQUyLWLn4yMwlQvYT2g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bqJkeGSgLzywfVzP3ODpBfWbSRvHt9Ey5/cz09vDZ5cEnCGiKEoeQqCXTFSJENK4V
	 v/5WEGyeiB6XdoV22XPE4eTfWAwrbKzm2NDl8xMyDcndIO50wBFgrQNODjEpDDzMh6
	 WnoivqGaOJ/GurwoJnMnQX6HjGt7IZA3t0Pcb546BqqKFDBHovwaoxrqrUDvj9k54E
	 7zsbIoQ2mt50japVn3lTeQbmnwlFWPdruQm4b3v4ylxB5wIpfJBI9ELwZzgOPiNk+9
	 TE50QE4MITBTbWHB5MVddgrIFW1gLpafkqlpQTq2epB04pZHD3LtRVA2W2sY5zkls3
	 mYMVzabExOpKw==
Message-ID: <sashiko-outbox-269805@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 00/18] ntfs: delayed allocation accounting and stale
 data fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261215-b4-ntfs-delalloc-fixes-v10-0-0ddc527ea7b8@proton.me>
References: <20261215-b4-ntfs-delalloc-fixes-v10-0-0ddc527ea7b8@proton.me>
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
Date: Tue, 15 Dec 2026 01:56:41 +0000

Sashiko has finished reviewing this 18-patch series:

- Patches 2-5, 7, and 12: no issues found.
- Patch 1 ("iomap: punch out a run of clean blocks in one call"): 2
  potential issues (1 High, 1 Low)
- Patch 6 ("ntfs: release the delalloc reservations of an evicte..."): 1
  potential issue (1 Medium)
- Patch 8 ("ntfs: punch out the delalloc reservation of a failed..."): 3
  potential issues (3 Medium)
- Patch 9 ("ntfs: zero new delalloc clusters even when writeback..."): 1
  potential issue (1 Medium)
- Patch 10 ("ntfs: zero the rest of a new cluster after a short b..."):
  2 potential issues (1 High, 1 Medium)
- Patch 11 ("ntfs: revalidate a buffered write's mapping after it..."):
  1 potential issue (1 Medium)
- Patch 13 ("ntfs: zero a write fault's new cluster before the ru..."):
  3 potential issues (2 Medium, 1 Low)
- Patch 14 ("ntfs: allocate delalloc clusters at writeback only f..."):
  6 potential issues (1 High, 5 Medium)
- Patch 15 ("ntfs: keep the allocation of a named stream on the s..."):
  1 potential issue (1 Medium)
- Patch 16 ("ntfs: write through the page cache when direct I/O h..."):
  5 potential issues (5 Medium)
- Patch 17 ("ntfs: zero a partly initialized cluster before raisi..."):
  2 potential issues (1 High, 1 Medium)
- Patch 18 ("ntfs: check and reserve free clusters in one step"): 3
  potential issues (1 Medium, 2 Low)

Detailed reviews have been sent as separate replies to patches 1, 6,
8-11, and 13-18.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-ntfs-de=
lalloc-fixes-v10-0-0ddc527ea7b8@proton.me
