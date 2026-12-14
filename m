Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234371;
	b=ouwYJESE5H2jmanNP53PFyLL2fZJIt9yood5OJERmn11PX/3YvdyrfBPNOLWG4CScmW3
	 2sMqMATz5OoqWbyMsBf5eSIbAdPZ0qjzj06/zUwXBi5rpCUWTINKqj5vjAfob7wrC4xIl
	 lPRXyk+VY1G1FD0B7vdOeim9fA3I6WeMgniHju21RWAsfAFfflHr9Z/JmzKD1gXZHXfZd
	 iA44urk7/T2hwWnpXYZPNvSOCJQPedG215Zo/TfBi3gPKYfz3W5RLuKr32JF86uNN6tOv
	 FPRsDPglJso/rOtBPCGjXuU5IT0GIEJkBETT9/cWerbRlo+Py+D//M0/g92JoRl9NOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234371;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=Xbu9oVKr0R63DPsLCIh8ENe8yVyJFqQ2Gv3MJlPAbfxBiMfBDYdztbNsim9S0H/rTRz0
	 BJmFIaKeL4eUklDTlVGiUubXzLQuHXh+V2GA5sUy86UKP4jUaNQB6ccbumUVRtf3s7Hhv
	 AHXJKO2fnmGpfQ9Qt55eRz1l6BBLoRC3ANqNvHcrbcjlZM613gzudcsdAlA55lYUM3zSs
	 JTVxO+E8B5E2UJ7KFecjnzj8fIP+EpogFW81AlJjiQwgbY/dWEaoe8uWP8EyA32Vdnnuh
	 dJRi2o7LGImb4YKsAJ970PsJ71TDu7ipDLN6L/hTkHFhfhphvm1F+pH8tdt5PqaiDsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58BCD606A327;
	Mon, 14 Dec 2026 07:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58BCD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 06AE868BEB; Mon, 14 Dec 2026 08:46:08 +0100 (CET)
Date: Mon, 14 Dec 2026 08:46:07 +0100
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
Subject: Re: [PATCH v22 09/26] iomap: zero uninitialized region marked
 uptodate
Message-ID: <20261214074607.GB8589@lst.de>
References: <20261211233232.76047-1-aalbersh@kernel.org> <20261211233232.76047-10-aalbersh@kernel.org>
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
In-Reply-To: <20261211233232.76047-10-aalbersh@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

