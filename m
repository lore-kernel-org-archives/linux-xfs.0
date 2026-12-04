Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373922;
	b=KgD7sNYk1INds6mNUrCh/y4XHtzfT8+fkNcfq5wl0VPvSdsdT4Nw3njKzignYlbzCw/4
	 EToc6s1Lq0C25dUxRtzReDuXuLZraZtXXvCyt8ZVmeb+VWR98xIVEvOAbNoNphXpNDI5W
	 BLNrXrwTW4PbXmR00f7YzL5WSI90Pz4a83HlTQtEgy2b+w+KZ6VgUUE0xkBqp8+L5gb+5
	 Kbw3ZXh5stwxvdSe+BEgwZ0Sp0kGCOmktZN3JJ9wStxGt7Ba/lBEPIKNtS83FXJ/jlgNv
	 uZIkN5vzHwfR2QPxbrgmSRWk8nU7QXIYyK+TXFn3GCOCp4RPRHQPvvo/4Jw3MqTGRqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373922;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=QAY3/nhM7oy9ujiLOg7IxptrUZkvfJvsRx9GzteClaA=;
	b=FxDzUei6lmrlPx5KFr2RsTq9mVxMD1ZwIgqbbUKfHgQW8polpgBf1/dkcCA701BPADbV
	 tLhUhquCK6Krl6XipvutObSED9H/eOPgDBfX9NfwLdXo/0nyA6ZM625XmlyyPMo3mu7W5
	 u7IYhhqEbgOdIaI7GXWXix6r8THonPZQnXilQumWloMfTX0uQysSLaE4RjGd+IlTk7X0a
	 il/0RHvYQVyddFRBEXSVnWkzMG8CrzdrI8cCw0M6sD6bRUn79lzHx06oqSOEg8C3ihw4z
	 pPehS1YMf9llg59DJXLZVs9ZZCIghHKxprLduiM3XNJlqybE1uzY7EPzhKOt9rX3DPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27F09606A681;
	Fri,  4 Dec 2026 08:45:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27F09606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 360E968B05; Fri,  4 Dec 2026 09:45:17 +0100 (CET)
Date: Fri, 4 Dec 2026 09:45:16 +0100
From: Christoph Hellwig <hch@lst.de>
To: Daejun Park <pdaejun@gmail.com>
Cc: Christoph Hellwig <hch@lst.de>, daejun7.park@samsung.com,
	Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org,
	Dave Chinner <dgc@kernel.org>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Brian Foster <bfoster@redhat.com>,
	Pankaj Raghav <pankaj.raghav@linux.dev>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] xfs: skip the fsync flush when a later flush has
 completed
Message-ID: <20261204084516.GA19163@lst.de>
References: <20261126-xfs-fsync-flush-seq-v3-1-830f5dd79fae@samsung.com> <20261130125841.GB27971@lst.de> <20261204072352.4356-1-pdaejun@gmail.com>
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
In-Reply-To: <20261204072352.4356-1-pdaejun@gmail.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Fri, Dec 04, 2026 at 04:23:06PM +0900, Daejun Park wrote:
> > So the default log about is 64MiB?
> 
> Yes, up to 128 GiB. For a larger file system, mkfs.xfs 7.1.1 makes the
> log 1/2048 of it. On a non-rotational device, many CPUs can make it
> larger.

Are these tests on really small file systems, or using a VM with very
few CPUs?  Because I haven't really seen 64MiB log in real life for a
long time.  Including these numbers as a worst case might be ok, but
I don't think they are realistic in practice.

