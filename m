Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.183.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407703;
	b=VF20SCdEv7awnrfZJ16SXMo4dLy1CeGg4scz6GKCniXdDiQtXytAFuWMoHWyYNXR7qXs
	 3qINT7ekHVnwgZ0ZIchOo5hL9ucrtGqbgw+8fkf2yeSKr5Vfkp3BE/J6RFanFGUQ25Eb2
	 49uGvkjTdOH/B758yslm446PO16XGkOMPSZlgk/TD0sNTT4iMRlCIWz6snff4pqnPQGNj
	 yTmKsd6FBKpkXyD0cFj9PH/rCSWic4QeyZ8bmjn5MAyQy7+H+SeTxXgzzbVKLaVdUeCcU
	 h5MKlf4cx7lRDigunqbbLg66FVvaV2MJOKoZlabuRwkaj866erssdaJwi8Q05o9Advg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407703;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:Organization:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-GND-Sasl:X-GND-State:
	 X-GND-Score:X-GND-Cause;
	bh=75+y5DKCauav9BUq2MztEDf0tHt/8NB3xi70qs4HH24=;
	b=sZ7DPtXZmsw/5E0bLXUv3URih0QxqrSTXHphT66a7Hf1F88UjbhoM5h8zCPInIxVt73I
	 GegKNcNsBHb5exsDiMtmB896EiD3K7CLRqafFhvcXFeaKhidDgpWDtqR0alGG9Kp6AThU
	 ZaShNnNXlwI3TDqzBaaVpSv6rZIZKAybyB2QG0Iw0d5bLSZvBfPc5hhgpKmN4bEyJMM9t
	 So50X5p4OeD+oyR0N5Dif6OPleQlrfwYqCiIt5XZJ2LDJrkTxxQOsGtTZgSscQS59+q+J
	 Ud8tuiLHmwiXsfiX0v3IyvyznjB3KctPqadn6lNJWr+1UKw3RnsjrlCDVRmRO7SqfkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yai.se;
	spf=none smtp.mailfrom=yai.se;
	dkim=pass header.d=yai.se header.i=@yai.se header.a=rsa-sha256 header.s=gm1 header.b="HPJ6E/2f";
	arc=none smtp.remote-ip=217.70.183.194
Received: from relay2-d.mail.gandi.net (relay2-d.mail.gandi.net [217.70.183.194])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90F35606A31D
	for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 07:55:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90F35606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yai.se
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=yai.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yai.se header.i=@yai.se header.a=rsa-sha256 header.s=gm1 header.b=HPJ6E/2f
Received: by mail.gandi.net (Postfix) with ESMTPSA id 746FC3F3B1;
	Wed, 16 Dec 2026 07:55:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yai.se; s=gm1;
	t=1797407700;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=75+y5DKCauav9BUq2MztEDf0tHt/8NB3xi70qs4HH24=;
	b=HPJ6E/2fVFnXq5w7QTkRg1kbfO6h5pxYrf3NSDhlWr+ms1hkdkOKORQ1xySppTirHQgL8d
	NZBFTFJ/EL8WJ7oI+wgzHAmvp+R5gtoofNbjzIBWKHboBfjjvQ5dR0scrMAs29JONz7Y6p
	vX5Bq8YkMAzoN7nw/e+wp/m8350Pc4caTvEjZ/4O9eR6oxx02ZZ2eyC9ZmOUizsChDWmbS
	RoOQwNhoPuOEV1S45wBUbnWQ9dMD2eI3R53q96hx+GfqNOxKwl+TgLFP+IeMjFeyEFLaKY
	WJvm+PD2oP9xmjenTH+jBNdGTomWXezd5lAe2U2rEEE6qiWp3sP5oKH3T3/h8Q==
Date: Wed, 16 Dec 2026 08:54:59 +0100
From: Patrick Boettcher <p@yai.se>
To: Dave Chinner <dgc@kernel.org>
Cc: Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org,
 =?UTF-8?B?SsOpcsO0bWU=?= Bertorelle <jerome.bertorelle@vsora.com>
Subject: Re: [PATCH] xfs: attach dquots before joining the inode in
 xfs_trans_alloc_inode
Message-ID: <20261216085459.6d2a864a@yaise-pc1>
In-Reply-To: <ayImjmQbNGW_TE0R@dread>
References: <20261215231734.1290225-1-p@yai.se>
	<ayImjmQbNGW_TE0R@dread>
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
X-GND-Cause: dmFkZTGfQJ1fFvdrpfrnE4EwEqniNXEjUL9rE/ZNdCw+SprBsgG5AtnKl29lZF5ClfuYF8Au1rCz00sMdjt3B4f8pe0iEDPmpG/NGuTQD27zhX/U4+hAJme5DhVpLNXv/i0FFwFgfcXKu4zsaMSrHW5A+m1rmBrbfgbutoF6EzCI8XEZoy0rIBO3VDDrVDadvgea8v+9wpXeDEeruh9nUScXlqTxLh//siKRdKpqKPrvKbOOubtRN2qb4PGjbwDh9EQp0WSSWcRcj4hQpMD0bzYxIjj98CmKH2n0RrzagoP+mBYYQ7hrOs/DWENcsjUpKPUp6uIiv0/4/pJYR7SfYvd7YQkcJE4tB5/mStshuSXlvC1m9uwP8aInRwY1Mp8vbheuSHiZUuf5cu74+5VJzIVJltLNDXhOuxBEX86pHsJE2PauYbt9448ByJft4vzDHo3j4OLG0Zs4vX3MqEeEHyKDD/KwwzFGyOef63Ej/WjaF/BvS78RwjQHgKjcQeysM//VQRkcWIbNSWu6aHc+FoYRdYAYGOL1qCz/tP+FjYtzO7/vDZV02u3ogjFSaXV/SF5+GNJu1fO5Mc6fv56Zq8eTYe6noQUJR9EUpgFMr/QUZXml4GU3a2vsvyXNXNN4iv9Qe38FWhRNDP5PUwKuq0vtJwgosXWYb9DJmpSvfEs857ye2g

On Wed, 16 Dec 2026 16:50:06 +1100
Dave Chinner <dgc@kernel.org> wrote:
>>  	}
>>  
>> +	xfs_trans_ijoin(tp, ip, 0);  
>
>This addresses only one of four identical occurrences of this issue
>in xfs_trans.c. The same pattern occurs in these functions:
>
>	xfs_trans_alloc_inode()
>	xfs_trans_alloc_ichange()
>	xfs_trans_alloc_dir() (twice because two inodes)
>
>The same pattern also occurs in xrep_tempfile_remove_metadir(), and
>I suspect xrep_tempfile_adjust_directory_tree() is buggy because it
>doesn't attach dquots before calling xfs_trans_mod_dquot_byino()
>(i.e. should follow the same pattern but doesn't).
>
>When you find a bug like this, please do at least a cursory search
>for similar instances of the same buggy pattern...

We found it during a high level file system comparison benchmark and
stress test. 

Just to be clear, without agents doing this work, I wouldn't be writing
this.

What I can do: I can feed my agent with your information to widen the
search. (already running for the sake of curiosity) But it won't do a
rewrite of anything (I haven't asked, not our job), only drive-by fixes
and reproducers will come out of it - if any.

I personally can't look into this too much anyway, I'm unqualified to
check this, having no (deep) knowledge of XFS or filesystems'
implementation in general, though kernel-dev knowledge is parked
somewhere.

There is also a private mail which went directly to Carlos with
more information in this matter.

best regards,
--
Patrick.

