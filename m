Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237293;
	b=5t1ZNMPOvXatoo+fNtHMp2KFR+9mFj8Mvf1l3LylvuaWuNl1dG1HNprb0s7fqW0tQ+xN
	 /2BSIJDF4Jr5flnh45n0wzp3JQ7L2ULycIdKTRWd0KnvsKRfuxi11agwbfCocoF+csLXb
	 HtKjg4VlTwmr25gCa09h//4zMshGjCQdXR2Ku9jUilbg9vvxpCBcpMTt/EX/4UrWrEGth
	 A+1v/M0/K0E6XKEJytegDZU+fGaNDttIKW79F6vnAsWjPN42CXa6dsguZiMBsOQbKiHov
	 Oq2CBlCqvGVKG5DEX6J6fz7ivD9joWujTDkbBptYO9p8otE11ogZSPqoq1akJ45Klhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237293;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=rKI/wO+6P3GMICD/xcgqyOIXoHuCbngTqz417NmVv08=;
	b=LsMYuTgqydzYuE0uI0xJFJCEPv13xvtjNMLmwbIi/BatYoi7i+k+HC+0FtU07pw1FGiM
	 Iyyaui5OOzem3Y0fUdO9lDZEpuGx+GF/fv7UKZeju9qE5x1UUiKteFowf4XbTOKcgNshf
	 hM94JmyLG3spinoaNCJ8XLfERyeTyC8Ucru4rGJtlmwLAdGEoRH2tiQYsqpj6T+UxEf5L
	 e0mYTI+1FXHPPG3dhF69iMfvV3nKd5A8MqKNG4MZ52t9vHTOUDQJKvmXZQhzXUYqo3agt
	 H9+uHUDHzx/haYJCla0n08idzN2HMFdrw4kQTDjjQ4iZgcFr2/nd9sMo83eSH3ORSfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0F51606A31D;
	Mon, 14 Dec 2026 08:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0F51606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id A0A1668C7B; Mon, 14 Dec 2026 09:34:48 +0100 (CET)
Date: Mon, 14 Dec 2026 09:34:48 +0100
From: Christoph Hellwig <hch@lst.de>
To: Christian Brauner <brauner@kernel.org>
Cc: hch@lst.de, djwong@kernel.org, dgc@kernel.org, cem@kernel.org,
	jack@suse.cz, hans.holmberg@wdc.com,
	Kanchan Joshi <joshi.k@samsung.com>, linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, anuj20.g@samsung.com,
	gost.dev@samsung.com
Subject: Re: [PATCH v8 0/9] write streams and xfs support
Message-ID: <20261214083448.GA9610@lst.de>
References: <20261125083313.106334-1-joshi.k@samsung.com> <20261211-werten-distribuieren-sagte-71f8def036c1@brauner>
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
In-Reply-To: <20261211-werten-distribuieren-sagte-71f8def036c1@brauner>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Fri, Dec 11, 2026 at 05:29:01PM +0100, Christian Brauner wrote:
> I've taken this now but I looked through it and the xfs bits are missing Acks?
> Christoph?

Please don't rush it in.  There's still outstanding issues form Hans'
review, the zoned xfs bits are missing and I really need to do a proper
review which I won't be able to rush in this week.

