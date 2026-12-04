Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796362386;
	b=zpD9l1T94YHHyBz6jD6p/1PonQIsLfcSGRUBWqvgrNZnoT25pmD3N3beC9uOSMnyyMLZ
	 N0b9F+gvfEAiqNMdEcjw3yeHSjbtyj/D+wTNGbSytQ2kt4w+eC0bwWVS/1oevtzA/C4PK
	 xut9mlUQDByikax0OHDW9n1T/PIBMEjz2ZxRFJx18rbAUommVOuFP6+wcxJ2cLOSQrXMo
	 se8hnaSY0BXBqa7qt50+vpO7sVLLcHFINSxdKZK7VnTRAm5Nuz+ts7EQl688P8bNZMxlq
	 65DR5GZGJ94rMXaKFC5A1Mb0I1uUv7p5MhTGkySBwsW0cb3FGKiWvj+4sJQLyoJ0Hag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796362386;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=7AL0HEZRW7mKXuu/9ULw+cRD4tun9Ku40ZIO0Z9jdNo=;
	b=bfdaPIyTHdRA2PVXbUztIZFMnlE4NbzwuJm78R6MZzDFKvL5dL3Sqrx71Mg5Ordx2K8z
	 UXIR+uG4h7haIYXKrS+7uaqfBz+lq6MPxRBL9IdIrpbs8jIGbd8kdD3S3M57uMyJfLQY0
	 RmewumcSCpG6HL6WuddAF/GRc7+r9FbgI4sEcWmXY3DqQ3peRQztiVXG4Mbzma92s837D
	 CkM5S+pv2bt5++qo3JJ0w57trR24bab5rasLvGhTwR4MCVcF4pbhqu5K0u6gOVrtn2NcG
	 oQ0LHMDoQCxGwqdZonbM2Af8Ye0jsv352udBu85u12yOc+aLPGS7qOMNnUXp0PSTdHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sandeen.net;
	spf=pass smtp.mailfrom=sandeen.net;
	dkim=pass header.d=sandeen.net header.i=@sandeen.net header.a=rsa-sha256 header.s=fm1 header.b=HjmDQp0x;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=XKe24ENI;
	arc=none smtp.remote-ip=103.168.172.153
Received: from fhigh-a2-smtp.messagingengine.com (fhigh-a2-smtp.messagingengine.com [103.168.172.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 254C3606A322
	for <linux-xfs@vger.kernel.org>; Fri,  4 Dec 2026 05:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 254C3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sandeen.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sandeen.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sandeen.net header.i=@sandeen.net header.a=rsa-sha256 header.s=fm1 header.b=HjmDQp0x;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=XKe24ENI
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 26A241400181
	for <linux-xfs@vger.kernel.org>; Fri,  4 Dec 2026 00:33:04 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Fri, 04 Dec 2026 00:33:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sandeen.net; h=
	cc:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796362384;
	 x=1796448784; bh=7AL0HEZRW7mKXuu/9ULw+cRD4tun9Ku40ZIO0Z9jdNo=; b=
	HjmDQp0x+tK/D2OgKAiV1pxCqBePSEiW6vAq+frlq8MFVBghfIQqB8Mwllw+tPq0
	bakck7W7IVJZuX7VocoDU1jtecVrMeadCfEWB3R7BR+h3EcYTKWmuaNpTvHqkFR5
	oTgYGmJKGVkDzg3lFfwx8LeOzbp8RitZUsst52cqt3DH8v8LVwGlxE0zMyilU+5I
	i7wKZTdRpaNz+UBTo2DzrLFacdNKrTKy2QqhauVbFDfeZXVj4Mso0P0J6TZeBrJ+
	afGocjqt99hPwJSqhA4OGThoy1s79hWoBQHooJAsyUB9N3sEXsXPI9H6f0Sgt9MX
	LskBhPi2xJC/UdfSVlQdJA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796362384; x=1796448784; bh=7
	AL0HEZRW7mKXuu/9ULw+cRD4tun9Ku40ZIO0Z9jdNo=; b=XKe24ENIO2U28ls6k
	zk2axEdYgO/KHsec/wlB+gzernmYreCjsOMv+dPfOwzy822ncNwpsST7GV/q31Mr
	8Y8IHecQ8XuZRdhYOhRKZb72fi/Hqv5XGOz8yLzlRJwf4E1FM9H0fohIbqVTS/Ir
	UXo41HWs9gL3zexqHr3GM6J2qDSiiySRTieRsVucqRjuG7r34qij/Dz74RbqZ1Xr
	+DaimyTuNXbu7s82vjMQWWxRXE6zKa9Piz+hbAY7ngQ/s/p/wTKE84mh8SkTHYGQ
	U+tGN5qABx2QrbSFVx8fWXOmluBdrqLE8RUdHrk1TgncVYQU2g68pJ+urp5v7Fj/
	+Pqlw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=sandeen.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796362384; d=sandeen.net;
	mf=PHNhbmRlZW5Ac2FuZGVlbi5uZXQ+;
	rt=PGxpbnV4LXhmc0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:yUq/rrFPlgjbvaxw1pMZbwzes8PhmeH0fXsHHbw9l/Zdz1X
	G0d6ZV/jFjHP8sRGxdVgen8sHi9HFwT3ZoitEpdJrNFrIyWvhMR7eklbf0n8bRLZ
	gYxHFTfJ2NFcHA+Up2d8lhRzb7l0AJJKmPZYhn19QYawDKmbIN8aaW/2U7l4r29W
	XeoOs7LrzuwAnu+Ay9RPerXljhXuKqnOerrOtXtOHI70nfMNpTPbx1778ZcxwhCm
	NH1QFTYUwWJwDcK8GtbMHqQlxc1Wy7+f4SebFozKgN9w+a1l5ucJYK+fKsR50ES5
	DawuIBdXh7H40Y43MsjX1b6tlExz6N56IVQgTZg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=content-language,content-transfer-encoding,content-type,date,
	feedback-id,from,in-reply-to,message-id,mime-version,references,
	subject,to,user-agent;
Message-Instance: m=1; h=sha256:EBUSe3AVl3d9qD3ORIuPZv0D0VBqva7f6hhbLjbfFFs=:yykBuhtcdoUHk7lIwHY0Z62HyefFAohjQU2vUtpLKbI=;
X-ME-Sender: <xms:kFASa2yE-E9Am1LoaifLE_I_vgQLtUS23P7Ho8h68PkOypPfgqJAZQ>
    <xme:kFASa5N--bXCJKGqVB2vQ8cDXfNfVTLpQP9H06DjCIYNpMJeCjBEv36-6fqpI-vHP
    xKq_K_zz2M7WgN0AqIaxfhg3uoX057G8YHVTfDTy7ct6bMILD7MZCjQ1A>
X-ME-Received: <xmr:kFASa99hmUhOwjzWZcgF_Vj2Lj5MHI13c-TsnU4mZMs80G4UW89cxpRa-QDCKMwHzhgiOM2ucQ2ah4qY1A33--VL>
X-ME-Proxy-Cause: dmFkZTGwFDhFZdf4HqEfggiFKAYk+NJJ1PJyF+PJSpugcJfwWvnP668I/pRjIK/0daKarw
    E+mziJWm/Gv2gnCkWqYw/QpLj/vZDlREFDSjNs435xRhL94B0uFIavwaSiPbJ2KaRgMw9j
    DFOHa5zDXQM2kZfuxFMsnoEQ1D+leDSj1O5ue2TlJ6prMS0QXDhaUNXnfiuEJ1naS+1ejO
    y6sHwXp4IU98AjFNVhrv28eq48aW51eS5+tx/E2JOUMjn8kWCASuEwNlkquMsEMv46fGjQ
    3HnGXSKHz7bN06Q/zOXsnl+5rhldGnrxaUB0gY7/x8z9+AfGgMqfFchMwgH24mPz7b1Aea
    gnMJ7BtIZOoYRuR9UxREypkZUoo2liAtxPUEjRLE+oHpjXEStTl/q37wgFSBiQeWxWV+gU
    Kg3EfdzSqRhFisi2rwrv0do37ddEdEGYIWwXXE2cA4tb3lE7CKgoHapAzltEGi3I6j611c
    8C/L71WzwmJrAsdkhhTykODzEPkAYtaAYmAANm9D81BjF5rTuvE8ckUHPMkHuTI3/8H39T
    4GgdYXu2HqxE0J8aUnyrSrJ1hV4rGWNHx7tZ67g+83CojEdRfw+sdAn/QUc2xj1Mva2T8w
    qlX1pRSD+5q3E1EjoZZ20ixRfat3SL/KvidtxgCk99eHFOwKztYp9cKrVtqw
X-ME-Proxy: <xmx:kFASaxqHRru5wYswnpDSurGboh6Ptup87pUznctbniK5J0NHvc36cw>
    <xmx:kFASa37XhdMt31u4yv6vsZH7t8H1fePdLaxvWhEU6xn4xCIP94xmVg>
    <xmx:kFASa5Phav3vDpBO67bqKpr1hOKtIjiLN3bH7gx8erBJhjlF4qiLAQ>
    <xmx:kFASaxMnr2lurO20Jaw5LbmEvruVnSP0XkK4fX0o4g4WGUEINP5lxA>
    <xmx:kFASawzRsnMSyBJG0GuHdr9d0cFvP2fG99hLBX3vPYrAnSvrVszWsMZg>
Feedback-ID: i2b59495a:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <linux-xfs@vger.kernel.org>; Fri, 4 Dec 2026 00:33:03 -0500 (EST)
Message-ID: <e43ecbb4-7c36-425f-b559-6387fe912342@sandeen.net>
Date: Thu, 3 Dec 2026 23:33:03 -0600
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
Subject: Re: [PATCH v2] xfs: reject totally zeroed logs as corrupt
To: linux-xfs@vger.kernel.org
References: <179633801253.494204.1100990545060336375@skku.edu>
Content-Language: en-US
From: Eric Sandeen <sandeen@sandeen.net>
In-Reply-To: <179633801253.494204.1100990545060336375@skku.edu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 11:01 PM, Kyuwon Cho wrote:
> xlog_find_head() accepts a totally zeroed log and xlog_find_tail()
> returns without a valid record header to pass to xlog_set_state(). This
> leaves the in-core log state incomplete. Since grant heads started
> tracking byte counts, the stale AIL head can make returned log space
> underflow and cause later reservations to hang.
> 
> Linux mkfs.xfs writes an unmount record containing the filesystem UUID
> to every new log. A totally zeroed log is an ancient IRIX format, and
> there is no valid record header from which to reconstruct the current
> log state. Warn clearly and reject it with -EFSCORRUPTED.
> 
> Fixes: c1220522ef40 ("xfs: grant heads track byte counts, not LSNs")
> Suggested-by: Dave Chinner <dgc@kernel.org>
> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
> ---
> Changes in v2:
> - Follow Dave Chinner's suggestion and reject a totally zeroed log as
>   corrupt instead of initializing the AIL head without a valid record.
> - Rebase onto the XFS for-next branch.
> 
> v1: https://lore.kernel.org/all/179621433268.2670992.10410960334637658373@skku.edu/
> 
> The issue was found by an LLM-guided test generator that we are
> developing as a research prototype.
> 
> A reproducer is available on request.
> 
>  fs/xfs/xfs_log_recover.c | 7 ++-----
>  1 file changed, 2 insertions(+), 5 deletions(-)
> 
> diff --git a/fs/xfs/xfs_log_recover.c b/fs/xfs/xfs_log_recover.c
> index 457617979668..32a6a6983a47 100644
> --- a/fs/xfs/xfs_log_recover.c
> +++ b/fs/xfs/xfs_log_recover.c
> @@ -518,11 +518,8 @@ xlog_find_head(
>  
>  		/* Is the whole lot zeroed? */
>  		if (!first_blk) {
> -			/* Linux XFS shouldn't generate totally zeroed logs -
> -			 * mkfs etc write a dummy unmount record to a fresh
> -			 * log so we can store the uuid in there
> -			 */
> -			xfs_warn(log->l_mp, "totally zeroed log");
> +			xfs_warn(log->l_mp, "totally zeroed log is corrupt");

xfs_repair should fix this case I think, probably even without -L.

However, I think it's worth saying that explicitly, as we do for other
corruption cases detected at mount time.

I don't /think/ this -EFSCORRUPTED return will emit any repair instruction
in callers (feel free to correct me if I'm wrong) so I think it might be best
to add:

   xfs_warn(log->l_mp, "Unmount and run xfs_repair");

as well, to make things crystal clear for the user if they ever hit this. And now
that this is fatal, I think both should be raised to xfs_alert() rather than
the lower priority xfs_warn().

So, I'd suggest:

+			xfs_alert(log->l_mp, "totally zeroed log is corrupt");
+			xfs_alert(log->l_mp, "Unmount and run xfs_repair");
+			return -EFSCORRUPTED;

Sorry for the late review on V2.

Thanks,
-Eric

> +			return -EFSCORRUPTED;
>  		}
>  
>  		return 0;

