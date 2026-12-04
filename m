Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395737;
	b=4Uqs/acJpkJ8vPq2qKCIzd0bZk4a7DUAkWsan/TK+pt/WYMv5xcdhM6UdqQxgF2/bFwt
	 DcdTp6oBCihHX8i66Vr50Ie/cTSEUyfy3D2+wBZsCvm9C/KzB4AZAoplTOfZpcjbB9uzZ
	 6Bo/jArUrmDeyUFDJ3mFdYn+GC/0pj3Q9pV0Y8iEi5ynw9P+TPYaPj9GG1ZOqqCzj8WS1
	 fDH0IcAuNr4fqjDMnhavqEJ928N+zWhGFvgFDB1FUb6v9aqWHDfw+/Rhqi6BcpBeBxF13
	 NT14GQe5v711yg0gk0+sbClXFClaWrDhlNbycSrNHzN+VNh99xSUSPp5yGJgUUOv8Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395737;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pagBQB8ofSScAbwHbxgK8AoZ1nA6Fc3uDOBQTaUGOiI=;
	b=EiD2QPyyZXpEWkJCBWMWJVe5RlrPSxCg5NNIGsdZ1i403mAhCdM2tBjTOBtdhPDJaL4o
	 VEGJ+OCCTkFISUQhMaAx4ICVLQI6ROoX09ws1bdX6TY8ahiJL+cCOs3YnYK9dbS5r5oi9
	 Bndw9KQEP42lclVWyS3+rRYYG2aRqMRRNEdxZIFEajeq7x/UxRMNe6L+RRqfUHg1m8bu4
	 +3yCJ5T2rebUpuci/gwsDtEhff+CtXU1B4FY58/T24i7+pwO9uUZFLsNzVJLW7SMvh4NB
	 AlfruAv7RfDUrvTHbiD+IG4PgVP8SvyEMGAMug89ntcKiKfBygs/oIA5TRGdKiuVYfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RBwr52kE;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rZL6lKyO;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF7D606A332
	for <linux-xfs@vger.kernel.org>; Fri,  4 Dec 2026 14:48:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FF7D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RBwr52kE;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rZL6lKyO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796395735;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pagBQB8ofSScAbwHbxgK8AoZ1nA6Fc3uDOBQTaUGOiI=;
	b=RBwr52kEqxOa1HVMkaMaPnP1xY7+1EUPbFD3pgbSmsIzc906t7yDRHStRTJ6SvZIoJWXEF
	i2T/5aLXmOF6NOfPUmSLLOssnssx335bS8bIUaxlXVbhK0MOv0V9wVjBMjfNqsFFxXYXX7
	NiGDmt8GQBRPm5hxNLDV01mjy+9+v+A=
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com
 [209.85.161.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-195-tN_TfgmEPaKYoPe4reaHxQ-1; Fri, 4 Dec 2026 14:48:53 +0000
X-MC-Unique: tN_TfgmEPaKYoPe4reaHxQ-1
X-Mimecast-MFC-AGG-ID: tN_TfgmEPaKYoPe4reaHxQ_1796395733
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71aca016fdcso1346070eaf.0
        for <linux-xfs@vger.kernel.org>; Fri, 04 Dec 2026 06:48:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796395733; x=1797000533; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pagBQB8ofSScAbwHbxgK8AoZ1nA6Fc3uDOBQTaUGOiI=;
        b=rZL6lKyOIyOYsZumKGn2GzyK88ADTwWLBk1FzhZ5MFWTuSLdIHW9hZR9K8AdNYI0Nm
         HP7jigWg1dotBdxvvlsFi6sHCjvzAtK9GJSc6jz2JkFJnzQP1qZvRd6pwHZqNy5oTLFN
         hwNUQU2+utvI6xb1U9onCryeM0EM6VpLvDfxR/iHRyMrkYXiOa0/fLNbQF+MBisPvptq
         Bt2DdJkthjbIONGWmeetGlZG18u/gEVb2sZ3ku+Lnr0/TyKtMMuwwyeaswclUD5gUCXY
         n2ilSFEsK9HtVgRtDnJAoX1fVRhbAx1kIvIC3J+Fu8ZAbdH50mS0PjqtInt4u4igKI92
         RHBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796395733; x=1797000533;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pagBQB8ofSScAbwHbxgK8AoZ1nA6Fc3uDOBQTaUGOiI=;
        b=wTrpHLDO/XLhUpFjiVigF9EZA3Mz5FaaJ9xjNlartMDsxqZVfUjQn/PgrNX3/xLshJ
         H3wmKljI8NLWotGGBR33sqJG2/iaT1/ay8UcZLAy+x1d4r8QIWGzVFOI45i/NxB5pvad
         A1xBzo7ocQNW0MTxF6Z/K0Pf9Pl6lBY2mi5H0dpBbxOlpOtbyWGF7c8KFIoXW/iRJ0e5
         OZ6dF2TiNpBE8JOwqMq7rOR3WhOXGYBmtiY9WcHCgnTX6AM6ws5hwNb/BLyjqw1o/Bxq
         fuDJxMOu789dkUNxACYlBRxvueOaeu8mXlzNJhvPew3Lm34t1inWel28PkOpoLbvnPeB
         ViSg==
X-Forwarded-Encrypted: i=1; AL+hErGVtBbEUxCBnl2/Mvaya5o6dkbspWm5PVnmaKeaOjF9IJmF/hVzihfrKMEnvHpcGZlkO9awXJUIpRg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zpRKo8eStHbBf2IUDTtpzyGusGSdOfdJET57lo8XzDx/ToZYB
	e/5rxWKmLCr51uW1LD2NnIg3mmoXS1jRVZKz8MSYIyPD/GJYGUGB+GP27BH3PfbioRI+rnLVYZf
	brzWcdq5c125tSKHgd7ZadyQCBAlJ0ONs3Y6YSmh+mNFlLR4TBjAjtr5RzpA1wg==
X-Gm-Gg: AZFdTZdeehCLAN2Aj5cmoXJAlFvRGcekyTjb+MvJ+0nAKUlKX0FmslFNi4fG1xMZdal
	yG5FuzTwikzKB8ruiDxnLo0hOdOhKQs0Xlu4g7q30WBSadEUpig7hVei0kHaKb8brjBWPGXIdRa
	LJFeQdSkxJO2iadXZY3jLEmmvsM7q0KwIv7c6tVQdmqKEnoBQqQrKyFsIXYmkMap42x1Pq5UuXd
	rXIASSGVEcNNV0m+LHkmovQfQD+MNUFRW8Hx9G9/MtDuUjET2cgm5xsMCj3FKJ/1kpn3rqv/QkD
	aDxyHSoout8OQfUsPkGEQq708mT0YtoRyVEj8jbRtTSz9eM7psvzZn3d06lE/walNJw6dOyPO0Z
	QBfsFhdieiwWi1IOtB1qAuWezp3SHlQmanK4+8H9/2YwQb1NNYGb1zIouvanZ7vtpsTQmS6bvh6
	amiC4loFQ=
X-Received: by 2002:a05:6820:61a:b0:714:b1a7:fc04 with SMTP id 006d021491bc7-71bf22d30c3mr1686266eaf.86.1796395732587;
        Fri, 04 Dec 2026 06:48:52 -0800 (PST)
X-Received: by 2002:a05:6820:61a:b0:714:b1a7:fc04 with SMTP id 006d021491bc7-71bf22d30c3mr1686250eaf.86.1796395732153;
        Fri, 04 Dec 2026 06:48:52 -0800 (PST)
Received: from [10.0.4.228] (75-168-236-4.mpls.qwest.net. [75.168.236.4])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71beef0747asm3052146eaf.2.2026.12.04.06.48.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 06:48:51 -0800 (PST)
Message-ID: <0824c692-66b2-47ee-8698-60b046b21b6e@redhat.com>
Date: Fri, 4 Dec 2026 08:48:50 -0600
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
Subject: Re: [PATCH v2] xfs: reject totally zeroed logs as corrupt
To: Carlos Maiolino <cem@kernel.org>, Kyuwon Cho <kyuwon.cho@skku.edu>
Cc: Dave Chinner <dchinner@redhat.com>, linux-xfs@vger.kernel.org,
 Dave Chinner <dgc@kernel.org>
References: <179633801253.494204.1100990545060336375@skku.edu>
 <axKcQOJal4TQsLTC@cronus.toxiclabs.cc>
Content-Language: en-US
From: Eric Sandeen <sandeen@redhat.com>
In-Reply-To: <axKcQOJal4TQsLTC@cronus.toxiclabs.cc>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/4/26 4:56 AM, Carlos Maiolino wrote:
> On Fri, Dec 04, 2026 at 02:01:58PM +0900, Kyuwon Cho wrote:
>> xlog_find_head() accepts a totally zeroed log and xlog_find_tail()
>> returns without a valid record header to pass to xlog_set_state(). This
>> leaves the in-core log state incomplete. Since grant heads started
>> tracking byte counts, the stale AIL head can make returned log space
>> underflow and cause later reservations to hang.
>>
>> Linux mkfs.xfs writes an unmount record containing the filesystem UUID
>> to every new log. A totally zeroed log is an ancient IRIX format, and
>> there is no valid record header from which to reconstruct the current
>> log state. Warn clearly and reject it with -EFSCORRUPTED.
>>
>> Fixes: c1220522ef40 ("xfs: grant heads track byte counts, not LSNs")
>> Suggested-by: Dave Chinner <dgc@kernel.org>
>> Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
>> ---
>> Changes in v2:
>> - Follow Dave Chinner's suggestion and reject a totally zeroed log as
>>   corrupt instead of initializing the AIL head without a valid record.
>> - Rebase onto the XFS for-next branch.
>>
>> v1: https://lore.kernel.org/all/179621433268.2670992.10410960334637658373@skku.edu/
>>
>> The issue was found by an LLM-guided test generator that we are
>> developing as a research prototype.
>>
>> A reproducer is available on request.
> 
> Paraphrasing what Dave already told you:
> 
> We shouldn't be requesting the reproducer. You should be sending it to
> xfstests without requiring a request.

He did do that :) At least, a test to ensure the empty log rejection works:

[PATCH] xfs: test rejection of a totally zeroed log
 
With that in place, I'm not 100% sure how we could test the original,
underlying problem:

"... the stale AIL head can make returned log space underflow and cause later
reservations to hang."

So I think the test ensuring zeroed logs are rejected is probably
sufficient.

-Eric 


