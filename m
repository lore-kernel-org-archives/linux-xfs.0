Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.35.52.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796544450;
	b=qAOVjfCASsJikaLQKadQRUSe3AbWN0oBcI1Ay0REGpMtrLG/7SZ/vv2gA0Eyv/7i0Nac
	 GlpylUPTHrRMm/DUZtd7+KJZrg0Y+zEt8F1HzPQzSvvh/c6mg8DBfUyjq0wDfmqK06J41
	 gBJSXiVoATwh3xgDK6WfStmCeVvSrS/uW7D3YZpQgIXDS4dKBiUYOLixC6M44hVgbMV/u
	 zfq01WRLEnH/2a3lrnk7PG1h06hNCfTXWFB+RyZFmsnY0A5qNB+Ncwvjcn8RIRE77A2JM
	 i7YKJcruoJL/nVhclC3aOy6/F3PsQY36igvvPaP0kdaEg+MMIHB3JPFjh7LcumSfkKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796544450;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:X-Operating-System:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=dVQ6RsWh6DxDNPotAvkGwbdg3KOJscl+8tbeTbjD/MU=;
	b=p9z8q6QTU5ipwQmw3uQj7TO+2+9UQYM1y2mCtfcgEgHPqfwIEmxn7luEDwdzOrAxPOaX
	 lP3FmwSbtIqKrh7WH6zQyB8KZdD+xa26/aSHpWh+NBH9CYd4pyy9sqB2elhwWQUT0To7r
	 HWCEYpz5Z2rtckTLhG7KvBpkMJwbZe4SKShWWfqxCrsrGtuNEFXB4eo1OUt6WhWUSCsiL
	 X9fgyhKycECpVk2U/uBZzDEIApKV+n7vVLkVdvakSiDUot1XxdJyg5wsYkjR5mPdS5b/T
	 7CbljFJ0Ue7Ew5J9ZVEuidkX3PMlIPSO5nb74oTshOxkE7QrlL8MQ7k2rIpWwjf9NLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gunderson.no;
	spf=pass smtp.mailfrom=gunderson.no;
	dkim=pass header.d=gunderson.no header.i=@gunderson.no header.a=rsa-sha256 header.s=legacy header.b=rXWVj9U4;
	arc=none smtp.remote-ip=193.35.52.50
Received: from pannekake.samfundet.no (pannekake.samfundet.no [193.35.52.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A8EB606A31F;
	Sun,  6 Dec 2026 08:07:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A8EB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gunderson.no
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gunderson.no
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gunderson.no header.i=@gunderson.no header.a=rsa-sha256 header.s=legacy header.b=rXWVj9U4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=gunderson.no; s=legacy; h=In-Reply-To:Content-Type:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=dVQ6RsWh6DxDNPotAvkGwbdg3KOJscl+8tbeTbjD/MU=; b=rXWVj9U4oaoMhJ5MVBzg9buL04
	j5nc5ImrCXGZN2tDEsFypLWJa50Q6jUjANXb2IkT7zG6qCEUVZKn6fQhK8/DspPWKWNHSew5QFCtA
	w3QMrhqsHT0tihy2M0bOhubNyrI3TMzR8NXIe/9V8dO3RWIMwPxn6X8AGiQC6uVef7gi8BjjAXVDn
	zvZZmKuuHkKtYExLqQXXWJTX0Y+NaeUm35H3IS4k+mM8WvdSMMOlDn2ANjGa7SUk1IbAm0nc6nqhm
	0qhULxXIDiPEXuHrIro9N/IDumdIqOzU81vp5gVxZUllp5j1h/959jXRwsTeJACASzOJD7w5qmkZP
	RmOzA2pg==;
Received: from sesse by pannekake.samfundet.no with local (Exim 4.98.2)
	(envelope-from <steinar+bounces@gunderson.no>)
	id 1xa7HA-00000005OBG-1Hks;
	Sun, 06 Dec 2026 09:07:21 +0100
Date: Sun, 6 Dec 2026 09:07:16 +0100
From: "Steinar H. Gunderson" <steinar+kernel@gunderson.no>
To: Dave Chinner <dgc@kernel.org>
Cc: linux-xfs@vger.kernel.org, linux-raid@vger.kernel.org
Subject: Re: Hung I/O
Message-ID: <vmccwkkqdilxilhoy7akdexmlldpwpdyzrmt5vsgoxngf5w56u@cj4mruurim6q>
X-Operating-System: Linux 7.3.6 on a x86_64
References: <sh2gykmlybrlf77d6mp76pddecwl47pxoookx2sbo74y6ffme4@gcu2kqu7q4o2>
 <awc-vvNFH3vfYLWv@dread>
 <w7gmeo5scvyud6uzggjcdegitwh3r4jnj3bl4ozivdzfwcrxda@tfafi2wvvnmx>
 <awiXpKJTg0RvIGE1@dread>
 <xwmbrziug3hpwq25v2u5dfqevqjctjok2xcm5saz2oi3cdh7ak@qv7vlu36cvdo>
 <zgkcnxmefetg4rkkk35zdumrxzbdkcd7tmon24crrxpj4ptkuu@i2yadg3iskrr>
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
Content-Disposition: inline
In-Reply-To: <zgkcnxmefetg4rkkk35zdumrxzbdkcd7tmon24crrxpj4ptkuu@i2yadg3iskrr>

On Wed, Dec 02, 2026 at 05:59:02PM +0100, Steinar H. Gunderson wrote:
> To sum up: My system (kernel 7.3.6, but 7.4.0-rc4 was also affected)
> has started getting processes stuck in D state on XFS-related operations.
> It seems to be correlated with me mmap-ing a big file (~1TB) and reading
> from it (it doesn't seem to require writes), although the actual working set
> at most times (~120GB) is likely to be less than the amount of RAM (256GB).
> It doesn't seem to be XFS-exclusive; I get the same thing if I make an ext4
> filesystem instead.

I'm still seeing this, so I took a look at some latency statistics. Here's a
particularly bad snapshot:

    avg-cpu:  %user   %nice %system %iowait  %steal   %idle
               0,10    0,00    0,05   22,74    0,00   77,10

    Device            r/s     rkB/s   rrqm/s  %rrqm r_await rareq-sz     w/s     wkB/s   wrqm/s  %wrqm w_await wareq-sz     d/s     dkB/s   drqm/s  %drqm d_await dareq-sz     f/s f_await  aqu-sz  %util
    md0              0,00      0,00     0,00   0,00    0,00     0,00    0,00      0,00     0,00   0,00    0,00     0,00    0,00      0,00     0,00   0,00    0,00     0,00    0,00    0,00    0,00   0,00
    md1             59,00  11140,00     0,00   0,00   63,32   188,81  402,00   1608,00     0,00   0,00 2242,71     4,00    0,00      0,00     0,00   0,00    0,00     0,00    0,00    0,00  905,30 100,00
    md2             45,00    204,00     0,00   0,00    3,64     4,53    3,00     60,00     0,00   0,00    5,33    20,00    0,00      0,00     0,00   0,00    0,00     0,00    0,00    0,00    0,18  17,60
    md3              0,00      0,00     0,00   0,00    0,00     0,00    0,00      0,00     0,00   0,00    0,00     0,00    0,00      0,00     0,00   0,00    0,00     0,00    0,00    0,00    0,00   0,00
    sda              8,00   1804,00     1,00  11,11   15,12   225,50    5,00      8,00     0,00   0,00   22,80     1,60    0,00      0,00     0,00   0,00    0,00     0,00    5,00    6,00    0,26  14,00
    sdb             10,00   1472,00     1,00   9,09    9,10   147,20    5,00      8,00     0,00   0,00    9,60     1,60    0,00      0,00     0,00   0,00    0,00     0,00    5,00    0,60    0,14   8,40
    sdc             23,00    108,00     0,00   0,00    6,65     4,70    5,00     56,00     0,00   0,00    3,80    11,20    0,00      0,00     0,00   0,00    0,00     0,00    3,00    1,33    0,17  16,40
    sdd              0,00      0,00     0,00   0,00    0,00     0,00    0,00      0,00     0,00   0,00    0,00     0,00    0,00      0,00     0,00   0,00    0,00     0,00    0,00    0,00    0,00   0,00
    sde            120,00   2676,00     0,00   0,00 1226,48    22,30    8,00      8,00     0,00   0,00  832,38     1,00    0,00      0,00     0,00   0,00    0,00     0,00    5,00  381,00  155,74 100,00
    sdf              9,00   1116,00     1,00  10,00   11,11   124,00    5,00      8,00     0,00   0,00    0,80     1,60    0,00      0,00     0,00   0,00    0,00     0,00    5,00    0,40    0,11   2,80
    sdg             79,00    968,00     1,00   1,25 1308,78    12,25    7,00      4,00     0,00   0,00  905,43     0,57    0,00      0,00     0,00   0,00    0,00     0,00    4,00  709,25  112,57 100,00
    sdh              5,00   2152,00     1,00  16,67   15,20   430,40    5,00      8,00     0,00   0,00   10,80     1,60    0,00      0,00     0,00   0,00    0,00     0,00    5,00   10,60    0,18   9,60
    sdi             22,00     96,00     0,00   0,00    0,50     4,36    4,00      4,00     0,00   0,00    0,75     1,00    0,00      0,00     0,00   0,00    0,00     0,00    3,00    0,67    0,01   1,60
    sdj             10,00   2280,00     1,00   9,09   18,40   228,00    5,00      8,00     0,00   0,00    2,60     1,60    0,00      0,00     0,00   0,00    0,00     0,00    5,00    2,20    0,21  10,80
    sdk              2,00    972,00     0,00   0,00    9,50   486,00    5,00      8,00     0,00   0,00    3,20     1,60    0,00      0,00     0,00   0,00    0,00     0,00    5,00    3,00    0,05   2,80

The interesting part is that sde and sdg are somehow slow (high w_await,
aqu-sz, %util). Both are parts of md1, the RAID-6. They're the same model,
which is _nearly_ the same as sdk (and different from the others).
So this could explain some of the slowness, although it's funny that I've
never seen this before (the disks are >5 years old).

However: This still does not explain why md2, the RAID-0 on SSDs (sdi and
sdc), is similarly slow? SSHing in can take minutes, against an XFS root
volume that is on an LV that only maps to md2.

/* Steinar */
-- 
Homepage: https://www.sesse.net/
