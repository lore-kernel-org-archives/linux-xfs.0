Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234000;
	b=0mmjFU/lDH6jHAroaUi61PQ99iubMewAD+y89xNdgHOnrOsdVXJMpyQuDS2Ny1EptDPE
	 fFaInongH2u70IbFgAeMI5bMLelpooq/BgDD5pMRCcvQYiid5hrmhtZJl0qiplJGzLw+9
	 XZtvPVKooiM6hFJkKbcyxhBAqDlfQM8J4B+o+/aypwywAgjoh9aIDBp+TW3HMoX/PofQj
	 8nXSNn9GOxK0WMFO+tqD7HZGfqm8ukGDzoGlDvD8bne12l319t5CrbDj4zwWSSCLA5vot
	 jNixCAQcmm6YUNA+dgcJhythdafO+XzZDmFPCYs0fe0eNISsFNYPzxYi8gX9POS25gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234000;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-SRS-Rewrite;
	bh=MqIhkBIUZlfrHe4v7XdrxU0pOrS3oIEs68W+PrjNlZc=;
	b=Mvn8gYQ13YltTw2cgJd5aGIO8qUXSEmJqkfsCZ1uvcCOdtrzZ5omXSUAACHLLrddVrAy
	 IQ5mivuKPwn5pXkpd8EkGEp8jKnrV5dHhsFzQ9jYWm/uPZ04WKMd+uNRMPuqj3prPgJN+
	 8BdzXvtALXifFTzwt4ip4Aumq2dIQ9TugXQx07D/IkggredwLAyNfn+e95l7hsVRE2eTN
	 hgNBzPzG4PM7N5O1uj1VAENSu8dkv4bEPRvMLKcrzRvRg4ru4og5QZsYgTTqLjJcNrrPE
	 D2BXAfAneMq85xeaEffni9gQLB3duu5J/J3x1bOrvxezmMIhOQKs5hEGcJUzubmGGfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b="xp/YUDMX";
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B931F606A327;
	Mon, 14 Dec 2026 07:39:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B931F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xp/YUDMX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=MqIhkBIUZlfrHe4v7XdrxU0pOrS3oIEs68W+PrjNlZc=; b=xp/YUDMX+yMznt+CkRfRvlpBjQ
	2bIztKTWIE87bPMfWp/iaGNb+AJceK9b+GHI0npiZjpf1iGESzJrEdFj+AVdMlTkapyfrFJ3qWF+T
	Hssr5IAFtveKhQXuGBALgP8opIVK0xG6bwLwS7WbDDPo6rTYz/xx9CCgRC5cdVC2FuN+RVyl95aNO
	8kN1JDBNCdFSAhkvRUV8iakM7YwNIiOBuHbzwOBVpqkO7zQpssPmA5J3VBWz8QH8hLj744HRSap22
	pFveAsd4MixwuzN2thw7JUdLFsUhk4G43wuMJ8nIutwXWCj9oRnCb5aLhx3+oVwTkzxe3XW0nEWQy
	+CXfJPhg==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0f8-00000006Whq-3Z4f;
	Mon, 14 Dec 2026 07:39:58 +0000
Date: Sun, 13 Dec 2026 23:39:58 -0800
From: Christoph Hellwig <hch@infradead.org>
To: Christopher Lusk <clusk@northecho.dev>
Cc: sashiko-reviews@lists.linux.dev, Christian Brauner <brauner@kernel.org>,
	Theodore Ts'o <tytso@mit.edu>, Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	Christoph Hellwig <hch@infradead.org>,
	Michal Hocko <mhocko@suse.com>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>, Carlos Maiolino <cem@kernel.org>,
	Andreas Gruenbacher <agruenba@redhat.com>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	Zhan Xusheng <zhanxusheng1024@gmail.com>,
	linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org,
	linux-mm@kvack.org, gfs2@lists.linux.dev, ntfs@lists.linux.dev,
	exfat@lists.linux.dev, linux-fsdevel@vger.kernel.org,
	ntfs3@lists.linux.dev
Subject: Re: [PATCH RFC v4 3/3] iomap: don't stop zeroing for a fatal signal
Message-ID: <ax-dTsRJog1QOGzu@infradead.org>
References: <20261212-b4-ext4-eintr-v4-0-08bf52277046@northecho.dev>
 <20261212-b4-ext4-eintr-v4-3-08bf52277046@northecho.dev>
 <sashiko-outbox-266837@kernel.org>
 <CALgo1C8bp-fQrjqdJ-WUecztyA7T86N_+cuWwji1AdmzBeT3gw@mail.gmail.com>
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
In-Reply-To: <CALgo1C8bp-fQrjqdJ-WUecztyA7T86N_+cuWwji1AdmzBeT3gw@mail.gmail.com>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

On Sun, Dec 13, 2026 at 10:25:17AM -0500, Christopher Lusk wrote:
> Carlos, Christoph: do you want that zeroing to stay killable?

I'd rather not have it killable at least for now.

