Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237913;
	b=XqbYh5x4auFjMJRNeMr6lggcxz9QkFwDauiZ3LYiFrF8jmjCN+PQiJzlqhz19m8KNnl5
	 +AfGKhX6po2/hhmS1kBrmnosWwHoDbZ0yWwz5A/Y2V5GuKCFGZO2MRTRcASGlqIQxYO+/
	 +Ln4Rt0aDdp4YAT4tm++jGGSW/dcvmmMl+tmpRyb+BFaj3lOcmOzRuoSLshGw2doP1YFE
	 16PrLhj8W7i+2EEJyEcBoTQwGXOM3N8Nov1Sf4BfCaQ8kfbsXipBIHXHkM9Fi3qFoZLFW
	 SvYBaR+mLW18PvUi02UQqOc17PYoc8t53a7MDd3+lq0Ja0yoA6Y35hXEAXhKSZFYNYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237913;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GQuCwF1ouMXNVsWfSV1b4f0ojN+JOT+SeLgEI6CPZgs=;
	b=5O7VPpkh3jw+n/FtcyWU1/3BopxOK/KJXgf4GmN3iyy95xAr8yqwaGORJdP8YtVEAOsU
	 hRe2mKtES8G0nKaxHBk9BmmqAt8tVqjuR3cpJg/P2k9XYq5ZYihxG7Byz0mdNszpwVdNy
	 c3BOALd0SjuEtMu0Y/+3utc5F1CInGuueVZQoNYR40dS/zbVYrciA/m7K3piUEKnycMo3
	 kIXebVJbsvZYa4rNFxPX3Yq5wbyXsa+oqJrCz/BkyaKEWzdDsrBfHiFY7uzE13FzYwPZw
	 CRdSH9SNHA1Alhw/mg74MS6dzNVDtxma18+560c21kHPqT3llZw3S4RaaCToB/i497w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BtWS/Pv5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE1E4606A32C;
	Mon, 14 Dec 2026 08:45:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BtWS/Pv5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4F671F00936;
	Mon, 14 Dec 2026 08:45:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797237913;
	bh=GQuCwF1ouMXNVsWfSV1b4f0ojN+JOT+SeLgEI6CPZgs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BtWS/Pv5OMQeN8F83QmR4qkUMQcwC3utW0pxfR50MAZC+75KafLNQHPTEqUEvAPEO
	 2v/+ktmEZTeM6RARLbOYXc20jdgk8DXpENZMnZnB58XGZBJfCHHEEEgaDmXcm3Afnq
	 juZA0ONPJHD2xGvnDDxtw7LnQ0x3czo16M7pZU96auZ2A4qHiWVE4Bb8dqIOxZwcG8
	 PL+nWaPfL+3aTl56HrT8q40jF7lK+khTnWRb1dNxo4DIO0SFhNO1kJ5lGtkO4qNXU6
	 y9p18yW7z+4pkomTWkjJqrWQYkNY8RP2fuOM1+q+qUKG+qKewv5yxc9IeZEPfmKVzI
	 9/CfHFjeOKfPA==
Date: Mon, 14 Dec 2026 09:45:07 +0100
From: Andrey Albershteyn <aalbersh@kernel.org>
To: Christoph Hellwig <hch@lst.de>
Cc: fsdevel <linux-fsdevel@vger.kernel.org>, 
	linux-ext4 <linux-ext4@vger.kernel.org>, linux-btrfs <linux-btrfs@vger.kernel.org>, 
	linux-f2fs <linux-f2fs-devel@lists.sourceforge.net>, Eric Biggers <ebiggers@kernel.org>, 
	Carlos Maiolino <cem@kernel.org>, fsverity <fsverity@lists.linux.dev>, 
	linux-xfs <linux-xfs@vger.kernel.org>, Christian Brauner <brauner@kernel.org>, david@fromorbit.com
Subject: Re: [PATCH v22 04/26] fs,fsverity: add I_VERITY_BUILDING inode state
 flag
Message-ID: <ax-kdI1FrU4IVEkL@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
References: <20261211233232.76047-1-aalbersh@kernel.org>
 <20261211233232.76047-5-aalbersh@kernel.org>
 <20261214074455.GA8589@lst.de>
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
In-Reply-To: <20261214074455.GA8589@lst.de>

On 2026-12-14 08:44:55, Christoph Hellwig wrote:
> On Sat, Dec 12, 2026 at 12:32:10AM +0100, Andrey Albershteyn wrote:
> >  	trace_fsverity_enable(inode, &params);
> >  
> > +	if (fsverity_is_building(inode)) {
> > +		err = -EBUSY;
> > +		goto out;
> > +	}
> 
> As pointed out by Sashiko the unlocked test is kinda racy.  But with
> the new locking from Eric, we probably don't really need it anyway.

Yes, but make sense for me to still have to return early. On a large
file calling enable() again would return immediately instead of
waiting for the original enable() to finish and then just fail. The
early return here is probably a much more common than the race found.

> 
> >  	err = vops->begin_enable_verity(filp);
> > -	if (err)
> > +	if (!err) {
> > +		spin_lock(&inode->i_lock);
> > +		inode_state_set(inode, I_VERITY_BUILDING);
> > +		spin_unlock(&inode->i_lock);
> > +	} else {
> >  		goto out_unlock;
> > +	}
> 
> Not sure if I missed this last time, or it is new, but the structure
> here is a bit odd.  Please stick to the normal goto on error and not
> hide it in an else:

sure

> 
> 	if (err)
> 		goto out_unlock;
> 
> 	spin_lock(&inode->i_lock);
> 	inode_state_set(inode, I_VERITY_BUILDING);
> 	spin_unlock(&inode->i_lock);
> 
> 

-- 
- Andrey
