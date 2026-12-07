Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649014;
	b=0E+c6HtBn25B0bROMz5iRxvA/q1edCYcRyFJ+03XcHWNVRsS4QzkVfVWmw51H1UJ5WWh
	 W7rXvH7NNxQ4y6Kwh6WK1D2yZ1NOJ30MQobrWelhyrVRJgXZtogwn3DLYkDJ/J4SXHmqo
	 Qf278AS9YZfo+rZ7hYnXptefmgW+EfUMYbBVTr097/5C8zzRMWxg1xpMCm070j8GfVboQ
	 +Ik2nvLpBKT3Xtpsz9ED87jK/2CdmXW1kz1wNERgZXnEFCSvhFMXfZXCXOluXayfBXRzi
	 3q9fK1cN5F/n3je8ah2bKTR3PhMR68JvOj+uUn7Jn0y6JxLwaqEb7nJICRTrqRa0uuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649014;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Scanned-By;
	bh=dWl/Fgo3ZA58T8Ip6D3aS0UiNUzSlSee0h9uv2kJsKc=;
	b=vUAOia9PS0B6KiklQ2lKH963HCxgdflXwW8ZlB+i52nKBXMXnN6eRiAwIDzIgjunv/cC
	 +yEKaKMtP4BLxNmnqUCyafkstW1mI7TWbRtjfSSRf1l/PQBYShk2OdKdf/BdUmlrfpYL0
	 UWxpLAN3ZnFQK6jtS7QF0ByUyhSWQF52YBFnzy6sqrsaTBKGcIIDNOvGnynmiaZdF2brb
	 +Scm15kHGJ6BfIf6gVv01zuCcYur3Zjt/3pGM/QsLov+gTHKS3MGzViF/AhWbE0d704j9
	 vaQR+HKQkKYlnBG2d8Okx3DE90JnZhDyKdVDRrSsoJem58tHKbCy1oZyjM3hA3JnzgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="WR/LEuWa";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E7A9606A31F
	for <linux-xfs@vger.kernel.org>; Mon,  7 Dec 2026 13:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E7A9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WR/LEuWa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796649012;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dWl/Fgo3ZA58T8Ip6D3aS0UiNUzSlSee0h9uv2kJsKc=;
	b=WR/LEuWaaAhnfvJ0wqQBwyI8cEXepooIzEqcpkMw5Woq+OJfwAnU7j0E8NzjAj3fSIwsda
	Px0bt4hNUyWj/hftvZhx3hl7XTgRq1EbHioX3GT5MK+9Cc/AvJgY8jBeFnOnrhgP32gaOu
	DxXqISTQHm5SaXxZdNqlsm/XQkPgWtY=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-584-OSF_7TzdPQGO8ChlPUpSmA-1; Mon,
 7 Dec 2026 13:10:07 +0000
X-MC-Unique: OSF_7TzdPQGO8ChlPUpSmA-1
X-Mimecast-MFC-AGG-ID: OSF_7TzdPQGO8ChlPUpSmA_1796649005
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id A4CF0195C27E;
	Mon,  7 Dec 2026 13:10:05 +0000 (UTC)
Received: from bfoster (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 254E018011F6;
	Mon,  7 Dec 2026 13:10:04 +0000 (UTC)
Date: Mon, 7 Dec 2026 08:10:01 -0500
From: Brian Foster <bfoster@redhat.com>
To: MingTao Huang <1037827920@qq.com>
Cc: Dave Chinner <dgc@kernel.org>, Carlos Maiolino <cem@kernel.org>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Chandan Babu R <chandanbabu@kernel.org>,
	MingTao Huang <mintaohuang@tencent.com>, linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] xfs: fix skipped flushing items not counted in
 xfsaild_push()
Message-ID: <axawKTDbpCCh0tY1@bfoster>
References: <aseNtqNcruhTeOEd@bfoster>
 <tencent_9F59CB1636FF5EDB5B6013123A52B613A509@qq.com>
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
In-Reply-To: <tencent_9F59CB1636FF5EDB5B6013123A52B613A509@qq.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

On Wed, Dec 02, 2026 at 12:47:23PM +0800, MingTao Huang wrote:
> Hi Dave and Brian,
> 
> Sorry for the long delay in following up. I've been tied up with
> other work for the past two months and only recently had time to
> get back to this.
> 
> I revisited the vmcore from the original xfsaild soft lockup and
> found that xfsaild and a stress-ng lockbus worker were running on
> the two SMT threads of the same physical core at dump time.
> 
> The lockbus stressor is part of the mixed workload in our stability
> suite. It exercises locked atomic operations that cross cache-line
> boundaries. These split locks can stall memory accesses on other
> CPUs, and the SMT sibling suffers the most. In our comparison tests,
> xfsaild used roughly 3-4x as much CPU time per counted AIL push
> decision when the lockbus worker ran on its SMT sibling as when it
> ran on a separate physical core.
> 
> I reproduced the soft lockup by generating a large batch of
> metadata with a burst of directory creation and pinning xfsaild
> and a lockbus worker to the same physical core.
> 

Thanks for following up and analyzing. Could you post a link or
reference to the tool you're referring to here, plus whatever general
commands you used to reproduce?

> The original vmcore showed many AIL items sharing one LSN. As Dave
> pointed out, the batch cutoff currently requires both count > 1000
> and an LSN change, so xfsaild can queue a large delwri batch within
> a single LSN group. In the original vmcore, count reached 5485 in
> that push. The AIL scan and delwri submission loops have no explicit
> reschedule points. With our PREEMPT_NONE default, xfsaild can run
> through both phases without a context switch.
> 
> My current read is that the same-core lockbus load stretched an
> already large push enough to keep the watchdog task from being
> scheduled before the timeout.
> 
> I'm not sure whether running the lockbus stressor alongside
> filesystem stress is a meaningful part of Linux stability testing,
> or whether it mostly creates a pathological load that real systems
> would not see. Would it make sense to drop it from our mixed
> stability workload?
> 

This is just my .02 but it sounds to me that it's perhaps a little of
both. ISTM this has uncovered a (perhaps minor) flaw in the current
logic by doing something kind of pathological with the fs. This might
explain why I was able to reproducer minor-ish stalls, but nothing
really near the level to produce a soft lockup warning.

It's probably something we should look into and improve, but similarly
probably not something we need to revert or consider a major functional
bug, at least until somebody hits this with a production workload. If
that does happen or once somebody has the time to investigate further,
it would be very helpful to have a standalone reproducer. If the
reproducer isn't hugely involved or long running it might even be useful
as an fstest..

Brian

> Thanks,
> MingTao
> 

