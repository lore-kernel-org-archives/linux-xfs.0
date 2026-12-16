Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427730;
	b=icTiIsRzd+ZBmUk9Nx6Teh1nPyjcOqh2sddzkVduMfiSoeN8yZz9IrrCW2OdF0k+xEGJ
	 qXyVWkWHDXiLLZnumB4rRPJw7aGdB1TSmU8lm3vdZVvWyOE8IVa6PgpWVYmhNN37SF1WY
	 tt81FY8SFrGbLv0yGfEDLjP3uZX/51+PtHUVTJX/VvVNq95CRZja31iqaBTT/QT7f/PW2
	 eq0hD+4O43xrcBgurIb7uDfJUSFW8YhFtKplSIKmdX73n9tEyJr2aj5Fxg+PeDsE46v8H
	 9PmMtRU88g8hDBhQ9MU/dc9vPVyk4GFJy7IUjNHGri+DcqUUJmxgJNE2iqVzNm+NBQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427730;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Scanned-By;
	bh=60oha+mTF1VT0qSRuOK+NiCXquc2V0cpJfnVLjXase4=;
	b=AAai5H6mDOn6d1WbKVsQ8X0mFBbwPy01PC+9w+xEnWql9Ol1jyyNRT/KAsQ71g1kCEeY
	 v2oGLQnj8pkWTkQhduGYP1A9JZ6XEwcGl82RAAwmbSZL+boTyA+x4MYfaMkrOj5C7yYdR
	 Tp+sgm9XcDvw2W5vaWu/Uox8P02OezvuMmtSnfeCT4P/pa2lphT9bik2JIOZIeR6PkuWG
	 Bh5URaxJmVZDoCV7Up1s73ztwBGJ0/SBuNA/9G9QFhGQdWTKmbVIUbvVwNXT5usPgOR7b
	 bUYcHQknhXXp7s0weOAhyW4L2eVXKXTsSVIxl7w3ZnXn7uivg2R/DXYe5YIbQlan3iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QViDSeev;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35275606A321
	for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 13:28:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35275606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QViDSeev
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797427729;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=60oha+mTF1VT0qSRuOK+NiCXquc2V0cpJfnVLjXase4=;
	b=QViDSeevSBdy/SKrlEO9wkpemeNWjm/lEQGC6eAYEzH5VpkkiixjXEyfg7hAPY7G6LhYAp
	RdyBsPqaFewTUDquP5vJ9gx+8wJdDJgs0wGDkdnhp0Jv4FnecJZyZV/0hHLaKtY/hDGR9g
	kBLb/iMg75FsS7uj4EnYs+R3tl9qEn4=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-190-hG_HRDMdOJOYmup_z9lkjg-1; Wed,
 16 Dec 2026 13:28:44 +0000
X-MC-Unique: hG_HRDMdOJOYmup_z9lkjg-1
X-Mimecast-MFC-AGG-ID: hG_HRDMdOJOYmup_z9lkjg_1797427724
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id CC80D195608E;
	Wed, 16 Dec 2026 13:28:43 +0000 (UTC)
Received: from bfoster (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 10E9A3000707;
	Wed, 16 Dec 2026 13:28:42 +0000 (UTC)
Date: Wed, 16 Dec 2026 08:28:40 -0500
From: Brian Foster <bfoster@redhat.com>
To: Kunhai Dai <daikunhai@didiglobal.com>
Cc: Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org,
	Dave Chinner <dchinner@redhat.com>
Subject: Re: [PATCH] xfs: make synchronous blockgc walks killable
Message-ID: <ayKSCOBRR5wUOyOc@bfoster>
References: <ayEwGDlBxQSheUR3@bfoster>
 <20261216073501.20881-1-daikunhai@didiglobal.com>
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
In-Reply-To: <20261216073501.20881-1-daikunhai@didiglobal.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

On Wed, Dec 16, 2026 at 03:35:01PM +0800, Kunhai Dai wrote:
> On Tue, Dec 15, 2026 at 07:18:32AM -0500, Brian Foster wrote:
> > Unless there's a good reason for that, I'd suggest we remove it entirely
> > and allow the remount to fail more gracefully.
> 
> I traced this back to 10ddf64e420f ("xfs: remove leftover CoW
> reservations when remounting ro"). We need to finish the cleanup
> before going read-only. I agree we can just restart blockgc and
> return the error if an ordinary remount fails and the filesystem
> is still live.
> 
> One case gives me pause. On an emergency remount (SysRq-u), the VFS
> passes SB_FORCE. If ->reconfigure() fails, reconfigure_super() warns
> but sets SB_RDONLY anyway. At the point where blockgc fails, we
> haven't called xfs_set_readonly() yet. Restarting blockgc here would
> leave XFS running background cleanup on a filesystem the VFS now
> considers read-only.
> 
> This can happen on a scan error independently of the signal handling.
> For v2 I'd keep the shutdown only for SB_FORCE, make all synchronous
> blockgc walks killable and drop the new flag.
> 
> Does that sound reasonable to you?
> 

Hmm.. I think so, but do we handle that case correctly today? What
happens if we run into this force remount case and the writeback fails
for whatever reason? ISTM we return error and still leave blockgc (or
inodegc, etc.) running..

Perhaps there's no real great answer other than to shutdown in the case
of "force read-only but sync/cleanup fails," but I wonder if we should
consider that an initial cleanup patch to handle it consistently for all
errors..?

Brian

> Thanks,
> Kunhai
> 

