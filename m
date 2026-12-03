Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317898;
	b=ZBfCbPsXPf9raKqCkGvbi51bcNB0Gd+pGfwF+enQQ0SsPpPG0HAQeQHLSfLPTD94JIHj
	 6v4Bcr5UlZoXgQTExrODzCJ8pd5adYQPrVoDIKcVwbZRz5hmBPy6Nr+Gxc0Gg7Kw0rsL3
	 LG+RvfXDiuqSW8k7bQ8zIu4ox4I2Kzgy8rtW2CycCTySwmbFCYChXuLVgcTGRHAAS/1zM
	 vkSUChNsGvyOxqmle8ZFoMD9Ap0MFVSHKm99mDndnJxQAzwSYXsakrH3rjBigJRBej8UX
	 YyuNqEjojV+IGHWAo4mjVXBs5cW7ztHpHpp/tggrrMlV7Y6XplROBXevNhgPAXCpPaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:X-Mailer:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type;
	bh=7eWqhoFKAx3x6W1xkPvQbiIy/eAXO8jDr/UuqEOEPkQ=;
	b=TsoocuIZrKAYpbYL1U2thqFeIgkh7+a99gHQx4U7V+zTyOTjhm09EeV3Q6E8dHSmAtxi
	 Nl1GaakSQc1GT5IrdMHb+KClwi8oGOcD7HFK9jM3f0aL6r+38SyyzX4tsQ3t173NS3Ye5
	 Nfl/LwJlSKAuB/UOwtlgROa5NyE8dQ5MZ6aggXwTjy/nVXMqdxRC42ONKm8Zd8/Xz9NkC
	 G4mWiXzUXOKf6G4+rmxkV+HuX1qnyq+x8hxhj2z7SQLIPpMhPEYR7SLmHUKjFhNr9hUJn
	 E5eNYHrMsDfs9emVEkN6N0OcMhrsaCIbENUCHV87OJEMSwux4DXGpROzmLrSEDUUbIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=N5MJykUQ;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D36D1606A684
	for <linux-xfs@vger.kernel.org>; Thu,  3 Dec 2026 17:11:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D36D1606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=N5MJykUQ
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-6b1afdf5196so5865999eaf.2
        for <linux-xfs@vger.kernel.org>; Thu, 03 Dec 2026 09:11:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796317897; x=1796922697; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7eWqhoFKAx3x6W1xkPvQbiIy/eAXO8jDr/UuqEOEPkQ=;
        b=N5MJykUQGi7ObzzJPbvp15kDYZsQLMTGgj/FN13+GZi+InhuwQuxujl/Zt6HTIO+sG
         DK5Dis3R6jfinLiftVje8MsGDIpJnQ/cw7o16/F+KVMRdlaWnJ2dysnFFABTlrgIGc33
         cCkcVaGqjK4q05aiFGNXGV0XeLlMamGi9aB/tHntocZTAISjd8z0S9VBXxys4u8vL/gu
         onda9c4a3ZsH8wXJEjndEJVor513J9LQXvEmJkSYrsmuAqiNYLKYOJ8yOAFEr31Kd504
         MHDlaAH9RlF/mFg8UlsC3HjImstJrQUZlrxGEY7ou5CeJR0Ag4cqNow8faE3rAGqlP+b
         AWDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317897; x=1796922697;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7eWqhoFKAx3x6W1xkPvQbiIy/eAXO8jDr/UuqEOEPkQ=;
        b=MC0fRqOcuhMOBoUM8A10DS37Or2wYbe71hZlpr8seFGv7ysXAiD2A9QL7HHY3M4y0g
         Xg5qWMLUzTlEqPfVOYVvqZxypUW80lAmpI+LuyM4SdokeVFJbaXpuIz3NPimms0lDBb+
         7olmzbesIW9/9D/OOBgtpU0OWVO3/lJVtydY8GOko3ADzabxASfaui62jpXYCh32U3Du
         TXRlgOxipmLe17tS3XvZxLPhpV4cTx3dODgsg5I+YRPIcw80o5KUxj1xamCf4ryQexd8
         VMr5ij4A0xjUQhOv8aWmYLMqZqDJTTiwQtGxt0jdLZTDTuMK/KavsA1BnYtqSkdVgIze
         IESw==
X-Forwarded-Encrypted: i=1; AL+hErHLTMYnEWyCd8bi8LUebMTX4qBDfwpGp2vs7tb37KREUrwN9JCoK00f1X/l/SbH7DuBLemh/YDFYsk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+WTtD/m4pAFADwYnbvjmi2gss4BiQjYQbo7jxi0yhu1RPdYzfK
	W7/hxu/fReyWCvtwWotalvP+16nJMpMta/lsq9ICtMMv2X/gg3N1pUUsPvBjG4fUGQE=
X-Gm-Gg: AZFdTZdaBcJb+EjsaC5o3efJx1OqLqjPzSoomXSr0c6ldyWV4ziENOUCmz7AJ3Nr+ID
	GmhYvVjExi+JyJyzyDzh3avUgK+Ht/AG0pA0Kz6VQDaj7u1x81doSkget/ef8NePHvOltdamdij
	VrULFGcrFMggWrpqEgq927v8iKALDdEotFv/kjEguYW1B2OphIUj9Tro7gsFCHdp5Je7fvMHlAZ
	Jir9cczLSRyk1JQFpG4BlQwDt0f+P3ZC27Pe0DcXsjjH049c0n67/BOWAhylXK1wRI5ox71esm3
	Inq9Qirj6SgdeIDuvctntCT3VUqG+R1X6o1BNgSoVSMfU5hvyQQ9i2QsF2iok2dpu1LNZlq2fdi
	DjMgJuQUKCpcgfPrQs5fvpGK7TtZa5wkRWR3Qv+lJE/tVQa7jkinjhKmdLd9N5PM9eIn96GHd+T
	x6YCmFxrVO3uS/dmhNfsUDygO/d+wbsJufbSQGekqiI22BO8LdL+pvuuYrg2KT63OI/4wm+gpEE
	Eg+HNg2yjF8irlOMoE71AescHpAm4OOozsrV1FCOqfICgteEDGGWOBgIGsxASPKcZqAHCo9IPTk
	X5GeJ0DFWlu1brN1gw4sHfWJqcCCohCqAA1Wt6o6rQqm3DVn/dtc2KEhl5vXBtv/+wQlvg==
X-Received: by 2002:a05:6820:c5c2:10b0:6d7:a13d:fd7b with SMTP id 006d021491bc7-71b3942fc1cmr24442449eaf.28.1796317896596;
        Thu, 03 Dec 2026 09:11:36 -0800 (PST)
Received: from [192.168.254.51] ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71beef0747asm215107eaf.2.2026.12.03.09.11.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:11:34 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
X-Google-Original-From: Benjamin Coddington <bcodding@hammerspace.com>
To: Christoph Hellwig <hch@lst.de>
Cc: Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, Chuck Lever <cel@kernel.org>,
 Thomas Haynes <loghyr@gmail.com>,
 Linux NFS Mailing List <linux-nfs@vger.kernel.org>
Subject: Re: support for RT data checksums v2
Date: Thu, 03 Dec 2026 12:11:32 -0500
X-Mailer: MailMate (2.0r6272)
Message-ID: <049F10AB-3AA6-4EE7-B521-A773456C94B8@hammerspace.com>
In-Reply-To: <20261104085929.317544-1-hch@lst.de>
References: <20261104085929.317544-1-hch@lst.de>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On 4 Nov 2026, at 3:57, Christoph Hellwig wrote:
>  - exposing the checksum to userspace through io_uring with
>    IORING_RW_ATTR_FLAG_PI.  A prototype of this exists, but it needs
>    a bit more rework of common code than I'd like for the initial
>    review.

knfsd could use this too, as a pNFS data server.

The flexfiles v2 draft (draft-haynes-nfsv4-flexfiles-v2, Tom's on Cc)
has the client checksum each chunk it writes to a data server, and the
data server stores that and hands it back on read.  crc32c is one of
the algorithms.  With rtcsum underneath, nfsd could pass the client's
crc down with the write and return the stored one on read.

nfsd does its I/O through a kiocb, so IOCB_HAS_METADATA and a struct
uio_meta would probably work if the file side takes it from any kiocb..
today only block/fops.c looks at it.  Is your rework headed that way,
or is the prototype tied to io_uring?

The draft's checksum covers a chunk header plus the payload, one per
chunk, so it doesn't line up with a per-block crc yet.  Do you already
know of constraints there? (one tuple per fs block, crc64 for >4k
blocks, alignment?)

Ben
