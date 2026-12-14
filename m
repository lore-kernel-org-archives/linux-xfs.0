Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238230;
	b=L4gKj2DB+ozqV9URhoTLMd6i1+Z8oqBk84VWO94z2k+jDI0MAxQc5Rr4URWbiV0BwLBb
	 9XT8Lrt3OzkF7IUsiWrI75GqbB5YOGFFOsQkfd4QpepuRs3AmW8vWHmgVsmN0fKI31BID
	 wW376CyIATfoUYr0+t1JZKzXvVFBWwNEHesrwYQD5Z4H07etlHZo3bh6VeJ7A/L7fOL3m
	 5W0KoBCuy7XeJnfZy+lFHv3JMZ95LnImPcrEn9C0tUrNBchoajD9M/o7hcWvxv4k+t1k+
	 Wje/z6zxN0MelPrNqRtu/ngbmqHVfX+95xgq9v0aQtiYZS0sV5YEOsKo/6pEmaxJxhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238230;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=pouGHjPfUlwSMJwodXDzQecdK16cZTCejzBR8oEiWzk=;
	b=lyoITH+D2SW1MfBGQqgZhuSJFSQiebD2sXQkCGlsgLXQEBQwwi/5gb/5ljnNgsvzUSvk
	 pcVJNmdgLERt49Ym2pZ0zxZbANLILWOiSZ3QYQ4OoG1kUwFG7mqKNmhLU+0PB0UKkcxS+
	 73vsW+9nVzKyIVgCBAMq4Sqan2paPStGux77dzQbXXw11QAYAPyRlyRYibjEXFij765Qt
	 xtYLAWDWR9E6ckaeVk9Z7+z++z3LaNNBj+d6J2AXq1B65qpZY00KUMDz/22HOP4B30Y9l
	 yb9Oq408ncL2YOSVD5Gj3dhyFFjyJHgYmwgIUVC8Is0NV7Y/L9K65glDQsWw51yWXeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE563606A31D;
	Mon, 14 Dec 2026 08:50:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE563606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 67EDA68C7B; Mon, 14 Dec 2026 09:50:26 +0100 (CET)
Date: Mon, 14 Dec 2026 09:50:26 +0100
From: Christoph Hellwig <hch@lst.de>
To: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Christoph Hellwig <hch@lst.de>, glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com, linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org, vdubeyko@coreweave.com,
	brauner@kernel.org, linux-xfs@vger.kernel.org,
	"Darrick J. Wong" <djwong@kernel.org>
Subject: Re: [PATCH v6 01/11] iomap: add iomap_dio_end_io() helper
Message-ID: <20261214085026.GA10752@lst.de>
References: <20261211010633.502503-1-slava@dubeyko.com> <20261211010633.502503-2-slava@dubeyko.com> <20261211081743.GA28433@lst.de> <bffa4a4e70b859e9c1a28dad0d50c934c938508f.camel@dubeyko.com>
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
In-Reply-To: <bffa4a4e70b859e9c1a28dad0d50c934c938508f.camel@dubeyko.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Fri, Dec 11, 2026 at 02:20:16PM -0800, Viacheslav Dubeyko wrote:
> On Fri, 2026-12-11 at 09:17 +0100, Christoph Hellwig wrote:
> > As mentioned multiple times, I'd much prefer this to be called
> > directly
> > from the core dio code if no ->end_io handler is set for writes.
> 
> I am happy to follow your suggestion if you would like to share more
> details with me. Could you please explain your vision more clear? :)

Something like the whiteboarding below to wire it up, plus marking
the helper static and then dropping the iomap_dio_ops for exfat and
ext2.

diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
index f00b0841fdd0..b24aa7e446d9 100644
--- a/fs/iomap/direct-io.c
+++ b/fs/iomap/direct-io.c
@@ -120,6 +120,8 @@ ssize_t iomap_dio_complete(struct iomap_dio *dio)
 
 	if (dops && dops->end_io)
 		ret = dops->end_io(iocb, dio->size, ret, dio->flags);
+	else if (dio->flags & IOMAP_DIO_NEED_SYNC)
+		iomap_dio_end_io(iocb, dio->size, ret, dio->flags);
 	if (should_report_dio_fserror(dio->error))
 		fserror_report_io(file_inode(iocb->ki_filp),
 				  iomap_dio_err_type(dio), offset, dio->size,
