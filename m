Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796602066;
	b=cfBmQmRb1Bvjd15xFBW+nhFlMiz2LZKbsHvIjAToqXiZTKZphGCsZOwrSBQiR6zcWmma
	 8/9AYP5QxDZ3wUg1dKhTiveeTi4gEMYH5Pr7j/2HDt0AisewJL/uJSUQmKIhTH87FHIqK
	 4OY9j++9kGGHSk5jQKzuuxZIcuItQLdVA5pKR0Tjnwz9uRe0TGTN0mcvqoTOT1RxFCF7P
	 8+zvcADwxBgg/Isvb/klcH69RPbFivCJggngycegmebKf1zGiE8jnr0sReAUpStLhwOHb
	 lyDddFM4XoafNJdI3/SDGFFgAbFRbZ0Dul994xyKK4en3sav46/T4CR5w64xi1OxlSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796602066;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=K5/XohVcHNm2/hYbKoF/oxXX5RVp/bBaBau8GDKjR3s=;
	b=J0HMVrgonG8/iJex6UGqzKlrRxWY2jaNcQt6GjFo/BiLU5RkR2akwYdWiNIquftez0/O
	 WZQ4LR0XZZ3g9Yq3UUxLmqh/KSYuKogKvEvd9jkozXH37vPSHnelx2ORWOg6vhkxBayrj
	 MyNQl6oY50b8NxdNfLCD4EQ2fvUEMqbxUHEL0NYtKx5wVmG1LvxFYORb6/ux9AR3HL2ih
	 9ZiaRQFusAowWkYvcI2rmKUsH1gHByswcRpLeCirETfFm/K9aefEGeW9jAj5q6hyzS6z8
	 ZrUf+r6OY9QngeizSgFL7TRK4qrZfRCIVC5cf3qKWsgB8jcQO1H65uXvYGKhGbmLlbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sandeen.net;
	spf=pass smtp.mailfrom=sandeen.net;
	dkim=pass header.d=sandeen.net header.i=@sandeen.net header.a=rsa-sha256 header.s=fm1 header.b=TBJAB3lV;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=25oir4mj;
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BC8B606A31F
	for <linux-xfs@vger.kernel.org>; Mon,  7 Dec 2026 00:07:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BC8B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sandeen.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sandeen.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sandeen.net header.i=@sandeen.net header.a=rsa-sha256 header.s=fm1 header.b=TBJAB3lV;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=25oir4mj
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.stl.internal (Postfix) with ESMTP id 4EAC41D001B8
	for <linux-xfs@vger.kernel.org>; Sun,  6 Dec 2026 19:07:45 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Sun, 06 Dec 2026 19:07:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sandeen.net; h=
	cc:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796602065;
	 x=1796688465; bh=K5/XohVcHNm2/hYbKoF/oxXX5RVp/bBaBau8GDKjR3s=; b=
	TBJAB3lVcc1Mq5xzkUB6Xv6C3i4pMVYsYx+UtXMliNMQiNPmqrM9mDqI+jNgM6/e
	o4NlbIejZgxhpqSIOo/T/IbMcuYbbOXaK5wFVbhdjjwl68amFpUo4Hp5IYVsmXZG
	8KVTu056Si8zjffyF7/26LeIc2xRwf0vAontZ03p6+48+oxwwmyhNZGp1PwTIPvC
	oxvX5L6nCrM2C2XWHknN4TdKYbZPBUdJ84zhIKIQhLMQ+juf9eB2f6Hl/5O/2ie6
	rHjIE6AivDb1S5B/Bul/uzi1nwd5Srl+nKj7Cq8BIOHamZKMbs5efj+zIJKjGxxD
	+WTfOeG+a+JEJrIVT9xXuw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796602065; x=1796688465; bh=K
	5/XohVcHNm2/hYbKoF/oxXX5RVp/bBaBau8GDKjR3s=; b=25oir4mjyuTkBa6dH
	htmT1csA1qdtq4T8hy8o2a455EavRwAxkmOr6s8GZ6pGy8GCy79cDhBGIjdJh1Bf
	ORhlzSA8mb8qy+XlZD642PK5wTm+HPMf9LDl+YMn4u4pazgPuKTVXu22XCWhTx+N
	+tWj7uS53AC28IEEj1WhIT3RxuxPvO3hgVkBg3z6cYc7zxp+OPF7zhsxediZdJfP
	4TUstG8UqdhIPzaBc7RG1xwvV9mjv8inc33QMa0pmwcFTuP3dXQuv4ryJCXITup7
	ECxrWfCC8fNpoykOIBWWYYG7+TYOmbndLdY798JrLaCpX2osz+8oaU38YmHvYVH+
	aNbXw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=sandeen.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796602065; d=sandeen.net;
	mf=PHNhbmRlZW5Ac2FuZGVlbi5uZXQ+;
	rt=PGxpbnV4LXhmc0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:t2XNkYwm+6iO6ec2R87Wv7KuXPgEVHKK4OR08JNR+aTqR5J
	urVbofPMrdu0RT6gtUr/uGvoNT/ATohbDzBK5qT80JXHOkNeuL3S8N62YGAYr9a7
	/dD/mlVygilmeIEn2HJVI2n5ILpVI1BNXFCCaIK0A9pRxdjsrJmdOP84JcWPlrQu
	C5KLznbF8SgjGNoocBv+iK7DeoZzA65QYF/4jCdVjgtqcHfTHWadx/TnfTJLT2iH
	8goLPCobS6kgm0pWeabyrYzQ8HNks+cB2mAh7s4dqwKB2FwFlxSeJJntyGajm17f
	pKGioLjHHUkWWA41qkc4YMVo1tJk6DtGobnEJsA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=content-language,content-transfer-encoding,content-type,date,
	feedback-id,from,in-reply-to,message-id,mime-version,references,
	subject,to,user-agent;
Message-Instance: m=1; h=sha256:Jt8hRhSWb9mamIKlYctvWpveEuJVjqrlc5nWOgtELE4=:otvNm8/KTvzh1WPgEYpQUsd1WO2fRikA13yBLQN3KUI=;
X-ME-Sender: <xms:0fgVa_atTKO4V99u2JAnsII9yYW8BvJQBAW4s_iyFwSIJzPdvzcojg>
    <xme:0fgVa1UqWcWtGn9yODnAqWWOI3aDRR_G1MSxV6p278xLX1mbOuou2cwTdVAjghPyM
    bBlzpF3VTyvcgbsGyzYBT4VVoUj5a0jSwnOjt5W1TmAgTcDrHkF_732>
X-ME-Received: <xmr:0fgVa3nPfVtZSbHew3xL2KI0HM74LsErlCstbdrqx0k65UCRCbg_Hh9qobNI48PJ1rJ7gv_NLNq2vzsuGuvr13v5>
X-ME-Proxy-Cause: dmFkZTFKpI/hVE7jVFML3QWMpvM3V3pXknpJdTfTf7uMievqC2ikxbXXsBdVUrHt4MWl32
    MgyBzIuw7vO5MWO+HddkIl5lFtK7zBaX0oLj8aMHYRbg7rdWdBMTbjoH8IDAs7i5lWVM6C
    +bvxxNGrY5wgNlazZ/tfNfVkmuqHftFl99IyRe3nw/g/PKCs/s2ohya3g5AwdQNJvQWX1H
    r7Ebk0DxNQtsxQZ3iOclpUB7jnqdMjRdQdrM8icAm6ggM3DbvzQTimIt84fSPlz9a8PwA7
    40Jps7YwbzLxfUFpDnquXRy5vX94MXG5OljifsUr46vy4eJ7luQNdOLmrew7fjJNpv20ED
    xzSvV3kqbK+vsEHs0z02GtWuwV+vpqetqDbjBfFoyYVfhN5k27oDH5T5Vvvoy2prO7g4o2
    EDsvj46pCPS8R7MwueeAht+QGE3wC/9HXGfn/A0O/ljPDQuOwFdx1CDKlr/QB9vFtj0H6S
    lOwuXuJffSnyR6aTygsZKRFKjt3Q3qGOBKKeJH+O/aNpWT8tgrGNIrW7jhjVOU5lmG/MkW
    AdQK3MI+/NHOU9nXX6eFiPx8bqswa2w7xi6c5KEjSRX7nv356hYDjbROgiyoj/bGpH9WjX
    8ZT2wiu3grDqEQ6jMGJIYkWmn64fkxYTvvRdtG2z1ea19LYihoa/3TPY9FnA
X-ME-Proxy: <xmx:0fgVa6yN-ZaPyQFgs17etaMEroAGD-VdXLz1-WNd_aEICDR2GazqZg>
    <xmx:0fgVa6jPPuH8X_5dDedPjeEeU--JTPptjlyESSVtsc0T8LDzzyfGVw>
    <xmx:0fgVa3VH2jY1Rg5lESqJIz1tG85ECViYwSCCmn6ZK9xSBIiH_rkxVA>
    <xmx:0fgVa02U_tt9ZexIHdTGpmQEjepzEKaYZBM16fW4wuhzscvBdL0z1Q>
    <xmx:0fgVax6gXFzItQA3RS2ZK8AMaIq9GPWKnbjK5MM2H6eLM5pfZwUXHBMF>
Feedback-ID: i2b59495a:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <linux-xfs@vger.kernel.org>; Sun, 6 Dec 2026 19:07:44 -0500 (EST)
Message-ID: <54426da5-07f6-4ed6-9ff8-289d4e2e6a82@sandeen.net>
Date: Sun, 6 Dec 2026 18:07:44 -0600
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
Subject: Re: [BUG] xfs: attr leaf join writes a name almost 64KiB past the
 leaf
To: linux-xfs@vger.kernel.org
References: <xfs-attr-leaf-join.20261206@iiitd.ac.in>
 <de47cd6c-b76d-48c2-83ba-00093ad5b982@sandeen.net>
Content-Language: en-US
From: Eric Sandeen <sandeen@sandeen.net>
In-Reply-To: <de47cd6c-b76d-48c2-83ba-00093ad5b982@sandeen.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/6/26 6:04 PM, Eric Sandeen wrote:
> On 12/6/26 3:20 AM, Piyus Kedia wrote:
>> Hi,
>>
>> When removexattr(2) leaves an attr leaf small, xfs_da3_join() asks
>> xfs_attr3_leaf_toosmall() whether it can be joined with a sibling and
>> then has xfs_attr3_leaf_unbalance() move one leaf's entries into the
>> other.  Both trust the leaf headers, and xfs_attr3_leaf_moveents() does
>> not check where the names end up.  On a crafted image the last name is
>> copied 65500 bytes past the start of a 1024-byte buffer:
> 
> <snip>
> 
> I ain't reading all that
> I'm happy for u tho
> Or sorry that happened
> 
> Seriously: this is the way to alienate yourself here.
> 
> As dchinner said in another reply, you should be able to fairly succinctly
> explain the problem *in the commit message* - nobody has time to read
> this volume of AI spew before they even get to the patch addressing the
> problem.
> 
> And Dave has a series on the list addressing many of these problems already;
> re-discovering and rewriting one-off patches, vs a comprehensive approach,
> is not following good design thinking.

(ok, my bad, you had many log recovery patches; this one was not. This
request holds for the log recovery patches tho) ;) 

-Eric
