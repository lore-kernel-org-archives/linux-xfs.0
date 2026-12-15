Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337123;
	b=lIwT9c1zGDK77SASnqA8e19mW3YOE7yOgzHHX9FpTT57LxuvpnD709oy8h6jlastcQhg
	 ufkA98bxl2NAgSJUGohuW6pi5zn/Jcitr3O+GhUw4/TrysDkH4nzXIn/C7Rumtw9evN8r
	 8YJ/3J7+ZhcS4DnY4/AR7YgGleuJM1qNVVHkWcBMtnGONEcfgkrNzy8vk7qIl7Mw9nhdI
	 n1/eGRNKLPraClWJ5XVOfhnu+Sr7wjs2dRwHXdD/bH9wxJicgj5upeiUZi4LDujJZJrNt
	 36Dt39C7XfAroe3NrWxMLgUeHsVt6S7qhKY6ytkd6NWPZFq++mxfTuaWvKf7f/XpKRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337123;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Scanned-By;
	bh=Kl6GEmhk3U3p1Jzuy4gYwmt8KskswPVlgqdEHzpQpVo=;
	b=xoeY05w63PmrcY/N4zI45bBiXkYPMBnFTza3/77Z0FcGP+TkqIm9EyCNNmiOirqxo8dO
	 75cOCmgpyBGINF9P5Q/dPr4i7WkNQv6nzPUST7VxEaPdPuH3oNWWhDsDzfIpmZZF6AKo+
	 lIq3+KQF8hUAs8pILoy8SBy2nDy1xfwtyLDizkfS2hI2CWNqTagLRK0xgfPq4MyEsOfzk
	 fmQSKpxneGgfPBcsyh7YG4Ev2C8MSTFf2x1iuHHn2rwY1/zO1VSixEsoIvAql6ONx/418
	 cd8v+JFleLRzhaJLnT2RPPXUI1tTKfe2pxXOM3gKo2R5Omww12S3EgQ/RO7hUaSDwJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bRUilvLX;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1994606A31D
	for <linux-xfs@vger.kernel.org>; Tue, 15 Dec 2026 12:18:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1994606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bRUilvLX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797337121;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Kl6GEmhk3U3p1Jzuy4gYwmt8KskswPVlgqdEHzpQpVo=;
	b=bRUilvLXhYfmpC/F7jHbrVu/VCSVI+GFmMeMFFgSu7ClzyUZBv2klAFYV5jdSLEa5/F8Qo
	QTdWgKuPoMttxpGVZfiHPm3jWvrkl+CRgaSOAHQ4EV7zmWa3iNY7nVk1gCRFRAbcgUdWrb
	FrKUSecxFxS0JmLOLziAM4PDcXOxgh0=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-693-g_AylWluN0SFOYdqZJ2Q3w-1; Tue,
 15 Dec 2026 12:18:37 +0000
X-MC-Unique: g_AylWluN0SFOYdqZJ2Q3w-1
X-Mimecast-MFC-AGG-ID: g_AylWluN0SFOYdqZJ2Q3w_1797337116
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id CE601195608B;
	Tue, 15 Dec 2026 12:18:35 +0000 (UTC)
Received: from bfoster (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id CFB031956086;
	Tue, 15 Dec 2026 12:18:34 +0000 (UTC)
Date: Tue, 15 Dec 2026 07:18:32 -0500
From: Brian Foster <bfoster@redhat.com>
To: Kunhai Dai <daikunhai@didiglobal.com>
Cc: Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org,
	Dave Chinner <dchinner@redhat.com>
Subject: Re: [PATCH] xfs: make synchronous blockgc walks killable
Message-ID: <ayEwGDlBxQSheUR3@bfoster>
References: <ax_nOjjlD6A5L52O@bfoster>
 <20261215072021.24065-1-daikunhai@didiglobal.com>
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
In-Reply-To: <20261215072021.24065-1-daikunhai@didiglobal.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

On Tue, Dec 15, 2026 at 03:20:21PM +0800, Kunhai Dai wrote:
> On Mon, Dec 14, 2026 at 07:55:22AM -0500, Brian Foster wrote:
> > This all seems reasonable to me, but is it worth preserving the existing
> > mode just for remount? It looks like remount can return error just as
> > well. I assume if that occurs there is either a problem or the user
> > specifically tried to kill the task for some reason (i.e. spinning,
> > etc.). Hm?
> 
> I agree it makes sense to let the user abort a stuck remount. I kept
> the walk unkillable there because xfs_remount_ro() currently calls
> xfs_force_shutdown(mp, SHUTDOWN_CORRUPT_INCORE) on any error from
> xfs_blockgc_free_space(). If we just made the walk killable, a SIGKILL
> could shut down the filesystem.
> 
> By that point we've already called xfs_blockgc_stop(mp). To abort the
> remount on -EINTR and leave the filesystem writable, we'd need to
> restart background blockgc before returning the error.
> 

Yep.

> Would you prefer that I handle -EINTR in xfs_remount_ro() in v2 so we
> can make all synchronous blockgc walks killable and drop the new flag?
> 

It's not clear to me we need the shutdown there in the first place.
Unless there's a good reason for that, I'd suggest we remove it entirely
and allow the remount to fail more gracefully.

Brian

> Thanks,
> Kunhai
> 

