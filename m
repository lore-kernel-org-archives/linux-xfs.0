Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796942967;
	b=jwqrQMkT4hguUZF2J8+d4vRMzy6jRiY5Hywqt4R9P14J/Gd+3nf/D8Btk0o2l89ZYrP4
	 /atGF0ZysZ/8tOk4uwDeVQbmvIQHS+23FP8j1q0uOcolhOeGZlMB7xxD6h7zFsi75ii1m
	 SvWKULFOT2VHm/EZCFvacK9SsQQuAMRyMojneDycQBMpFxn6r+2w/aZrbCkXXtA+e0ozM
	 9yf+zxRJxpQAr8NWL1ZTxzd0aM45cLhn9UwOpTEmTFvilFQtLYQvDOX/Yl1oWGuxIUfnm
	 JZdlw44WnjffXEwVQMB6Vd4I/lg74oos29BetZBZhqY0adRnrLHco9oZyUEalffAoDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dcXFFomGftddOfH3kKwtTrsFW/h/0A3kurO/e32MQsQ=;
	b=pGUu73DptKx2pwStC7Z7zG18SxHBqdjhhs3bae3DRCnt0awzXbMucLTYp/sZyFhW+Vy6
	 dsBUi0IFpmijp4SbXSSl7pEvlQ0eOTjjtxbN3ccv+zWFiEpZFyK+CvAGf0Excwf2T8Xy9
	 w8AhXoeI+cjpPl4j1p8pxGavjb72IM9Ia2biqo7b7r4kY6AR4lTgJ4NOOA+DFqPGSftbD
	 z6UynYhW5DbS41Cux6gLsPpymUS3AT27xWAZZdlf0PNtqv2y1pnOCdxPiQanRfFK3QtUu
	 YQDnVxlXQEk3k/43rDkddjbynwQOY32mCiHXYQ0K9aUOZa5THSIIz5fyUXr5iKspa1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VaQ9/MnW";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B049606A325
	for <linux-xfs@vger.kernel.org>; Thu, 10 Dec 2026 22:49:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B049606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VaQ9/MnW
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-490d59c3edaso4999f8f.1
        for <linux-xfs@vger.kernel.org>; Thu, 10 Dec 2026 14:49:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796942965; cv=none;
        d=google.com; s=arc-20260327;
        b=fEFZ/Vl/QGFY9BFiVhJPyLnUwBYmS1kxMZVJVzSiORGM35i66f9y9SPAtIjHq/zWSu
         UU9d09NhF/qkdu+Ad9MjTqb5HE4r/ad1KRIP9nu7ty235vW2ne5TF0a3fXgzYpIO/QIv
         oTabxmfPuXtcsw3A8ndh1llzxhJJAjQnblQZfQmib5UJF3weJ0+z1JWh5nNOyxXQ0T0N
         kY1t0Dx4hZ/aTdodmumJndSoY/WZxvWnfyplDZ2+3MM7RSYQwYAqDTMWC6CTS8xJtqrG
         zXs4TKrspZTSEcdVYjwMQwq0bvM4e1ehtE9Y9J28xXdUtYPgMxcXk3w7hRLQ6sqK/2WF
         J+uQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dcXFFomGftddOfH3kKwtTrsFW/h/0A3kurO/e32MQsQ=;
        fh=50nBIZ99RPeEzqjmzZZHsc7Nb9WHTNgvgkbCKVdx+tU=;
        b=Of/2eZTItWHSzKNhI5AEeRGJvOSsZ7hvWeIWZdMLeZJoUmjpdcCaXDqieo5Nnid+nI
         wYkFtMbIW4ua4gXb3D3FNw4pjGWpf4LIEmUgBRKW+f6bftBwK9KNpjYKHBWCIArGukfF
         PM1MfHD7ms1md3LIbsChYXHa4G8oFolWibrvjcaJPs5gqRKIIdJHOw7ty6N2gPCdaz+C
         XE1d0K27F5r1CYh7OykYdcO7tVhA7QO9u8xWndWD3gqJcwfdFpRf0Ksns1iSdG+1Q5ne
         PP1H7FnBxlfab3MHZa10jQCqS+HUH1i5h3u+Jy2L5XNA5x701Luy7kgDR7Bgpw37xz+W
         kawQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796942965; x=1797547765; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dcXFFomGftddOfH3kKwtTrsFW/h/0A3kurO/e32MQsQ=;
        b=VaQ9/MnWBkot3TzmQx9WxbAvPuQTdY9w9UyXTFYSAnponZU+0H9p6b3Rp1fObBNnMw
         +J+GybnYT0DgCi6JGN52KNWRPA6rSk2AIwL2CqhEVG/Jk77rYOzYwRoPDbft/dTiqY8e
         C3s1WwDT8atFUU3iQ2cs/kKaavAy70vdoNUneyHu2umZmZo8PACU3YmBTOnnVngq/QlK
         0QxjEXej1x2ARqi4/F44BQ0if53rqB1OTxh8i9kwpRjdD9sZXZCaGTi2FMF3pj6MfXdZ
         qW+fRONMNtaQpumahARckmgtxD7+YiUOY6YBxfnpQCNGaJ9YkB3lxCvvn9RWzW3pQuWY
         WtUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796942965; x=1797547765;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dcXFFomGftddOfH3kKwtTrsFW/h/0A3kurO/e32MQsQ=;
        b=F7xt5t5JtSZgL96XywmsOddWyGCmMsCKJXWw1LtKd3BoSm2MEJVricqVciarQPbUqg
         tV8zRtbVQHRUoztYe52e6Ypy+MOE9mU/+P2gxaBu1NxN/67W/KRJ6aDKcbEkDLifK7Ve
         E84kxF5Oja7K9Eekyr6Wfxt1EuwVltsXiOIvLuPg/4T94cInYhFLRuCvDBt4ILc+sy2b
         h6Us3gQtqwl32TiWWBmv2uBlPnRJs37YL+F1h5MLP95aaHOfbfSNmeZ9SVUcz9fVQzjr
         jSwLxiZcKnn/9GvRGPIESinDZIZg6x+RLYAJqipHCp8j3BdzJB0JJiomkbK6eWo3FCn1
         ulvA==
X-Forwarded-Encrypted: i=1; AL+hErHuA3oReUmYttToZbKaMZ3zsNGEAUZElmNv/JcqxNXViMEwYTzCznf/TGydXxTf+sgFv6sk7ir5Znk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLgLOG1CgS69OVKOoObsjaw7TsWV836M8OIfqNwSv9udPTnWze
	YFI0ldMC5uJ8D6HwCQefNdKff3iLMRzD6KsjPKptXdHDmWuwrgjGSConzvkAJ6FDJPza0+LtmLl
	UJrT9iPcFnU8dSiPdzgFKAR6raHFKk6U=
X-Gm-Gg: AZFdTZemlRXftxm9LDdl/Jpv337GO8DGDDVTui06MO2QSwd6OLkGp/vAS64LQNf8cPk
	A74DVpWQ3O1Ts+mO2lSFKkQhmS8uS9rZcbmycZvzEABNIWphodC7dyu/jF5YdAnw4pEr5xEi6J1
	/KgTMIVKDsd3YudT50GkGC+Riz6Oy/TbVFtGQGc2K+/BxFD+fk+vNqSUhDtHamqd0RE7av6EtEI
	uspnNck60d9MdKndg+5To16hSAyUpclxIBM3GFAiHht4FRYzRjX8JqwfzvV2/64Vzyne8ybGlQ/
	hn1D54qtbwVjl/xiLJSlSMUbj+SQu+0e9PT2zfeiclMUzDyN8Dipy7U1HAYMvtSnSfnmbdxTfsQ
	BtcKS7IrTERqkwDlPc74PLvlp4YhQH35b4eCtgpA/+hApF+N74yL4mQK4POFeSa3dnneo4qImnd
	4FL5g1Tnp57wstcyXIh+s=
X-Received: by 2002:a05:6000:40c7:b0:4bf:2fa1:3c44 with SMTP id
 ffacd0b85a97d-4e372c6f464mr278055f8f.14.1796942964820; Thu, 10 Dec 2026
 14:49:24 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210163016.3875630-1-hch@lst.de> <20261210163016.3875630-2-hch@lst.de>
In-Reply-To: <20261210163016.3875630-2-hch@lst.de>
From: Joanne Koong <joannelkoong@gmail.com>
Date: Thu, 10 Dec 2026 14:49:12 -0800
X-Gm-Features: Aa3M54ot2BLOH8aDHY9dKmbZMYoj1nfLY8llFea9FYP_1ZIkAWID1Tqcb3hXM48
Message-ID: <CAJnrk1YzjHgo5zFFo278DL4s5kHidSH71vaK0g=x2RKzANpS_g@mail.gmail.com>
Subject: Re: [PATCH 1/2] iomap: factor out a iomap_read_submit helper
To: Christoph Hellwig <hch@lst.de>
Cc: Christian Brauner <brauner@kernel.org>, Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 8:30=E2=80=AFAM Christoph Hellwig <hch@lst.de> wrot=
e:
>
> Prepare for adding more submit code by de-duplicating the logic around
> the method call.
>
> Signed-off-by: Christoph Hellwig <hch@lst.de>

Reviewed-by: Joanne Koong <joannelkoong@gmail.com>
