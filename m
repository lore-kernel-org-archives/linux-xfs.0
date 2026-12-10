Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921477;
	b=QHAZSUYhZyvgsHktK0duXkrD0MsaXyu+e/bKWGI1STYIt9pIIqeC8FUmcCwizS7g2dPr
	 byh2aBux4tAoPTU4xv+pStGMGFu3lz/inzC06f1kEN6LAhea71n1SWuIKNmTVcznkJF+Z
	 0c6Fg1nCrAtVQ8qyX2sx2vNL85KgJBYdXgwAqQ4niocZa2PF6X5gHXVOKqcmMuoiNcMOW
	 YDsnSjHpa6hrNYEhZxjGQmTEwWPCvsu/ieGrfGmi1agrI6gDQwVB+W2Z+sGbbZnKPgL+e
	 o1ERbelUs/MrWUG7PVD90OGukVO/lY7puN/cSBK+Jz5WFN1rm+ggi67pwUy3kG9s47A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921477;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MrL9KWTJpRE26FuASjoQ4EMKo5AV4RvtZIApqQJ0mEI=;
	b=k6tEqnygG8XGDSiVak7ukyEqEF8KBgTS3udF9vYAKWEJ+2V8iK2A7e4jVM6WfI9E5I7v
	 A0t1w4tnuJFgtI8MA5vC/c0XLNIUNgOGvLfSMJkgofs2komHCNl452Appas64KVSKgS8B
	 bTDesQiBR9bYJFGrju855So5ODmti7FjAAQ8Liu9kI5ndgR7VX4kRELGB3HnzTIB37U9x
	 7r6BEr3pUBtDB8cLIL5pfFUTtWNJQYigLban1bUBq5PpHpGNSXkARTrm24fHD2sbwmn4B
	 utgE+aQ4RHZ4Nu3//WU9IsTvwrD5so0HUWYZny64UC52TA3GT7zNPXSSlUmRbYJ617w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IVT7qUKT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3079A606A31A;
	Thu, 10 Dec 2026 16:51:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IVT7qUKT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 075841F00A07;
	Thu, 10 Dec 2026 16:51:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921476;
	bh=MrL9KWTJpRE26FuASjoQ4EMKo5AV4RvtZIApqQJ0mEI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IVT7qUKT1I9Tnj8JZW3caTAA0LljSlOs8WWdxxm6ZVr+zC01JH2oBYVRFx3WEHqyR
	 7O4ioZXCVpC7p8JAM7jKHNRfiumpXMWu+/V6CD/WbORjK/vBQyhYYPywkWppRXxawq
	 8kYCaPhg/uhU+opz7ypbFdtQQB/IeF85tM7geadDGL/6zPtPHNlS0KYk+zAMIzJQWu
	 gjQ/gqgoYw7P5/AQ5AqXzqlAbK/XHXVg4IIc2eJkA5v/f3vmjWT/H7HrHbjSBfEBcJ
	 maZae2658Lx57hZgwEZ7emrEO0C658nX2R7Q4QRQv4YAFDmcuNvKvpsdoPwrA+DSND
	 p06XSE1l1cd/A==
Date: Thu, 10 Dec 2026 17:51:12 +0100
From: Christian Brauner <brauner@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: Theodore Ts'o <tytso@mit.edu>, Carlos Maiolino <cem@kernel.org>, 
	Fengnan Chang <changfengnan@bytedance.com>, linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org
Subject: Re: optimize iomap simple dio reads v2
Message-ID: <20261210-bandmitglieder-ersatzlos-luftmassen-64cb7dcaed3f@brauner>
References: <20261204091101.2533591-1-hch@lst.de>
 <20261208080641.GA30525@lst.de>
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
In-Reply-To: <20261208080641.GA30525@lst.de>

On Tue, Dec 08, 2026 at 09:06:41AM +0100, Christoph Hellwig wrote:
> Christian, any chance you could either pull mainline into the iomap 7.5
> branch, or rebase the few small patches on it to current mainline?

Done, vfs-7.5.iomap is rebased onto v7.4-rc5 now.
