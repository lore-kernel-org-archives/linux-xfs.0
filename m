Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796972499;
	b=mU4E/6v0xYW/AE7jBl5I5+zGzOKz23TZhF3SZ0YSekbXyyzxTcqPew9hhCNfo55kj34I
	 T/Ug8F+KawX0lJdAotGgE482qgIhsQBsTKNBotlFB0Rc3+uY5pou0irRao74Bk8WxblF6
	 KHkkSKthwdiX184vWgxGIHdec1Goov/hRzeV/+UWvRInrfMUy2yCr2JXASjwrAJMeFSxU
	 DOK1CoyexmjccqayMMWguwidGXDTVp3d9Mak6PWs9qT2WagLwmMPKQIncb5mxK6+lqnry
	 TPUzN40IsRxMPqHIk9JnBJsn+DLUbdB9HV/TmagvXidFD+9eUrdCDy+lGaWsdXFsaEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972499;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=SRLTiXTX9O6qCzQ8YMeOdxgpAn8iL4VoIiLJHGxKr38=;
	b=dSu8RzQoqPKsH6X4BdlQSwMHPhK8YWE5NaW/QjrNf4RZAuoDhIYiNei7A6Oce5vz8MJv
	 ewHUKjfiC9tn29lAfyoA3WvqdX169kWL6qTo7wpekA5gH1I1o5ISUx+bQ9E2+u3uRg7JN
	 SB9QON2S5NzvNU2oI6Su0w7H+ig9/DXkk+BurQZOf5nzHqtcTOCRlSd6Bghb7rRrLQPfK
	 N3BKQ/J/epZTEvvmXb4P64xLRBWc8j2VL4EK6OGYh4ow8zxaqsiUNolvC6d4Bz6CRYK9u
	 r0MV+XT6ArcM3YAOtrDddqqBrh/xSmPlF3Df0B6abvDd7+9ZEfqd2ky4sGQt3wLlThw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAC9E606A31A
	for <linux-xfs@vger.kernel.org>; Fri, 11 Dec 2026 07:01:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAC9E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id BFD7768D32; Fri, 11 Dec 2026 08:01:34 +0100 (CET)
Date: Fri, 11 Dec 2026 08:01:32 +0100
From: Christoph Hellwig <hch@lst.de>
To: Carlos Maiolino <cem@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>, linux-xfs@vger.kernel.org,
	hans.holmberg@wdc.com, dlemoal@kernel.org
Subject: Re: [PATCH V2 2/3] xfs: define a new xfs_zone_gc_chunk_class
Message-ID: <20261211070132.GA27360@lst.de>
References: <20261209141256.327679-1-cem@kernel.org> <20261209141256.327679-3-cem@kernel.org> <20261210145611.GB6812@lst.de> <axrMzon7ERoPskpO@cronus.toxiclabs.cc>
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
In-Reply-To: <axrMzon7ERoPskpO@cronus.toxiclabs.cc>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Thu, Dec 10, 2026 at 05:01:18PM +0100, Carlos Maiolino wrote:
> So, well, if I understood you correctly, this is more or less of what I
> want to achieve here with a new class.

Ok.

> Defining those 4 traces would add lot of code duplication that could be
> fixed by a new class.

Maybe just all of them now?

