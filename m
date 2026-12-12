Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797090693;
	b=XB+RjezNyJrvo2trePouPnT+LCVobzlg4vh4a6az5Q4CtYXYv7sQRw+1L5TZwxueF3rk
	 F9xBCRPIMsCRMFOl4bDtkJ/kTiY/HywqMa+B9sNnbHLNSrnQEyfpibVu6knOzciUDWPFY
	 Rs9b2JDPDt3IqP7gB5nYqM3e8HlHmRA1DHKZNb5u+caMK8ncexrsZwP8UQBs0AF50a6rx
	 mLv19XJunvnnzXQL0CcWLjqFIOS3W6snI5wqhr+Jk/mclVJfw2U7Qjxk/O1C97vxs4gQ5
	 sAH9sv0SgppgxFjdFNfr22SWzo3LLzBMQOalGlkzPM7Et15dN+XpxN9/myrCuX5HAKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797090693;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=oBJRJDDIUXwTGGlv/+E2cCIa+NtLJPwQ3BFkouHdia4=;
	b=DqxYtzJn1pHqAcurfVNr4GR5JkeWYa7HGN0qbMLbgTTcNshXmMFnJUBiKkr1UjFAC+Cw
	 c9Ks/4cTj62SJFa67IM0ME05FdoYBV8+OVskoOe1/QhPqNvHIg84BOeHbDrJ1JjoI4vkh
	 YcIxCU7pIisVTMU8jJjOnQtyxv0h+idl7zd1Obeh4dIeNX9WTBJkbVqgihbOsE2bfEjnX
	 zMyuz94zjb809/eqbMn1YtFgf8ngcUX4f8zZWKYWuyijMhOlu36qD/yx8nunHvanxkRtM
	 cRqlUbGICp8vw8scA6L9WFh+ZS6pODeQXIbJ8rAo57ZFOa1BR4+cyuXNy2T6730l2Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HtBTTEcB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03008606A31A;
	Sat, 12 Dec 2026 15:51:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HtBTTEcB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7ACD41F00936;
	Sat, 12 Dec 2026 15:51:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797090692;
	bh=oBJRJDDIUXwTGGlv/+E2cCIa+NtLJPwQ3BFkouHdia4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=HtBTTEcBO7ziB0zq8/AptrYyx5bJheZ8ihvmzfkRc/UxuR8j2229WmHyseq6lEMPa
	 xT49Dmu2JEieGGT97CxPhsZUi74s8KypiqRIdpXtYgbt+SyQWmyhyV3cxQrEc4/4aR
	 e8bFkyztraXpq7ZosF73peUXrZkVhHqR2hch/rn+5JLDMTNfKAqfEXNJTJlJx9kGm7
	 hYiSDUhoIQaUB6odIl8ihcLW1sSilyaIWxUr6MmJPmEh5nmHv1aGPtBXeNPiFZKgyE
	 Td2wUoRWrxm2ITT4hOQ4548RMX8djA4cFiraK793h8CipKyxbmD7+eD4PBzPYNbGtU
	 mtj3XTbqLPHRQ==
Message-ID: <f79e210c-c81f-4b77-a240-77442650b5ae@kernel.org>
Date: Sat, 12 Dec 2026 16:51:24 +0100
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] xfs: don't retry unaligned dio on every -EAGAIN
To: John Hubbard <jhubbard@nvidia.com>, Christoph Hellwig <hch@lst.de>,
 Chris Mason <mason@kernel.org>
Cc: Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org,
 "Darrick J. Wong" <djwong@kernel.org>, Dave Chinner <david@fromorbit.com>,
 linux-fsdevel@vger.kernel.org, Jason Gunthorpe <jgg@ziepe.ca>,
 Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
 linux-mm@kvack.org
References: <20261210190441.31702-1-mason@kernel.org>
 <20261210190441.31702-2-mason@kernel.org> <20261211065803.GA27134@lst.de>
 <9603d0b4-ef29-4b14-a2e3-7f25a6a3462c@nvidia.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <9603d0b4-ef29-4b14-a2e3-7f25a6a3462c@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/12/26 03:17, John Hubbard wrote:
> On 12/10/26 10:58 PM, Christoph Hellwig wrote:
>>> diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
> ...
>>
>> The XFS overloading of -EAGAIN is a bad enough and we need to fix it,
>> but gup randomly returning -EGAIN and propagating it up looks like
>> a real problem.  A killed task should not cause -EAGAIN and this probably
>> create problems for tons of callers.
>>
>> Can we please revisit that design decision in the core gup code?
> 
> Thinking about this, I agree: it seems to me that using -EAGAIN, instead
> of letting the -EINTR flow back organically and naturally, was in fact a
> design mistake. Because it introduces an inconsistent, and I think wrong
> return value for killed tasks.
> 
> In other words, something like this seems like the right thing to do:
> 
> diff --git a/mm/gup.c b/mm/gup.c
> index 7d43ce717b24..4dab311c9607 100644
> --- a/mm/gup.c
> +++ b/mm/gup.c
> @@ -1664,8 +1664,9 @@ static __always_inline long __get_user_pages_locked(struct mm_struct *mm,
>          * lock must be released when this returns.
>          */
>         if (!*locked) {
> -               if (mmap_read_lock_killable(mm))
> -                       return -EAGAIN;
> +               ret = mmap_read_lock_killable(mm);
> +               if (ret)
> +                       return ret;
>                 must_unlock = true;
>                 *locked = 1;
>         }
> @@ -1998,8 +1999,9 @@ static long __get_user_pages_locked(struct mm_struct *mm, unsigned long start,
>          * lock must be released when this returns.
>          */
>         if (!*locked) {
> -               if (mmap_read_lock_killable(mm))
> -                       return -EAGAIN;
> +               ret = mmap_read_lock_killable(mm);
> +               if (ret)
> +                       return ret;
>                 must_unlock = true;
>                 *locked = 1;
>         }

We already return -EINTR on pending signals from GUP, so I'd assume this is
fine. (but we better check the other callers ...)

-- 
Cheers,

David
