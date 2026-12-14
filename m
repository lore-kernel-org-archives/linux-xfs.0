Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270844;
	b=0Wdl3fVXQovqcrClEuWmJPY5McV7avEgi67CIGzylvHkNG7SeHjZXPuWLJ62kistInv1
	 v+ZOyQnGmur9W15dq0wheWm7eZJ5YJKBGdDXAQD2vW5XafQ3gGuELNU+vuW9X5zoNaKCx
	 1Wt1qlraepN72ih/hQU8iTlk1I3mw7nPpjuOZf/Dww705sSSKRhAdQT6H+OCA5qJYX+9H
	 ehw6GuUBRMSO2XKRS2qsPfq9z8eex6b2naLJ3A4CK2CbRfgL9iiZzZ8+dMvZI4sEsQxH2
	 cEoIiKArQnGcmYqkf2YEx9JSoauMjA+wNHaYIZaYa/sGyzyRX6oHq1OSJt2ynzH38Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270844;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=JR9XqIXdXPR52kCJO8ODxVSXZj/Dk2B8fRKELkitb1Y=;
	b=vzrESc0yS9PBfiZovsXRWQLO0va8Ux/g+Or05Tmubbzzk2+9y/e6y+LHIOGG0lfVAl+1
	 hc63TC5/yhkJ1wJIUESUxwAo42YhYU8bnUTkl07GaVl71B+xBJlGn+w3VCA++uuC40Z8W
	 Hv1py9ln+JRLSPEIrpq6WAa5HxWADzFOVhESUrKyl/P1TD+1zGtkt+h79mtLDOs+H8Rsb
	 PE+Bv/qpYLLwel2ml0til/uSmWQ0dr836zG5zygyeqBeSQmpViMDtBntoI0q7C5eRLgkc
	 7CnFSBYgnraFYxjVOeVKJuqBCVYSeds7PE1FxKzlwU/gcDfV4U6ThMVHRQno94F/a9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eTX0tojV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB8A0606A31D
	for <linux-xfs@vger.kernel.org>; Mon, 14 Dec 2026 17:54:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eTX0tojV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81A781F01564
	for <linux-xfs@vger.kernel.org>; Mon, 14 Dec 2026 17:54:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797270843;
	bh=JR9XqIXdXPR52kCJO8ODxVSXZj/Dk2B8fRKELkitb1Y=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=eTX0tojVdIduRo8hZXH7NcMdr7eZWXhXu0pwe5+UOuitjt6dvERHTWix+2S2J65l8
	 daHuwBHXFxvhYKuEwlBH8asau1CsuYP3Khtvp67SKcAsQ8nuIpJw0yYgZTSVtxuvvT
	 FyvNkonaPEbtGVT9/J7IgwkoZcjxulDcDYZVkij0X9E6JazXd26DTqDrPEuCnmoC9Y
	 tx4CZV/Zuu/c9FnLK+YFII+AAON4XAiu6tfGiNyS1St99hRf+fejCqds1UxfghyyVz
	 z3tSS+BV2b5zoiPbCnysiKSxeEtGk50kTCWEsz45p69AFAFRjRNABUvaeSwBOHhhiS
	 zuPpsz56lZKjw==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id DC322780043;
	Mon, 14 Dec 2026 12:54:02 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 14 Dec 2026 12:54:02 -0500
X-ME-Sender: <xms:Oi0ga_YpzmDnv8o5-HbWT-QFgyyOpxo2ujBhhFV9L3-_fQnTA0aX0g>
    <xme:Oi0ga5O10U831prNtiajGgGx1A4qizL6YicO05UPihkaCglMedr4-06KTeS2dI9dE
    hPUlSkYhXM-UGi23VnelSJfwIDsdrFaO_Jq0bkeyhBSnOLz2ps6Meaj>
X-ME-Proxy-Cause: dmFkZTGDmbUqGX7+/KhPnKcCscrF8WP2K7GcFNbh71Xrlk7sJzIrSVZNtQ2qmM8r73vaHF
    cEBTw+S+FlbHkCXuXRurI63m7OYnlzg275A1+Xyiy/E08dJhBcHSEPpF6C3dEGfqAJllPk
    k1jMMpjBEs5kCt3O/BHSbGQmbhgPbMLpYrag0daBJ6z7NXxAKvLc+NsW/kC/Z/FvS4d0YE
    vE8EX/8Mbzso3Yxwihk/hhd0hEHAmYYO5ilwDYV2EiqrM8NmEXm0rYj4+2/fvOUvkMfbEM
    33G7PbwYrqbdpvBIBL+RMLEtsmM67L5ziMEOZ5rY0xTiAnd8Kn/zmqDoLtnNdHiSMnefSQ
    GS2SWtQ3bfPf12V76Jrl1w4ml8Sm6plXI7aKKCsw2n0Cno7KuRGV74g5/EsZDrMX7U2/s3
    ZCRygfGme2LEiSpSNo+5LQaz01U7to4DVk+LuDuQkxtrZGn6qasITL5gvgI7cEK4e3Sx/+
    9jJL/h/D45VbXAgLLOQcG8iPpARhMaF8la+Jb/t7Ww7FR8bJB7nMG9I8wOmcjsVzGhYWg2
    xJ2VrBVndbZdkQvHH4DyNK5Ehn2ut2Usc534SHkMKi/+PSy0fHbXpmkk+QorikvapLYK3l
    k55KyKMdhE/U+niyBZh879OwGQ7QOGAPANn8rE9NtDU59bu4F37enRMfsNVQ
X-ME-Proxy: <xmx:Oi0ga7v1dp7LtNbM3hkvprqcp0AUASJ9Ms01yBqxDC8T2mrNQiXpcA>
    <xmx:Oi0gawyOaKnvUjibCgjiu91kh5akGylinkAYkcqEOKc-Jd-psMvzOw>
    <xmx:Oi0ga971x0e-k-Sx5boQ4nxc9lox2wBroVd_K815aegbr-AkIDwXTw>
    <xmx:Oi0gayUbgxVtgX1Z8QwqaOn3ANKA-oemVKwBJY1iqCbdHwbq80diJA>
    <xmx:Oi0gax3Vz0OkksXnCzF8w4rt5w4brJD1amcaTweXaPc7QkqJY3Wf5sf1>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 7A764F6008B; Mon, 14 Dec 2026 12:54:02 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: ADLMOyl7ugJR
Date: Mon, 14 Dec 2026 12:53:42 -0500
From: "Chris Mason" <mason@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: linux-xfs@vger.kernel.org
Message-Id: <1797260338.1.12970.0@kernel.org>
In-Reply-To: <sashiko-outbox-268731@kernel.org>
References: <20261214091555.2643-1-mason@kernel.org>
 <sashiko-outbox-268731@kernel.org>
Subject: Re: [PATCH] iomap: don't report -EINTR from direct I/O to fserror
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Mon, Dec 14, 2026, at 9:39 AM, sashiko-bot@kernel.org wrote:
>>  	case -EAGAIN:
>> +	case -EINTR:
>>  	case -ENOTBLK:

[ ... ]

> Can filtering -EINTR here hide real block-layer errors from already-submitted
> bios?

[ ... ]

> Because iomap_dio_set_error() uses cmpxchg(&dio->error, 0, ret), a later
> storage error in iomap_dio_bio_end_io() (such as -EIO) is discarded, leaving
> dio->error set to -EINTR.

Yeah, but that -EIO is already lost today.  Without the patch there is
an event, but it says EINTR, and it looks the same whether or not the
disk failed.

With the patch there's no event in that case, which is also what happens
after an -EAGAIN today.  The I/O still fails, and a disk error that comes
in before the -EINTR is still reported.

-chris
