Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259195;
	b=XJWhYnqb385UYKsbIgpDXGqvqDNChUUmg1nmD8kjFV4KRV51E0Sc8IaPaRITOjDCCIoO
	 aTpe1BNnAh7akDu1uq1tIyRQsOeiC9Uu9IniGq9u1L6689F9Qa3rOaPthPJn2+uPMPlXZ
	 uKwOvDvm6LsvCs0We4gjJi6m14j8tIgHjAMGDyRQgzeuQLUicdW7xdpMzRqnrUBpO4VEw
	 DowCU9NYE9ZBXgMr98GTvKdaLIwc7zYMHBYanep4YHwTlHEoAiZX2E+k2YBYzqg4VduUW
	 9HirU4YK3iWHzhwYi2Nrt9WH1hFFw0AQiB3EI41TEB51we5FMJTJhu4FS5+wA6I04xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259195;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2auOZ+hSZKFRhkS97DOpNUOvhsjPgYwZrc7uMOrK+pI=;
	b=cfswPsSL+ick7DqbF6Vxo4z2Ckfs4lvRfiNVxFd60vYu0S+HIN+1saUaXKdtO9/AQ42z
	 gsmwM2/sW2qCrkJr92DWqMrT9R+S+gl+agWdOZoKBe6QnATqgNWplRZhRGqODUJqgsuD7
	 2yHixWCpNks/UuctyU7gDwrJ9AVLnJe6aH260ng91kr8ykCGaKcTbw62mFX6ukJQA9IHH
	 Ow/BHsySbkCSkp4jeoe5D445RLvcYYGchIwshWReifJNtEeZe46Z2XPLGpIBycRy1szmf
	 FnESvUvY+C+xJB9Y4U4g1kpnwWijcNgaUJQhyCla3FTrfjor9UdwdatSqfoJVHhWs1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TwVpnwJv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E294F606A339
	for <linux-xfs@vger.kernel.org>; Mon, 14 Dec 2026 14:39:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TwVpnwJv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F97A1F01567;
	Mon, 14 Dec 2026 14:39:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797259194;
	bh=2auOZ+hSZKFRhkS97DOpNUOvhsjPgYwZrc7uMOrK+pI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=TwVpnwJvV/mSwmYUzzQLOI1lpghVzljc//9f0G+++g/fqU9mBYDzIRQQt1mZn4Ccy
	 YzRqUgaEVBcmpZRzEp8kdbBB4K8qgaiBZ5TqclMGauaXkMeBcQC+ab9MX4sdLDJ+EZ
	 XBe/nZJtwo3c8Eln3XDLaYK95gvMvy/ZHbthKutnApSQVAyV+yoaI2UyehrMxXk0X9
	 l4uCvaee+8nBAabQHa+Z0ZF8nf7ROTqClOkfGul1Go+Rl8e+hqZpuaq/i2wBI0SAgx
	 17QCki0jt0OIiO947PBAZTWXvhWPrcW9bRTj5/sjJNRkhmUa5+/hNgBfF87XOWW6MB
	 VvdE4XBXOXNjQ==
Message-ID: <sashiko-outbox-268731@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] iomap: don't report -EINTR from direct I/O to fserror
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chris Mason" <mason@kernel.org>, linux-xfs@vger.kernel.org
In-Reply-To: <20261214091555.2643-1-mason@kernel.org>
References: <20261214091555.2643-1-mason@kernel.org>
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
Date: Mon, 14 Dec 2026 14:39:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] iomap: filtering -EINTR in should_report_dio_fserror() hides
  bio I/O errors
--

commit 65b93f8b00608dd94dc9cb9cebda592d0f21492f
Author: Chris Mason <mason@kernel.org>

iomap: don't report -EINTR from direct I/O to fserror

This commit adds -EINTR to should_report_dio_fserror() so that direct I/O
failures caused by a killed task do not trigger fserror notifications.

> diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
> index 1326cb0af0d32..073b599e20937 100644
> --- a/fs/iomap/direct-io.c
> +++ b/fs/iomap/direct-io.c
> @@ -103,8 +103,9 @@ static inline bool should_report_dio_fserror(int erro=
r)
>  	switch (error) {
>  	case 0:
>  	case -EAGAIN:
> +	case -EINTR:
>  	case -ENOTBLK:
> -		/* don't send fsnotify for success or magic retry codes */
> +		/* don't send fsnotify for success, signals or retry codes */
>  		return false;
>  	default:
>  		return true;

[Severity: Medium]
Can filtering -EINTR here hide real block-layer errors from already-submitt=
ed
bios?

If a multi-bio direct I/O submits a bio under the plug and a later
bio_iov_iter_get_pages() returns -EINTR when the task is killed,
__iomap_dio_rw() flushes the plug and calls iomap_dio_set_error(dio, -EINTR)
before the in-flight bio completes.

Because iomap_dio_set_error() uses cmpxchg(&dio->error, 0, ret), a later
storage error in iomap_dio_bio_end_io() (such as -EIO) is discarded, leaving
dio->error set to -EINTR.

With -EINTR filtered out here, iomap_dio_complete() skips fserror_report_io=
(),
so the storage failure is never reported to fsnotify or filesystem error
handlers.  Allowing bio completion errors to override non-reported submissi=
on
errors in dio->error would avoid masking storage failures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214091555.2643=
-1-mason@kernel.org?part=3D1
