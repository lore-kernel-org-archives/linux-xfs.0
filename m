Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231994;
	b=gFwPLp+UcKMuynCeiT4owpkvBXXE28v3Yp8x243RU+BV9Nv/sjkgVmKyk853mddtMlbX
	 7nMod5NzqkHCv1nhAzbXZyjrXVfFPBHyRXZtaQoGbN8Qr4xdKIdXCMsRyPXJMAdOuS8V7
	 +VwkbjookFC9KZdWyhEbhZyFilUgZewbFCD1LAR8gk8Mv6SsZfxTSMdrW3FueO/bo7Sdo
	 Ag/so7t7MiS4EI7U7AkSn/EE5BtsObr+YQwDjPYyZSuxSsDn9WV8ByXLM+Obggp6xPxf4
	 rNOQrKbEX1iFJiCWw4z4d28T6PpA8GBzFtxauPwTleLwC23yXnPO6YrlvBIU/Z8tvvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231994;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=0gMM4brV41qPE6j83T/rZgulPN0WhKwi4vsj5DDLxkg=;
	b=giIuJmwgG2CqSdYyKMU9BJSt2XychjvR7fsTuU5N8ER8okULbeSfGRMC608PW0oFWSQX
	 WIX5273L9ZULGnquMbGhO8+SBYqSABhaf6nvLaeYsPc8TSheXfTHDGbOLJGPx2bK6sRW2
	 ea/MQy6jcyHPwMdexhSNAP+mq19Oql47tr5ifxZNXLfn2ErsC96j9dOGdoI6VBXpMGsbW
	 f4Q8dEesh6G0VH+roFU0cbntxppHZkz9d1um9sOy4Tklf1+u0e4rhXa25FW2y0oe50F29
	 llANSk4DghJvBX20HF1vl1UiwCbDaXuj8cYNEyecG/C44ddAI/rghL3fEjNAIXqbcRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5008C606A31D;
	Mon, 14 Dec 2026 07:06:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5008C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 93DEF68BEB; Mon, 14 Dec 2026 08:06:30 +0100 (CET)
Date: Mon, 14 Dec 2026 08:06:30 +0100
From: Christoph Hellwig <hch@lst.de>
To: Josef Bacik <josef@bacik.io>
Cc: Carlos Maiolino <cem@kernel.org>, "Darrick J. Wong" <djwong@kernel.org>,
	Christoph Hellwig <hch@lst.de>, Dave Chinner <dgc@kernel.org>,
	Jan Kara <jack@suse.cz>, Amir Goldstein <amir73il@gmail.com>,
	Daejun Park <daejun7.park@samsung.com>, linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] xfs: don't take the IOLOCK for POSIX_FADV_WILLNEED
Message-ID: <20261214070630.GB7781@lst.de>
References: <20261210-b4-xfs-fadvise-v1-0-2386dc16f74f@bacik.io> <20261210-b4-xfs-fadvise-v1-2-2386dc16f74f@bacik.io>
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
In-Reply-To: <20261210-b4-xfs-fadvise-v1-2-2386dc16f74f@bacik.io>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Fri, Dec 11, 2026 at 11:19:57AM -0500, Josef Bacik wrote:
> posix_fadvise(POSIX_FADV_WILLNEED) and readahead(2) wait for buffered
> writes to the file, because xfs_file_fadvise() takes the IOLOCK shared.
> On a file that another task kept writing to, 40 calls took 54 seconds in
> an emulated guest, and 0.1 seconds without the lock.
> 
> Commit 40144e49ff84 ("xfs: Fix stale data exposure when readahead races
> with hole punch") added it, but since commit 2433480a7e1d ("xfs: Convert
> to use invalidate_lock") readahead and hole punch take the same lock
> anyway, so remove it.

Nice one!

Reviewed-by: Christoph Hellwig <hch@lst.de>

