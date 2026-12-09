Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801315;
	b=fwDMMJC/t6H54K7QsMwvAQyszn60EozWy7s23oD+GU1nyhUsJxckuNap04j3Q6oxTCeM
	 ijCvVhH8Si9xIV9Bw7aJhZM7JLVc9Kwq+muT9nF4ymN3qyHSsHWAafIRarSDwZpcq2mRE
	 Rx1Xh2vVsUssEyoLOrkWs2LV2q1x1sgy8oZ35UucEndg256s5P06zoIevVGSkDIyC6AxH
	 HrQcuVbBY7yBnJVG+Tz322D7eAUiyPhSew8HJ73KyBxjp2qq3v4+0MDPYdxRMc8T0B3FR
	 QH6HIatbjEoj4PLbS82AqLob9PiT43lTsXDfaW7Gpru/kQtPiF1TQomc9EBy0XsgCVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801315;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=Gq6Ey0hL/h20o/gcYQ4KQ4JQpGyCd2cZjLH/cUMJKxs=;
	b=4pMMUQkvRHB+bMrVuRLveqrAeTtw9yNkjkfnj5VThWJL2ryWtqJEU7Z5lXITeaWQGCjE
	 aCW8MEceXbYRJ7T8njXO8oV23tQ/4PL42z4enqk9asaEY0H/l1U2P8eCk0Vt8xpV58r5H
	 GJPF15ySrs3+3VzhjKUq3cxAqTweb+N1W35q2WCRP5CKexqQ5S7Up4B8tlCOqDE+unm9b
	 vwcIw+dZoSVKyCgmPfdnxvS7do3EjCdkjKh0stHu3GPjMBjbxrDQ4afifxn7CIqOhm4nP
	 IAWeCOD9eYrhclNZv2D39/7eGK585TdAPW3WosatracWkoM6Ss3sDGQJ3b4JH6nEBHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30D0C606A31D
	for <linux-xfs@vger.kernel.org>; Wed,  9 Dec 2026 07:28:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30D0C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 8ADAF68D0A; Wed,  9 Dec 2026 08:28:23 +0100 (CET)
Date: Wed, 9 Dec 2026 08:28:23 +0100
From: Christoph Hellwig <hch@lst.de>
To: cem@kernel.org
Cc: hch@lst.de, linux-xfs@vger.kernel.org
Subject: Re: [PATCH v2] xfs: define a new xfs_zone_gc_chunk_class
Message-ID: <20261209072823.GA25190@lst.de>
References: <20261208143409.264119-1-cem@kernel.org>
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
In-Reply-To: <20261208143409.264119-1-cem@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Tue, Dec 08, 2026 at 03:33:42PM +0100, cem@kernel.org wrote:
> From: Carlos Maiolino <cem@kernel.org>
> 
> With this class we can create tracepoints to trace different periods in
> the lifetime of xfs_gc_bio chunks during garbage collection processing.
> 
> Start by adding a chunk_start event triggered right before
> submitting a chunk for reading.

Why does it need a class vs just a single trace point?

