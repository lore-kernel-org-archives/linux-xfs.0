Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124829;
	b=1zQXzdHL7UvxIq3kHtwYF7Je/BxEj1HIaq1hCor0TCxLSwaA3rAi7PkFp1cTc5m69WAD
	 YGawDEsnQ5pyo6iELmhvcAnrlYzQSJIg5/h2QTaL2B3NyEFcWu4SBlWBcEw+/ydHMweOr
	 4FhyC1IP/h9H/+q6+z4+9Q13Lg6+6tNj7D2qzEuAMdLsow3HZcKkWPbzm8qmqOWmfb0je
	 Z7mFmvrY1Yo/o0kwZ35L0g2VMvK3Su0lza6Z805An1LXOAxhjakcJAxdbhtoXSSYg/OOS
	 JeYk1IFl3+UsB2JxpIhkj3TgRuGyAm9N4fwwVTjte0wWpeYpq/ivRYEX4HqZS/dp74g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124829;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mnzzC9Kc+lGNJ6q/sLZRclFhGFq0GRLU3/vFymf1yOU=;
	b=QWOl/yJY+/l8vos2N5/cDeaPnVJFNZwcyziJk0nY07m70Jdb67Xtdr+EqDQ+YSuB82Yw
	 mYMyiw4CS+kc6kgli8CnQa9Cp/70wJI2WOWf6pqq/y/aIooh80wLsnIAvOTMYHw5DDfkn
	 Qhq18CFqjgpXocotB/eoMmVzg/XADANW9W6GtWOwDR1c5Tb7KNJobuEaw05OVHaH30Q/H
	 bDDKbNDRPr10R3I0d8dfO3nmT8oGfzp4qdfYVGTsLbETm0aHZc4I6r+aTChRwLmsVd4tA
	 771FdyMZ+5LRTAnuET7W70/umRynNMuZcL4WDkqCm793f2+oPk6OIIT1RU3wTmOhNqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UHaVddBj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52DF0606A31A;
	Tue,  1 Dec 2026 11:33:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UHaVddBj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DDA51F00898;
	Tue,  1 Dec 2026 11:33:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796124829;
	bh=mnzzC9Kc+lGNJ6q/sLZRclFhGFq0GRLU3/vFymf1yOU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UHaVddBjWVcvv0vDIgwRwqcgZQQoPn8f1jZhRDNkyJ5zpzvM8vuFZP5d4GAOSjWv8
	 WCSB/Cix5ewre/o7RGI4h/2V/PXD0U8i2IZn7+uQyTtFyMphWG82zBdmz0NaAZ8Qm3
	 I33VDG9g/FYUlO0pBeudKpp21C/N3QPDVbzi56eJ4iv1U4Sk50S5V0rbea9mD1BobX
	 VS454u+OGpKnZNwcwVzx0fLrWXH3gQ+A8vEQ7wKQp5CumAtZ9ZyjRFDsvy6apsH0ZH
	 R5+Tirec7xkMUpZWUrR2CRR7qT6odQ6tlg+T7kjyH6nhlOyq0wPAhsBjPjzN82W6H2
	 zKz2yQfmtrPPg==
Date: Tue, 1 Dec 2026 12:33:43 +0100
From: Carlos Maiolino <cem@kernel.org>
To: jianyungao89@gmail.com
Cc: linux-kernel@vger.kernel.org, Alexei Starovoitov <ast@kernel.org>,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Yuzuki Ishiyama <ishiyama@hpc.is.uec.ac.jp>,
	"open list:XFS FILESYSTEM" <linux-xfs@vger.kernel.org>
Subject: Re: [PATCH] xfs: fix typo and wrong terminator in xfs_attr_remote.c
Message-ID: <aw6wly_3sGky-9Ic@cronus.toxiclabs.cc>
References: <20261201085747.1855-1-jianyungao89@gmail.com>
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
In-Reply-To: <20261201085747.1855-1-jianyungao89@gmail.com>

On Tue, Dec 01, 2026 at 04:57:44PM +0800, jianyungao89@gmail.com wrote:
> From: Jianyun Gao <jianyungao89@gmail.com>
> 
> Fix 'Ox%x' typo in alert format string and comma-terminated
> assignment in xfs_attr_rmtval_set_value().
> 
> Signed-off-by: Jianyun Gao <jianyungao89@gmail.com>
> ---
>  fs/xfs/libxfs/xfs_attr_remote.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/xfs/libxfs/xfs_attr_remote.c b/fs/xfs/libxfs/xfs_attr_remote.c
> index 7cd3f2de1a80..5e3e06d17d61 100644
> --- a/fs/xfs/libxfs/xfs_attr_remote.c
> +++ b/fs/xfs/libxfs/xfs_attr_remote.c
> @@ -314,7 +314,7 @@ xfs_attr_rmtval_copyout(
>  			if (xfs_attr3_rmt_hdr_ok(src, owner, *offset,
>  						  byte_cnt, bno)) {
>  				xfs_alert(mp,
> -"remote attribute header mismatch bno/off/len/owner (0x%llx/0x%x/Ox%x/0x%llx)",
> +"remote attribute header mismatch bno/off/len/owner (0x%llx/0x%x/0x%x/0x%llx)",
>  					bno, *offset, byte_cnt, owner);
>  				xfs_dirattr_mark_sick(dp, XFS_ATTR_FORK);
>  				return -EFSCORRUPTED;
> @@ -536,7 +536,7 @@ xfs_attr_rmtval_set_value(
>  		ASSERT((map.br_startblock != DELAYSTARTBLOCK) &&
>  		       (map.br_startblock != HOLESTARTBLOCK));
>  
> -		dblkno = XFS_FSB_TO_DADDR(mp, map.br_startblock),
> +		dblkno = XFS_FSB_TO_DADDR(mp, map.br_startblock);
>  		dblkcnt = XFS_FSB_TO_BB(mp, map.br_blockcount);

Reviewed-by: Carlos Maiolino <cmaiolino@redhat.com>

>  
>  		error = xfs_buf_get(mp->m_ddev_targp, dblkno, dblkcnt, &bp);
> -- 
> 2.34.1
> 
