Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796693584;
	b=F64VWI8GJ9xH8HdZlIGCnWjhzQq7DUMmLu0Sv6ZBQDWyTo8cKDWl1NWaiWwvFtAo+mgW
	 2zeWUqAPIcXRueMVfSBRCSo3DWQiWSqQuVPk3hZaNio2Q2GUauCpUg4GRnS0oLFMD6nvY
	 caT5U4JQ/SkYflskjFDOqjeD2RccHG+hPmo5UdeNB0ebQkITYe38VXSc+8+KvbRnK7PC4
	 QXgWna0EK7iMpwzgXLZV/rgf392FK7E8DrUZ1pjmvPxTvafoCvplWuIp8TpLdY0vLaX3r
	 nv5nTbAndlrrT+Tc5i6MHODtvrsLKyhqMoHnJGI9BPyW5BL+ix9hJOvCQG6oE6tItug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693584;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=f8CLFwaCUvZHHvjwQLrTGCsm8e5+cWH2TUWBTzz8Xnw=;
	b=jYUrmndz6aDrVwiS8G2HNkrUJxRaf6lr4zEidjp5/GbDhoxdL5NAIq7OyNR+r1ULvZqc
	 Cz58nDsH5gUrSOVcjRawdElaIODKfumOuMTnOTwM5WQ7P8J8nfgh3MPa3iWsw0N4XmOp/
	 q/I+auoJT8sqecdJ44YQwPB5BrtL0+6kIPKMaFVU99RkecX5lfMSny6XMOCbur85dEQe8
	 UhgPAEarlR1DrBAO2K8QAoQDILPrJsH4PKMWZ3QgcgxTwoszjbjvhMls1HWOEA/O5Et+N
	 vXchuj3jE/ekr9CbS+RLjGAbrOt5Gnri/J++2Mf1/SVAO0vnO3TS/YaNYyhxXB/0Jaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vki3wVAb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA790606A31D
	for <linux-xfs@vger.kernel.org>; Tue,  8 Dec 2026 01:33:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vki3wVAb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A91291F0092B;
	Tue,  8 Dec 2026 01:33:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796693584;
	bh=f8CLFwaCUvZHHvjwQLrTGCsm8e5+cWH2TUWBTzz8Xnw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Vki3wVAbJhaiVlJK94G+o+DGrJQUrFv9zxTvZUiCzryK3boVICX8tUjv3UqUhufVz
	 HH4PM/W5ehUKyDhhBeUkHb3GAS0FqXUdgnCBLbJszPCrmS5vswPt+nb6KemVXXdlZX
	 Sauzg476Ua9NrvL1rsk0qdM1xAYIFNqakgDLiTlWgUo90tTKQAxMm1v/LlsK55jks6
	 b/+WEsz3p/TlYXTr3ALE/mo+w88qBps/Qsik7RhFhsIUYdIythlBwBOdtCPf2IHxvs
	 /fCN3t4WglVdEeUdXaIdYjTXleoZBtwnFSQixwlpKEqH8uHNqkepagNcOPje2HPhyT
	 5zTfZcpnfz25Q==
Date: Tue, 8 Dec 2026 12:32:56 +1100
From: Dave Chinner <dgc@kernel.org>
To: Anthony Iliopoulos <ailiop@suse.com>
Cc: Andrey Albershteyn <aalbersh@kernel.org>, linux-xfs@vger.kernel.org
Subject: Re: [PATCH] mkfs: don't use multidisk AG calculation when sunit
 equals swidth
Message-ID: <axdeSPRLuFPVjVpC@dread>
References: <20261204135516.20289-1-ailiop@suse.com>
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
In-Reply-To: <20261204135516.20289-1-ailiop@suse.com>

On Fri, Dec 04, 2026 at 02:55:15PM +0100, Anthony Iliopoulos wrote:
> Currently mkfs.xfs treats any non-zero data stripe unit as an indication
> of a multidisk array and scales the AG count accordingly.
> 
> Some nvme drives report the same minimum and optimal IO value (via NPWG
> and NOWS fields) as their preferred write granularity. For example, a
> single device reporting 128k for both is treated as a multidisk device,
> causing the geometry calculation to scale up the AG count.

In the past I have encountered hardware RAID devices with this same
behaviour, and in that case we do actually want the filesystem to be
considered a multidisk device because we want everything aligned to
the stripe unit.

Indeed, when you NVME SSD has a hardware page size of 128KB and
hence gives 128kB as min/opt sizes, we still really want to align
the filesystem and runtime allocation to that 128kB stripe unit to
minimise partial hardware page writes and overwrites....

> This prevents maximizing per-AG block capacity and can eventually lead
> to an excessive number of AGs for filesystems that are frequently being
> expanded.

IMO, if you explicitly need maximised AG capacity, then you should
be specifying that on the CLI, not leaving it up to the defaults to
do what you want.

> Fix this by assuming that when the stripe unit equals the stripe width,
> there is only a single disk member per stripe. In this case, multidisk
> calculation for topology is skipped to avoid unnecessary extra AGs,
> while alignment is preserved. Explicit stripe unit or width options
> passed on the command line can still override this behavior.

Because this is a 'personal preference' choice, I think the existing
default behaviour takes precedent as there are likely people out
there that expect this behaviour to occur...

Cheers,

Dave.

-- 
Dave Chinner
dgc@kernel.org
