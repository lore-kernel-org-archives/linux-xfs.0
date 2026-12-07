Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796601874;
	b=lXzYcQxgPXsyr5b9THAw2t5cosv/TDW4GTdUa87X+v7GsnclfVDKQ4McZ4wN6nE9Jdzz
	 uqKizyvZ1wimDZIdHxqcvswT8EFaizgvraBscxN/v2kjAzC0ZL7ntrjLOVCdKy60fsdCe
	 wq6F29QQ2n9kuwLQBNb9a9fKohLFeBMkI2VYzZIA9CSrSLzi/zDtZqvwZpZdD8DNs0yDi
	 Hwnh7obs+slFMoSHliwUwBAs3XT8dz26hr4HxkoeAcrniVAc8MtRcDOJXfxHkaPZ0cFNR
	 YGwtNxY3S1JHIPuitdWwC44dZS+RYmH64WTuncdhh/HRvblW5hxNSKB0tqacwLOQeAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796601874;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=wJ7ZOVYEKBR0Rn4QKmWnvkyT0P6E1nWhBArL7jELHA4=;
	b=r6Kb3r0TBGsvxaHUcFFCz5mm126CvCxEKomLZtSOus4rXviTEQ4xn/YDLteQHFKmCJKw
	 Amr81iPtbTpnVkwvTkLWCdjwKqy04afbtRJaQq/1htm/+1eeAQani5irMeWR6kPiELLWt
	 EV22Nxn7OOHcIb4RBufN/QQ8dd99OOio0qioy8n/yg5BAr6lAWN4N5qJMaRbM9ss+tf+o
	 62CmfWCDldYDgxtCSVMpq7qpdACffEqi9hiGNgv3E+73KXZQk3v5iIAXehJj/KaJkiFss
	 U3zP3MkfqNFUyWTXBSySJkOlWA1EDiZEDTjNeT3Rb+ZpWsPjYjt8PTMk59O9gVf2IXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sandeen.net;
	spf=pass smtp.mailfrom=sandeen.net;
	dkim=pass header.d=sandeen.net header.i=@sandeen.net header.a=rsa-sha256 header.s=fm1 header.b=wAqmmy8B;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=MbxNxNCE;
	arc=none smtp.remote-ip=202.12.124.157
Received: from fhigh-b6-smtp.messagingengine.com (fhigh-b6-smtp.messagingengine.com [202.12.124.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 079BE606A31F
	for <linux-xfs@vger.kernel.org>; Mon,  7 Dec 2026 00:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 079BE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sandeen.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sandeen.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sandeen.net header.i=@sandeen.net header.a=rsa-sha256 header.s=fm1 header.b=wAqmmy8B;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=MbxNxNCE
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 0DCCB7A0221
	for <linux-xfs@vger.kernel.org>; Sun,  6 Dec 2026 19:04:33 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Sun, 06 Dec 2026 19:04:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sandeen.net; h=
	cc:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796601872;
	 x=1796688272; bh=wJ7ZOVYEKBR0Rn4QKmWnvkyT0P6E1nWhBArL7jELHA4=; b=
	wAqmmy8B6K5Fqla+X74CVA6e73iLy3nTJKmxkMFwVxwr+9+wf1E5DY3eTK9bX6Jf
	i/y+Ari8Ca0Xz5WZs1sVCzxTG2Slw+FAZYaMwzv2mbOX6YA5J4jnBoTbvXPSo2ol
	5w9zjpmoNZbOBGNMqI8vCGLf+xZ+Jo9N1p9epLAaao6upIrPfnL6DaWzUd4Nd7ey
	cgA+XX1G+H8UA6NVdhH3XsvhleldYP+zg9w/9mNbQ6Dwal2xeV5pfnvUd5C5BBF1
	tmXp44gA6yMCvK8bSz2VePHhZ/HzK1cwo8ANkVYp+9xNj8CT7OvcTQKdFqE3tycC
	pzt7S/JUOLTmSAtHLdksww==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796601872; x=1796688272; bh=w
	J7ZOVYEKBR0Rn4QKmWnvkyT0P6E1nWhBArL7jELHA4=; b=MbxNxNCE9+ogKbzzt
	DXuPSsHX7ZDiardcxOrWZlHVGdU326Od1i0f76TxjwVQSMiB/P6c7YNf+xFpfyEP
	PglFuYJ5BNrfOlZ+dR8Lk4ehAaf/2ZbDpfRiO60Qp2KrHyVXN82p55pqBGrlxRwd
	HFoANhxZEN1udMud5E+mmzWAhy2pC/3A0491fvLzbsVmDGJ+Fo/O/oQl0bZZ+xdQ
	A5kZGFxaGWW/BbKlP7eQOiqx855C3bolJ2shsn46802KwsswtWXbzO98yr8kUuJV
	v4YAi9oH1Pr8vu5luIvUlDZU+xoOyql1jhCef2lR50GjiM7sytnZo82kmvvRZhFu
	LLwbQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=sandeen.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796601872; d=sandeen.net;
	mf=PHNhbmRlZW5Ac2FuZGVlbi5uZXQ+;
	rt=PGxpbnV4LXhmc0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:HIHpAc1bhcnUCIbTcYs8SZv6NCq6nKPNrQN1K+AcBzLOGpM
	IGX9B8srUKHKkNbT/GmCFyzDpWdd7oCDqPWn/DvGg17281xVae4EETdcEpyf1RDi
	Z5Q9waCerzC3bejgpSi4rDK9YUN+sBL0bEiUyYL6KCX2TtdpW8h+llnQ23k5mSiH
	tmIE25b2huRDc4eK01VYiKksheGEtO2Ddsl6P4ddM3Td5kVU/Tk8frpitZJ68RHE
	tE+1kYRxSkcXnB/ErfPh+4Fmao7yX83/6qmnbP3qeGmR8emE4dl5xfRW86kmg3Mh
	otj+HrHHe7sg6kpt6DyKG3NNE5gBigEVvo1mMSg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=content-language,content-transfer-encoding,content-type,date,
	feedback-id,from,in-reply-to,message-id,mime-version,references,
	subject,to,user-agent;
Message-Instance: m=1; h=sha256:gDvnPxIHTCo1kikgW3lVPNClF8T0Wmb7sFjk1r60XcM=:psBXrJGvGIaU+2PgeKm0ZtU4BdKMaf9mI14WUmcappE=;
X-ME-Sender: <xms:EPgVa5qRRFQtKYe7pDves8IjSngwf9FX6W44ZChtRDwlj7MO26gwYg>
    <xme:EPgVaylvmuiJVcPNVTZh_Ve6hBx5Zs98M2nrL98aGvHQVZai3PY1LmnKEEffUNwxB
    v8lf6WTcVuYC83Ppxkib6w1s_6PbY_LJHEdbTc_5gNbOYI8JW6WPXaS>
X-ME-Received: <xmr:EPgVa72Vjk0ldDGvhXnF84nHy-wi_2GxM2Y-DZTjpUm9-rfWbfSkveMjz7f7KBrnG4tLYOsEbYhchaYhQ1FDoC0K>
X-ME-Proxy-Cause: dmFkZTGx+4loR3+PjH7bWb0vO0FJ4alViLh86gDBNoTImjZEONe/KaWs5imiTMRgJyv22M
    FgfvyLuNf47Ly22yQxHI4uYNNV82I3hIBSsce6+sTEsqjiwA8/0I0jrPaph58Vg/Bwbq8B
    SuHZdayPfH7nF0NNn3i2IuBTFyyPkmiEN72dAZe2E7WvgMOiXw94wHqRcmMbw14liYtBss
    uR4AuKgTRmXgr9v3H0/1SwtlJFZleGLa6yU0IWOv2fB6g9KE8SMozAx3h5qnuuRTsPino0
    1ZFoJjNZV5Nqj8CsbqiGm1mBYJugqn9Te3Jrm0qdkeqFDhQCKZ7VN2tviIDdtOIE+Ez8Hs
    ylun5yPOONomSulDHusVA7Dmf+nrUoaLov5aLXE4Ino76HsHylcFeaYGpcLFpGsdmmEukG
    mDsEHt6FAf1cHHQAgss7UT6wOMI4H8aiEIi9MuttugLjW/1uu7+ju2nTPqkFG90937soCH
    c7YfiqVLIqWYBC3y62tOt+8GvYPk43KzcPY4IGxTRKUN/yVXymsu1wVDZNJil9rAeqFW8s
    SuQJmD72MmdAOfrFs3KdMB6ekrsyNh0/iNRnelvVNQ6avHH5VpWX+DS7kJ0ZpfeNISiw1r
    WwHMLjopvSuSwDaxuSoxbakQHCMuPJvWLhErPP1NLLfq6cl9o2+sOTlez4vw
X-ME-Proxy: <xmx:EPgVa6AQ73gRZmLx5C86j2Kc86uSvJZ67T1RA3EMAnxfUAHx4oDQEw>
    <xmx:EPgVa4zJXvtKkOsLetszOTCQQdb7b0uKPdeZopAmG0c5xm76ZxA3ag>
    <xmx:EPgVa4mFKidVp8gPQDWCnL393e2L3GUcMNgK5PDO05_DR1BTpUdviA>
    <xmx:EPgVa9H6Xthaho2BPi6Hxpu_eq3d7rprmUyolgkYh1X4ZrJms3HLLw>
    <xmx:EPgVaxLISH0UStZoQRkhoPbUEZnWy8yxwRr86R4vGSJSwF4RTWSSM_U0>
Feedback-ID: i2b59495a:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <linux-xfs@vger.kernel.org>; Sun, 6 Dec 2026 19:04:32 -0500 (EST)
Message-ID: <de47cd6c-b76d-48c2-83ba-00093ad5b982@sandeen.net>
Date: Sun, 6 Dec 2026 18:04:31 -0600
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
Content-Language: en-US
From: Eric Sandeen <sandeen@sandeen.net>
In-Reply-To: <xfs-attr-leaf-join.20261206@iiitd.ac.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/6/26 3:20 AM, Piyus Kedia wrote:
> Hi,
> 
> When removexattr(2) leaves an attr leaf small, xfs_da3_join() asks
> xfs_attr3_leaf_toosmall() whether it can be joined with a sibling and
> then has xfs_attr3_leaf_unbalance() move one leaf's entries into the
> other.  Both trust the leaf headers, and xfs_attr3_leaf_moveents() does
> not check where the names end up.  On a crafted image the last name is
> copied 65500 bytes past the start of a 1024-byte buffer:

<snip>

I ain't reading all that
I'm happy for u tho
Or sorry that happened

Seriously: this is the way to alienate yourself here.

As dchinner said in another reply, you should be able to fairly succinctly
explain the problem *in the commit message* - nobody has time to read
this volume of AI spew before they even get to the patch addressing the
problem.

And Dave has a series on the list addressing many of these problems already;
re-discovering and rewriting one-off patches, vs a comprehensive approach,
is not following good design thinking.

Finding and resolving problems with AI is fine, but you're coming into
a community of people who have been working on this stuff for 20+ years.
Take a moment to get a sense of the culture, the expectations, the work
that has already been done, and do your best to act accordingly. Your
approach here is off base.

If you want to help - and that sort of help would be appreciated - run
your testcases against his posted series, and note which ones are still
problematic.

Thanks,
-Eric
