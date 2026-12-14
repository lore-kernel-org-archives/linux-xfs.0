Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797223840;
	b=C9w9vTYm/rZFvt1kD1dxZdlA78sjsn3LyLrNlwzNKqRMu9TSIntiQK83zIecHgnl7p/8
	 6kaiHRtdnCWwF7eTVTfjpLTuOAQt0uARQkhVJ664cuVdj8WUJ/5zKZpMYwMn1HU+yJcRE
	 xoKq9TS7U1PuWT00Peu/0ExNc76mFCGjDhCSB97u/c5FHUHFR9Y5yhLpHZXVb0CXGKhm/
	 9A3mWnlBFifqBE8Ea/o6TD3np2XUCyOun6lLlDoLmuMC37p8pvEP6myoQN7VIpdwFllOl
	 74TJCDoc3JjVTR/ZnSoASTX9Q64YCBZ1svqtsFLQ4N6WZcApwnkPCf1l5CrYDgDw86Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797223840;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=+MW5Ggz0pt/rMlWtsF/gJFSswamCe1ZuuulAZYcKCO8=;
	b=S8nAN89mbQHp5LRX1Pe8Ut1SFPax6TGT+ZrLEI63mB0WQCMGHBeW6X8QbfQHn4IED60h
	 cQUX9gZ4m7XC5kpScxYUKopr3z2vlWpQYh99BCproto/O9o3+yH/Tz7H3fZKPQW3DdEjb
	 x6Ro/qRjbEFLl+M8PKod9yJpiUqembEPoqVNsdqLx+k/PZE3WcGSsSchwOreACDmzxccE
	 Ol3RTSdX8FUYI+lcI15bVcsOgs5NIRnpW+NJKU9KgwqJvU/cFKkIOjRUvpVaV17L+HMPG
	 zHQh28Cj6IbZCvALFCPnec1oGboJeXyGgiY5YtsYSNKY1w/IEThzXe5H7+uoMLRgvrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Bf/Vwvbj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F241606A31D
	for <linux-xfs@vger.kernel.org>; Mon, 14 Dec 2026 04:50:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bf/Vwvbj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B0031F00936;
	Mon, 14 Dec 2026 04:50:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797223840;
	bh=+MW5Ggz0pt/rMlWtsF/gJFSswamCe1ZuuulAZYcKCO8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Bf/VwvbjijXS0mirTu6WdBsU8WagyrIme3Ao8Pp7QvHK48JB+ZZweSjm02kqj4jft
	 6hQu4T/oG/KQpoXnddJDuFiffZmf8O2EHgckLLVvMkrrgAaDwmZe8FetPs1r885+cE
	 aSNDvqTS5J6ehTOfWHGUQ6I82IgFIQ+/6c2AWPAB1jWFps7Zh0nfZVFgl4KCGmKlkB
	 I7xRnaIqYt9xbiLTKQ/S7XcNSS+Bd1th7UXiDlAfWN5ZKXwXrQAhZiqagoL23nwz6s
	 bX2TMMsogbqF5vbnrCbw/I/dIkAEbJoNiTSt1b+/IHl96cMNPLDZjg5pSaF9FUg42V
	 FqhejxqalL8QA==
Message-ID: <28bf2fcb-3068-4b7c-af92-b96f27f88a6d@kernel.org>
Date: Mon, 14 Dec 2026 13:50:35 +0900
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/3] xfs: add a tracepoint to track records in a zoned
 GC victim
To: cem@kernel.org
Cc: hch@lst.de, hans.holmberg@wdc.com, linux-xfs@vger.kernel.org
References: <20261211132703.430929-1-cem@kernel.org>
 <20261211132703.430929-2-cem@kernel.org>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261211132703.430929-2-cem@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/11/26 22:25, cem@kernel.org wrote:
> From: Carlos Maiolino <cem@kernel.org>
> 
> During the zoned GC operation, it's useful to find out what records have
> been found in the current GC's victim RTG so we know what should be
> relocated before we can reset the zone.
> 
> Signed-off-by: Carlos Maiolino <cmaiolino@redhat.com>
> Reviewed-by: Christoph Hellwig <hch@lst.de>

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

-- 
Damien Le Moal
Western Digital Research
