Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.183.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797704252;
	b=ml3mlIcpYkdVvX7Cxrh2zCMB30v+qFywsFTDoFEcd2DA8TMJjg5b7jgA9I7P25C58wAr
	 32391+C5iDWbPENllGLfzMjbTXrnSbAPSN7cIfQfPONp9eh1tFgZXhxjFoYWXCZuzBGwG
	 X9zwdLsU9DPnB+faPjei+W1SwJQV+3ApzVTDkImiZ6cOZ015m0U5A4532GXYYPn4lUrtI
	 3EGim44YtqddzSoGLFNUtcQSKrNvj2IAsAo/8tA8QRV4sQguoRyZ9NIHAG/IT8Kucb5WS
	 vA9KAU+zKh85QZSpSjpT8mo8puTUozD7Gk8kK5iWgNcG0xrZkhvRqMcd5hVnKq1BjQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704252;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:Organization:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-GND-Sasl:X-GND-State:
	 X-GND-Score:X-GND-Cause;
	bh=K+pgio0xwqegoOeW42p9oRcoL9egCPAp+cFmZSrcgW0=;
	b=0IWOETPRWeBu21TreP3X4XX59EqjETKnumHIPgjT2VP+TVmlcmmf0NP9AU1eJOeao4IC
	 G0nFG3I+r21VeubtzygJ38ub8nYgeaNpN4lESBSktEGE4E8ytGDIjqapzIAf6yhzRLKhP
	 8d0n4qioZJym0caaWcaRVf21idM64MjY4A8/HAAmp/iJnBGmrSdpsyh6rzKWo6qobpj2a
	 vuTwHKdpaT077cYdKJiwpUEfrPelpRIuCQmsSgJRjSrocnEmsb1XwD9Ocnlow/B2NC+ef
	 88Ib+/CiNiSZqjf9EV15L1Vn4fp4Wjtu5yQR0X7WxA8sld2Ey+YsryslRO2iQngx/oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yai.se;
	spf=none smtp.mailfrom=yai.se;
	dkim=pass header.d=yai.se header.i=@yai.se header.a=rsa-sha256 header.s=gm1 header.b=hMculWvk;
	arc=none smtp.remote-ip=217.70.183.200
Received: from relay7-d.mail.gandi.net (relay7-d.mail.gandi.net [217.70.183.200])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 187B1606A333
	for <linux-xfs@vger.kernel.org>; Sat, 19 Dec 2026 18:17:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 187B1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yai.se
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=yai.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yai.se header.i=@yai.se header.a=rsa-sha256 header.s=gm1 header.b=hMculWvk
Received: by mail.gandi.net (Postfix) with ESMTPSA id C63FD3F471;
	Sat, 19 Dec 2026 18:17:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yai.se; s=gm1;
	t=1797704244;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=K+pgio0xwqegoOeW42p9oRcoL9egCPAp+cFmZSrcgW0=;
	b=hMculWvk3l0Y73KN1Nc7Qpq9mVH0VZ1kiw/FdzfZGoYARYaLNdJkemYrL6cWortXnEljTm
	4TMpkO9OlKa08aSVDHao+6lpKvcetQ0s8T9E3DnAxbLQshYg1EiVFsSB1yVBJIlcDp6QS+
	lD82rYxMYid8MljT3eJ9QXiGF2nf0DaWdjFN3NtqiJpwisJhRghnap7j35BK0+4x56YC7b
	meFpxLCgI9CoDxQ5WKiKSD8eWhKcKGdORk7YZzRpouCk70UU6EvCyFsZtUogK1CIPoh1Ic
	cNSXvNIU2gwapNIZe9Dkn//8GI2p/ePcWIqeMXHcHh0lY2CZkBlnFk9LMGfGLA==
Date: Sat, 19 Dec 2026 19:17:23 +0100
From: Patrick Boettcher <p@yai.se>
To: Brian Foster <bfoster@redhat.com>
Cc: Dave Chinner <dgc@kernel.org>, Carlos Maiolino <cem@kernel.org>,
 linux-xfs@vger.kernel.org, =?UTF-8?B?SsOpcsO0bWU=?= Bertorelle
 <jerome.bertorelle@vsora.com>
Subject: Re: [PATCH] xfs: attach dquots before joining the inode in
 xfs_trans_alloc_inode
Message-ID: <20261219191723.2228e602@lappi5>
In-Reply-To: <ayPl_mEI2KP8j_qr@bfoster>
References: <20261215231734.1290225-1-p@yai.se>
	<ayImjmQbNGW_TE0R@dread>
	<ayKc0uAH_-p9Tvy2@bfoster>
	<ayMGQ9x3vqOwCWbO@dread>
	<ayPl_mEI2KP8j_qr@bfoster>
Organization: YAISE SASU
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-GND-Sasl: p@yai.se
X-GND-State: clean
X-GND-Score: -100
X-GND-Cause: dmFkZTFfIxzMIY+wlPKmwioT1UCYU77/UUrf5gs4+aC6ZusUgZPlEr+4rbh0UTCaTE7ReXShwXVXlutSCK06weFYerw7bGKSFc9npWriV4FrHwoeunZ2COXmUeMGPvfe2miiNB93i924EC9Lgby7V721poY7VCy/JoVaQv94Ij3WVRYox/gs3V+qq/tf2gJN4rTcRqq8TA7eEhym2wsGKz43SSRwX+NQMfX6re1+XpXeEF8eic+4Y8nP9oUcBLuHuhFj6vgwAx2WFA2F+Qby2Z+ZwPsOgTT7qTHl6qcD/Y/W3vH5pCGeWGUHVsiISUSbTsN2RwsVXp4RQTIxsiUPzAUfxTMtc6G9uB+nwPn/NzUy5IAPD5YMsXtrZkijowN7shgWWN/I9zanKmGxoIszF0ha9PQmyGtHifEARB6MFcEw+w04tH/QgJyLTv19rMpdpqgknxqSF6Dzdz/rkqQuyXCKjZNXgWbVtLjFyO84DexqmimTgvDo/BBEDvGBQ8EWotKjn9lUqyMmxkG8NWzO15UM16yWePzSCod+0AZwApkDaE1X/WC+W17D0+lRaScZZolid0TdhyySs50iAvqU8EsMqsRrfRJMZ+uoOpoSq53AG30d9KAnA/dhOZjvadASLdyLo8y4MaO7kDBlqVRw/t7Vqf1Sq30s2xklVxVVQnLsEGJFtg

On Thu, 17 Dec 2026 08:24:44 +1100, Dave Chinner wrote:
> The fixes for all instances of the problematic pattern that was
> uncovered is all that I'm asking for

v2 should be in this thread now ("[PATCH v2 0/2] xfs: attach dquots before
joining inodes to transactions").  You were right about v1: the search
had stopped at the path we hit.

Patch 1 covers the three helpers in xfs_trans.c that you listed, patch 2
the two temporary file functions of online repair.  For
xrep_tempfile_adjust_directory_tree() I found the dquots attached since
the creation of the file, so I do not think it misbehaves today; the
patch makes the attach explicit, as you suggested.

Beyond your list I read the callers of xfs_trans_ijoin() and of the
dquot attach functions for another place that cycles the ILOCK of a
joined inode, and found none.  I do not know XFS well enough to call
that exhaustive.

On Thu, 17 Dec 2026 08:44:35 +1100, Dave Chinner wrote:
> I also suspect we lack is a test case that exercises the dquot
> attachment paths that exposes this specific inode log item related
> issue. Hence I'm now curious as to how this was reproduced...

On Thu, 17 Dec 2026 08:39:10 -0500, Brian Foster wrote:
> It would be good to see if that's something that can be incorporated
> into fstests.

It was not found by a scan.  A file system comparison benchmark of ours
hung on XFS, twice, and the hang was then traced on the live machine.
The reproducers were written from that.  Carlos has them and the
details; on his advice I keep them off the list until the fix is merged.

An fstests case is written.  Here it hangs on the unpatched xfs for-next
module and passes with patch 1.  On a CONFIG_XFS_DEBUG build of the
unpatched module it trips both ASSERT(iip->ili_lock_flags == 0) in
xfs_trans_ijoin() and ASSERT(list_empty(&lip->li_trans)) in
xfs_trans_add_item(), so a debug kernel does catch the collision once it
happens.  I will post the test to fstests once the fix is in, and can
send it privately before that to whoever wants it.

> I'm also interested to see if unlock assert(s) would
> uncover the problematic code pattern with our existing tests...

I tried what you describe, as a DEBUG-only assert in xfs_iunlock():

	ASSERT(!(lock_flags & XFS_ILOCK_EXCL) || !ip->i_itemp ||
	       list_empty(&ip->i_itemp->ili_item.li_trans));

What I can say from our runs:

 - On the unpatched tree it fires from a single thread, with no race
   needed, on two of the paths that patch 1 fixes.
 - With the fix and the assert, fstests -g quota -g clone
   -g online_repair (415 tests) ran without it firing.

I did not run fstests with the assert on an unpatched tree, so I cannot
tell you which of the existing tests would have caught it.

The assert is not part of the series, since Dave said the detection is
for the XFS developers to design.  If it is useful as a starting point I
will send it as a patch.

Thanks for the review.

--
Patrick
