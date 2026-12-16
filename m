Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433774;
	b=Zm2ZMbXJt5hTbZPZ+sDIS/KetiVU20sURLj0zjVQNKVQSxMaA7IyWQRpdjuJ9b4ZhXGh
	 hhObQqTurdbsARo9eaTRdy34WcFEL4nswTWoc5edoAAaWpW9LB2BiQVAwPh9+j0dlVAoX
	 zU05+VZW3hEeApCPCR5TDHmKUv9HWomxFSnvbXK+Oj1RG16MYAHb2Ns5+p3Ew10q4xGwX
	 t7bUoxsE73nW0FNsuwfRuAcTFR5/FjDZNJsBQkvJjBTNzOvxeZ9KW70p4Qa0BbeHbnbFz
	 pDhEIjJ2dQP8iztBaW1ePkYny4oZr9ofAWJ+1BQUeaiZCie9aRdgZ1aWBOmkMYl/MEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433774;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=9zVnAsQtruJapTMqHki7DvXWGh0bMwDxLhdQyzimtVI=;
	b=isg17X0/vkB/YEBNJnoMZWW88FkzJ5syjOttYlmyBEMz7mdx7YQ6k5F2WKHoySdYNxAg
	 BrFWQU1HX1yhlQv7/D6npcv40lVLtNFDnItIN96ab3x1DeGnlROMYBU/Y/0WIXOh89gpR
	 uZlUqagtHxTcCsB0RNPyHZz5bRjdoO7IvqhmaMio8khfji+dYby3FKZ5aUQA6SIQBzmt1
	 uLhBNJyIboZqenbNteUy/hQA/J2qykxaZnbkYKsq+IJ5pSuTFYL+z+Qsd9W86Muc3UCcO
	 r2eJO5bPpMNrw1tOgvFaSpXGa+bA4VFBZT4d3SLkkSZSVZZuz9jTJJ3tC7VhWJkXYSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Hg8dlwxN;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Wwx7Gcqi;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D46E7606A31D
	for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 15:09:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D46E7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Hg8dlwxN;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Wwx7Gcqi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797433772;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9zVnAsQtruJapTMqHki7DvXWGh0bMwDxLhdQyzimtVI=;
	b=Hg8dlwxN1N6ji8b7CJlR2m76yMQFcZzHJFm7VN+aLCAz4BvrIoBySrv+BrsueEjkrCdbG0
	xlWC5o2PSA60tcyldIamsKXzppcJ2f39YAH5EQw2TW5ATdjqlbAEhOzSVw/rh/DC8ffIeK
	7SIh1J1/IgxNvBsD7QA0RFcQXdS/cC4=
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com
 [209.85.221.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-558-nFM46RiePeOXZs_SbPEL-g-1; Wed, 16 Dec 2026 15:09:30 +0000
X-MC-Unique: nFM46RiePeOXZs_SbPEL-g-1
X-Mimecast-MFC-AGG-ID: nFM46RiePeOXZs_SbPEL-g_1797433769
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f016f59024so582402e0c.3
        for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 07:09:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797433769; x=1798038569; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9zVnAsQtruJapTMqHki7DvXWGh0bMwDxLhdQyzimtVI=;
        b=Wwx7Gcqi2tOUr81ZM9fawraPEAmAQD0sSuE7lDw+gXrWk5jH7+A7B+N2Ci2SMMhnv/
         II8REkh/IvMQ+87ZHUOW9QyhzXIxn8BLhnfG1r0y/Htnc3Rm5hjrg6eYNeGOJiArnZiX
         PF53+Pbzq6nG69r+qcALNK3aIfcUbYret+rVPdzaH8SH+yUJABTiXdEVkZrgqjugn3RU
         X+w/iMxw70s7OdpG+I8EFM7T6jWeBQ936IH1axw7iDXKzDPmckDu7nxbVv8n4q/krpcp
         03MJ8pZdduWNJcCgkzW3Mbiw1CXVUDrZMdXxDOCSCKXUSY5eFQ/Ae8Zw71eLJfVDp4ck
         TkQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433769; x=1798038569;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9zVnAsQtruJapTMqHki7DvXWGh0bMwDxLhdQyzimtVI=;
        b=Scd74Z6op5bMMaRVo+YV408tUGK/30aE118mdmZx0LW8WgoqigeXM4GzqCgOGrHnrB
         Pem0nN+NT3oXQrJyX92NfzIkBtmOy3ulY0gy3L26khhDzvyv3a3Kc2E75Q8KXwEMrx00
         SdGe8aPu84nzqvQq7KYxJFe7X595bCRRUYDkHzxUsP0YmJ1UL/ua97s+WTswIXFl9ZEz
         7twfNEPbvCgcssoqO2X1PV27bThaRVDXLpPdZKQpPW5PqaUAV8kzpOVkh7i2pR2I5hXK
         FzxFuk3J9sbLwGdfKTBz068TY8D/TRVI8zoClylQXuWm+a3Wi4citoWEZgx1xKr8fbgn
         eW1g==
X-Gm-Message-State: AB4q+uErXJjCzb4dvpluG/D4wJUlLx85RWBZGzs5hpfyoTgXZKJA8EJa
	NOnOWUhBsmfcwUSN8+ZGIsb2llFYX/Aa0gYw2Z8OhR1Fe/BEbSXvUBiBw2L7yBWCKF2zywTATIx
	GxxN3pBjTdHdSFh3ykeryRunifQb4WZ3umxIm8EgLkuDRnJ8/KbcqxfKqZaUreKDAApvS5xCJ2H
	T1xiMDZvLOpfIuIXDtKfliVvDGGP4Zdq9nT4/i9Z9bs9de4yc=
X-Gm-Gg: AZFdTZfDLvhXeU8gs+6glDMcM9HdmZLA9S8O2mzAH0H2UxrFH3lpPRXc0G7sfUvKXZI
	JM0FwwO3grqHUbwop8lM6mEZ+QUJAYJyh2TBGD/0vzjX7iql/2BKSkUe6+T6WhZMSL4OXOiC/Q/
	ivSd3tKUDYf4GnIE7Uw9oLGMsOfMLm8Aez1si/qBrGOrQ87PLZjBjlpIYuOzF47dskIcz97uZKg
	/AiYNveVTjr7YRXMbDIn5mg1eWO28hgUxbf9o+MkoUPbJUMZtNfLEZv987IRy3g4q1eenUr7QsK
	54EklfHCxycokTEPRXR4lQvUiAAmrs3MNkQauiga7d6nqHrS0sjVOW0QQHBuwhDki8x8UZJt/TT
	VnsO3jkC95O6KgAnPR8K0t0pwL18PDsoC93HGR4RU9jxizyo2wFR/J6FOMvSPNvF2ms/iFGiGdW
	TjAokb9LhOMtJa8FH/4VIqDUBz
X-Received: by 2002:a05:6122:2223:b0:5f0:4b0b:d822 with SMTP id 71dfb90a1353d-5f1adce7aeemr890001e0c.4.1797433768671;
        Wed, 16 Dec 2026 07:09:28 -0800 (PST)
X-Received: by 2002:a05:6122:2223:b0:5f0:4b0b:d822 with SMTP id 71dfb90a1353d-5f1adce7aeemr889962e0c.4.1797433768046;
        Wed, 16 Dec 2026 07:09:28 -0800 (PST)
Received: from [10.0.4.228] (75-168-236-4.mpls.qwest.net. [75.168.236.4])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357fa9f0sm20761146d6.20.2026.12.16.07.09.27
        for <linux-xfs@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 07:09:27 -0800 (PST)
Message-ID: <c68268b3-b340-457c-b26c-4535e8b977f9@redhat.com>
Date: Wed, 16 Dec 2026 09:09:27 -0600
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
Subject: Re: [PATCH v2] xfs: optimize getbmap with a cached refcount cursor
To: linux-xfs@vger.kernel.org
References: <20261208084307.33860-1-zhangshida@kylinos.cn>
 <20261215140236.1182707-1-zhangshida@kylinos.cn>
 <9d14ce6c-63ef-48c5-ae29-662a1c375af6@redhat.com>
 <20261216025825.1566940-1-zhangshida@kylinos.cn>
Content-Language: en-US
From: Eric Sandeen <sandeen@redhat.com>
In-Reply-To: <20261216025825.1566940-1-zhangshida@kylinos.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 8:58 PM, Shida Zhang wrote:
> On 12/15/26 8:02 AM, Shida Zhang wrote:
>> GETBMAPX reports a file's extent map: filefrag, xfs_fsr defrag and
>> imaging/backup tools call it, and on a reflinked file it must mark which
>> extents are shared.
> 
> The "filefrag" and "imaging/backup tools" wording was wrong on my part:
> filefrag uses FIEMAP, not GETBMAPX, and I shouldn't have named backup
> tools without a concrete user.  The callers I can actually point to in
> xfsprogs are io/bmap.c, fsr/xfs_fsr.c, scrub/filemap.c and
> libfrog/clearspace.c.  You're also right that no mapping snapshot is
> atomic, and nothing here should be read as blessing backup tools that
> depend on that for correctness.
> 
>> Is there a real-world application that showed this problem?
> 
> No production report, and I don't want to imply one.  The workload is a
> whole-map walk over a large reflinked file -- what xfs_fsr does on files
> with thousands of extents -- where each extent currently pays a fresh
> cursor and a fresh descent.  If that doesn't clear the bar for an ioctl
> used this way, that's a fair thing to weigh.

Who will weigh it? I was asking what motivated this work. Why this
optimization - which comes with some complexity and other side-effects -
is worth it.

<snip>

> Thanks for the detailed pass; I'll hold v3 for any further comments
> before sending it out.
FWIW, my bot had 8 points at the bottom of my email, most of which your
bot has not addressed in this reply, and I guess that's how we're doing
this now...

-Eric
