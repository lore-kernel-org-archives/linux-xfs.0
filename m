Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285647;
	b=ZvZLa9zTe5YNBznzMXuirs4hkickxA3NHiGy9UuMkItEkzM+5Et2WRsi3hos161QuW+E
	 5ZsAk+D9e8uNSPfOuaydag2P6SwJvHgfaPTsJXbhsci+nQLIBUg0wa8LEO9KOZyhqPcRy
	 cAcCzb9V1rbFkeQSwFWBbW9XhO9ZQaGq8fwAeXSMpwmOE6yt/ZneWsdBLsBXqkRYgVCAx
	 O436nTtlXRBr28sUZpR0/wwQUDTCR7uo6CD3quoTKpNqXm7hS/hyDntOOC4zAK9RIrLJl
	 cRHqxM6EzooyvwR5GqpPP7xtHb61Y9oBGiNLPMF0lAUiKazb4h+WNuEe5yFkWPuqOMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285647;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=qtOgQEiDn9g/5rLONfs3wBxthmDpmPotnZNrff4KZGg=;
	b=rJGXSSHUVvn1M01F9mVaduy/kxJwpW82ffZqAPJhIIy58MUdzAOv3gXfXvvVA+dmCExY
	 Lbfo3+p6wIdFcPzd5aQUlRO2ZNr0a+raRTHcunHunSv5/YgvodEevedsZ4UlucH245bdb
	 C4ESHRMWL+ClkGWiyXCmbhmZzQGB5OYtF6JonQx9BsMnlFGmN2dyG5uKduVxYBQxGPdae
	 vmNGZRj3egkYpZj4CZQ7BHYH7QKERclasznndBn18cosPo6Gj+Q4Z3cgk18qSS/yufER3
	 bQNf1kAsESxJndHO3QmnucIZNKTI652ffL6IsK3WcE6drkPnlPGeGghATv5FcJeMRFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 814C4606A32C;
	Thu,  3 Dec 2026 08:14:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 814C4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 3A08568BFE; Thu,  3 Dec 2026 09:14:03 +0100 (CET)
Date: Thu, 3 Dec 2026 09:14:03 +0100
From: Christoph Hellwig <hch@lst.de>
To: Yifan Feng <evanfengff@gmail.com>
Cc: fstests@vger.kernel.org, Zorro Lang <zlang@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org
Subject: Re: [PATCH] xfs: test that a remount keeps inode32
Message-ID: <20261203081403.GB30040@lst.de>
References: <20261202210837.24902-1-evanfengff@gmail.com>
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
In-Reply-To: <20261202210837.24902-1-evanfengff@gmail.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Wed, Dec 02, 2026 at 01:08:37PM -0800, Yifan Feng wrote:
> A remount that named neither inode32 nor inode64 switched an inode32
> mount to inode64.  Check the option that /proc/mounts shows after a
> remount with an unrelated option and after a read-only/read-write
> cycle, and check that remount,inode64 and remount,inode32 still switch
> the mode.
> 
> Signed-off-by: Yifan Feng <evanfengff@gmail.com>
> ---
> Fails on 7.4-rc4 ("remount,noatime: inode64") and passes with the kernel patch, https://lore.kernel.org/r/20261130001917.56901-1-evanfengff@gmail.com . Asked for by Christoph Hellwig in the review of that patch.
> Found and written with the help of an AI coding assistant.

Looks sensible.  Maybe extend it to also include the max_atomic_settings
and turn this into a more general remount test?

