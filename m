Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247997;
	b=A1UcyzJ6a2VuwGn0pYJ1hNTJzPXOewFN0BdFKS9z5cAF4ny9AnW25Ayxumbj0qhXI5dp
	 xsGLHEfJ5YLglWxC98yDQjwf/LSL+bzxJjypLIbJZv6qn8yaLSZdsRVMbJ05YoyNczzxH
	 U9hgsYTgw48i79AeznFMAyn1LxXNuvYPpSzbuj88qNArd3j+nREDPYKQ/vui+R8bMJnFu
	 WCyPjXxZtgu1xKjWdglXgXX237xr13HeM3E0rIIpiXCoe15AZy5MweXFT/tKNpU9zEiwF
	 r0ORshyxv+Fs5Vb+GNN3gv+oCXT/mV/HLDK1i2joD2tj5F2yfuUXyITGBVKgbu4YFmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247997;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GmzdL1ooRLODBZu7qcoXd7aJ+PNLAKnJ8C/OGdYILMU=;
	b=KzVTMzeTb1tLsEFG59XKer0OWrAReICW8ecagHdraN5qDehiJ4Oe9hO8yjn+iHknB6/c
	 +sGsOOLMIyk0zt63ECMZYArt44Y+El7CJpveNdFODmUzBz+PQ07xnsnPddz06WbfV5SES
	 Y7Z1ul553zQNO0NDHW7fDgIRZhOW2hSOdm4Ul+ho25JKr6I8FhW2JWKUIdGSI+8IjnzDG
	 6ebgOjI8t2QjI52gcXeeVh6Fu5dV+MpnyW7JrJWDNKX8+BtEtSmUts6xqEYScqRYcTJhJ
	 n/7jxR0tgxtXad2c/m1IwMHsCIkEPeAPB5ne9IHw7Ue/AV6J85VTNQtD6998dnvHf1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nJY9ea4M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24BF0606A32F;
	Mon, 14 Dec 2026 11:33:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nJY9ea4M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D45581F01564;
	Mon, 14 Dec 2026 11:33:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797247996;
	bh=GmzdL1ooRLODBZu7qcoXd7aJ+PNLAKnJ8C/OGdYILMU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nJY9ea4M2jKTFdXVCy9VGt7ynx1cfX6i3JTg8/AuqPYjLZtQFPmCreyfMZWK63AE9
	 XU6VJMTUN6YEktEvg0BOHPNb02loxv1jx4QLuuFXh4Ms/VPAZ1o6h8CezED//qvdt3
	 H9mCaV8Wfl49rAcT8Ppa5SMT+qoYBvEiYnEwxxmTvZeI4SYgeASf92tUwYhvgjHG0f
	 K0Qv9ZN+ry6rBGUokGHxTWvhc2yChJ4t6hiIskCWtNJr59zxRAMi366owRyu3OkH80
	 5+qnvrzZvK5ij5v8PISlR/fnOqj+I6R6g6p0vateUp7kp+a8lvHNfv1rjZ9LUCOoXC
	 C1PRfybwXHUJg==
Date: Mon, 14 Dec 2026 12:33:11 +0100
From: Carlos Maiolino <cem@kernel.org>
To: Zheng Shuhao <viennaoffh@gmail.com>
Cc: linux-xfs@vger.kernel.org, hch@infradead.org, djwong@kernel.org,
	hemanth.selam@gmail.com, shinsj4653@gmail.com,
	syzbot+e7f24354da9f7915bc54@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v4] xfs: fix slab-use-after-free in xrep_newbt_free()
Message-ID: <ax_T9xiaVwrhHpfZ@cronus.toxiclabs.cc>
References: <179674634279.5596.6057552254007214678@gmail.com>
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
In-Reply-To: <179674634279.5596.6057552254007214678@gmail.com>

On Wed, Dec 09, 2026 at 12:12:22AM +0800, Zheng Shuhao wrote:
> Hi,
> 
> syzbot reported a slab-use-after-free read in
> xfs_defer_item_unpause() while online repair was rebuilding a bmap
> btree:

The patch is corrupt, please try to apply it on top of
xfs-linux/for-next (or any other branch per se) and you'll see it
doesn't apply:

$ guilt push
Applying patch..0001_xfs_fix_slab_use_after_free_in_xrep_newbt_free.patch

error: corrupt patch at ..0001_xfs_fix_slab_use_after_free_in_xrep_newbt_free.patch:78

$ git am 0001_xfs_fix_slab_use_after_free_in_xrep_newbt_free.patch
Applying: xfs: fix slab-use-after-free in xrep_newbt_free()
error: corrupt patch at /home/cem/Source/MAINTAINER/xfs-linux/.git/worktrees/xfs-7.5-merge/rebase-apply/patch:29
Patch failed at 0001 xfs: fix slab-use-after-free in xrep_newbt_free()

Please fix it, and re-send

> 
>   BUG: KASAN: slab-use-after-free in xfs_defer_item_unpause+0x116/0x250
>   Read of size 4 at addr ffff8880132c127c by task syz.0.0/5327
> 
> Each new btree reservation stores an autoreap pointer to a deferred
> pending item. If deferred work fails while staging the new btree,
> `xrep_newbt_free()` can reach its `junkit` cleanup path after the
> pending items have been canceled and freed. Calling
> `xfs_alloc_commit_autoreap()` there can then unpause a stale pointer.
> 
> The cleanup path is followed by transaction teardown, which cancels any
> remaining deferred items. Remove the superfluous
> `xfs_alloc_commit_autoreap()` call from the `junkit` path.
> Keep the original `xfs_alloc_commit_autoreap()` implementation
> unchanged for its other callers.
> 
> Testing:
> - The focused reproducer triggers the reported KASAN use-after-free on
>   the baseline kernel. With this patch, it completed without a KASAN,
>   slab-use-after-free, BUG, or Oops report; `xfs_repair -n` exited 0.
>   The trace recorded one defer-finish error and one transaction-roll
>   error.
> - Ran `xfstests -g auto` on the patched x86_64 kernel in QEMU. The run
>   traversed 1286 test IDs, with 10 failures and 282 tests not run. Every
>   failure was also present in the recorded baseline or list-empty runs;
>   no new failing test appeared. This was not a clean full-suite pass.
> - Reran the ten failed tests with the required device-mapper support
>   enabled. `xfs/310` passed; the remaining nine failures were shared
>   with the baseline and were due to guest networking, the known
>   `generic/794` EOF-gap mismatch, xfsprogs manpage-output mismatches,
>   or the reproducible-image mismatch in `xfs/841`.
> 
> Fixes: 6bb9ea8ecd2c ("xfs: log EFIs for all btree blocks being used to stage a btree")
> Suggested-by: Christoph Hellwig <hch@infradead.org>
> Reported-by: syzbot+e7f24354da9f7915bc54@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=e7f24354da9f7915bc54
> Cc: stable@vger.kernel.org
> Signed-off-by: Zheng Shuhao <viennaoffh@gmail.com>
> 
> ---
> v4:
> - Follow Christoph Hellwig's suggestion and remove the superfluous
>   autoreap commit from the `junkit` cleanup path.
> - Keep `xfs_alloc_commit_autoreap()` unchanged.
> 
>  fs/xfs/scrub/newbt.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
> 
> diff --git a/fs/xfs/scrub/newbt.c b/fs/xfs/scrub/newbt.c
> index 584076b2a6eed..d7de07296edfa 100644
> --- a/fs/xfs/scrub/newbt.c
> +++ b/fs/xfs/scrub/newbt.c
> @@ -514,12 +514,11 @@ xrep_newbt_free(
>  junkit:
>  	/*
>  	 * If we still have reservations attached to @newbt, cleanup must have
> -	 * failed and the filesystem is about to go down.  Clean up the incore
> -	 * reservations and try to commit to freeing the space we used.
> +	 * failed and the filesystem is about to go down.  Clean up the incore
> +	 * reservations; transaction teardown cancels any remaining items.
>  	 */
>  	list_for_each_entry_safe(resv, n, &xnr->resv_list, list) {
> -		xfs_alloc_commit_autoreap(sc->tp, &resv->autoreap);
>  		list_del(&resv->list);
>  		xfs_perag_put(resv->pag);
>  		kfree(resv);
> -- 
> 2.43.0
> 
