Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075534;
	b=FCU35eRx0BxNt+4/HifVI+0CXIyIKN/EPd1kZ2GIpjAvJ8Fzy8lGQ5indmL/0O2guUaz
	 JCLeearxcPnZhnwhRWQfkJnoFGtVrFwKKtfeO69w8UZHGVq01wcAm6k6eRW/kmoyr2/OJ
	 3SvYj/T+OIFE0XvylpHvv0JTvfajGa++03VHV1j7JsqR6IFLd9eaK+bxz+slxCDznTSON
	 cZHzw/o0mJ9tf4OAGAzD7b4p8Hd6a85Uj5yoAEOh+j+TYDaVLlPeHnK9aRobEPq/9pmK3
	 FPuvaoieWkR0PvYJJgJzakHhUG5Eo7Whn2rmVRY6XM3iTauxLBs8y2iLrD0+5zRVYxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075534;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UjN2ePFeQStV3/h97F2tv8sVw5yL3B1KGCF7cMhoSUc=;
	b=MP5TBPOGNjE7x9DheAd0qHHJPDMO4K+IFwg9+geQluB718bcJjJNdpL2ulZvWGmo26/Z
	 VDHJD6hdFXKS4iEMpyZv21CQ5Na6GwUjNk1zAR8InPXkPqXxTsPpEJrPIovDJj25fAWoW
	 OnUHb+Yzi1vlbb9jC3NCkNubZKS4DdIQiGJ78f5N/3O+rwBWaoPF85OiSi9pNAecgKxI7
	 VhIf1njnpTVB7Q8dbVB1Vszdm2jKWq96nY7ysEq2VqXID6T7M0CcwF6NWPs1gyFgjR/dO
	 xogx019q/xgjy2jruFsy3AoyVB0SYa1zHHSxYeDSj3ANg4sK2u86OrGGXgnF6CTgEyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RDkZuTqP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C9D6606A31A
	for <linux-xfs@vger.kernel.org>; Thu, 24 Dec 2026 01:25:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RDkZuTqP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB7AB1F000D9;
	Thu, 24 Dec 2026 01:25:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798075534;
	bh=UjN2ePFeQStV3/h97F2tv8sVw5yL3B1KGCF7cMhoSUc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=RDkZuTqPdTzGH67bap1eBA76ZgiEHKgm2rQ/U5PzIqmy882xd64rd9D/vzqtD1nsP
	 KGs8SIgQb2JcIz3QHPgzKaAC5qrN/yWOBoqWqYnvXrwYeJMduGbTFenHuJUwjM5XbC
	 6o/GzDBCBbuXsUXjRg5VV+EIuzEi2KMEMLZLV42HRgcOQvmHF3DlRfdBFj54S+6qmD
	 X+N9rqxPE8XDpo+e2X7GN5+0eKRJYDL3cPNH4Iidq8ASWz4gHE8hsNyydLHJJzhBmD
	 JiPv5YYRRx5e3wi55Heg9YXcr0gIwUdDpw5bZCRmscYselx5c6e0TJCE1OC3crNFOa
	 C+TBZkjV5Ojhg==
Message-ID: <sashiko-outbox-286702@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/4] xfs: keep the log tail behind everything that
 recovery needs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daejun Park" <daejun7.park@samsung.com>, linux-xfs@vger.kernel.org
In-Reply-To: <20261224-xfs-log-tail-v1-0-4d020fec59b8@samsung.com>
References: <20261224-xfs-log-tail-v1-0-4d020fec59b8@samsung.com>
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
Date: Thu, 24 Dec 2026 01:25:33 +0000

Sashiko has finished reviewing this 4-patch series:

- Patch 2: no issues found.
- Patch 1 ("xfs: fix incorrect tail lsn tracking when AIL is empty"): 2
  potential issues (2 Low)
- Patch 3 ("xfs: flush before overwriting a log tail that recove..."): 4
  potential issues (4 Medium)
- Patch 4 ("xfs: don't log a tail lsn before its metadata is stable"): 4
  potential issues (3 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 1, 3, and
4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-xfs-log-ta=
il-v1-0-4d020fec59b8@samsung.com
