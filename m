Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435455;
	b=PqXTAUn9pBaK0ZasGfAbwusSEr/8xQjx+Lfiy8nH/8mM/Auh7lqmLPwsOgy/3AZGCHCN
	 5wO05NkQBdDp1oj6lsj67YPXvd24ce/eXDlPrPXTL+f8F39CPX2AmGOD27f70bjo3hUyj
	 FTS5srQ6S65mK6TEoIQ+bmkwl/av4xNT0nVkCZmW20S5k0L2o0rwYuAS8q5ai0a+5hkkX
	 Fgw62c+FXvMdLPPDTIYTTMHjzdBmk627vOurqn+MpY+c2joK9DlgRIwI3h6yT1ISomud2
	 j3z2hYe8asAeRJvJpNp0/7lI8ZSihYXu7kNEH1VMI4uAEShG2j3g61oHD01ca8WV1VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435455;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Scanned-By;
	bh=cUqvx2m0F7lZNd2ArWWgtmObGwAGo0NMq6itk37QVPg=;
	b=kNUJYCmx7LCCuhaMBDE7KxBTLLsj7LwTkBR9mZKBcHJNNvCxY4ROJIW+8Y8ghrlmaIMJ
	 epH5s/ZyN8edDaPxvqpz/9YzzPbbsZHq0frxYZU3YvKbtslGHZh9bYD3gRsXbC+S2G/q9
	 3Qms939jn2X9ozTg6cLRphLZ/G5rPu8NB5gRAsEdI1GFvlx0F5lC3Kn+/Pvx5cQu8sO1p
	 nuRCDcHHerZs0AKenFIxVQKojmhI+VYx5I2MGg1DUiXaopzdGBSVKpa052/AJ94d/H0Rn
	 NXMgF59+mNzHgMrBUfFjuqX7XxXrwlL7dF4SdhFJpAKnt50eQrGmq2EavMbmNkj1wag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gyrGTE2x;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27946606A687
	for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 15:37:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27946606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gyrGTE2x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797435454;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cUqvx2m0F7lZNd2ArWWgtmObGwAGo0NMq6itk37QVPg=;
	b=gyrGTE2x9I20LuUr9HpaSnpq9InVe2AfR6UKl2N5yG6DJz5phM+8ODkmlvamrItfCEgBR/
	ljY4yyFxfeC07WPbVJrauolFlhaK7iU2mUl29cW6oIOnqNf/EbBWHVrZLAHF44jfO7r832
	kxZR9xyMMVsQw1jKP6w7mPlUTgG+6i4=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-383-xqScmiqLOdy0qwkvPnXzpg-1; Wed,
 16 Dec 2026 15:37:29 +0000
X-MC-Unique: xqScmiqLOdy0qwkvPnXzpg-1
X-Mimecast-MFC-AGG-ID: xqScmiqLOdy0qwkvPnXzpg_1797435448
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 443051800365;
	Wed, 16 Dec 2026 15:37:28 +0000 (UTC)
Received: from bfoster (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id D5B531800257;
	Wed, 16 Dec 2026 15:37:26 +0000 (UTC)
Date: Wed, 16 Dec 2026 10:37:24 -0500
From: Brian Foster <bfoster@redhat.com>
To: Christoph Hellwig <hch@lst.de>
Cc: Christian Brauner <brauner@kernel.org>,
	Carlos Maiolino <cem@kernel.org>,
	Joanne Koong <joannelkoong@gmail.com>, linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: Re: always initialize ioends in the core iomap code v3
Message-ID: <ayKwNHlGgpl4iKi-@bfoster>
References: <20261216061820.783762-1-hch@lst.de>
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
In-Reply-To: <20261216061820.783762-1-hch@lst.de>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

On Wed, Dec 16, 2026 at 07:18:12AM +0100, Christoph Hellwig wrote:
> Hi all,
> 
> this series moves initialization of optional ioends from file systems
> code (currently only XFS) into the core iomap code.  This prepares
> for supporting file data checksums in iomap which will be implemented
> in XFS soon, but I think it also generally improves the architecture
> by having a more clear layering.
> 
> Changes since v2:
>  - trivial rebase to vfs iomap-7.5
> 
> Changes since v1:
>  - send out based on linux-next as both mainline and the vfs iomap-7.5
>    branch miss critical dependencies
> 

Looks reasonable to me:

Reviewed-by: Brian Foster <bfoster@redhat.com>

> Diffstat:
>  fs/iomap/bio.c         |    3 +--
>  fs/iomap/buffered-io.c |   19 +++++++++++++++----
>  fs/iomap/direct-io.c   |   13 ++++++++++---
>  fs/iomap/internal.h    |    5 +++++
>  fs/iomap/ioend.c       |    1 -
>  fs/xfs/xfs_aops.c      |    5 ++---
>  fs/xfs/xfs_file.c      |   10 ++++------
>  fs/xfs/xfs_ioend.c     |   14 +++++---------
>  fs/xfs/xfs_ioend.h     |    3 +--
>  include/linux/iomap.h  |   22 ++++++++++++++++++++--
>  10 files changed, 63 insertions(+), 32 deletions(-)
> 

