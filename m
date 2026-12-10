Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916351;
	b=hq3UZ4G6rGY7WkFzRPkDJrwHUCwekIqGtQf0qaxcRk+P+bYAogymx3ITtyzVh7coshQ1
	 8nuiHo7t7U8oCUypmkXS4gyCk52RIjHEgdFJSMGQewgeAfaMQDb0j5Ez8x6KInOgEC0O/
	 8ZY0GxCti6Jbd+HQu1ZCMkcawDGI5y3M7V+r41ZsHssCdJX2Kj0h+QF8HtBCnttN4FLUN
	 X2KrvKL6pzfgcomMAx9n5MW+WN+I10VYGssLqLDsUu5uVEDphoWujcczVFv6LwlsprCH5
	 kSZyRN2T/Gv2coUKRdnxObNQvqyOwocDZTWfvfsCtBHiZgeuVDnYYARAEriwvCb/fvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916351;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=vhdrOWm8N3g0bglw0K0lcvcKUkOL5KqS8Wl5LOTLe+k=;
	b=BpYyD24T2Io2OVbr0iQ41zhlVZerF9du+mFqhQ6auUaZ67HDpZTo9uoIVC7Bk0u/Fyj2
	 GEi6c/rZBYQOetFo0d+rZgWgcGEZoK8CSd4Yhqfwq6Rby07e9sI0w+x/Tpe5KOCAgWiGe
	 q06sXEhorK0k/W1PQrWCs0IouPefGNkzWsMZ4qP3EusrM2OM+o4QrXQ9vW5LVrkmk7lxY
	 FEL4TMDw++l8o5UOnkp6r3z3eXtI3utsbBhgUh/qeJbLq7dek6TC3qWfvqZFPaKqLP+DF
	 abUMspgBvCo0EfiMUhL79qAgreAIyG/dqkI5ue1RgTBLjHM+NFjXKSCrm6p7G/BMP+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b="fk/gkkC+";
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F139606A327;
	Thu, 10 Dec 2026 15:25:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F139606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fk/gkkC+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=vhdrOWm8N3g0bglw0K0lcvcKUkOL5KqS8Wl5LOTLe+k=; b=fk/gkkC+KnQvdg324WHs5OBPD+
	5E832WmGaHXf+YJsN6zJ04vVVsm2kHj4Xy13H85uyRx6HtToZB/gmdCNU7AFfp8dlh/RlHY9I4S+B
	nuWTqFwJSmU3AqoiXJyMSNgUqziNrDuf++3d6Ztae0QUanhDOlAFtTJVWma4wwVksyV8NC1Jph7cd
	oz/2ncmSHDcWS1z9hxY9ZnwbEtDmgfjsUk4h2Efl02AwBUyMmnkkrdLs6fmfnQWEtRd+rXiaKWXtE
	YIQqndJdgszJd5eYkHrlp3mQmFUkDpPK2W/cUGa0Reene6+2mq2TggcxpY3ZLImqv/J6Oz0H9FJSV
	EpjJhnkg==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg1e-0000000FidY-0eZE;
	Thu, 10 Dec 2026 15:25:42 +0000
Date: Thu, 10 Dec 2026 07:25:42 -0800
From: Christoph Hellwig <hch@infradead.org>
To: clusk@northecho.dev
Cc: Christian Brauner <brauner@kernel.org>, Theodore Ts'o <tytso@mit.edu>,
	Christoph Hellwig <hch@infradead.org>,
	Michal Hocko <mhocko@suse.com>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>, Carlos Maiolino <cem@kernel.org>,
	Andreas Gruenbacher <agruenba@redhat.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>, linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	gfs2@lists.linux.dev, ntfs3@lists.linux.dev, ntfs@lists.linux.dev,
	exfat@lists.linux.dev
Subject: Re: [PATCH RFC v3] iomap: don't stop zeroing for a fatal signal
Message-ID: <axrEdoTIm1WjZWJT@infradead.org>
References: <20261209-b4-ext4-eintr-v3-1-9257e6d3c8ef@northecho.dev>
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
In-Reply-To: <20261209-b4-ext4-eintr-v3-1-9257e6d3c8ef@northecho.dev>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

Can you try to trim the commit log a bit, please?  It has a lot of the
usual LLM verbosity and would benefit from a human edit to cut to the
essentials.

> A question for Michal: commit d1908f52557b added the check so that an
> OOM victim doing a large buffered write stops allocating page cache from
> the memory reserves. Some zeroing is large too: ntfs3 zeroes from the
> initialized size to the start of a write past it
> (ntfs_extend_initialized_size()), holding i_rwsem, so the range is as
> large as the gap the write leaves.

If that is indeed the case we might have to pass a flag for those
callers while keeping it the default for everyone else.  Besides
Michal I'd also love to have the ntfs maintainers chime in on this
as well.

