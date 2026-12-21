Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797836674;
	b=izps2gvviRVqrdtn55veqTxamTQvFEuq2vl14PHOTI1h/WGuNQ88FDlfOxzARSIc8KAU
	 bdGud30JMYeSObyeXdEUNxbp7eYbZNT/LI5zY40b2zdXEU6ZTIkZ5n6czVAXUseTNF8xU
	 WodYCil+GkczPWDtIXqWbOdcBO+wytr2fB0iiWGVyQ3hfGZvhPZWdxt1hVSjUIZihwvQs
	 gE/J3WoSG32tfMK+pniNMQmLXG2Q0eVWrXOBm2+2H0Dlz38G4yL8998pf195ZehnQ9Ek5
	 XGXLfOsvXc5J12W5D/5CLYoQ36BiwcWuha5iAJl5SHNJFhSYKOgU4GSqTmfrzam3Nvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836674;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/SPWXdazYow8F1+NtDAsTxdrCp26KXNh2QJ4y/a9tQ8=;
	b=MTwEOdsBFsWcsAMUpLaWGLR5H6/s1DIa/jlINN7sfKNhvsH62eW1T+x8jqh7ibiaGwVP
	 TuU7l1wR4k1MIeExm17b/+Tn9EgnxiP/qgjM0bM/GaTrn732N6wjUHlcVgZv1mXpYNTuS
	 nBROFwrCMJC8DiWhO9pufCQDfaC2h+ZBpMCbLcyqtGc8m2PqkWM9hndvy6wW0vByUOikn
	 R/CHiUgIeyw6CyrMcKeXp7FfeN8QIOiKIIHsGpIIBOQmasXosnuJnsk6VOn3Z8027uoi9
	 aqo/Hr9EpanQwf+ECR/EGAY5zJzMgc06H0hTnMS3rykP6stjbP8bLYTWfzkMtko1Qag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dE19Sqee;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93E26606A31A
	for <linux-xfs@vger.kernel.org>; Mon, 21 Dec 2026 07:04:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dE19Sqee
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 137791F000D9;
	Mon, 21 Dec 2026 07:04:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797836674;
	bh=/SPWXdazYow8F1+NtDAsTxdrCp26KXNh2QJ4y/a9tQ8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=dE19SqeeR279idf4Nbs6nSKV3jrAyt+SO+iw/sRmvyPgC+iiCWZgVeI0rCRjMcDE0
	 GqcQ9m6OTjKMM0jjONKOn3uuicpBEj5CvY/qqKhcuamnEzkXKX8tMr3uJ60o0KpZkx
	 BE75Qb9B1QKFBkTDV2Nf72GO14lEcgyX9O8/o7ScpjyyERoEDL/21qvu757isauWU4
	 mKvuHowNzLMoVVIrvsZjOEIJo+7+39RwUofMHkwgG0bm2+btcg42Kp8hcSzJ+4IiFW
	 2y9C1sIVYrFOXq4LStEELQRhjZ+hGA3fDUnxuJ34ZI4+YXRJQIz+c0CtMA+Dm6URBJ
	 eKb1YspI8PQKg==
Message-ID: <sashiko-outbox-281051@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] xfs: don't requeue inodegc work that is about to
 run
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daejun Park" <daejun7.park@samsung.com>, linux-xfs@vger.kernel.org
In-Reply-To: <20261221-xfs-fsync-flush-seq-v4-1-15a31f3d54ba@samsung.com>
References: <20261221-xfs-fsync-flush-seq-v4-0-15a31f3d54ba@samsung.com>
 <20261221-xfs-fsync-flush-seq-v4-1-15a31f3d54ba@samsung.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 07:04:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] xfs: lockless TOCTOU races and internal timer check in
  xfs_inodegc_schedule()
--

commit 446340c59071109d7baf959be3d1a17fd63d12c6
Author: Daejun Park <daejun7.park@samsung.com>

xfs: don't requeue inodegc work that is about to run

This commit adds xfs_inodegc_schedule() to skip calling
mod_delayed_work_on() when the per-CPU inodegc delayed_work is already
pending without an active timer, and switches xfs_inodegc_queue(),
xfs_inodegc_push(), and xfs_inodegc_shrinker_scan() to use it.

> diff --git a/fs/xfs/xfs_icache.c b/fs/xfs/xfs_icache.c
> index de8be344e987d..f99c00b6400b3 100644
> --- a/fs/xfs/xfs_icache.c
> +++ b/fs/xfs/xfs_icache.c
> @@ -447,7 +447,29 @@ xfs_iget_check_free_state(
>  	return 0;
>  }
> =20
> -/* Make all pending inactivation work start immediately. */
> +/*
> + * Schedule the inactivation worker of @gc on @cpu after @delay jiffies.=
 Leave
> + * work alone that is pending without a timer, because requeueing it com=
pletes
> + * the flushes that wait for it before the worker has run. Its pending s=
tate is
> + * cleared before the worker takes the list, so the worker sees all inod=
es that
> + * were added before this call.
> + */
> +static void
> +xfs_inodegc_schedule(
> +	struct xfs_inodegc	*gc,
> +	int			cpu,
> +	unsigned long		delay)
> +{
> +	if (delayed_work_pending(&gc->work) && !timer_pending(&gc->work.timer))
> +		return;
> +	mod_delayed_work_on(cpu, gc->mp->m_inodegc_wq, &gc->work, delay);
> +}

[Severity: Medium]
Can the lockless check on gc->work and its internal timer field in
xfs_inodegc_schedule() still steal queued work and bypass throttling?

Because delayed_work_pending() and timer_pending(&gc->work.timer) run
outside workqueue locking, the timer can fire or another CPU can queue
the work between the check and mod_delayed_work_on():

CPU0 (xfs_inodegc_queue, delay=3D1)   CPU1 / timer
delayed_work_pending() -> true
timer_pending(&gc->work.timer) -> true
                                    delayed_work_timer_fn()
                                      __queue_work()
                                    xfs_inodegc_flush()
                                      flush_workqueue()
mod_delayed_work_on(..., 1)
  work_grab_pending()               <-- steals work, ends flush early
  __queue_delayed_work(..., 1)      <-- demotes back to 1-jiffy timer

When mod_delayed_work_on() steals the work in try_to_grab_pending(),
active flush_delayed_work() and flush_workqueue() waiters complete
before xfs_inodegc_worker() runs, and a delay of 1 demotes the work
back onto a timer.

The check also returns early between work_grab_pending() and
__queue_delayed_work() on another CPU, when the work is pending with
no timer or pwq.  In xfs_inodegc_queue(), the following
flush_delayed_work() then returns immediately, bypassing throttling.

In that same window before add_timer_on() for a delayed schedule, a
concurrent xfs_inodegc_push() or xfs_inodegc_shrinker_scan() with
delay 0 also returns early and leaves the work on the 1-jiffy timer.

Splitting struct work_struct and struct timer_list per CPU (using
non-stealing queue_work_on(), and timer_delete() plus queue_work_on()
to expedite) avoids both work stealing and peeking at delayed_work.timer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-xfs-fsync-=
flush-seq-v4-0-15a31f3d54ba@samsung.com?part=3D1
