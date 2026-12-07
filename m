Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656340;
	b=JEbdSuq+27T8C3Rqbexwr4qPSNk+nHHy6xcmcAabTqaK+AgvWKzpbFznFDTYVIJJTW0y
	 Y6TlThuQJvzgJzJ7woK+Ay/RcMG2zF0dwlZbxcQNw8uHZRLefcV5NyAK9BgAnUNzrvkVY
	 n+4ssKasFxz76ym7/IQRKPA0MqCWtBSm6XIb55/PpBEoK3K3hzpYlWj6+nTzWBvx1JtLs
	 0AAp7b9+RREkIT7Ss/NNpn2dAwkd0fEXTnxGfPEhliPTR/r4fOILcwxYe9SY1mu2ZMwUq
	 +R52T6O8M1qMSCvJOKnubxIVmuGXcHA5cgHcFkLI6R0IJaHP6Oz2hA4PG4ruLMiTR8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656340;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=xTyRQGYS9U2exWufUg+KU91vGM4EGfKItLPcuZA+I3Q=;
	b=Ucs8m0yRL90gjTvNZA5Cjp8O9cgNjnUDmj7dH/4hYBzpxU9b+HJ4pJB60pgVY/cYIlKg
	 zZAFzz0972qfjw87gepIvRLh7817svv+CwaJYPWiiHWsynyoZQ3KkwhkCI83R+8/SIf7I
	 tPObe6NsqaD4P15VCPFyb9IlZJXxbanBsGWLOQD/6w3Z7HpiPyg+iwtHInnjB5V5YqjYr
	 tR16tQ6wd9DhVbC9zeBXo38Ewthr2LCbTatllPlouiTh54uMj2Gms1+PopUb2Sn3wS4Ka
	 H/kWdNz/es0fF+DBrWYPCs1ngdEeueR3MUv3MfFNjEcGi5omJqkl9VHggTrpOGYbD9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=er80JIN1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E13BD606A683;
	Mon,  7 Dec 2026 15:12:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=er80JIN1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23B181F00A1A;
	Mon,  7 Dec 2026 15:12:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656339;
	bh=xTyRQGYS9U2exWufUg+KU91vGM4EGfKItLPcuZA+I3Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=er80JIN1/P800wcB9RwUJRXLqscMPKkafUV3515GjdrK61yhM5N6kgRc6gt0Gh5yL
	 GlgvO/iTstDLnwrHxglikN7Tk/NFnm+CXDZ83Mu4Lil5Taffk5wx0kM9975aYTBMhG
	 KmV8bupCdwv2nf8XW+ZEjrpOGpYEiSd7tYdtsCEWjcWZ8Eq3T6DSchXSdFaHvZQilf
	 y86PjlefH64v4drN2Zfq9KH5uB2n7cKbH5LBt2X6Puja1Ou9/Fvht0eHw5EnYhNsVE
	 6L6lCRj8ykxy6EMVrnAAmbxlRiFr+2FVtXe9v12h1J6VTJZc9wP9B7OmB8Ks71LDU7
	 iUqXSm6686bWQ==
Date: Mon, 7 Dec 2026 23:12:07 +0800
From: Zorro Lang <zlang@kernel.org>
To: Anand Jain <asj@kernel.org>
Cc: fstests@vger.kernel.org, linux-btrfs@vger.kernel.org, 
	linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-f2fs-devel@lists.sourceforge.net
Subject: Re: [PATCH v2 04/20] fstests: add FSNOTIFYWAIT_PROG
Message-ID: <axbMtcrBPJOfktCA@zlang-mailbox>
Mail-Followup-To: Anand Jain <asj@kernel.org>, fstests@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-f2fs-devel@lists.sourceforge.net
References: <20261130-f_fsid-v2-0-c11fd1a5eaeb@kernel.org>
 <20261130-f_fsid-v2-4-c11fd1a5eaeb@kernel.org>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130-f_fsid-v2-4-c11fd1a5eaeb@kernel.org>

On Mon, Nov 30, 2026 at 07:03:06PM +0800, Anand Jain wrote:
> Define `FSNOTIFYWAIT_PROG` for an upcoming test case that uses `fsnotifywait`.
> 
> Reviewed-by: "Darrick J. Wong" <djwong@kernel.org>
> Signed-off-by: Anand Jain <asj@kernel.org>
> ---

Reviewed-by: Zorro Lang <zlang@kernel.org>

>  common/config | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/common/config b/common/config
> index 69e5d83319b8..76b43b8c6ad9 100644
> --- a/common/config
> +++ b/common/config
> @@ -242,6 +242,7 @@ export BTRFS_MAP_LOGICAL_PROG=$(type -P btrfs-map-logical)
>  export PARTED_PROG="$(type -P parted)"
>  export XFS_PROPERTY_PROG="$(type -P xfs_property)"
>  export FSCRYPTCTL_PROG="$(type -P fscryptctl)"
> +export FSNOTIFYWAIT_PROG="$(type -P fsnotifywait)"
>  
>  # udev wait functions.
>  #
> 
> -- 
> 2.43.0
