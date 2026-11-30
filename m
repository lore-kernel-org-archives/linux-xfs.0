Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796045597;
	b=RTJF7EVXp5gWrk7TviZV84Asdj2tQ1Tbuq3b8AAq6TVhOQIEhjib+A71vkJKlz09n8YB
	 i61jO2WbF44Cg/pISR/9K9/WPcHroTS00JeNWtLJYQVWYHkXqmln/buEq49wWkok7/LKx
	 fpbFDxDofE2HxTo15sYrGS+jOfHY7H4R5E2dlaZFZZt77siAs9e3jgTMy4MzEheoll04N
	 US8W7EfkwFEuCRIWYyVY7Sbk7axBidjiL6pYAK7jCCaMoeDUjrJZpF2cG6/xMy+armdb7
	 npyfrOGQ9oiGtK9glPhGOvfhqjfGOCuGv1O37+VFuWNxl5nj7pMDP7Y017gLfjlNvGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796045597;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=L3ZZUpZQv6OH7J+TQEpaQ9xleVN0paIrZ1e0B72UU4M=;
	b=gq+1998n8llGY7u/FAnSd1DUeyndXwV4FiOZlqp+KmxQZYxFFwp4idXD4X/Zq84O9W5o
	 64wI0n7UX02sqL2Fywkh/ZOMm7K0pw9u6dXvyuOQsVbrkfRAKdYd6Jkax8Q3eag1l/yuK
	 d99DhhdZzGSK4T6SxjIs3DwZX2erUEKxbN2GIG2bHOFeCLTK7klGPTQgaFrGYf+yRRPx2
	 tTtVyi/FWBEseRerO3tiN+QTJUFb+EOLyM9kSSeZqQNrwx2Oley5W6VhKQsVTeNELUdQb
	 P5PLvUl+o/5nW0CDR1K42SXXdW1SjoirpLq6Wboc+rTxHJu8Ogulz6FzpyTCmz/tRCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VV38tueD;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="M2/dEdrc";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DD2C606A320
	for <linux-xfs@vger.kernel.org>; Mon, 30 Nov 2026 13:33:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DD2C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VV38tueD;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=M2/dEdrc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796045595;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=L3ZZUpZQv6OH7J+TQEpaQ9xleVN0paIrZ1e0B72UU4M=;
	b=VV38tueDX7PtMiCVcPdAN9+bbA68mpLxyISQ6iHLcsGcoAwRHKwV2X8eYFvKpMSglp3uX4
	L3U8zTljJwD/JGwlUve3ohkpgbWT9U2eRqztozDs9g+BsYm0YZCko09eJ8Mh5kqSR88cHH
	yOnhAutoQ0NYBYcocT1j6B3FtBJZcCQ=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-637-tLcF-0IvMr6KGTmyh3SP7Q-1; Mon, 30 Nov 2026 13:33:13 +0000
X-MC-Unique: tLcF-0IvMr6KGTmyh3SP7Q-1
X-Mimecast-MFC-AGG-ID: tLcF-0IvMr6KGTmyh3SP7Q_1796045592
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4a17741243eso22070955e9.0
        for <linux-xfs@vger.kernel.org>; Mon, 30 Nov 2026 05:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796045592; x=1796650392; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L3ZZUpZQv6OH7J+TQEpaQ9xleVN0paIrZ1e0B72UU4M=;
        b=M2/dEdrcsDpOE3jCKoBA9zQnz/vvM4rodDIui3YtR326DRCDDglL0CFslId2+ybYWU
         zhVykR27QAbV01gtmUYK77tQwUatbBJeyEO/24FB0KakElTk5R98YBht+I7D/u+m6RKW
         S3eqc/ldQh2dA0Nn30nmB398KVI9UcXrKXgw0/7HsQaJUb93ffHa51QIdlBhM9y6NuZn
         zERwY8QRSmCpHdvQ/Mu8GILPem4rJaCL839c2cN61dLMa/DBMwvudJcl2sevQ4fNAKmI
         E6hWDXXnUZa4eITCzTrFwTwV7rM/EFTTRZD7WuIx1xKj3ukS9KM9TaY1Ajab5/AAsEgo
         yqVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796045592; x=1796650392;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L3ZZUpZQv6OH7J+TQEpaQ9xleVN0paIrZ1e0B72UU4M=;
        b=wevU9WVbzS3eWY+vVUCcmapRCQySpHj9UWKD+Op+Ee+OuSY87J6YBRyh92A5ypV90K
         5iyJOSi1M+u+Vl0cbCdokfa9S9fVu6Nkni5j0RDYbe1Mrz3H1fcV1vf0hBamWwIZQF2q
         75n7quL5sK8LkWQy7NCOIzH4PAi4eyTmiQJo7cQJwZxcnIcGf22VLyrXpjjhCQQS67e4
         6RY2RuXUUx05zFz/QGIgirTQyaACaUpP7ERTOnRY70l1yOlFlglomQCtHc932+4zj82Z
         z9Q6DUY1xJT8u8RGq7zOG69TxgoYXiP1uz5GjecO50kelKdmyvcen+0V4LRP0VYVGd5J
         4d4g==
X-Forwarded-Encrypted: i=1; AL+hErGNPMENPB00JTmGsZSXWFHM+GhUdF/FyA3i0N8qtOXhvwPZGZeWnEENfFc2G7T80dOqrskyIuolYzM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+kfjjxAvjbpB5CfQDOuv2U50M/LUuTdyAwlrWzgbalaEjbxd/n
	TSMoyfCeJJ5bN2+KvkWI2B+WjnCXaDVnJyLxEbzfEzqXZ9CfDzB4Gax7izg625J0w3LC13PIO+/
	nNrdjXaIJ/DweUZhDlM5cfZTS6XtSX3WJZDYAjhUOhdX3WeqCsxyhoaf+UlpR
X-Gm-Gg: AZFdTZfMs3BcrILZv3R4NLukJzRvvhJYFsNtv7pNxhJ8E70bni1tmAJL9hoSi4rJ3kI
	v/SiIh5lZCP08zUcqjCJxA3Uhc5Mk68lziALpmPQfUjkBURk3VbyT10SeDzulsKikpEi7iiUhwJ
	xDba76P2+UpvySDGakLTpxaDZNK9TjsR0rdmxwQiWur/w+XCQZAQkKSQ9PAZMqEBO0QWoZXb1jx
	jUdHmZOnAPN1Ys3T3LVVjT6x/SghfgWf1mmY/mvk0hl7RuS6M9YnvLjexftSAZeOn4On7LxlEC5
	dNKKnUx3i40T0uHaCeoRwScriCPqLE+LMMT64ZJjrG0aiAARdDY0oKYstD117+7YIGgU33DTkf5
	PwjIGNS07tOMUSAKWMtT9MFXFTUukZeI6cexRbDJd0i2ioJGaIhfkGAi3Pb12aVmihT2vY5YW3t
	L4SkvEJUk=
X-Received: by 2002:a05:600d:1c:b0:4a4:fc8c:cfd9 with SMTP id 5b1f17b1804b1-4bb9de0d5ffmr400418205e9.25.1796045591906;
        Mon, 30 Nov 2026 05:33:11 -0800 (PST)
X-Received: by 2002:a05:600d:1c:b0:4a4:fc8c:cfd9 with SMTP id 5b1f17b1804b1-4bb9de0d5ffmr400417325e9.25.1796045591291;
        Mon, 30 Nov 2026 05:33:11 -0800 (PST)
Received: from aalbersh-thinkpadx1carbongen13.rmtcz.csb ([217.30.74.39])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906640a2sm562658145e9.0.2026.11.30.05.33.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:33:09 -0800 (PST)
Date: Mon, 30 Nov 2026 14:33:08 +0100
From: Andrey Albershteyn <aalbersh@redhat.com>
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Amir Goldstein <amir73il@gmail.com>, 
	Miklos Szeredi <miklos@szeredi.hu>, Pali =?utf-8?B?Um9ow6Fy?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, 
	Dave Chinner <dgc@kernel.org>, linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, ntfs@lists.linux.dev, 
	linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-unionfs@vger.kernel.org
Subject: Re: [PATCH v3 5/5] docs: add fileattr API documentation
Message-ID: <aw134JzylIXPJrDV@aalbersh-thinkpadx1carbongen13.rmtcz.csb>
References: <20261129024233.2361718-1-koray.fra@gmail.com>
 <20261129024233.2361718-6-koray.fra@gmail.com>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129024233.2361718-6-koray.fra@gmail.com>

On 2026-11-29 03:42:33, koraynilay wrote:
> Add documentation for the fileattr API.
> 
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  Documentation/filesystems/fileattr.rst | 530 +++++++++++++++++++++++++
>  Documentation/filesystems/index.rst    |   1 +
>  Documentation/filesystems/vfs.rst      |  19 +-
>  include/uapi/linux/fs.h                |  28 +-
>  4 files changed, 568 insertions(+), 10 deletions(-)
>  create mode 100644 Documentation/filesystems/fileattr.rst
> 
> diff --git a/Documentation/filesystems/fileattr.rst b/Documentation/filesystems/fileattr.rst
> new file mode 100644
> index 000000000000..9e3515dc4517
> --- /dev/null
> +++ b/Documentation/filesystems/fileattr.rst
> @@ -0,0 +1,530 @@
> +.. SPDX-License-Identifier: GPL-2.0
> +
> +============
> +Fileattr API
> +============
> +
> +Overview
> +========
> +
> +The fileattr API provides a modern way (instead of the older
> +``FS_IOC_[GS]ETFLAGS`` and ``FS_IOC_FS[GS]ETXATTR`` ioctls) to query and modify inode
> +flags (like immutable and append-only).

Note, there're man-pages for file_getattr()/file_setattr() merged
for a next release [1] and [2]. The `struct file_attr` man page is
already merged in 6.20 [3].

I think it worth referencing these and maybe focus this doc more on
internals?

1: https://git.kernel.org/pub/scm/docs/man-pages/man-pages.git/commit/?id=f73700438c6cdbe80a28619dbc3f41708e339247
2: https://git.kernel.org/pub/scm/docs/man-pages/man-pages.git/commit/?id=e5a0a8c70331002298f070920e18ee0ffbcdad32
3: https://git.kernel.org/pub/scm/docs/man-pages/man-pages.git/commit/?id=8afa46e2ada9331c44d91026f1214b8ad4c1cfaf

-- 
- Andrey
