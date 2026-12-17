Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515526;
	b=JC1vEWr8QpzUuRZVxaTYPjPrzXjgZqS0UftV6xE3zmCmx6czljtxdeyZkYe7H9S4uXWU
	 cGKS2iF3MeLRvK1jrUyCuuRA2twkx+sL4kkRXQjeopDwT1aFyQ6rcg7owo1FtpkhFB35o
	 8+CzZOuoobzt4wcFB6MjE87VlJmOq8GV6Eockd19vjpIAu6B4vSyZOMQFoihZI8nvc0/1
	 +OmnRyXKtgrP5+RPOgxNch74EDiJtJ/jNW355mEIliy7rP2ZxGptgjKIvW+/LnmauGKaW
	 QjF8OTRjOAxB0x13ZEqiQAmsDUjZ9gL+j0XLJ+JtHkWopOYUpR0FxFtgF/NLOeZ8CUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515526;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=7onwAKwVQ7clkMh7na5JWunfLJ4LOH4mi1mKYQaCzKU=;
	b=SNgtdlLwhg3tMvvcE1XxQdLoJnZTRtlA/MR46Uvc5h7KfTBkOqFw69Y9wxxGjeLz/8wn
	 y+e1h+17XgiKPHAiThM/ae0ySsAL7MAWKyPzDdmiEd+s8vAWyBjQAbrQQ0//OKiFJvSkT
	 vLCDW1FiowqLag/SYBT5IK5NsvMLKjO1uXWgdZg29vHXwa2E/HVyYBtWFbmzejtDDuqA8
	 cu++8v2WSXNHnB3qf/OA8SywudcjJ1+FQilqvi25xMb12LzHfC22dJPpi2GaxzvNEL6Qk
	 5Y8BRzks4GqEmMC4bjlBULsGrLia2zxKArzDcvbptJRbf0t5wegL84u2eI+w0GRXlVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="E1/OYZ+R";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=B243pLgG;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A5D1606A31D
	for <linux-xfs@vger.kernel.org>; Thu, 17 Dec 2026 13:52:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A5D1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=E1/OYZ+R;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=B243pLgG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797515524;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7onwAKwVQ7clkMh7na5JWunfLJ4LOH4mi1mKYQaCzKU=;
	b=E1/OYZ+RKK/SfvBPWY6ASGWUQF4eXJqLgJMpnRubewxfbavvx2kABJBJZQZcpggScM4Nbz
	d0xB25ENRdyZ22NVvwOJZgp9n/3JZ0t35VTOZdCHcTiPn7kghkZv+YzEgRT+X5992ACWnN
	dnWNhnXZDWtDJoSEg+WSilcbrSsyrZ4=
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-31-k3k_5ZfsPUasuj3Y07UprA-1; Thu, 17 Dec 2026 13:52:02 +0000
X-MC-Unique: k3k_5ZfsPUasuj3Y07UprA-1
X-Mimecast-MFC-AGG-ID: k3k_5ZfsPUasuj3Y07UprA_1797515522
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5363b06bcb2so13824101cf.2
        for <linux-xfs@vger.kernel.org>; Thu, 17 Dec 2026 05:52:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797515522; x=1798120322; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7onwAKwVQ7clkMh7na5JWunfLJ4LOH4mi1mKYQaCzKU=;
        b=B243pLgGsQWuniqgcBZgiq97MC5YWwi+2iCKB9rgUYNaEgU2kV/r8h9YDHORpDx4wY
         6RXfzDbnD6Rz/xHiiDsQTK4o4DX13S4PozK81g6gUtFL5J+164x7KloyYasXhGSKumRe
         cpGPO4RoSo+llgfZB0fAUCnHrZKlWIZuc8OZi+lVCUxQbio3AI6SxK/Vv8fAeR3enu11
         ExZicKKwIsBqmnXvYjJ6b64la2XACQ4HNOXcaQSV0WOPZe3vcxsa7bGWmHQFsoYLoYK+
         MKCksFLdLdQVnfXAtvs/CefnwbjrJcYPsIxHRQ2CxMUBNtkexRiQBry5gO/w5PYcWm8C
         5ceA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515522; x=1798120322;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7onwAKwVQ7clkMh7na5JWunfLJ4LOH4mi1mKYQaCzKU=;
        b=KAgRPIazal0I0uzF1ZSS4jStanUq9IeY/LLB9JjeFyFfHfhyPY1uV4zrtEcHojl6sq
         1RY0g/lfdWlc/J3fDPLiGIjYrguU6nN2j8yNVhNBoCaKa2M9rEXYu4UqPBYkILaljwVE
         SOf0b9RJkQbmlewAf6FD+EP8UfWryyfedcKScIlZBQA65WO2tp55ysg23VUFAjEH4CXx
         2Tp6CfSsxMUb5ER96illY2wu/xLCdAldzh5Ce+3nhKmhy73rXLsoQuUHj+2uMNLXod14
         aLgo2fBU+IkzDRzkP9IuNhsNbklNp1ajEtis28vtz3UoydfRSeAqElxqfFeuU/yW4hV0
         JO2w==
X-Forwarded-Encrypted: i=1; AL+hErFf+oE7p0NtcGhK1Yaj5l1YCvxI5NQCjKDw0AH+CLUNGUZ/ZazOxt0S74k0D10cUAahevWUaF7GvOM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6D9kPmxeLmAz0saf3vVjALRJuppiXqRqXuaFrsBxgE/jW82YS
	NyXMB7jn+4erEL1Vq5K6wOJ8wFpM4kNrxfVYUhrj/+4kZCqa3uRUx+7f8ic7dB9VUFezXMCqhxc
	Memr1n75YoTCJ+hMyYvnxhHzYZjWYPUIwxUVBtobTov3Jlq+4QCiAo6ZIscJdmA==
X-Gm-Gg: AZFdTZe0yVtUO6+CWsLw2idL8Wt4NCLMhoQfaFJVK+koOlWVIUo6ddgJJb5yyEUXq11
	Fu+IVjQyI5vIyB7jlvfLwvaUHaZOtfr2/KmCo679t1oTWyvVuq/UjRAVhS9t6pp8OPbhlonxgs1
	LmEWYBj8BXE1dYf/d7WRiQOA4rkLYDojjNIawG8J8KedWb0k/30E4gsg5n6eo9fKWw4TDMQfyaT
	t3H2I7Rkwzzoni+xOdRw3Tu5BP/pvgmzhXFo0dsyQoEQBmrVWNeAIdyEORi0u9NXdxZX7pLlrU2
	5dLwOAfi+U+j+KKn4g2DrH53RWx6BEe6mhYYkBHJw6dgMokIe2A2oMy2ww6q7fy3wFRbigxWZEm
	i7sRbcv1vXFzE9NNsfTJkZVsLXlqGF/BFAL7Rgt7yvcWoogu4suMu8cvQoYP1GrqX5y3/WpAeno
	kMNIlmtSsZ+YuAPM0QQe4=
X-Received: by 2002:a05:622a:4c11:b0:55f:5a25:99ea with SMTP id d75a77b69052e-560508fae35mr29517561cf.31.1797515521422;
        Thu, 17 Dec 2026 05:52:01 -0800 (PST)
X-Received: by 2002:a05:622a:4c11:b0:55f:5a25:99ea with SMTP id d75a77b69052e-560508fae35mr29516291cf.31.1797515520469;
        Thu, 17 Dec 2026 05:52:00 -0800 (PST)
Received: from [10.0.4.228] (75-168-236-4.mpls.qwest.net. [75.168.236.4])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0cb9c0sm44967661cf.23.2026.12.17.05.51.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:52:00 -0800 (PST)
Message-ID: <b45cf75f-102c-4e53-9324-2985bb1c3fe5@redhat.com>
Date: Thu, 17 Dec 2026 07:51:59 -0600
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
To: Shida Zhang <zhangshida@kylinos.cn>, Brian Foster <bfoster@redhat.com>
Cc: Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org,
 Christoph Hellwig <hch@infradead.org>, "Darrick J . Wong"
 <djwong@kernel.org>, zhangshida2026@163.com
References: <20261215140236.1182707-1-zhangshida@kylinos.cn>
 <9d14ce6c-63ef-48c5-ae29-662a1c375af6@redhat.com> <ayKTizc_aFDw40ai@bfoster>
 <20261217042150.2327083-2-zhangshida@kylinos.cn>
Content-Language: en-US
From: Eric Sandeen <sandeen@redhat.com>
In-Reply-To: <20261217042150.2327083-2-zhangshida@kylinos.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 10:21 PM, Shida Zhang wrote:
> On Tue, Dec 16, 2026 at 09:35:07PM +0000, Brian Foster wrote:
>> Fair queston.. Personally I'm not opposed to it provided we can get to
>> some minimum level of elegance, have it reasonably documented, etc. What
>> I think is kind of interesting here is whether the general mechanism
>> could be used to benefit other cases outside of getbmap over time. If
>> not, at least it's fairly isolated use case and can be revisited if it
>> happens to be problematic, etc. Just my .02 though..
> 
> That's the interesting question, and I don't think it's a universal win.

Please don't do this. If we wanted to talk to an LLM, we could do so
directly without the latency induced by the mailing list.

> The mechanism itself is general - v4 puts the walk in libxfs
> (xfs_refcount_find_shared_walk) so any caller can use it, not just
> getbmap.  But whether it pays off depends on the access pattern: the win
> comes from queries arriving mostly in increasing physical order, so the
> cursor steps forward instead of re-descending from the root.  getbmap has
> that - file offset order is roughly physical for fresh or reflinked files.
> A caller that queries in random or backward order would just reposition
> every time and get nothing.
> 
> So I'd expect it to help other forward-walking cases (other extent-map
> ioctls, perhaps some scrub walks) but not be a win everywhere.  If you
> have a specific case in mind, I'm happy to look at whether the locality
> holds there.

