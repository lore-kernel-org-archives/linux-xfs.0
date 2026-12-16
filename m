Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430493;
	b=nRlTrglPjQ9Qy+e7kx6q6oZ5lfPdD68fGyk54YMz+hhOwKohIkishIQyUl0TA0CrQJMJ
	 UCBNC1Y4AFLBcPpWneqE8dMoX74jiq6rFcx7EvV6sFG1Hlt9AtihVRuxLDzxbke8jxSbz
	 qyVYMAlag3HJ/1zl8D4P5LDbi9OTrz/opqGHTgsxxRm+GbzPFhZydkuW0rWIk/ywd7UN0
	 syldcmnfeV5SF1jtOjllIGoFwLWp/DAWMKqgDtRYleFrGgxr4w5GQRrH7R30+tyZ1s6hX
	 MRLJOLC06qIaJ+ORoDuc/0eGxTMfRWvrfNvcY9TYFnYEgWJ6cBV+YemghBNOx+7WX4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430493;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Scanned-By;
	bh=hNqgi+SXcC/mweqJWjmeT8/bGuYN+JUTPmv2oO22sJo=;
	b=mTfUOed3bWCOE0nLiL/s/1wtbQN34nNn5a3qWN8wUKaPppSgXCpC5haCj7HtDQdxj2GJ
	 EwDd7JiZMNfXhrtAXw0LB28TdfArFySVIYarkg5nJcVwTigQ4NNIXKJosm2BGzDfqngHy
	 X/IQyo9RjZ5WBbKJY8+9uYoaSFxfkXuygLr8VYBntTuSQje0uqPBXAxpD0xG279bK5XOl
	 yVJErqSkeswNROZczONXiDN69rzo2YtLW0qaSqfaJHHYxpE7uUza4wROtt2kTCENVhnKS
	 iEuKeyjpa8/ThGPapV5S25EIiSmfSbqva6g39PUgK70LK38tIPzbODitlP0qti0Rx9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ULlypErv;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6FF9606A31D
	for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 14:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6FF9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ULlypErv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797430491;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=hNqgi+SXcC/mweqJWjmeT8/bGuYN+JUTPmv2oO22sJo=;
	b=ULlypErvrA9gKKlBRjIyCvMLTJS+uXGlXHei1Uiu7vzqSGcghi99xUL7G1z1rohQe9LIMq
	gpsyUAKI1D7eJJn4/REJ6Y60Dh9PnRbTGY9fol6f42YmfWrIFP8DeLC70U0FgmwQBhP8Ht
	YKAeEcFSe701cAnEH5c8zwP9iVJyaJo=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-223-X0PUl06RN_mdEuea9ySB_Q-1; Wed,
 16 Dec 2026 14:14:47 +0000
X-MC-Unique: X0PUl06RN_mdEuea9ySB_Q-1
X-Mimecast-MFC-AGG-ID: X0PUl06RN_mdEuea9ySB_Q_1797430486
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 2A09B19560B3;
	Wed, 16 Dec 2026 14:14:46 +0000 (UTC)
Received: from bfoster (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 26F49420;
	Wed, 16 Dec 2026 14:14:44 +0000 (UTC)
Date: Wed, 16 Dec 2026 09:14:42 -0500
From: Brian Foster <bfoster@redhat.com>
To: Dave Chinner <dgc@kernel.org>
Cc: Patrick Boettcher <p@yai.se>, Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org,
	=?iso-8859-1?B?Suly9G1l?= Bertorelle <jerome.bertorelle@vsora.com>
Subject: Re: [PATCH] xfs: attach dquots before joining the inode in
 xfs_trans_alloc_inode
Message-ID: <ayKc0uAH_-p9Tvy2@bfoster>
References: <20261215231734.1290225-1-p@yai.se>
 <ayImjmQbNGW_TE0R@dread>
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
In-Reply-To: <ayImjmQbNGW_TE0R@dread>
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

On Wed, Dec 16, 2026 at 04:50:06PM +1100, Dave Chinner wrote:
> On Wed, Dec 16, 2026 at 12:17:34AM +0100, Patrick Boettcher wrote:
> > xfs_trans_alloc_inode() takes the ILOCK, joins the inode to the new
> > transaction and only then calls xfs_qm_dqattach_locked().  On a dquot
> > cache miss, xfs_qm_dqget_inode() drops the ILOCK around
> > xfs_qm_dqread().  In that window another thread can take the ILOCK and
> > join the same inode to its own transaction.
> 
> Well, that's the general bug that needs to be addressed. Joining the
> same inode to two different transactions at the same time will never
> end well.
> 
> This needs to be addressed regardless of the cause - likely we need
> debug guards in xfs_trans_ijoin() that catches this situation, so
> that we know when it occurs during dev/test cycles....
> 

Agreed.. but I wonder if we could be more aggressive and for example,
also warn if we ever unlock an inode with an associated ili present in a
transaction..? If so, I suspect that would have detected the problematic
condition much sooner than the particular race that produces functional
problems.

That needs more thought/analysis I suspect, but a quick LLM check
suggests it's at least functionally valid.

Brian

> As to the propsoed fix:
> 
> > diff --git a/fs/xfs/xfs_trans.c b/fs/xfs/xfs_trans.c
> > index 973e82e1e..57b900601 100644
> > --- a/fs/xfs/xfs_trans.c
> > +++ b/fs/xfs/xfs_trans.c
> > @@ -1092,8 +1092,13 @@ retry:
> >  		return error;
> >  
> >  	xfs_ilock(ip, XFS_ILOCK_EXCL);
> > -	xfs_trans_ijoin(tp, ip, 0);
> >  
> > +	/*
> > +	 * Attach the dquots before joining the inode to the transaction: on a
> > +	 * dquot cache miss xfs_qm_dqget_inode() drops the ILOCK while it reads
> > +	 * the dquot, and another thread can then join the inode to its own
> > +	 * transaction, which moves the inode log item off our t_items list.
> > +	 */
> >  	error = xfs_qm_dqattach_locked(ip, false);
> >  	if (error) {
> >  		/* Caller should have allocated the dquots! */
> > @@ -1101,6 +1106,8 @@ retry:
> >  		goto out_cancel;
> >  	}
> >  
> > +	xfs_trans_ijoin(tp, ip, 0);
> 
> This addresses only one of four identical occurrences of this issue
> in xfs_trans.c. The same pattern occurs in these functions:
> 
> 	xfs_trans_alloc_inode()
> 	xfs_trans_alloc_ichange()
> 	xfs_trans_alloc_dir() (twice because two inodes)
> 
> The same pattern also occurs in xrep_tempfile_remove_metadir(), and
> I suspect xrep_tempfile_adjust_directory_tree() is buggy because it
> doesn't attach dquots before calling xfs_trans_mod_dquot_byino()
> (i.e. should follow the same pattern but doesn't).
> 
> When you find a bug like this, please do at least a cursory search
> for similar instances of the same buggy pattern...
> 
> -Dave.
> -- 
> Dave Chinner
> dgc@kernel.org
> 

