Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234301;
	b=CIEW0qkPr5R+hYa17cYhHmRsD2hhgSCOyZqQBl6hLztPPYaS73y/JkRevOqLBNfA69Uz
	 pLcjfmLzNwWpskSMkofB0XQEeTnI5z/SbkF1MBleyQ9XbtObMI/K2tFxwX9/ftVE4t8vC
	 UNqsyVJ55d/4EBCRMQARCyq0Ve+spBk49MP9TmI8KxMFkL7g1L190wM6E1j/jQ29QBd+U
	 gx623E3ERzITkel9jkCp/Kg1Jxqu1KXh7E6uciaIStv87JCuOINhxQ0Q7KmiSkkiY0vwl
	 d8nUa7UKPT5nbmbiY9VvgHeNGYeFJRnrmX4agYkLFX2anGtcN1ZqJ02224Nv58RzbRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234301;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=lu82gg87BV+XYI3n3YL/2MXbRgCw04q2tMDboPrItfk=;
	b=D+EmqWsqCaa7olI9d/aURmziFAsdhTR6cTsg6k29/LBYNbM6ntBhAUfDvylOYNWwkDje
	 UALp7Gx1KIOjBMTBPW9Tekj0scnoQ3AyxWgkMnjeNT37Gr8UabOAmBxw/1Prcen5PaZjU
	 ERDfSnHd525dTkMEixkl1bswvzrt6XB9l203rFRC3aYTT69Ay1in0idEDoSGnaMWf2Kv+
	 4XlgXiXYAyhzyp1HwAeMK7RqWXOIQEmf1stt512fRNqvoXDlSM9hOvUg8EVMvs6Yw6dmB
	 6Vf25ivWoB3Joqa4AjOg3kHDsWh9hlGhHnJMkzJFJq13EPfnVG5xx30+z1FwWfSRwcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21686606A31D;
	Mon, 14 Dec 2026 07:44:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21686606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id D78E568BEB; Mon, 14 Dec 2026 08:44:55 +0100 (CET)
Date: Mon, 14 Dec 2026 08:44:55 +0100
From: Christoph Hellwig <hch@lst.de>
To: Andrey Albershteyn <aalbersh@kernel.org>
Cc: fsdevel <linux-fsdevel@vger.kernel.org>,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	linux-btrfs <linux-btrfs@vger.kernel.org>,
	linux-f2fs <linux-f2fs-devel@lists.sourceforge.net>,
	Eric Biggers <ebiggers@kernel.org>, Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>,
	linux-xfs <linux-xfs@vger.kernel.org>,
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com
Subject: Re: [PATCH v22 04/26] fs,fsverity: add I_VERITY_BUILDING inode
 state flag
Message-ID: <20261214074455.GA8589@lst.de>
References: <20261211233232.76047-1-aalbersh@kernel.org> <20261211233232.76047-5-aalbersh@kernel.org>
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
In-Reply-To: <20261211233232.76047-5-aalbersh@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Sat, Dec 12, 2026 at 12:32:10AM +0100, Andrey Albershteyn wrote:
>  	trace_fsverity_enable(inode, &params);
>  
> +	if (fsverity_is_building(inode)) {
> +		err = -EBUSY;
> +		goto out;
> +	}

As pointed out by Sashiko the unlocked test is kinda racy.  But with
the new locking from Eric, we probably don't really need it anyway.

>  	err = vops->begin_enable_verity(filp);
> -	if (err)
> +	if (!err) {
> +		spin_lock(&inode->i_lock);
> +		inode_state_set(inode, I_VERITY_BUILDING);
> +		spin_unlock(&inode->i_lock);
> +	} else {
>  		goto out_unlock;
> +	}

Not sure if I missed this last time, or it is new, but the structure
here is a bit odd.  Please stick to the normal goto on error and not
hide it in an else:

	if (err)
		goto out_unlock;

	spin_lock(&inode->i_lock);
	inode_state_set(inode, I_VERITY_BUILDING);
	spin_unlock(&inode->i_lock);

