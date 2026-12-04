Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372774;
	b=KMS9ACJY5ZDnTMSd8hzgKPzPBLjK3tInSNVmuwSYvDAXmISKuXS8B+BTRVH67mLYYEmQ
	 /NijJcwqdeQkwLHa22cgQpojPLkc9DATJHfAC2DHUED7BNov0HrMvNkM2jerf0xdjRmnf
	 A9vABnjYmOe2LJKfn7Btr4t/NjDPP9VsrKe0rWkMx4IiPVvpiHyny2O/pYljiV4zXOLpp
	 icHoB/ZDQAObPmg113/EHneEQQHC1rConIWzoZDXOjIJ06/R2EhKh3mdBrn7rHo9KX+Bv
	 tbufZy8mf+IFIa0aaXybTmudwpQDCXbALXYME9QTSplDuz7AT83QIz2VDajt0mRXwPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372774;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=BGfFUu0I9lj6AYmHnItCI+QeG89IC7QZ1AA11AY1l6bPUnvEZR/oLCSsEgLhf0CPddxK
	 OfKUNN4lIjILwTcCRCX8BoG72in3kEltwJE88wVKwOC82Ydft2ga4OgfCIK2v9JZ0ZO0c
	 AsWuf2mQVFzR7Nzs8vAvWln2ihEwBvy7OiyqdQkn8CyQdlTrSVDfps1a23Vw7El5Z5vbX
	 IOkr39W/j2r7b3w6p9OY9VOEeJ4UZhJiP/A6pIIZrEJ/Ivo5WR0ldw3gmqBnXul46Pn6A
	 mqfUtHWcxGFkVEWL4+vkQ2LkfLDQcYqIAWFYdfa03zgcFDYAWvCdbnHOrE5CoYPMkpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DA87606A322;
	Fri,  4 Dec 2026 08:26:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DA87606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id E0EE368B05; Fri,  4 Dec 2026 09:26:10 +0100 (CET)
Date: Fri, 4 Dec 2026 09:26:10 +0100
From: Christoph Hellwig <hch@lst.de>
To: Yifan Feng <evanfengff@gmail.com>
Cc: Carlos Maiolino <cem@kernel.org>, Christoph Hellwig <hch@lst.de>,
	"Darrick J. Wong" <djwong@kernel.org>,
	John Garry <john.garry@linux.dev>, linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] xfs: don't reset max_atomic_write on a remount
 without the option
Message-ID: <20261204082610.GA17682@lst.de>
References: <20261203225201.52120-1-evanfengff@gmail.com>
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
In-Reply-To: <20261203225201.52120-1-evanfengff@gmail.com>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

