Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797622256;
	b=pOMsBg8xeCr4ZBY1XRCF02QqPg1P6bIT+gpNDczBk9nHJFQ4zZvE5AGj1tnNY6/+IUdx
	 Y6oJYFGiw4q/PEgbVbhL+NTnqr1A2zPFkiAqMB3YVaOLI94VUdesVCwf2wTZSv/zM4QQy
	 UYUc+9KKSymMcmyIfJcS9BqehX1Mpr5nywBIqYLPW5aYILD+CfEi6AVObzzuHut0Wxi0A
	 ftJBE5eUhMBlhdq5cu0BNLM1ryUS45ouPugHcybzn1YgmDAUA1PF/JsTVPctwuNyPr522
	 J/Gu4j/PTnsqokRKY1gc6o/XO51sXbUbYatWw+A2wbEqRzQwk4GJICZCONOkLckpoaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622256;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=/Oicu3qgkCLWVgfZHYYmzs0YIlRvYJ5A5KPQNvwnR1U=;
	b=JMpQeM/kNcuq33/9fOqhRpleO9pbJyiA4X/FEyQF7YNJ4rp3VwbULUhgzB9AtUjJJjt8
	 Ij1/r/OrI+4mJGWZWGLYqjXtBGhu7cStKhUjaLVeQQDgkJKw4qFGRzOBwZUHWY8buBl+g
	 orPaszn4AYthlbjEn2IMWWIEeJifJ/pAGsVZN8xp+T11z7Z3k9bg+ITNqfzCLsjqdfnhq
	 SFGz3+h1J5Gwes9WTqljoo7cJXwqErIgHzADyv+BDmJQrXro4BgYqggQOorV2xyIF5NMU
	 dH1s4C5369Ja+M+68pPgb/+GeirZFlDEMHFt3sE/6kKw5F7wHrS0jzfe+IY4sCmaNtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="IWEmuvo/";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ReHuBGq3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DAC8606A683
	for <linux-xfs@vger.kernel.org>; Fri, 18 Dec 2026 19:30:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DAC8606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=IWEmuvo/;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ReHuBGq3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797622254;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=/Oicu3qgkCLWVgfZHYYmzs0YIlRvYJ5A5KPQNvwnR1U=;
	b=IWEmuvo/4eKonoZr4Ofx1jG8j71RiYi3ftLlf0jb31qkVi6TlbtNBXhQJO/VyrKOfRjVAx
	9O1JJcVWYFKo3qzJJvMu/PsZO7fGnTNvohquBnXek6zSLltWE/oiXA8QGJ9PNvhio9hOHj
	w4EIYPXFX1fKelnHZsOefkVE5g4/x0A=
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com
 [209.85.128.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-394-sfeNIq7HNPyuvW2KYkVV-g-1; Fri, 18 Dec 2026 19:30:51 +0000
X-MC-Unique: sfeNIq7HNPyuvW2KYkVV-g-1
X-Mimecast-MFC-AGG-ID: sfeNIq7HNPyuvW2KYkVV-g_1797622251
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b0cfe694c3so34081817b3.2
        for <linux-xfs@vger.kernel.org>; Fri, 18 Dec 2026 11:30:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797622251; cv=none;
        d=google.com; s=arc-20260327;
        b=GA7zgLmp6stwoDhXmjrLSWsF8xhU/cOOcImXVMU03hn9llICYq2I+FxvQe6OLzGGrX
         hD5HoMmQcjhu8OuuIQuysguXwYThIS9OLYvvyJJj5trRBd+QvZ1gSRL+8j0D9ZUNwYY8
         3W+MkDgw77DQOqQEDgoXaAqiR22vuGAXKkTZ8XNgKpnH/B6hTgcpGtp8nId/YLaU1yie
         CPgATMfZlhHWE+txMQQ8zCtHOEMpiYHncdEYvq6OmrJdj9/aqQ0ekubALOOHX+yYjzZT
         fxwTtAiZugC5FfXxweOwqPiIuP3D7+rm3ESrNtnZqSKvzvIWbldAUcN8mjgsvHPyA4We
         5aZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/Oicu3qgkCLWVgfZHYYmzs0YIlRvYJ5A5KPQNvwnR1U=;
        fh=uMhkn5q3J4AHJNXUbg6x9bg+lSNPInHRtBOrrJBs/lg=;
        b=ryrTfVPnhFhgmKrcTEnhhW+QSLlTnxvOTiZD8lSn5ZZ8mLRudzevwlOnSbJsQt0YmB
         oyRsXLtbNPfLFGeZdBxNvG1mErFjGjipshmukf2eP+1JY7YmeztPDfbKyPDV3Xf/n3n/
         ByPSNjaXf81YDunhI8IKnL3OUyuerMwnwpTlI9BWv6YN2kYKTPGiwpK0akfzd+YaknYb
         THYW37yvvEajCA+169UR4M/qz62OjZ2d8ncSd3gw5l6J+XN79UxHKe3RuUsNTRugK7pf
         BaYqe9vJgfogn5FP6s5c2oRJ7KgUhyIkHadYcbiDNw37KkGkaeFq/NGfndGyPeB0+K6S
         Ac0Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797622251; x=1798227051; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Oicu3qgkCLWVgfZHYYmzs0YIlRvYJ5A5KPQNvwnR1U=;
        b=ReHuBGq3nrK8PxdUEXHY3TXCPMaDSA4HkysVigiHOfp02LnveD/JRq5Z0wYydvLP3Z
         BXlmJUQi/sclCEMZlfLPfI/BqV2QojKFLCxIi8QW/hSI2EXbOPZj7cVf342NvvN5D18g
         c71NP4kkoGjRE6TaKKIPepvvigze5V6cXnA5pQ9BLF+bjZ2cudNep+drfe2Lx784W30x
         xf88oHRGfJwFFF7t5IpXBLuqIAWtBdffHANZjY/iHFXtmQtFLUNzrWAtWUMWkZDysQDj
         9ofD8HwzeJ5wU6LNE8zvbWEjJ5xZ4Yoe53dcLGc9yWauOjBT0rvMtCM6vNtEa1TTfISa
         68uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797622251; x=1798227051;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/Oicu3qgkCLWVgfZHYYmzs0YIlRvYJ5A5KPQNvwnR1U=;
        b=Xdwuu9d25jczFArvx7WvxnCPX7s9r5fJaO/+iXeQHoRosdk54s4lJuQjAzAtgcHCo6
         LNi5H9gc7s/eXD/7uISM7Bo+fE0utWKPWF5OX9iFSOIQnIoqjupZjhVhNOpiznLZ5Yva
         oyAYDDOCAd4iDCyJYSI7cmqBLeGIoFcWs06GCXAqk3njT5nAudd1tRIvbaWrKx9eiZV4
         uLZDqFt7OOE8NgXXfNiN3+lWrllqnUfQKxUcEUb+bCW1ZCppquNOrjYNl38ExOex80Y2
         qV9DTG5OoH+dmDdNUJHeubh3FZzJ5qGIC4aCsI8kV0B3WefdzA6a/qbYjrOMUInLS9Pa
         jNlQ==
X-Forwarded-Encrypted: i=1; AL+hErHCtDZvx1uuHWYaPDiVKXvjV7rNGMFZ8vYpmqbreXNyUKUgUHJIXDpP51SLZb23x9KvHVaRrC0msRc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUslH7HSit9ptnTQph1djkcydxecB6Xkkr5vyVZ0F9v6Xlf6zv
	cH3YSSJEYPh1ASg1QvPLyK0lBIyhEFVfnPjMJUhyFf7esVZmoG9vHaX/Vlx0rAhlsQ+iEMsw6KN
	QdjpqP6acHNob/pBjI7KDvMRxrMox2vGh5/T3PVhmnWM+73FyMxjQAgfLynl0mcpUgsYhtYH4no
	vp7xW0vLFQqwHjNzo1BrZ0N/XahkZ9JuX53D2+
X-Gm-Gg: AZFdTZcxO4TJPmHRQe4IVo+ZUaDoPsxQrNJqXH0ie8M1G8dFGJVxffEPbQVDh7etJaz
	d8y+hocpfojshpk+JxtAO2gsaz9W4CdLdePefQAJYESGbwb14iKyJEem4TNyQ+YjtgaUx8XLr6N
	vx1FEDVL605aqIqiY5OgxXChwfoRNUITUm9gx6bOTmCBgRoxv3SWtpsJGm1Opmy2tmXm0QjRZ1i
	oIrMU5uCOilBy6YhnvV+p8SK+6ol79eo/EVVgFXzZ9PICyozemJCAZdVnl3U9sfNV34ZgmYfc76
	9hCx3ovRWMKb/ZQS
X-Received: by 2002:a05:690e:12c8:b0:67d:b729:eee6 with SMTP id 956f58d0204a3-680cfa114bfmr1598166d50.85.1797622251262;
        Fri, 18 Dec 2026 11:30:51 -0800 (PST)
X-Received: by 2002:a05:690e:12c8:b0:67d:b729:eee6 with SMTP id
 956f58d0204a3-680cfa114bfmr1598150d50.85.1797622250835; Fri, 18 Dec 2026
 11:30:50 -0800 (PST)
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216103911.3301249-1-yi.zhang@huaweicloud.com>
In-Reply-To: <20261216103911.3301249-1-yi.zhang@huaweicloud.com>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Fri, 18 Dec 2026 20:30:39 +0100
X-Gm-Features: Aa3M54rJYhleo8EWxRed_i2czOv8tH63anBCx6wiSivXpcEvH6vsGhu47Vo4jPk
Message-ID: <CAHc6FU6VwsWZdLQ5rUqD7Y3hs9wLMTkYu4wLywTDcAHDcT7zqQ@mail.gmail.com>
Subject: Re: [PATCH 0/3] iomap, ext4: avoid unnecessary writeback on punch hole
To: Christian Brauner <brauner@kernel.org>
Cc: Zhang Yi <yi.zhang@huaweicloud.com>, linux-ext4@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, tytso@mit.edu, adilger.kernel@dilger.ca, 
	libaokun@linux.alibaba.com, jack@suse.cz, ojaswin@linux.ibm.com, 
	ritesh.list@gmail.com, hch@infradead.org, yizhang089@gmail.com, 
	chengzhihao1@huawei.com, yangerkun@huawei.com, yukuai@fnnas.com
Content-Type: text/plain; charset="UTF-8"

Christian,

On Wed, 16 Dec 2026 at 11:50, Zhang Yi <yi.zhang@huaweicloud.com> wrote:
> From: Zhang Yi <yi.zhang@huawei.com>
>
> Andreas Gruenbacher reported a concern that ext4's iomap writeback path
> can race with a partial folio punch hole and corrupt data.
>
> When the block size is smaller than the folio size, punching a hole
> that partially covers an already dirty folio first invalidates the
> partial folio and then removes the file system mapping and frees the
> blocks. However, the folio may not have an iomap_folio_state (ifs)
> attached, for example when it was dirtied by a buffered write that
> covered the whole folio. In that case iomap_invalidate_folio() cannot
> clear the dirty state of the sub-blocks in the partial folio, so
> writeback can submit I/O for the blocks that are about to be freed. If
> those blocks are freed and reallocated to another inode before the I/O
> completes, the writeback silently corrupts the data of the other file.
>
> This issue does not actually happen at the moment because of the
> workaround I posted in '3c612a5720942 ("ext4: drain writeback before
> removing extents on the iomap path")', which drains writeback before
> punch hole frees the blocks.
>
> However, after discussion, we think it is better to create the ifs on
> demand in iomap_invalidate_folio() so that the ifs is guaranteed
> to exist when a partial folio is invalidated. Then
> truncate_pagecache_range() clears the ifs dirty bits under the folio
> lock, which is mutually exclusive with writeback, so ext4 can then keep
> its previous behavior (before the iomap conversion) and stop doing
> unnecessary writeback of the data that is about to be punched during
> punch hole.
>
> One thing to note is that for a dirty folio without private data,
> folio_needs_release() is false, so truncate_inode_partial_folio() does
> not call ->invalidate_folio() at all. The ext4 mapping that uses the
> iomap buffered path therefore needs AS_RELEASE_ALWAYS so that
> iomap_invalidate_folio() is reached for such folios.
>
> - Patch 1 makes iomap_invalidate_folio() materialize the ifs for a dirty
>   folio before clearing the invalidated range.
> - Patch 2 sets AS_RELEASE_ALWAYS on ext4 mappings that use the iomap
>   buffered I/O path, and clears the flag again when the inode leaves
>   that path.
> - Patch 3 drops the punch hole writeback drain workaround from ext4.
>
> Thanks,
> Yi.
>
> Zhang Yi (3):
>   iomap: materialize ifs when partially invalidating a dirty folio
>   ext4: use AS_RELEASE_ALWAYS for the iomap buffered path
>   ext4: drop the punch hole writeback drain on the iomap path
>
>  fs/ext4/inode.c        | 22 ++++++++++++++--------
>  fs/iomap/buffered-io.c |  7 +++++--
>  2 files changed, 19 insertions(+), 10 deletions(-)

can this patch set go on a branch of yours for 7.6?

Thanks,
Andreas
