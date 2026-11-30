Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022987;
	b=KArT3azchXdDoSGQdFghvQ0NtVRQbl5vikRod+G7aPtwQeI77CqU7V4scWOx/B0idVeD
	 VTK9CqxBpRy9A+kf1zvLwLJkhdDSArmcCcd3sypV9pXL5QJ9Haq8O+Ixf3KNk7e3ecJ3S
	 bunmAS9nonNdU7FBunecR7EUzi3VyCKLtiJs/gDbpj8Lu0UkMZXoATNzdXK1K6dNj2p7C
	 PGKVJSqqCViYiBBt9zQpi9mKtsON88CeZWidVK5stPLowZeGw+s2+YWPL+xqdixwzeXy8
	 9nlsuhcNHAol8zjkL3ThSv7Y1X4FHSkOlwdNkGf6UY/hgJpo3pTQkulizRwVOxPD+8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022987;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=kRRNekpicA7pg/CkmASCp7lgwOeJ1lMhBguAnD5m9zk=;
	b=wL6HJhf3E19eWrG1i/Edx18hRPyxo+G+ykJa31KRrHThu8zv+wkGq7kp9E5i2eVszlbj
	 v0WruGOn6LWjlZi1mdbrVYSJWb1Kka6lZ0OLKMaPZU2nroEkOD08Rgn0AcwKJY+hH8NtM
	 rzaMqlUXyWiaCkOLBy74e9HbJWY/3jueth7OUzLWnDnigbfbn7qBXv8dj9yRofVMLyr8Z
	 DuJEx8yprq8vThEM0pldYOW5xEqZOhRi8kgJABwktn0Kf1XM3K5Qe2ocT7t8eIloCcKh0
	 YILV0XH+WmAtz6LMlFAybhDzDNL3nIONCWr3bw4T4srX3v/USRmFzJPoa/72xqYcmaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MRgogK7h;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=AgzW6pDN;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E96A606A32E
	for <linux-xfs@vger.kernel.org>; Mon, 30 Nov 2026 07:16:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E96A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MRgogK7h;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=AgzW6pDN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796022985;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kRRNekpicA7pg/CkmASCp7lgwOeJ1lMhBguAnD5m9zk=;
	b=MRgogK7hP6rJQbCFonBo6oJwO6WlOLTzDG0sbypZd+eSmqhtiQonx1NbLxjRWhEUN0IEKV
	kjW+pGW3HMq+tBqc6vzVwekPSC41jCeEEFnfrxt5EzBXGWIuLvwCM1zsoWXK+FGgxeNFW5
	5mJW/RVCkhzDKptEkreuI9+ZrczTbbo=
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-369-5xm6KwUYOP-ezy8S0usXjg-1; Mon, 30 Nov 2026 07:16:22 +0000
X-MC-Unique: 5xm6KwUYOP-ezy8S0usXjg-1
X-Mimecast-MFC-AGG-ID: 5xm6KwUYOP-ezy8S0usXjg_1796022982
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso6432089a91.0
        for <linux-xfs@vger.kernel.org>; Sun, 29 Nov 2026 23:16:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796022982; x=1796627782; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kRRNekpicA7pg/CkmASCp7lgwOeJ1lMhBguAnD5m9zk=;
        b=AgzW6pDNIS+6aPllw0P68wKJLIDTbZujA/M780oSH4pY9ImCs4Lh+OW7uGFlEkJ555
         IMUDD4KbNUPEKA/vNu/F0uah6L6DBJH6p/dr5H7VPYn9EL/+JJGKOWaG2c3HYXTd4aHc
         eOVTSQ5kmRI5NgmhPp2ApmG05e1jtHqvoX71KYuIZaPGAIKnmKkJLhwTG1aM4x6OnDEY
         B1V8aP93LhWpL5CtOcSaCHhwniyfQ3Z7PgLuPFSZxGaLNysQ/yxhB0wQP+UQa7Y1xfE9
         B2/f9t6qOGZna+3coN+ZiXJ1SxJPyMnxAcE7wO1zPuwPvqg+y+AYcigdQ5YRg3AGxvCM
         J3eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796022982; x=1796627782;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kRRNekpicA7pg/CkmASCp7lgwOeJ1lMhBguAnD5m9zk=;
        b=syQB2msjkUMZjK7gtiK0EKkdegu4tEFjVW1AmTQHdzPxGerTtUjbD7qMi5kM/dCvZd
         7rnFTs8e9Kj5anVbumDuKk2Ha072RwPu3EzNgdvFpsd8KJvXLmNXPIXC96hDeX/nNLQB
         p6kN16ReWE479EGyNZ2SPxx4RRYkOJIjP0Pf4EZJe966xfkwx8U/759aLAH0Wbeh3+jI
         7HgZAT0RF1q7zf1ZOhN7STlEGUFEMjsT2CsD/MyE2G2h+YUoATOoZtxBqW33nSjk9KmA
         Dbd089XtTCGxGeenYEWe+F7RfP1/ahc/l4JhlRFHWGE79+ktnmdW3Kg6bdx+RWsF9GKl
         7qlQ==
X-Forwarded-Encrypted: i=1; AL+hErFLNySK04ECei2BTbOgwhYB0G3bxgN/BrYijQ4fHiiyzKwzNjTJ8AxNThdc3j2zuktZsl+M99AoKGM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+aqjh3ejM3ryKTFa0RawUMbHXBI3C3p8/NxlUZdrTe8bQ7TDXG
	F+xKJqQtfXLevsba2ihy2xkOT7sd1+pyO0Q+iQVC7qNTyUwCANWke6ftILJjEhYzhJZ6+3Mgk+j
	sVy9W2zTrGJqJMPrUHdRKr2n3Wr26GW04d456xn1ezS0jM/snNVuRH8E2EkdcnuSDyb3Au2CU
X-Gm-Gg: AZFdTZfXXg+HkBCMHXjUqZjts78WCVQO0F1z+SeAv6xSHpwoQmYmcy0b5xCeI4mqoyW
	iW1nEiI8RKBnergM0NxP2X0S6GNxPM5rIyehSohSZO9dTvrQa9ciQcBYLC4N2mGIMCw0LANGX22
	gqgpS2lIEP52MhggBSVVTg0EWQPVyhnEtJ1U72Wuo4G4xWBIuYxET7xaQHvKEy+6q3v0COOdfKu
	+96rGcZ7qwaFedvkXbotbQ/VGHPYqKj7XgseJ3yx9Xs3kvtnVm6KS5GaFUEN8eIc2oDmfJZGCFd
	6j00jqqkfo6WjCm6vVcdX8E98RnfgdZdQccn88wZNll64wrEW1OXw0UcYjdh9PkDNTBmu7oposk
	V8uKDmBIPD3jq1hSzBU3EjMRoBSzk6VoII9El3VHDkXv+UCEWMhEIpWRiQhndsTdnD/XiLK9HZ8
	cpAB0j6twNbEzyuVL2wTgRMQip
X-Received: by 2002:a17:90b:2c84:b0:3aa:f4af:1e16 with SMTP id 98e67ed59e1d1-3b41c7c24a4mr30200577a91.7.1796022981576;
        Sun, 29 Nov 2026 23:16:21 -0800 (PST)
X-Received: by 2002:a17:90b:2c84:b0:3aa:f4af:1e16 with SMTP id 98e67ed59e1d1-3b41c7c24a4mr30200545a91.7.1796022981008;
        Sun, 29 Nov 2026 23:16:21 -0800 (PST)
Received: from ?IPV6:2001:8003:4b1b:d902:615d:e179:f98a:6a71? ([2001:8003:4b1b:d902:615d:e179:f98a:6a71])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm52969682a91.3.2026.11.29.23.16.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 23:16:20 -0800 (PST)
Message-ID: <f9479d86-5ff6-465c-bba4-993ae165502f@redhat.com>
Date: Mon, 30 Nov 2026 18:16:16 +1100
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
Subject: Re: what should we do about xfs/136?
To: cem@cronus.toxiclabs.cc, Christoph Hellwig <hch@infradead.org>,
 Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org,
 fstests@vger.kernel.org
References: <awaK2LnBPb8f36Ig@infradead.org>
 <awae4V7kaESFV-NW@cronus.toxiclabs.cc> <awhALVy4OUef4ZNC@zlang-mailbox>
 <awhnJFLXSlENIm7y@cronus.toxiclabs.cc>
Content-Language: en-US
From: Donald Douwsma <ddouwsma@redhat.com>
In-Reply-To: <awhnJFLXSlENIm7y@cronus.toxiclabs.cc>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 27/11/2026 04:07, cem@cronus.toxiclabs.cc wrote:
> On Thu, Nov 26, 2026 at 10:27:34PM +0800, Zorro Lang wrote:
>> On Wed, Nov 25, 2026 at 09:40:33AM +0100, Carlos Maiolino wrote:
>>> On Tue, Nov 24, 2026 at 11:14:32PM -0800, Christoph Hellwig wrote:
>>>> Hi all,
>>>>
>>>> I stumbled upong xfs/136 because it is the only test in the attr2 group.
>>>> It also isn't in any other group, and takes more than 25 minutes and to
>>>> run in my usual test setup, and then the output doesn't match the
>>>> expected one at all and it fails.
>>>>
>>>> It goes back to:
>>>>
>>>> commit 7dcf3ce6f95603965b51c53d0a48864b0c6e8268
>>>> Author: Tim Shimmin <tes@sgi.com>
>>>> Date:   Tue Oct 17 06:10:19 2006 +0000
>>>>
>>>> and apparently wasn't run much at all for a long time.
>>>>
>>>> Should we just kill it?
>>
>> Hi Christoph,
>>
>> I'm fine with that. This's a xfs specific test case. If both you and Carlos
>> agree and there are no objections on the XFS list, I can go ahead and remove
>> it directly for you, or feel free to send a patch for review if you prefer.
> 
> This sounds find to me :)
> 

I've been meaning to ask about the workflow when old tests are removed.

At the moment test numbers are not quarantined, meaning tools/nextid 
will recycle them when ./new is run.

I've had some interesting surprises when running newer versions of 
fstests with a static lists of tests used for regression testing, and 
finding completely new tests have replaced removed tests.

i.e.

xfstests-dev$ git log --diff-filter=DA --oneline --name-status -- 
tests/generic/211
5408cc79 generic: test overwriting file with mmap on a full filesystem
A       tests/generic/211
1d47ece8 generic/211: completely remove obsolete test and related code
D       tests/generic/211
797e625f xfstests: move generic tests out of top level dir
A       tests/generic/211

Does this catch anyone else out?

If so do we want to change nextid to prevent recycling or do i just 
accept that test names are unstable?

-- Don




>>
>> Thanks,
>> Zorro
>>
>>>>
>>>
>>> Sounds good to me
>>>
>>

