Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798431381;
	b=a7V53FaJOzmhIEh1EH+fRf0NYpo5F39bvV86PGlpZslkskqWAYw9ZhbcznlLL7zgPgof
	 4+gRP4dpHf3IWcHtXOevhM8T00Hp3u1uB4FkfWSfSiCsVnv+sSrtM4YqrgIZ3RvfyXHoB
	 +GWi5qRC61Wj0vMsM7tWH+Ni6AMo1HDqUfwgTbPfEnscB3NgYuomG9VWvf2wz0Hlk7xpm
	 4khVlogB/s65Rg4LRtUp8VgobJXCJ99+R1iUQW19c1eY1LeRWGK6nxOlx8XHqxZXCyNgK
	 VtzpZm4dI0wwiHYE8Rku5FbjsWwoToBoYo/7MdvkukLTaT/WmW3U3TzrT88byhE2C6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798431381;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:
	 References:Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5ZhIpdtUP8wSgxRN1gk6X33NaImqOiAs8TnQvBttIyU=;
	b=VexkiWQUpPs/qm3q+F0hqy6JhIRqBmpt+x6tgLPccmm21OfqOD9ozSnKz2iDELLc0gR+
	 VPAo/rjEPpoMgX/FvIG9hTqMpKN90kyG9atHRTmVSsnUCVr9jB+IwD+FVeAqKYKT2Eq2H
	 hmJzW/DG3z+corGA7mIqu+MUNHok4wtgNXHLBqsGse6gMngWuxbWZDU4dp2AdiFta6IOs
	 s9fsN/7UhSgAfjbKkQjW8PDqcMU35Lq484PKfEvQgY3lHw3NNvNwsJnOrDvq7WgzCZ1w8
	 2AKbwrmyeOH15EuKxhf69BosWRDyRxTdC3fyhTvZgS5OHlarqL50QvH3v4gzA7y4xIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sandeen.net;
	spf=pass smtp.mailfrom=sandeen.net;
	dkim=pass header.d=sandeen.net header.i=@sandeen.net header.a=rsa-sha256 header.s=fm1 header.b=WkoO8rY9;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ShGo2VTQ;
	arc=none smtp.remote-ip=103.168.172.153
Received: from fhigh-a2-smtp.messagingengine.com (fhigh-a2-smtp.messagingengine.com [103.168.172.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72FB8606A31F
	for <linux-xfs@vger.kernel.org>; Mon, 28 Dec 2026 04:16:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72FB8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sandeen.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sandeen.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sandeen.net header.i=@sandeen.net header.a=rsa-sha256 header.s=fm1 header.b=WkoO8rY9;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ShGo2VTQ
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 7A722140012B
	for <linux-xfs@vger.kernel.org>; Sun, 27 Dec 2026 23:16:19 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Sun, 27 Dec 2026 23:16:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sandeen.net; h=
	cc:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1798431379;
	 x=1798517779; bh=5ZhIpdtUP8wSgxRN1gk6X33NaImqOiAs8TnQvBttIyU=; b=
	WkoO8rY9hi6P79pmeZ7MeTRIEPgTcX6S2ULCFzLpzNHlPaBB95kxh/FOG+HBgEtr
	R8csrbULZu54o9QS9IkKOBPiN6qn8nCdsR1bX6rd4mAq0KohLfCogB/y+WCAwkM8
	x4j7PLoDixQLH0rybT8DD5rhB07kc6R9Ngjbl6eL+MkLbgmfwcILXbmEfo/qTWXM
	lUTwu6Gkr7nVjaBViwrhZEQ3rFF0o24axlqzjTRoV2TJbMHCteZYsxx0fFeEBjW4
	ktDwh9MNLUgs9vwaQMZSDA769I81vSdGG71FWFSkjyJiRPFBgDl7I7NMRcfuVIYd
	8+YqYc50xTesHG4uHoUIKg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798431379; x=1798517779; bh=5
	ZhIpdtUP8wSgxRN1gk6X33NaImqOiAs8TnQvBttIyU=; b=ShGo2VTQXipcYAMmo
	+iCXNFtg+jRRyDKW1R723VR4ic6eB5foZx7VPGw+GoxplGg4lCUlPk+qOIORhMqo
	3jrAp/dgPMtIIyYxtJ7xuPG3vwPuyrjh3H3cDzRqAsZmX/G0pYoKQ78tSAECR5+e
	qTel3KnnUqj33wngRLBl8n/RPIbVUU9zO3zAgdhPxnPHkYfNDl1/crxsTkyIm39J
	bOW4MclxFpn2PHvjaEerzJo7BdwbgKBXvQX+9OD7rBQ8xKnK+lUH/KvIe1P0idZz
	BO+xfYdx6nqQjnlSb0MhKqxp1cFJZqqeIepZ8O7KG2YrPSh4ulpz1dd/ecjXMXaK
	nuMWw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=sandeen.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798431379; d=sandeen.net;
	mf=PHNhbmRlZW5Ac2FuZGVlbi5uZXQ+;
	rt=PGxpbnV4LXhmc0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Sl0HQknKnOrn7UFKTw6CEoGp7ct2ykK+Amx+AsJn0GKDLpq
	MUEDMtDvGpQ1Cq52RP1mDWjfsE9jlHIfB+CGrZUjL+Vjgh71I8s0oyslVa+CpZoE
	BpghsNj5tdiPsKMaBIVYgjoM1WfbZurvWcfSQWFyPGTngXwgQvQWz5pYxX/H8KRp
	6JT3kiUlhHWVFF7qkK8XZIQkZNqHFQ0NpFbhvcHKNTDGiFksC3z9CCtCNQeNhBoj
	4jCQdM3Heq5Dxa9kfVxIXI2MJSGVeYqKqFIRErn3V+/BHkmKgP7wxB2HVeWHNp6S
	jbWbyQtbU2RAtUSHRmP4AGaqTizlO6/mH8lI2Gw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=14;
	hn=autocrypt,content-language,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:u0S9fSutJWyH1kxIkBDRntvkusoVpWVy3ln9wFCEQGY=:eDkZKYcWiprrPPPl17mXM86w1WQ1utmq7h0U+EMrOJM=;
X-ME-Sender: <xms:k-IxayOOu2CQ6mk-uf4E6y34SPvqAVXWGX9mLEGcSdzyyt3mv5d93g>
    <xme:k-Ixa34Lc7pk8dkkE4jKaE83z4knLPzYC30w6C97tXB2RZPr8JcRJ4WTeyiu4uUNB
    oj4h4hRWYyeyhtEcy62nZ4EG5011PjYtMfnq99N6AmV6EgICumpAeg>
X-ME-Received: <xmr:k-Ixa-6DmReK8vSLvMRd4b6F-zdSmGjH5VQ0zCeWiBZBOfj1QqI2eh0QK5Ghg0L37pgeNixtV0NDvrARtYNJ-91d>
X-ME-Proxy-Cause: dmFkZTF/+aWJnITTFDFDaMBneFr6o3KUgNKWGIh+YlyGv1zWMAfVHStTZpmmPK7SN2riiP
    nG0Ocuw2eYKYDubCYXJdRmTIfv8w7dtJqT1OAgxfdLkVuU3xdg2Hf3YTLrQAlDaWKjAFVx
    yOPbOPfcW2YWUPiLbaHO+i8k9ap+jeL5l2wb9v6027R7yOf3pibdNetWdfdYhNlspGBNEh
    mQ1YUYe0sORJrkqhnGZzDq7gy0JTUoeDT99dZuCTnnbfVF3xZRurJd6qWqChcxC0p1IyBC
    ZAwok1d6yz7AUFqzBmKnbklkFGJl99qmMD4EDOLH9hiaWweiQTf/RQz/7Tk1ezqlvPdODO
    y5Wo2fLdq+QJnw6ljsMHdtG47ARkTCmGihneZ8+hWMfL5ubum28Fx6+C79XtYx4h1C0wPp
    iHFFGO817BSq9CuWs55Pw0gsgqZVF41NoIQFdz6a0a6bLKVs/GVWxgndWLpk9kg7kAhPxE
    wU6MvyHQ8O30+01ZLHFVAirFYVVWApExQUEmRqoYunJ+DPdoiBZzgTB5nu1ynlWXVTSrRE
    vgENFgMY9by7Efp2oxjzcgqflYV8YjxaaaVwqNI627Bsl3BB5QNS0k1S7v4/HYd/vhTXmL
    2Y2rv8DK7CmDc+NU/0gFM8socRC+Sier98CDxaD5bv2IGAhTuo+aCsxgrrzA
X-ME-Proxy: <xmx:k-Ixa32BwmTa3yT4hwlHgNkBKVKyqedQQYBiUXJdDNMzUCD_WrOqHw>
    <xmx:k-Ixa6VliA0mQ6Wb1iffteTnJH-BH6NZto7DzmvPsnnkUU7BEHbuYQ>
    <xmx:k-Ixay5yLNoeIzxbHy8ik9EvqDAqqtpB4NE3hmMwF3EPrUoEnT-TEQ>
    <xmx:k-IxaxL76AjLAbDz-rmE-gT3GzwpR6wBLbXGUiL8k43Ov7nL2spD_w>
    <xmx:k-Ixay8q_gi_OyEJhSqJ490FzFupq-T3JWGDSsGcdmmrg1r07HphQqnc>
Feedback-ID: i2b59495a:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <linux-xfs@vger.kernel.org>; Sun, 27 Dec 2026 23:16:19 -0500 (EST)
Message-ID: <0d649fc9-24d0-4ffa-b13e-5a4e05a98f20@sandeen.net>
Date: Sun, 27 Dec 2026 22:16:18 -0600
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
Subject: Re: [PATCH 1/2] xfs: move LSN checks out from under CRC checks
To: linux-xfs@vger.kernel.org
References: <20261227205522.1136213-1-sandeen@redhat.com>
 <20261227205522.1136213-2-sandeen@redhat.com>
 <sashiko-outbox-289797@kernel.org>
Content-Language: en-US
From: Eric Sandeen <sandeen@sandeen.net>
Autocrypt: addr=sandeen@sandeen.net; keydata=
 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 pA==
In-Reply-To: <sashiko-outbox-289797@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/27/26 3:03 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] xfs: xfs_btree_fsblock_v5hdr_verify() reads bb_u.s.bb_lsn not
>   bb_u.l.bb_lsn
> - [Low] xfs: missing Fixes trailer for commit a45086e27dfa
> --
> 
> commit 51474526abac23c0cbd02820f1fecbde6c5b203b
> Author: Eric Sandeen <sandeen@redhat.com>
> 
>> xfs: move LSN checks out from under CRC checks
>>
>> Today, xfs_log_check_lsn happens together with CRC checks, in
>> xfs_btree_{ag,fs}block_verify_crc() - which means that a failed LSN
>> check will report EFSBADCRC, which is not accurate.
>>
>> Move the LSN checks in with the other header checks, which will lead
>> instead to an EFSCORRUPTED return on failure, which is much more
>> accurate.
>>
>> Signed-off-by: Eric Sandeen <sandeen@redhat.com>
> 
> [Severity: Low]
> This fixes the inaccurate EFSBADCRC reporting on failed btree LSN checks.
> Should this include:
> 
>   Fixes: a45086e27dfa ("xfs: validate metadata LSNs against log on v5 superblocks")

i guess

>> diff --git a/fs/xfs/libxfs/xfs_btree.c b/fs/xfs/libxfs/xfs_btree.c
>> index e03b83b1d9b2b..6e7a98363dc11 100644
>> --- a/fs/xfs/libxfs/xfs_btree.c
>> +++ b/fs/xfs/libxfs/xfs_btree.c
> 
> [ ... ]
> 
>> @@ -4831,6 +4823,9 @@ xfs_btree_fsblock_v5hdr_verify(
>>  	if (owner != XFS_RMAP_OWN_UNKNOWN &&
>>  	    be64_to_cpu(block->bb_u.l.bb_owner) != owner)
>>  		return __this_address;
>> +	/* NB: in-memory blocks have 0 for LSN, which will pass */
>> +	if (!xfs_log_check_lsn(mp, be64_to_cpu(block->bb_u.s.bb_lsn)))
>> +		return __this_address;
>>  	return NULL;
>>  }
> 
> [Severity: High]
> Should this check block->bb_u.l.bb_lsn instead of block->bb_u.s.bb_lsn?

Derp, yes it should, cut and paste thinko.
