Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933472;
	b=oXLWzjZVXfR/hbIC2XnbeIh+92hX/xjAQbaIPPcYWVhkqy6/EXny2odN4DcJrHf3swz7
	 cYn7ij62AXquiT+wZ2sc1gctyi/tT7fHbgRs3AOwDRN1XilpyXll+S/ENxiux9ChSmH9Q
	 T1ifQqlG9o3M/LiyGIHPAWE9sVS2P4nKgaklBVdCPtt9jlHWCE5tVThyLNmDRTnG4e1IT
	 Ocnc66sdm8KLzORRdPaWMWFQ6Vckus6BwlOGgc0ltozXC5+WrOrDGQg6YqDFqAbGVU9MH
	 lFQ3+7eUhTDb0kauWuYzcAyu1jjUxDxjz1Gq91mOHWpa9eOiR6daFIPSw6AKmHdOmog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933472;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4ziaDFHIDAkEHS/7yVWLzpqkHddEnkxdAiybd4v6Pyw=;
	b=dtQVm2H3GKBjeWT42sN9WYqtDVxsVAQ4I5Ca4DDrSP52ruZ2/g8iasyM3016GLoPnAao
	 OuU083jYxI+mYOaUO51tSuwkINFnmEppp9arYxKqoLpYKmGR5ZZXfs1wPYE4MOKUK3ixC
	 TOtjIFAqrPfF1rCRl8fCB6mGPj5pyXLAVt5P0ZB1bwrrvE3K9kmCGyVbJupFCpSyf9J/R
	 HfWjZKeSvoEZNm5yLrJjJ4l/9dSAWrvaqrsHnZYk8/CY+B9OoUIgCxHSq9eYzwP6Jajkx
	 LqnVZw5EF1E7ImXcQIc52wifpiD+/1nSgfBM2RqfF1A7af7cdcXpu+dN4uiL4uGCQtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dvCELEQG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A67BB606A31A
	for <linux-xfs@vger.kernel.org>; Tue, 22 Dec 2026 09:57:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dvCELEQG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23BDF1F000D9;
	Tue, 22 Dec 2026 09:57:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797933472;
	bh=4ziaDFHIDAkEHS/7yVWLzpqkHddEnkxdAiybd4v6Pyw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=dvCELEQG1XKwA4CsNu0kKAC+8mxkc2CsdLBAid6kHi7UNI/sTo+nslOokIIOBa2rq
	 cNdn4ZX6ZeRx8uK38WyL2woMZIxb2khu3y5Dt1QbN/0k+i1MgTo/9KQqRADmGpVY93
	 e9JwT5W5PVSvQgUSqF6jWD+oZLdh76RSrYkMhSfXJJSwBpg/XblhSF1OSaCHXR0ieo
	 4siGor3Lf+20MoGYYeOCppN14U5ktwNxqH3d5C4996q5Ta4EdovhCF8P8Ee48L4IH6
	 mzWwNVyyWUGt3tqNJxj4ouRyotpiyulE6yqdXSsVx4t5Wo6ncqk3rDz/6bM4d55blP
	 Ks1v6/jnW7vkw==
Message-ID: <sashiko-outbox-284106@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] xfs: don't read-modify inode flags
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrey Albershteyn" <aalbersh@kernel.org>, linux-xfs <linux-xfs@vger.kernel.org>
In-Reply-To: <20261222095222.464780-1-aalbersh@kernel.org>
References: <20261222095222.464780-1-aalbersh@kernel.org>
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
Date: Tue, 22 Dec 2026 09:57:51 +0000

> The read-modify without lock and inode_set_flags() is racy. Other
> threads can modify flags in between.
>=20
> Reviewed-by: Christoph Hellwig <hch@lst.de>
> Fixes: 840d493dff1a ("fs/xfs: Combine xfs_diflags_to_linux() and xfs_difl=
ags_to_iflags()")
> Signed-off-by: Andrey Albershteyn <aalbersh@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222095222.4647=
80-1-aalbersh@kernel.org?part=3D1
