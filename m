Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798405393;
	b=wDs2yJCtUmTV9ud5sgQp9ybLMkauD5nY48c34z9eDmf61uxTMzx78G/M0J2C4nkUra1Z
	 VTaQGPQlyQsVstExM6aYkIFB8c11R5XrBcieZ3Yz483vh4L8IMKujkws9hE3Z5B2eVARA
	 c5C+CJ2K5Mgxr5eX5SAF4z7yNMKoWNgBP46Lo4/6UJG6eijEIwHM3lEMs4A34SusXsPyL
	 akBN8yzLfsN8igr1znr+6QQMfpQklU0CCq1VEBSGMxI1xa/8h5bOLbmIykIpZOHFWxsZ+
	 nySuSV2MDe9HYZTgFvfSiSkgZ56EbDzqqu2fwCASoaDWrby4mrV9r9caDrU6mKisilg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798405393;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EOnq1YJTXH28uqcMrfPujaCCWq6gicWrSJFE8Wud8fY=;
	b=1xVavf+ENzMql+tdHnWLt3M5Y6HANI+waiIcbv7Ub3NnGLspshZDHqN8jHuFxGtH7sZP
	 cuKzMTfUOOnzOCenYFf69mMnrtpdEKgVCLEapCy0OuYo6H8r5n31EEnABpHbMbKWB1qpJ
	 C00tRWccDCTq3n3zRfXM4DvyRGAvAPRwE1fms2BwhvsG5j8pQYsb6zEXougLKPwzHey9Y
	 bRcb9rX5ceMQcDqcWWHm15nK85IbRh7aL1OVWB/1+U/tIEOTAc6SLNuuWDg6j4adlUED6
	 euxjpW3r3edLSc3Rb9XIrQhM8gH8JymAjEDGlrDzTI8SRW9TUz1j6dGWNTc4X0gzBug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ninDWJDt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 968E7606A31F
	for <linux-xfs@vger.kernel.org>; Sun, 27 Dec 2026 21:03:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ninDWJDt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BFF11F000DA;
	Sun, 27 Dec 2026 21:03:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798405393;
	bh=EOnq1YJTXH28uqcMrfPujaCCWq6gicWrSJFE8Wud8fY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ninDWJDtIrDR9jX+bTgtu6+EdGfOtGyLwe7oytB9sDJS4iWqNH5OqQKDy4gufFgit
	 7Mst8POc03OXe6mZu3hjhftKysFpIs5rImckerEuHe84RXDWBZS2Nb+3Pzdgvhw+Gw
	 ZkUPt6VA93JFdnE7rTyzpmjXFMArWI+ueOufqzwPysC2fFEzgahxuzLqGmMgq72oUF
	 B2JKtRh8tP4fBqk0z7/z+VYQp7pAh+frcnBbsuh7tKkB5AVCngvS5keHsLUMSh71fW
	 HtKqq9wNTXzgakMLulJa2a6G31RqnJPu54xLrCKL+/ttJndzB0Hr23f1Z1zbqjqCp9
	 Q7FR6mANfBAHQ==
Message-ID: <sashiko-outbox-289797@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] xfs: move LSN checks out from under CRC checks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Sandeen" <sandeen@redhat.com>, linux-xfs@vger.kernel.org
In-Reply-To: <20261227205522.1136213-2-sandeen@redhat.com>
References: <20261227205522.1136213-1-sandeen@redhat.com>
 <20261227205522.1136213-2-sandeen@redhat.com>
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
Date: Sun, 27 Dec 2026 21:03:12 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] xfs: xfs_btree_fsblock_v5hdr_verify() reads bb_u.s.bb_lsn not
  bb_u.l.bb_lsn
- [Low] xfs: missing Fixes trailer for commit a45086e27dfa
--

commit 51474526abac23c0cbd02820f1fecbde6c5b203b
Author: Eric Sandeen <sandeen@redhat.com>

> xfs: move LSN checks out from under CRC checks
>
> Today, xfs_log_check_lsn happens together with CRC checks, in
> xfs_btree_{ag,fs}block_verify_crc() - which means that a failed LSN
> check will report EFSBADCRC, which is not accurate.
>
> Move the LSN checks in with the other header checks, which will lead
> instead to an EFSCORRUPTED return on failure, which is much more
> accurate.
>
> Signed-off-by: Eric Sandeen <sandeen@redhat.com>

[Severity: Low]
This fixes the inaccurate EFSBADCRC reporting on failed btree LSN checks.
Should this include:

  Fixes: a45086e27dfa ("xfs: validate metadata LSNs against log on v5 super=
blocks")

> diff --git a/fs/xfs/libxfs/xfs_btree.c b/fs/xfs/libxfs/xfs_btree.c
> index e03b83b1d9b2b..6e7a98363dc11 100644
> --- a/fs/xfs/libxfs/xfs_btree.c
> +++ b/fs/xfs/libxfs/xfs_btree.c

[ ... ]

> @@ -4831,6 +4823,9 @@ xfs_btree_fsblock_v5hdr_verify(
>  	if (owner !=3D XFS_RMAP_OWN_UNKNOWN &&
>  	    be64_to_cpu(block->bb_u.l.bb_owner) !=3D owner)
>  		return __this_address;
> +	/* NB: in-memory blocks have 0 for LSN, which will pass */
> +	if (!xfs_log_check_lsn(mp, be64_to_cpu(block->bb_u.s.bb_lsn)))
> +		return __this_address;
>  	return NULL;
>  }

[Severity: High]
Should this check block->bb_u.l.bb_lsn instead of block->bb_u.s.bb_lsn?

In long-format btree headers, bb_u.s.bb_lsn aliases bb_u.l.bb_blkno rather
than the LSN at bb_u.l.bb_lsn.  On v5 filesystems at or above 2 TiB, a valid
long-format btree block whose sector address exceeds the current log LSN
fails xfs_log_check_lsn() and forces a shutdown on write in xfs_buf_submit(=
).

This also leaves actual invalid LSNs in bb_u.l.bb_lsn unchecked.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227205522.1136=
213-1-sandeen@redhat.com?part=3D1
