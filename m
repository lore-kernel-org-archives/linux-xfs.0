Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597431;
	b=aawxLElUou4DfSLPCIgxw90yXJ9fOawpQrtkqIpgI8BgPisSC0PMuaqfKLQlle+XMrE1
	 /SgCNzN9OioFGa+KJSNSfWYMIOfPafqJPH0Qmm0SqY1tFYX8FecFpjuR8OJ+n1WoZtrO6
	 euAmk90ef7WZYf6N7ooYkfUdS6GVTVFc+N6LEtvX1ptTekU+vh/XfRLZdjK1hZPWTLN89
	 1jMZOfwqVPdIQcfXnQwJEEsuUbtFcwtA40oVokvNHWFWJrI1Dvl8c4+SZtuJGkU3mJOun
	 itQPODcqTXKGvx3AhG/hYaB8qrWywpKeCDS/qdEdfgl/NwMhRUsXyW1cyBGVo8nDGzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597431;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Scanned-By;
	bh=YSb6roiy/Pk+ofmqBmNWoOVjeiKJtV0gUQdyPGWF3+Y=;
	b=JWWLiW/sZnEp3ld4P8+C51SD3tqD3rr3u4vxw0kWHIVm+uWEaDoHOVIXHx8nN1MDlZKd
	 AfqN4TdHpoIjkV+bfGI9WRKf6JERfV+lrFRhSqzBJiivLqHVR5I35xuffIG4QiULxmsbG
	 qLxVBd2pr9E/NfKbzcE+TpcpugxQlENO4BpJwZcQG6r3228bUYlzySgDt3LpKgdNT2VVK
	 tRcI+wbYDEXO2jkxdcKMY2nipl5cS9bVklRdeOKGNl5jidXlyNn7vUHvHOQOlh592eW5c
	 GYzLhjYnPuD+GvLku8oLczgfXBXJfcbLpf5qWK9+8XPlKzmN0xuCyZEbEVUlBSAXN/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WEV4lzeb;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 566C0606A336
	for <linux-xfs@vger.kernel.org>; Fri, 18 Dec 2026 12:37:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 566C0606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WEV4lzeb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797597429;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=YSb6roiy/Pk+ofmqBmNWoOVjeiKJtV0gUQdyPGWF3+Y=;
	b=WEV4lzeb67WxJ5yg50QqzFykz3FJcWIK6CS5rJXxexkHAwGpVtI0kLvp/oNDA7Tihk10b8
	eaYLuEmRS+aGykSnJ3dYrCBesjQSSal8TqHJ6FHNEwiG6/ZAaTLZLEtGdDkW1+VpxM1hbR
	+yuOC/7uH1Yoy34M9bBPl3g9oapTQIE=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-279-2v11Q0gNP4OgE1JeZxgkEg-1; Fri,
 18 Dec 2026 12:37:06 +0000
X-MC-Unique: 2v11Q0gNP4OgE1JeZxgkEg-1
X-Mimecast-MFC-AGG-ID: 2v11Q0gNP4OgE1JeZxgkEg_1797597425
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id F02901800349;
	Fri, 18 Dec 2026 12:37:04 +0000 (UTC)
Received: from bfoster (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 8E5A8180047A;
	Fri, 18 Dec 2026 12:37:03 +0000 (UTC)
Date: Fri, 18 Dec 2026 07:37:01 -0500
From: Brian Foster <bfoster@redhat.com>
To: Shida Zhang <zhangshida@kylinos.cn>
Cc: Eric Sandeen <sandeen@redhat.com>, Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org, Christoph Hellwig <hch@infradead.org>,
	"Darrick J . Wong" <djwong@kernel.org>, zhangshida2026@163.com
Subject: Re: [PATCH v2] xfs: optimize getbmap with a cached refcount cursor
Message-ID: <ayUo7UDTRxWh5MND@bfoster>
References: <ayKTizc_aFDw40ai@bfoster>
 <20261217042150.2327083-2-zhangshida@kylinos.cn>
 <b45cf75f-102c-4e53-9324-2985bb1c3fe5@redhat.com>
 <20261218013900.2970956-1-zhangshida@kylinos.cn>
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
In-Reply-To: <20261218013900.2970956-1-zhangshida@kylinos.cn>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

On Fri, Dec 18, 2026 at 09:39:00AM +0800, Shida Zhang wrote:
> On Thu, Dec 17, 2026, Eric Sandeen wrote:
> > Please don't do this. If we wanted to talk to an LLM, we could do so
> > directly without the latency induced by the mailing list.
> 
> Hi Brian, Eric,
> 
> Real person here. Sorry the last reply read like a bot.
> 
> Brian, on generalizing: I do think the mechanism is general. The
> increasing-extent-plus-locality pattern isn't unique to getbmap.
> 
> But I'd hold off on pulling it into a common helper. Once a shared
> function does the heavy work, every later per-case optimization becomes
> another if-else in it, and it turns ugly. Better to optimize a few real
> cases, merge them one by one, and only then factor out what they actually
> share - when we can see the common part and the differences for real.
> 

Yeah, I wasn't suggesting to actually do something on this front right
now. Indeed, I would approach it exacty like this.. keep it simple to
start and iterate on it over time if other use cases materialize. I was
just pointing this out as a potential tradeoff to consider vs. the "is
it worth this only for getbmap" point.

Brian

> Shida
> 

