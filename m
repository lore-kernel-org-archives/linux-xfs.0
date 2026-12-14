Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253876;
	b=aHwvl1oFRPgvIUgw16OmqJ6nIUh/sCN8K79JBv4dxi2jqOiPsrpPIFXgjhMNemLOgSL/
	 95wRrk3WaE8l2MoF9kBwrb4v0VcQBAAjXWHzfkd4hLhOo5xZuxXukKEYpTRU8kd+KQdiF
	 Fw2HBKv5xHmDgaT6ZdbWx5vgsz1piukK3wrnwe1nGAV05uraSp00/TXAdZUqmREyvPD4P
	 6zaj119fT8I5uIfzgJOwcFBkejk234xLzn1iGt9xfN1mRhMujZ7E62w1Nhh5YHAn6n2Z1
	 KPYTmTsb7L9+Tz+eAJhgp7MI4mqnkK8jAHmMsgdf9ZItlvQPjXHW6WNgAmaAYvyQ4HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253876;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ra/jZr6zgZCMbf82b7oD3fk/w1Yagh88Be3Mgh8GPY4=;
	b=huM6Upb6Iz5ii4WxfQ6NROu/JtGjhijjijmsyJtmo0pxNDDh6+qI3OxvxXeU3VcHssfk
	 aGk/OGd2VcHJmsdJgqNvaobJaxmyo4l92W0CkVNu8xbqVbraMCrg8FZK5PD1tcPHrw2X/
	 suApYbri73FvaK1EikkzYVtLOQ6edjYJT4/sQqfc1Brlgh8ReJwWjwOjzgBS6s048sgsY
	 dss++vDCqJUEwKg/KWm0RBnTU+04hrEbBqdjGiUSnih03S6pbHScIMqB85PplUvDIuByb
	 MsUL8soo0wpC3qKi75ppC13kFxO+Ws27DaBUrkqNsEof2mbpD5+2/JF/2hGt3X3omEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZMsspDe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32D06606A31D
	for <linux-xfs@vger.kernel.org>; Mon, 14 Dec 2026 13:11:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dZMsspDe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B71811F0156A;
	Mon, 14 Dec 2026 13:11:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797253875;
	bh=ra/jZr6zgZCMbf82b7oD3fk/w1Yagh88Be3Mgh8GPY4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=dZMsspDeYHhvwE4Fhg3oat2eDIgD7yehkqergXeYtQ6skS/4HSg20PIB40Wb7t09j
	 52lb18vroxNv5YA21Hdc3aRRZQTmht+fg+IjJSKizZnQ0FRWW+89s+s1+03PpKCXst
	 qLS8gHv4iwCe1zBpeCGr7y5uMhgJZYzLZG8cuHmcpdGKQkbgDK4I2YbT2nkNmzrSw3
	 O3a/8ZuVt+NV9HJu93pSgUOaZLMlBozkT88VYpBugIXXY63vNejRvhUnvgKWm4hmgJ
	 ne/RWHbRRMtld1YrgI3/nL6hWo90FolPmu4xql9NdyvYhxAHw8X6Zc2118E13AYIAb
	 4V62lrwJoN9GA==
Message-ID: <sashiko-outbox-268557@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 RESEND] xfs: fix slab-use-after-free in
 xrep_newbt_free()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zheng Shuhao" <viennaoffh@gmail.com>, linux-xfs@vger.kernel.org
In-Reply-To: <179725308284.18692.16181336781417994929@gmail.com>
References: <179725308284.18692.16181336781417994929@gmail.com>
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
Date: Mon, 14 Dec 2026 13:11:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] xfs: shutdown race in xrep_newbt_free() leaks paused autoreap
  deferred items
--

commit 782d09ae1d19f41105f7ca3c559d866b8264564a
Author: Zheng Shuhao <viennaoffh@gmail.com>

xfs: fix slab-use-after-free in xrep_newbt_free()

This commit removes the xfs_alloc_commit_autoreap() call from the junkit
cleanup loop in xrep_newbt_free(), relying on transaction teardown to
cancel any remaining deferred items.

> diff --git a/fs/xfs/scrub/newbt.c b/fs/xfs/scrub/newbt.c
> index 9baf08bc54cd0..7c91c998f1356 100644
> --- a/fs/xfs/scrub/newbt.c
> +++ b/fs/xfs/scrub/newbt.c
> @@ -516,10 +516,9 @@ xrep_newbt_free(
>  	/*
>  	 * If we still have reservations attached to @newbt, cleanup must have
>  	 * failed and the filesystem is about to go down.  Clean up the incore
> -	 * reservations and try to commit to freeing the space we used.
> +	 * reservations; transaction teardown cancels any remaining items.
>  	 */
>  	list_for_each_entry_safe(resv, n, &xnr->resv_list, list) {
> -		xfs_alloc_commit_autoreap(sc->tp, &resv->autoreap);
>  		list_del(&resv->list);
>  		xfs_perag_put(resv->pag);
>  		kfree(resv);

[Severity: Medium]
Can removing xfs_alloc_commit_autoreap() here leak paused autoreap deferred
items during a concurrent filesystem shutdown?

xrep_newbt_free() initializes error to 0 and jumps to junkit when
xfs_is_shutdown(sc->mp) is true without setting an error.

During a concurrent shutdown, xfs_do_force_shutdown() sets
XFS_OPSTATE_SHUTDOWN before xlog_force_shutdown() runs a synchronous
xfs_log_force() and sets XLOG_IO_ERROR.  That leaves a window where
xfs_is_shutdown() is true while xlog_is_shutdown() is still false:

CPU0                                CPU1
xrep_bmap()
  xrep_newbt_alloc_blocks()
                                    xfs_do_force_shutdown()
                                      xfs_set_shutdown(mp)
                                      xlog_force_shutdown()
                                        xfs_log_force(..., XFS_LOG_SYNC)
  xrep_newbt_commit()
    xrep_newbt_free()
      xfs_is_shutdown(sc->mp)
      goto junkit
      kfree(resv)
  xrep_roll_trans()
  ...
  xchk_teardown(sc, 0)
    xfs_trans_commit(sc->tp)
      xfs_defer_finish_noroll()
      __xfs_trans_commit()
        xfs_trans_free(tp)  <-- leaks paused dfp and AG refs

Because xrep_newbt_free() returns 0, xrep_newbt_commit() succeeds with the
paused dfp items still attached to sc->tp->t_dfops.  While
xlog_is_shutdown() remains false, xrep_roll_trans() commits the staged btree
root to the CIL without cancelling its autoreap EFIs, and xchk_teardown()
commits sc->tp instead of cancelling it.

xfs_defer_finish_noroll() leaves paused items on t_dfops and returns 0, and
__xfs_trans_commit() frees tp without calling xfs_defer_cancel().  This
leaks the deferred items and per-AG intent references, blocking
xfs_group_intent_drain() and triggering XFS_IS_CORRUPT() on unmount.

Setting error =3D -ESHUTDOWN before jumping to junkit when
xfs_is_shutdown(sc->mp) is true would ensure callers abort to
xfs_trans_cancel().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179725308284.18692.=
16181336781417994929@gmail.com?part=3D1
