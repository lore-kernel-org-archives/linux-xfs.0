Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131614;
	b=vZ4XV3ERxAmbkMB0tgGwLEyn6UgWILivmTT4xN4kzTHGZKUmyOlAoTGtTwXwFN3N/dLJ
	 VdW10P9QnyEmv6HTCclG7uzyIomsTOAyeL5NIoS8sJxse5yQdX63a4tfCUIoLy3oPFGHJ
	 +rI3GCXRZh3j/90L7muBkttMjZWfuAXRHIeIAXNL/eSctnTjHxVXmEo8mRsqpMPzK7Mph
	 C0BV/6spxhSledbcKWrY2eIcSLi9l7itd4/Ep4z/GENte3SGlJZR/AXhvew+VuwtKl6i7
	 LZgxAG8HVxhu62ZV9F3gT9yGLkIGl3IC1TJMmdbQaYW0ap5Zp4CGg6Dlf4XxavpHZbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131614;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PeukzAy3OinYo/uxNU+V4DL3LGziEp/KOKQm1ed62y4=;
	b=WkKg8HvvGj0M/oassk011pUt1lQG8rLIwXgYt1kfXBe/lQB+CfL72WHWoWlAqxiTBha2
	 AHuRwG77vW+DtJZHV9tsGroqeiizPHwGLX7MzzrQS4Bve6zt9QFlUPJTUrXZgW/Y83lae
	 dcJUmxSvU99wi0t4QdysSaWpcWtDglZa8ElIy6uic/I5+HYn+2lxagHwcx9nC3CddqCus
	 uby+p9x6Nmegocfb1SJ4gl5Yya2DkQ5mQBicHvAZB++KuZrzqcC9d9/D3BcBmUpgQ0CfN
	 6Fu7ao36ajBEo9XLcMR2rb0vqJziImRixAmmEbiR7vPmUaS0Pa1aSpHE+h6UH+53R8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AeS8A1K6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4745606A31A;
	Tue,  1 Dec 2026 13:26:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AeS8A1K6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A82801F00893;
	Tue,  1 Dec 2026 13:26:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796131614;
	bh=PeukzAy3OinYo/uxNU+V4DL3LGziEp/KOKQm1ed62y4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AeS8A1K6V+4GW7mwtskh4HcRnMt8lxeaWTdNKO9g7FDBYSMbcuKafp1KcTC7uppav
	 vAyzGSxDVuCf4x5te2LlZiCfyIRNYBd8Us7qdg98qPZnC+nNoubfn5/l9fSMMNE1tM
	 YIr7IWn+HZCVbSPIsn2+mrLTFO5BP6vWBdcGlL7D6kuMTRTVooUGwplXziS29IAhIE
	 hZUxjejNJRIl7iwiUA7NFmnH/q5EfCVkvmJCdz1sOZskkwaldPf8WtJga0+YtMmSTc
	 Sd9WH31wmJ1DN7IylQ70TOSSfCm32NI5DCPxc09y/LHKGUxSWnp8Vn0qKqalpdNWZ8
	 3tC0SreGTOoAA==
Date: Tue, 1 Dec 2026 14:26:50 +0100
From: Christian Brauner <brauner@kernel.org>
To: Fengnan Chang <changfengnan@bytedance.com>
Cc: Ming Lei <ming.lei@redhat.com>, Christoph Hellwig <hch@lst.de>, 
	"Darrick J . Wong" <djwong@kernel.org>, linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-ext4@vger.kernel.org
Subject: Re: [PATCH] iomap: disable I/O polling when direct I/O must wait
Message-ID: <20261201-dagegen-dorthin-feinschliff-8edb53131611@brauner>
References: <20261201034922.203226-1-changfengnan@bytedance.com>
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
In-Reply-To: <20261201034922.203226-1-changfengnan@bytedance.com>

On Tue, Dec 01, 2026 at 03:49:22AM +0000, Fengnan Chang wrote:
> +	if (wait_for_completion)
> +		iocb->ki_flags &= ~IOCB_HIPRI;

One question. wait_for_completion can also flip to true after we've
already submitted, no?

* partial -EFAULT with IOMAP_DIO_PARTIAL
* -ENOTBLK fallback

In both cases it's set after the iomap_iter() loop.

By then the first bio might have gone out with REQ_POLLED. Can't that
end up in the same stall? I might misunderstand.

-- 
