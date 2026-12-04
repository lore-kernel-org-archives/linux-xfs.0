Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383617;
	b=LaGscZ9oXJ+dfrnJG4d9tmti40jPhcKx0IP/f0z3Lyx/RFsKIwPRXBkysJ+eRoYOPU2u
	 ldTr2QYzmtS2wlhBst+pa5OKBSJuyY2gaj15EvMrdQfeyi65OVbLd41BEZLh2Kl3OEgZX
	 LDEHiNC923CyIk55y8Bk4AA9pjNJx09IrVz1Jx2ajqUQrWc0VP6WsnsckLT5eAS7FiIkk
	 HV/vUfzg2M3pE1B8bqMxnBzC+THjAwbTbTXfYJJgf1mzZ496viN2beUg53M0wFclS1VNE
	 9O4Fh7au1sSx0EWoDOIRJEWzVwIdG7+3EucQZ6iyXFH7CoAgePiIMh7M7213KufhoRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383617;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zWNYFGOfqOAk4T3vBz8NoZoR6VLqz4Ln+IQrQbdQGIY=;
	b=mdEdsAwi5HQXEJ85m2ljQ+p9OHIZ4l89juA/ppd6DWBimvLMewpH71J1jRESzghZ8SPc
	 wcMmo8hALu6GrXd3PQlPu1KQgmInxHSdk100yJ1e0vyBFA/LpAlaE5dfTw0xXBfIu4KKO
	 NihjiaXGPlm6C3wysZZXhX2YjN88AJm+FPeogfrQwfyO2izWIVRAz7IiUKtyG8Wg4wXbb
	 ydWNjQdT2qROB0/tUsI7l0lTKm7gG3TPEC685Zpdkzbn9VDXAsaUSURmvhTOdZUj9p95h
	 2lWXS0R1L8Ae6HpqjGuODLTcCVhxoPY/RAJTuQIErgOy0OvdoHOMvK4QL2HFWcfibUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kh+kW3k6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3703D606A334
	for <linux-xfs@vger.kernel.org>; Fri,  4 Dec 2026 11:26:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kh+kW3k6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18C6F1F00931;
	Fri,  4 Dec 2026 11:26:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796383617;
	bh=zWNYFGOfqOAk4T3vBz8NoZoR6VLqz4Ln+IQrQbdQGIY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kh+kW3k6zmPa20V9f6Js66KIyh1/Qe4pWskRkeobMW3Y/7U/qhDCKO87cTvt8FAnr
	 cmI3M2cFjIqUkcs9yj3B1TOjRnRJ4EPspSdT/lLGT3Oy0QWQ00i48lJShqcomSLZgT
	 +iYGaIaUPIF/zgrMzeRlWWq7tfIMSPunD/KUhnBXzL8KTnZmAEQEOyRsIaItGiNjr9
	 JVl6ZoHpdmcK0kBmUjzlSD/MunGcSvroQXy3GbF1JJOaKD4TP9PMFaX3DfjVRXKJv/
	 +6hD2w/SD6xEwVhdHMMca93RyyteaRF8UCeE7W0c9H3TSLu/njXfx/mtsijLX5ID1a
	 L7VVettSwPefA==
Date: Fri, 4 Dec 2026 12:26:53 +0100
From: Carlos Maiolino <cem@kernel.org>
To: Eric Sandeen <sandeen@sandeen.net>
Cc: linux-xfs@vger.kernel.org
Subject: Re: [PATCH v2] xfs: reject totally zeroed logs as corrupt
Message-ID: <axKjfQ9WjsokE7YZ@cronus.toxiclabs.cc>
References: <179633801253.494204.1100990545060336375@skku.edu>
 <e43ecbb4-7c36-425f-b559-6387fe912342@sandeen.net>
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
In-Reply-To: <e43ecbb4-7c36-425f-b559-6387fe912342@sandeen.net>

Just found this after my first reply.

> xfs_repair should fix this case I think, probably even without -L.
> 
> However, I think it's worth saying that explicitly, as we do for other
> corruption cases detected at mount time.
> 
> I don't /think/ this -EFSCORRUPTED return will emit any repair instruction
> in callers (feel free to correct me if I'm wrong) so I think it might be best
> to add:
> 
>    xfs_warn(log->l_mp, "Unmount and run xfs_repair");
> 
> as well, to make things crystal clear for the user if they ever hit this. And now
> that this is fatal, I think both should be raised to xfs_alert() rather than
> the lower priority xfs_warn().
> 
> So, I'd suggest:
> 
> +			xfs_alert(log->l_mp, "totally zeroed log is corrupt");
> +			xfs_alert(log->l_mp, "Unmount and run xfs_repair");
> +			return -EFSCORRUPTED;

			Yes, this version is much better than what I
			initially proposed. Give the user the
			information on how to fix the problem
			.
> 
> Sorry for the late review on V2.
> 
> Thanks,
> -Eric
> 
> > +			return -EFSCORRUPTED;
> >  		}
> >  
> >  		return 0;
> 
> 
