Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260647;
	b=wZcSeLkzG1avSDhtxYt/1xoliUmT/gEAbKBSdZ4LsjMJcaWeBZyfa+7BDcHgCU5o6XgK
	 HabuxlLKtlGdx7ZgA4jeE/no5wTOVetOJ4EqcYFvG/+B1G5OsBgAB+yuwaxZK6URuElOg
	 lyKbSU6NykLzoNUQjKqqUyL6C5+bWyQiotIWZDH4FBTRgNq8Wl9hLYQgJnQrhDvTNqt5h
	 H0dkZQKhLX/O1p+BEYYf8iA8SS598CD/qYVqmjCiWob3zQuOkro2pPAsmKZd/JYA4yfga
	 zo/kLfX1FYu3eMKJieXiWPMWrvdEavEdCXdvxCXErHqKYx6zZ5EGScSyQdAv4WRGgvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260647;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=u/BaEldl/n7nsc8RzSEvTFJoorLgScGrbmDqDFyQHGQ=;
	b=ZdHshAYZplUQQU14vj1fB8cwC6Sbe+EUKOGdMDtNJxmrf4oTA5c1VI8GRn0zOu28cgNb
	 I5IQ76FwKl5tblvyRX904qEBp4WrKCqPnhhX9zj8acX8LbMfhEZypVn11DpgVUi4/aSIm
	 gOZCL5mnmTbn8Xkt5eyeXSnGNEYZKOMX01efMpbxEeXKATqdpv5OrYq35jaYNUjoV4mLf
	 25n7/U4EW2Cus3OJdGU3ZBLVD6lpB5P1WcK6g6z4Nz/7uCGjZFw+UiquwyvwH2xVrdcvH
	 OI445l5dr7BHWk5fF1OrW+dyS3xYedisx2CnSPBqtOR0pIl2oUYCrW3tbdGIQZfXuEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E876C606A32E;
	Mon, 14 Dec 2026 15:04:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E876C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id B797468C7B; Mon, 14 Dec 2026 16:04:02 +0100 (CET)
Date: Mon, 14 Dec 2026 16:04:02 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chris Mason <mason@kernel.org>
Cc: Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
	Ming Lei <tom.leiming@gmail.com>, linux-block@vger.kernel.org,
	Carlos Maiolino <cem@kernel.org>,
	"Darrick J. Wong" <djwong@kernel.org>, linux-xfs@vger.kernel.org
Subject: Re: [PATCH] blk-mq: only pass BLK_STS_AGAIN to REQ_NOWAIT bios
Message-ID: <20261214150402.GA2911@lst.de>
References: <20261214091556.2677-1-mason@kernel.org>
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
In-Reply-To: <20261214091556.2677-1-mason@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

I'm still not really sure we want to I/O fast path to deal
with buggy drivers, at least outside of debug builds.

> ublk and loop turn an -EAGAIN from their server or backing file into
> BLK_STS_AGAIN. That status is only valid with REQ_NOWAIT, but
> blk_update_request() also passes it to bios without the flag.

Very odd text.  No server for the loop device.  But this is a good
finding - lo_complete_rq should not call errno_to_blk_status as that
statuses really aren't good mappings.

> The downside is the lost retries.  Filesystems rarely set REQ_NOWAIT, so
> most direct I/O to a file now fails at the driver's first -EAGAIN, even
> with io_uring or RWF_NOWAIT.  On the raw device, io_uring now retries at
> most once, because its retry is blocking.

Huh?  Returnin EAGAIN for !REQ_NOWAIT is a bug.

