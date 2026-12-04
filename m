Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409943;
	b=4B/vOPzD2mLpo6DhaoWV9+N60HJPJDUh95wZClGZH3aRopzX2BwOAPSQkwcYL1SVXl/b
	 3feesNIN2hPwgyKMqHa9Iu7A9pDR+Zn9ihrP4zHcyRHxdP+x7dNUuH6hzFL0EqBVVfdok
	 2+GVx6AdygB64FiiJnT6ViM0sQrxtvUyiz9j8NbzZSWxQ03w6CO9qvELi8nxqogOUS7kl
	 BdudprP0BZ/Pim+qOuggBpmPO4JecKmjqjcfFIfvlicwCGdG7fx6NH04muoAC8aTgDLr1
	 z0cZT88JzeL0gobs+MQDI4YucyumPhCC3h6Y5a5yNGqG+vnpOnXXJ5ckQq0UMetAhag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409943;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=HbZEHUWg0KbLSzTgGYhcswf4+scpaBrURrB8n7UxJcQ=;
	b=FhVnw0Ff2wvvUq2btDLPVf1WvMv+TuMESzZrqrMJrs+ENJppnI7kqRdVpOFp+dqS9ll4
	 yEUvpoQBX2xaEMnfS0H8ZPN1q7e/sROsrKjvcHwMWovA2eYWuvIA4/8MHalmkY3wx5IMN
	 9bf7Q5JATG8lrvbEb91hU2D+miWA/wmbdKAjv/Y1ug+dGvmlj+M3RJUd1WqLOSbHSvd8Z
	 dZPqgyenJWVPFj91pTMgIYuO3KDmg3F8M0qq3tEhdwbXLM+xDwDQZGBQ+Be0SKypFPNY5
	 gZDpVOi4rX4wXYxHleq0Tsh5wdi4TroN6tOJRZQ/Q9AGf9ewrS85j9VQBxk6O03O/sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b="y7tVoJP/";
	arc=none smtp.remote-ip=185.70.43.25
Received: from mail-4325.protonmail.ch (mail-4325.protonmail.ch [185.70.43.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8EC3606A32D;
	Fri,  4 Dec 2026 18:45:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8EC3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=y7tVoJP/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796409939; x=1796669139;
	bh=HbZEHUWg0KbLSzTgGYhcswf4+scpaBrURrB8n7UxJcQ=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=y7tVoJP/yHewPb+HTigANXRXNii+Q7dWLU8ACEbuA/MCn2us8QIZx04LnyuqpIsUu
	 4y3pK7Hpx3JFFGLndbdBOeQEZbRe6N+1b16WUybszKZNCC9r3PTZtF4ZMG8bn7YYOM
	 DXQzKLcR98fmlqd8XDYtuBYrJI8OkuPhca34scOJlhM88z+UnJ+nBOYtvbaC9p+efV
	 LhEgB4xDSekY8szHT2Gc2zfa9PhAtCM7M6QCy1GtqWuSenzd8tx/StEW6E+RRYN5Sz
	 ++Md7mLcX96FK23mfS3RO8+MG3IEwpTWPAKOjFyV8uzhAHsgiK1aowxS6W8CVzgBFV
	 eMKn7B977VAYw==
Date: Fri, 04 Dec 2026 18:45:34 +0000
To: Hyunchul Lee <hyc.lee@gmail.com>
From: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: ernest.borowski.git@proton.me, Namjae Jeon <linkinjeon@kernel.org>, Baolin Liu <liubaolin12138@163.com>, Christian Brauner <brauner@kernel.org>, Christoph Hellwig <hch@lst.de>, "Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org, Zhan Xusheng <zhanxusheng1024@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH v4 10/11] ntfs: zero the rest of a new cluster after a short buffered write
Message-ID: <179640993156.153832.13990347933545472276.b4-reply@b4>
In-Reply-To: <axIR80g42pw0ZB7C@hyunchul-PC02>
References: <20261201-b4-ntfs-delalloc-fixes-v4-0-e5dd6f77016a@proton.me> <20261201-b4-ntfs-delalloc-fixes-v4-10-e5dd6f77016a@proton.me> <axIR80g42pw0ZB7C@hyunchul-PC02>
Feedback-ID: 236360163:user:proton
X-Pm-Message-ID: 406bfe7d5d530cfbe43d157c29c930ddc3e28b03
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Hyunchul,

On Fri, Dec 04, 2026 at 10:05:55AM +0900, Hyunchul Lee wrote:
> Instead of marking this range dirty directly, how about zeroing it with
> iomap_zero_range()? __iomap_write_end() marks exactly the zeroed range
> dirty.
>
>     if (ntfs_pos_is_delalloc(inode, start)) {
>         ntfs_zero_range_unkillable(...)
> =09continue;
>     }
>
>     folio =3D filemap_lock_folio(...)
>     if (IS_ERR(folio))
>         continue;
>     if (folio_test_uptodate(folio))
>         folio_mark_dirty(folio);
>     ...

Thanks, the first half is simpler, and patch 10 of v5 [1] now does it.
While the cluster is still delalloc, only this write and its zeroing of
the cluster's edges can have put data there: a write fault allocates
the cluster.  So zeroing the whole rest of the cluster loses nothing,
and since [start, end) never leaves one cluster, one check and one
ntfs_zero_range_unkillable() call cover it.

I would keep iomap_dirty_folio_range() for the second half, though.
That branch runs when a write fault or writeback allocated the cluster
during the copy.  With 1 KiB or 2 KiB clusters a folio holds several
clusters, and folio_mark_dirty() dirties all of its blocks.  The blocks
of the clusters after this one, which the write reserved but did not
reach, then look dirty to iomap_write_delalloc_release(), so they are
not punched out: writeback allocates them for zeroes, or past EOF they
stay reserved.  That case is from reading the code.  Our reproducers
give the same results with your version as with mine, as none of them
has a write fault allocate the cluster during the copy with clusters
smaller than a page.

With your change to the delalloc case, the reproducers of this series
(short_copy_stale, delalloc_tail_zero_failure, killed_short_write and
the others) still pass on Ubuntu and Arch:

  https://github.com/xerrni/linux-ntfs/actions/runs/47382064876

[1] https://lore.kernel.org/all/20261204-b4-ntfs-delalloc-fixes-v5-10-1cd02=
67df2cd@proton.me/

Thanks,
Ernest

