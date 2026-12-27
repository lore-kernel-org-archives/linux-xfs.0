Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798405378;
	b=rmhG84Eq3D4iq9T7B8jwccifHfj15qBB6vKZ5hwtN3YvIfoFYqDymaPI8M6gcddzy8Lh
	 BpLIrT42QHOggVIyIyyzPyfB8zhERqyHQ6WANgb18M3mKoo6qFDpSkeOcvNArHutIJk0h
	 w0/8XrGABjaCyNEgdDhC+ETXyDiDl95vT60/Pu6haIgLUmiOm62iIBK+e7MPCVn9hxoZp
	 OfW7Sf8kjMeqQkUTw/vTBjh8TUKgtDGjCSUFxU1ICtJq2BUKDVbR5eQ3r5s2o6sWT34J+
	 JXTmqaSB5NkcDvd02bRHTCkEw+3ui03AnXZsIunVpcvDpJ73aRy4TEDv2fddh+3Rttw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798405378;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=q08KeN2iayItqi+U33chlyDfFK0ttteT9H2xTeQlOyA=;
	b=UjTcAn05wiVhi8wUmo7CqGQOwCMr8AjjR8I7jt+qISAT5nBtMffshrMJ07/SnPL9Rsh8
	 6kizBdpYtewMP31YWjmp8yTM6TyOiFPWUhTckIsFxjTjV+ZiGladB6eP89sZHpUIUIQXT
	 NW3CxaGxLKpMysj/ilO6lQoMRajEUhawDT25DnQ5Lvx99DSnmagI2jZtlOiANo3JKCLBX
	 FoVObNz4H7NWIGS+T7AWjnbKaWL/emZuBuSwGolE5taoNnYI4+dLBaqw8NmIQrWWeruND
	 go4w8oQcsIjdN/3vQp40ROFT82JggmMspZLnKfCC/XYaSCB2TA6Ng2ZrvVCNn8qxohQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UZos8Cvd;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=DOsjDeWP;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A04AD606A31F
	for <linux-xfs@vger.kernel.org>; Sun, 27 Dec 2026 21:02:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A04AD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UZos8Cvd;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=DOsjDeWP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798405376;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=q08KeN2iayItqi+U33chlyDfFK0ttteT9H2xTeQlOyA=;
	b=UZos8Cvd24FPZGk42UAdeKDPZ//kKQlamO0Kx1gn4LjB3Ng96nqRt6ZwbsfoC2UXGiBIJc
	tIfOISelGrnKPTdJ826Q4wZtKcZuEDO+vhFkdNuzKS29Q4s4uIu5117G+V6V5QmzbWx9oo
	y65yvXdKJ45GVn1d1lAQ18li9dJmXb8=
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com
 [209.85.210.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-343-Vqm5_xbXPwqQVmu3Gkp61Q-1; Sun, 27 Dec 2026 21:02:54 +0000
X-MC-Unique: Vqm5_xbXPwqQVmu3Gkp61Q-1
X-Mimecast-MFC-AGG-ID: Vqm5_xbXPwqQVmu3Gkp61Q_1798405374
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-8666f002438so4984466a34.1
        for <linux-xfs@vger.kernel.org>; Sun, 27 Dec 2026 13:02:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798405374; x=1799010174; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=q08KeN2iayItqi+U33chlyDfFK0ttteT9H2xTeQlOyA=;
        b=DOsjDeWPtjtftJasH7Pew4+BwSEdthHuacw6snvH2llI3rRKMo+dt+JRbV0ywJg98U
         ghrJYaU3sX7Eht6T0X05pDLCUWTyzCG1fUWP+iFp0CF3YAQJzxBq1tsVrxHG/28089DH
         eM71KnaeorEnfojIy47syopJDplF4ekRV1IxCexFk4z9ZW/arNqeM8aWISvM5gIwseyy
         jekWrYXWHUkz6TGgclfGVN5/NGRjsyYZLx9MTvJ9oIlzhhhgUWFqHN7nMNGEM+1VfSlQ
         akmdZr0YeZFx97CoZ9bifLn68VzNH4A5C2rhY545NWxhZfX/CQS2GXjHqpKb4ho414Sn
         uaRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798405374; x=1799010174;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q08KeN2iayItqi+U33chlyDfFK0ttteT9H2xTeQlOyA=;
        b=a033fpU9jC/urJBzkYEhMqwdyRFctjirQLuKHPXrYcVjJ40KL8ejatINoal1TNNwy3
         Vb0HgFHxQV2i1tURUO1d9jvgQAKC3agFED6XRPkWGOhG1cxiQzvMQbPChSuRBWLYj2xh
         Uqxisqn3D0C/Q6Q/ExckZVDvfEQ+F10IE8aV8aUBvb6HIlR9yjHuHHdntCWlXG7yNUkn
         1GB7P64UO3GHMJ2hHN7dBOCztluO1PFt5l0rFBdL3atGHPiLKIPirM201Sks2c1d860R
         +PTy5TS6SkgvN845ko+MTN5DaUjK4G5etFbTAp5my7/+uNpOzWKc1VdEg6JIVvaTY9cw
         3f4Q==
X-Gm-Message-State: AB4q+uEY84Ly+DoG7d/Uc+fWy9x5BZAk3pp8W/+695vlQTvXAG8OwFks
	ilx3yb/UZbMXg/akEoLeku+cxxDC4Ts3xdS87l23UwaPYqNH3d11PzLUbO6uJ2kxNYWWOOy/yFE
	pXKQgOIG9AjwozTLqgeWbxDqe20zS90W53cjstdVSgBlvBFppDcGDpAwBYy45UH16aU0Nzx7wuC
	aWitgTdbTNC+3rrRdfdm6z/uLj5gZpKdULnT4kajmJxRl6h+I=
X-Gm-Gg: AZFdTZdLs9QNMDuc5NVPQW5ESKIVmrtFHWF384MC5injLFyDFX+K0QS9Op5b0hBLUEC
	E6/onW9Y+FSl2ZtZ2a+HrnwiSelYNfXUTDoZ6XPfl52mJ3fww8by0CdidFuORYtJrEprXoGRWKR
	EeLv6KF/sQ1HAsHnparAgOVVxgZ6myAqQ8q9bJfhScfYfTKEwstqxk7CMgHDbDPUwe60FCGee9w
	HTm/R9fITPNDm/t4wHFMuVmSGCDQU/IU2DqrUtTa5DtbEUf626VDk1wA2J8daQwISVTvN9gMIhH
	I2hKarLX7ETFv6PrmcFlqVUmmGFzynuFwv5m5UaLWQCOsOjp5eaog0MEazTB+NqNG7X3WcvB+mm
	JRML9p17ZeLlg/bOSC6QiTO6yKRI6sjRQfnWIHFS+v4W/lIplVco/nBcAKcgvzWQbraeksOxjvC
	3A6r+lSqJzpzUSudk9fErDsRlB
X-Received: by 2002:a05:6830:442a:b0:864:3d56:9f4c with SMTP id 46e09a7af769-86683ee76demr15773897a34.1.1798405373862;
        Sun, 27 Dec 2026 13:02:53 -0800 (PST)
X-Received: by 2002:a05:6830:442a:b0:864:3d56:9f4c with SMTP id 46e09a7af769-86683ee76demr15773857a34.1.1798405373022;
        Sun, 27 Dec 2026 13:02:53 -0800 (PST)
Received: from [10.0.0.209] (75-168-236-4.mpls.qwest.net. [75.168.236.4])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665440a4desm25045174a34.19.2026.12.27.13.02.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 13:02:52 -0800 (PST)
Message-ID: <4a9dfd12-4bf7-4274-b0c1-2be54703d6b2@redhat.com>
Date: Sun, 27 Dec 2026 15:02:51 -0600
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
Subject: Re: [PATCH 0/2] xfs: stale-but-valid metadata blocks with high LSN
From: Eric Sandeen <sandeen@redhat.com>
To: linux-xfs@vger.kernel.org
Cc: cem@kernel.org, hch@lst.de, dgc@kernel.org,
 Brian Foster <bfoster@redhat.com>
References: <20261227205522.1136213-1-sandeen@redhat.com>
Content-Language: en-US
In-Reply-To: <20261227205522.1136213-1-sandeen@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/27/26 2:48 PM, Eric Sandeen wrote:
> Last week or so I debugged a log replay failure that as far as we can tell,
> is due to an unfortunate and unforeseen corner case with LSN validation
> and "golden image" style system provisioning.
> 
> It originally looked exactly like a block device which had lost writes
> on a power fail, with log replay failing due to higher LSN cycle numbers
> found on disk than in the log. [1]

Whoops I meant to cc: Brian too as LSN validation is kind of his baby ;)

The place where this was found is planning to try to mitigate it at
imaging time, but we can't expect every provisioner to foresee this
problem and work around it, hence my (weak) proposal that we do our
own blikdiscard at growfs time.

https://github.com/rh-ecosystem-edge/dpf-hcp-provisioner-operator/pull/442/commits/74b82287640f1126b08f65cd9d2f35a215bf8fce

-Eric
