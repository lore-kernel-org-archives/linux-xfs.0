Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914575;
	b=iBcIYpqNxJhoEo4K/aJ/C75D2vggUC3c0Ibe+ixwG8N+WlJQPVhNNCBbdXFZKBRS2n18
	 f17AhM8Ua5wHCNwiNP2CecKlTpvak5dc5Yg+U+1aD51/Cg4Zeu7S6V8Do55sD8CzUcTN/
	 tB3/AFgD+2k8aO6zVbzNcTZfzG5z3Zl0D1bAJ+vARUtYXPTmJSmzSlfAEUfxdGX5XSfrS
	 0gP8jsnta4JrXgwNZU+/+hi5EGjxJJdRCwe5cLds9RQptyOQSojJSBJUbgnB56xHnZ0mZ
	 pVEruianKcOpKdRqe3lzOTHPeeCVEPVzNeU1c+W40ePv8cmnZhpeFJH9MzmR9oB161Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914575;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=9gQGaF14+kytpqGNNlWmsj3sV2OitepDBjK2kIa+duM=;
	b=OHpqACTDpxm/Hj9KyD61khiHKHGCsbNZvIMxhqzeurI3wazoxG7dLCa1cRUwd0SwpiIF
	 h1CLabM94o9XSlZQi+CYPNLnOIMbAbPgjER0XnYGepxcDtrTN+BYAc04R/0MXNyYtBfes
	 l6LW0gSycKfpRJ2wDkXQjuniR7IQ7561xWzRQ3jLY45a4Emt8jGOoFzg63e0SswjPIGSX
	 zvMhCdgC9bbIodd6+M5TI9C5tyP6GzthlPnn4VTjivKWh+tD9orJuNUkv8oMtOBLJNvzC
	 rQNfxMf23IKGbrUHAtjLPBEg1iCQJbc+2N3f5SaCrWexJL4x1EUV5ioriC0jeZiKaOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0AAC606A325
	for <linux-xfs@vger.kernel.org>; Thu, 10 Dec 2026 14:56:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0AAC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 752FF68D0E; Thu, 10 Dec 2026 15:56:11 +0100 (CET)
Date: Thu, 10 Dec 2026 15:56:11 +0100
From: Christoph Hellwig <hch@lst.de>
To: cem@kernel.org
Cc: linux-xfs@vger.kernel.org, hans.holmberg@wdc.com, dlemoal@kernel.org
Subject: Re: [PATCH V2 2/3] xfs: define a new xfs_zone_gc_chunk_class
Message-ID: <20261210145611.GB6812@lst.de>
References: <20261209141256.327679-1-cem@kernel.org> <20261209141256.327679-3-cem@kernel.org>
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
In-Reply-To: <20261209141256.327679-3-cem@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Wed, Dec 09, 2026 at 03:08:59PM +0100, cem@kernel.org wrote:
> quickly answerying Christoph's question, I opted for adding a new
> class for this tracepoint as I couldn't find any other class that
> would allow me to easily print specific fields of each GC chunk being
> processed throughout the different steps.
> I also thought would be useful to have a dedicated class for tracing
> GC chunks.

You don't really need a class if you only have a single user.  Combine
defining the class and instanciating them into a single TRACE_EVENT
macro invocation if there's only a single user and you don't plan
to add more very soon (i.e., later in the series).

