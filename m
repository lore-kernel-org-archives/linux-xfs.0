Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893538;
	b=stGkNNHD72D2tE5lm1ED36EqN4/0lw4fjNaU6TGLk6D8LPWKdSwxyZ4UABXUIe2zvC1K
	 QTQsasNPHNvSsDseEdU7AjFFj7F5aVglulYcLtmKTmbFPoi4QfD4dBM4d6MtPIj7OvPXy
	 Gg+EUgmKgeyrqVXGawtQ8K+k6omFmNc9aHwEhw/dg/fnN7Vq+clMgmPOWamxouUqwbPKf
	 8CCcdi+Wprm1G0cIJMo0nrWy1nxNCQSJIix82mh434Wq1bFk+ftiZyJnL6cFD1B2TDqYQ
	 Yx5osYt75gb0UQUFRtDdjPPkQ8Fhy3ODWjVLBTVc0v17sFul2bqL+S3elHmhC6oeRXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893538;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=i+mozc+swPeKRb4yvmdfF9rgxeFei+txowHjhjyXfHc=;
	b=AwYbdS7kkYUeh3y54UeCZ8Vq+I8hiUk5iAg3p9dxsKtLGlXlBX7ECfREtCvtmu4RZHzQ
	 7wQ3q1mXfwxFIFenjVA/cSIt088EyiJPrhwhWKw47LcKJm6dxD+pJm1zswzN06IbcDh7C
	 sCpkGHQA9sjbBpHOLtK0EEUJldmXF35mm8gCZez90azZhlvivdD0ySk7e4z8j3WWiEuZR
	 ad6ykN+mHmGdbc4gmH/6WD1RtRwu5f6ew8DFJ2zWkBVAdAOo4BFbhnFQDZmbNMUvF2sA/
	 XOqYx8pkWUqY+09Ibq395jOLuwK6xngvm+5jmXiIuNQdlgRkfJInRCQjnaf7RSiGctw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dLkOljIS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BD95606A327;
	Thu, 10 Dec 2026 09:05:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dLkOljIS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C1651F0092B;
	Thu, 10 Dec 2026 09:05:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796893537;
	bh=i+mozc+swPeKRb4yvmdfF9rgxeFei+txowHjhjyXfHc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dLkOljISXMda79BiUGu1SNxj99uEICj/K7bfpNdD3HYJFMV3qYE9f1pLljVrLBmn9
	 xwy1I/fO/Xz8jXEQdxAab1lNViq2aE2fWti9NRFZESN78pIvCNu7CrIi3IjaURZJr4
	 setKXSzv/awL8sklrdvS1zjAXa8QidDZhXs6GfNC4uaRYG9HV1LS9MQ6KyQcubCNct
	 rJ8Xpbi/DlcGjXGTdnAL3gaBT1WqJAgRCZ2qUPeh0NCfwa5WlToSiM9exPdD9cFYyS
	 97QnHLh+n+F+ou6Njg2CdSxCheb/b/Z8kJ7bdmgxOBoMs+TJypp+i8QRRsOZIyToq0
	 U673qQMbbucqQ==
Date: Thu, 10 Dec 2026 10:05:32 +0100
From: Christian Brauner <brauner@kernel.org>
To: Ramon Nogueira <ramon@echophase.com>, Dan Williams <djbw@kernel.org>, 
	Matthew Wilcox <willy@infradead.org>, Jan Kara <jack@suse.cz>
Cc: Alexander Viro <viro@zeniv.linux.org.uk>, 
	Shiyang Ruan <ruansy.fnst@fujitsu.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	linux-fsdevel@vger.kernel.org, nvdimm@lists.linux.dev, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] fs/dax: do not replace existing shared DAX entry on read
 faults
Message-ID: <20261210-halfen-siedeln-sturheit-d91d98754a83@brauner>
References: <CAMM96J2Ma3gSwZAtF2S2XNWxP4wBtN5VxYRY_KQO3fqNGztrEA@mail.gmail.com>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CAMM96J2Ma3gSwZAtF2S2XNWxP4wBtN5VxYRY_KQO3fqNGztrEA@mail.gmail.com>

On Fri, Nov 27, 2026 at 08:32:51AM -0800, Ramon Nogueira wrote:
> Commit c6f0b395b211 ("fsdax,xfs: set the shared flag when file extent is
> shared") replaced the write-only cow check in dax_insert_entry() with
> shared = iter->iomap.flags & IOMAP_F_SHARED so that
> dax_associate_entry() receives shared=true on read faults of shared
> extents as well as CoW write faults.

Your patch is mangled af. Neither git am nor Sashiko could apply it. I
fixed it up by hand this time but I will automatically ask for resends
when that happens again until this is done right.

-- 
