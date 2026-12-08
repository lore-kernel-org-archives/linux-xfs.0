Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725869;
	b=Ysv84mETghF6mNqOzpJ1c5e3/7nvSWicfTueFixFy2uZg9CiMf1ZFM8GGc1DLemNCKps
	 /QbHV7Y5sjUnQv+OMpXI8mzMSv8PwW0kmZYVdH6WCCAWyHByF+0/UeEGYA7czfwpckRlo
	 UzdaKUaPDrQatCCn0UC2GrbtTCE7P35YvilOXpYu+N4cFjfbv01pdQEfmQKREvsV3lYwm
	 lQM43WCm4+gf0eq/MlfWxtA6YQWxcWNrGaIxyeQ6H36lFDl/5mZw1AKyhTr7cnTV9fltg
	 4faYfXpr77NmwnT4Netz6O7Qm/Jm/9P+Tt666Suog7h2aTYZzu6tGo2qJp0fMiwkH5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725869;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=daE0Vq3qvZs4hLwy+07oTBIN8V/qe/M/ll/4An31zNcMIVPPirPM2vx22INp8bYgXQ7M
	 GOVOFVDN342GdXxZvkd5uwoDdntPJgeHxNiY1ZiVVQ2Aab6Uf+8x3L0x1mUIlXxxr/Ics
	 lOvai+0k3qXQpNJlqerpgxDhykLiVpwrLdbWli1D8JNxEjX06CFAM64ZylTyM/P77Dgti
	 i60PgXEDLBtiHNfVZ602a3/se293Fe6Vo6kSukibSPKcikyC76TpQf92E3BnxQ9EfmTck
	 PDIIh3/1OyqmDssGnJnPXHjj7RI/21SeroitG8K9ycgxiI+Nzg1V+PJfEmVrk7HV26A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A93BF606A32D;
	Tue,  8 Dec 2026 10:31:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A93BF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id C7B6E68D09; Tue,  8 Dec 2026 11:31:03 +0100 (CET)
Date: Tue, 8 Dec 2026 11:31:03 +0100
From: Christoph Hellwig <hch@lst.de>
To: ernest.borowski.git@proton.me
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>,
	Baolin Liu <liubaolin12138@163.com>,
	Christian Brauner <brauner@kernel.org>,
	"Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhan Xusheng <zhanxusheng1024@gmail.com>, stable@vger.kernel.org,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: Re: [PATCH v6 02/16] iomap: add a helper to mark a range of a
 folio dirty
Message-ID: <20261208103103.GC3525@lst.de>
References: <20261208-b4-ntfs-delalloc-fixes-v6-0-90dd30989711@proton.me> <20261208-b4-ntfs-delalloc-fixes-v6-2-90dd30989711@proton.me>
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
In-Reply-To: <20261208-b4-ntfs-delalloc-fixes-v6-2-90dd30989711@proton.me>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

