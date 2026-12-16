Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428115;
	b=of3/ITVlbdAvA7bvBHoGTkUTYodLlQyjFJT9KFWeAIWLAH9OZBnT7T3k30jhUt+A1ytx
	 z9BKI9F5nWi4b+ogJymLJDX7Tw4e7jyLf7ZmRsRp024e5QSZwmFyxEvknnVRDEu9/CS+X
	 m8qEAHmAlDIS5yFnEaVXPpTx4FWVRcND+RjjEIs8Hyb7pbSYSJIrU5r58BT2fuXyxE3mw
	 3G8KD5CoZuvFL8Rm7g+CHq9k0ua/qhfwTjDwWN9GHpjG7yMiiZqCS1PrqRpwioiSaPkox
	 vjUek/JCJ7TEejF0l707OZofvs+kbH+IFmdZB8h0EeUVTFgAh2c5JiNxwXfkRJdL95g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428115;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Scanned-By;
	bh=ZjLC9QHmvetHnPdw6sRXyLzzr3B7BHxV4vhMBR1T5/I=;
	b=Wvt4Nb6YcfIzBh5M7f8KJ+1aAhYa5amr97G49uAkXqlkqnY3FeaeOJZJjk9/nVXfyFD2
	 ow3mOD2zqMYunmKInJmTSMafVsQq83ANdCxWFrZw7k7ef/CgZSZJZFfUbvF1l9m/rKveq
	 25F5VDo/jMBK8leLgk/oUtw+E7q04nJePy0h48MOCcg89OqUXheG3vU7gqAeKas6jLo9a
	 CjLpqGrxTpbSR1nIcQKDiSXi0cgiqlTIpSua/GGv/FSDKjuUdp7+2R4g8fv8shR2keT/a
	 bhgOpzzC/34BLpQdC4FJf0hYdA7VR8sLB5CTr47awPQ8Lsw08a7osBCOaP8sh90Emgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GBRQxuz2;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16D62606A31D
	for <linux-xfs@vger.kernel.org>; Wed, 16 Dec 2026 13:35:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16D62606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GBRQxuz2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797428114;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZjLC9QHmvetHnPdw6sRXyLzzr3B7BHxV4vhMBR1T5/I=;
	b=GBRQxuz2E6VIWsM/vXcekF1vY0NEcUnCQby7zn8H37gACODqNBNVs5f3qgfMT53cqeRxBW
	6CR+LhBbpKD+X3w3A5sIpnHClGz1QnuUB0RjBx197e0DM9JMSMgzajTdM7dgg3xNuUYUDt
	xfY2+v49np3ZfCGWZ/QDG7Bvw7YXyKs=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-326-J3eU-ShCO0ezCz3jnzfxkw-1; Wed,
 16 Dec 2026 13:35:11 +0000
X-MC-Unique: J3eU-ShCO0ezCz3jnzfxkw-1
X-Mimecast-MFC-AGG-ID: J3eU-ShCO0ezCz3jnzfxkw_1797428110
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 53561195608D;
	Wed, 16 Dec 2026 13:35:10 +0000 (UTC)
Received: from bfoster (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 616BA1956086;
	Wed, 16 Dec 2026 13:35:09 +0000 (UTC)
Date: Wed, 16 Dec 2026 08:35:07 -0500
From: Brian Foster <bfoster@redhat.com>
To: Eric Sandeen <sandeen@redhat.com>
Cc: linux-xfs@vger.kernel.org, zhangshida@kylinos.cn,
	Christoph Hellwig <hch@infradead.org>
Subject: Re: [PATCH v2] xfs: optimize getbmap with a cached refcount cursor
Message-ID: <ayKTizc_aFDw40ai@bfoster>
References: <20261215140236.1182707-1-zhangshida@kylinos.cn>
 <9d14ce6c-63ef-48c5-ae29-662a1c375af6@redhat.com>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <9d14ce6c-63ef-48c5-ae29-662a1c375af6@redhat.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

On Tue, Dec 15, 2026 at 07:42:30PM -0600, Eric Sandeen wrote:
> On 12/15/26 8:02 AM, Shida Zhang wrote:
> > GETBMAPX reports a file's extent map: filefrag, xfs_fsr defrag and
> > imaging/backup tools call it, and on a reflinked file it must mark which
> > extents are shared.
> 
> If backup tools are using non-atomic disk mapping information to operate,
> I think they are doing things very dangerously, i.e. wrong, unless I am
> missing something here. What imaging and backup tools rely on physical
> disk mapping information?
> 
> > Every written extent pays two costs.  xfs_getbmap_report_one() calls
> > xfs_reflink_trim_around_shared(), which allocates and frees a refcount
> > btree cursor, and xfs_refcount_find_shared() searches the refcount btree
> > from the root via xfs_btree_lookup().  A fresh cursor re-reads the AGF
> > and root block each time; the search re-descends root to leaf even when
> > the answer is the next slot.
> 
> Is there a real-world application that showed this problem? Obtaining
> physical mappings is usually a diagnostic / debugging task, not something
> that is particularly performance-sensitive or widespread ...
> 
> (I see Brian asked the same question while I sat on this reply) ;)
> 
> > Keep one cursor per AG and use its position: look up once, cache the
> > record, then step forward with xfs_btree_increment() instead of
> > re-searching from the root.  This gives the same answer as
> > xfs_refcount_find_shared(), with O(1) memory.  The cursor is dropped
> > when the AG changes, before the AGF buffer is released, and at least
> > every XFS_REFLINK_SHARED_BATCH (128) extents so a long walk cannot hold
> > the AGF buffer and cursor lock indefinitely.
> 
> It does hold it longer, though - have those effects been considered
> or measured? I see that you picked a number that gets most of the
> improvement on /this/ workload, on your machine, but what about the
> effect on other threads that want the AGF?
> 
> Once per extent does seem wasteful, though, so it seems like the
> right direction.
> 
> > The cached cursor uses an
> > empty transaction (as xfs_ioc_getfsmap does) so btree reads take the
> > recursive buffer-lock path and a corrupt refcount btree cycle is reported
> > as -EFSCORRUPTED instead of self-deadlocking the walk.
> > 
> > One GETBMAPX call asks trim_around_shared() once per written extent:
> > thousands of questions per walk, all about the file's physical blocks.
> > 
> > Small example: a reflinked file with three written extents:
> > 
> >   extent      answer      old code        new code
> >   10-19       shared      alloc + lookup  lookup once, cache
> >   20-29       shared      alloc + lookup  one step, cache hit
> >   30-39       not shared  alloc + lookup  one step, no overlap
> > 
> > The forward pattern is the common case: the allocator places a file's
> > blocks near the previous extent and mostly increasing
> > (xfs_bmap_adjacent), and a reflinked file's shared extents are the
> > source file's own blocks.
> > 
> > The real workload: a 10000-written-extent reflinked file.  Old code:
> > ~10000 cursor allocs and ~10000 root-to-leaf descents per walk.  New
> > code: one cursor per AG and a cache hit or single forward step per extent.
> > 
> > Measured with a kernel-isolated GETBMAPX loop (mkfs -m rmapbt=1,reflink=1
> > -d agcount=4, v7.4-rc6, Kunpeng 920 + NVMe), mean of three interleaved A/B
> > runs, srcversion verified per leg:
> > 
> >                       original    this patch
> >   walk time           12911 us    2393 us  (5.4x)
> > 
> > The batch size trades lock-hold length against re-acquire cost.  A sweep
> > of sizes, same method:
> > 
> >   batch extents    8     16    32    64    128   1024
> >   speedup          3.0x  4.0x  4.9x  5.2x  5.5x  5.6x
> > 
> > 128 is the lowest size that keeps most of the win: ~97% of the peak
> > here and ~98% on the scattered file below, while 64 drops to ~91%.
> > 
> > getbmap visits extents in file offset order, which is not guaranteed to
> > be physical order, so the forward advance is bounded by
> > XFS_REFLINK_SHARED_ADVANCE (8 fsblocks), measured from the end of the
> > cached record so a shared record longer than the bound still advances.
> > On a fragmented file with a shared record per block, cursor cached on
> > the record [102, 110):
> > 
> >   next query   gap from end(110)   action
> >   106          within the record   cache hit, no step
> >   114          4  (<= 8)           step forward
> >   200          90 (> 8)            one lookup_le(), not 90 increments
> >   50           backward            one lookup_le()
> > 
> > Records are non-overlapping and at least one fsblock long, so the bound
> > is at most 8 in-leaf steps - cheaper than one root-to-leaf descent.  An
> > unbounded version regressed 7.2x on a scattered file.
> > 
> > When the extent starts unshared and the shared record begins later
> > inside it, trim_around_shared() only reports the unshared prefix and
> > re-queries at the shared start, so the find-end walk is skipped and the
> > consumed watermark is set to the shared start; the next query then
> > advances from the cached cursor instead of re-descending.
> > 
> > Backward jumps always reposition: a symmetric variant that also steps
> > backward within the bound measured ~4% slower on contiguous and equal on
> > scattered - near-backward jumps are too rare to pay for the per-query
> > direction logic.
> > 
> > Worst case: every extent a backward or far-forward jump.  Every query
> > then repositions with one descent and the advance never fires; the win
> > comes from the cursor hoist alone.
> 
> I think that "cursor hoist" should probably be proposed as its own patch;
> that seems fairly clearly worth it, modulo the extra AGF hold time. The
> rest seems perhaps too clever for optimization of a path that's just not
> called that often, and doesn't handle all mapping calls. Especially with
> the code duplication Brian pointed out.
> 

Fair queston.. Personally I'm not opposed to it provided we can get to
some minimum level of elegance, have it reasonably documented, etc. What
I think is kind of interesting here is whether the general mechanism
could be used to benefit other cases outside of getbmap over time. If
not, at least it's fairly isolated use case and can be revisited if it
happens to be problematic, etc. Just my .02 though..

Brian

> <snip>
> 
> > diff --git a/fs/xfs/xfs_bmap_util.c b/fs/xfs/xfs_bmap_util.c
> > index 4808bb728a9..da46caeca49 100644
> > --- a/fs/xfs/xfs_bmap_util.c
> > +++ b/fs/xfs/xfs_bmap_util.c
> > @@ -147,13 +147,14 @@ xfs_getbmap_report_one(
> >  	struct getbmapx		*bmv,
> >  	struct kgetbmap		*out,
> >  	int64_t			bmv_end,
> > -	struct xfs_bmbt_irec	*got)
> > +	struct xfs_bmbt_irec	*got,
> > +	struct xfs_reflink_shared_cache *cache)
> >  {
> >  	struct kgetbmap		*p = out + bmv->bmv_entries;
> >  	bool			shared = false;
> >  	int			error;
> >  
> > -	error = xfs_reflink_trim_around_shared(ip, got, &shared);
> > +	error = xfs_reflink_trim_around_shared(ip, got, &shared, cache);
> >  	if (error)
> >  		return error;
> >  
> > @@ -260,6 +261,8 @@ xfs_getbmap(
> >  	struct xfs_bmbt_irec	got, rec;
> >  	xfs_filblks_t		len;
> >  	struct xfs_iext_cursor	icur;
> > +	struct xfs_reflink_shared_cache cache = {};
> > +	unsigned int		nr_extents = 0;
> >  
> >  	if (bmv->bmv_iflags & ~BMV_IF_VALID)
> >  		return -EINVAL;
> > @@ -395,9 +398,14 @@ xfs_getbmap(
> >  		rec = got;
> >  		do {
> >  			error = xfs_getbmap_report_one(ip, bmv, out, bmv_end,
> > -					&rec);
> > +					&rec, &cache);
> >  			if (error || xfs_getbmap_full(bmv))
> >  				goto out_unlock_ilock;
> > +			/* Bound the AGF/cursor lock hold across a long walk. */
> > +			if (++nr_extents >= XFS_REFLINK_SHARED_BATCH) {
> 
> The XFS_REFLINK_SHARED_BATCH is enforced here, in the caller. Is there a way
> to enforce this in xfs_reflink_shared_cache so that future cached callers
> can't accidentally hold AGF across thousands of extents?
> 
> > +				xfs_reflink_shared_cache_put(&cache, 0);
> > +				nr_extents = 0;
> > +			}
> >  		} while (xfs_getbmap_next_rec(&rec, bno));
> >  
> >  		if (!xfs_iext_next_extent(ifp, &icur, &got)) {
> Since we're not shy about using an LLM for this topic, here's the raw review
> I got, some of which is already mentioned above after some of my own human
> consideration:
> 
>   1. The AGF hold cost is never measured. This is the central tradeoff and the
>   benchmark only instruments the caller. A getbmap walk now holds an AGF buffer
>   locked — blocking all allocation, freeing and refcount work in that AG —
>   across up to 128 extents, including any btree block reads that go to disk. The
>   batch size sweep in the changelog measures the getbmap caller's speedup at
>   each size, which is the wrong axis: 1024 being "5.6x" tells you nothing about
>   what it does to a concurrent writer. Run an allocation-heavy workload in the
>   same AG while looping filefrag, and show the writer's latency distribution.
>   That's the number that justifies 128 over, say, 16.
> 
>   2. xfs_reflink_find_shared_inc() is not the drop-in the changelog claims.
>   "This gives the same answer as xfs_refcount_find_shared()" is false in one
>   case: when the shared region starts after agbno, the find-end walk is
>   deliberately skipped and a shorter *flen is returned. It's safe today only
>   because trim_around_shared() ignores shared_len when shared_offset != 0.
>   That's documented in the changelog and nowhere in the code — the if 
>   (!find_end_of_shared || *fbno > agbno) line has no comment. Since the only
>   caller passes find_end_of_shared == true, I'd drop that parameter entirely and
>   comment the asymmetry loudly.
> 
>   3. Layering. xfs_reflink_trim_around_shared() grows a parameter that three of
>   four callers pass NULL to, and xfs_reflink_find_shared() becomes an if/else
>   with two nearly-duplicated bodies — all to serve one ioctl. A
>   xfs_reflink_trim_around_shared_cached() wrapper, or keeping the cached path
>   entirely in a getbmap-side helper, would leave the hot iomap/CoW callers
>   untouched by inspection rather than by argument.
> 
>   4. Batch state lives in the caller. nr_extents and XFS_REFLINK_SHARED_BATCH
>   sit in xfs_bmap_util.c while the cache internals sit in xfs_reflink.h. A
>   second caller that forgets the counter holds the AGF for the entire walk. Put
>   the counter in the struct and drop the cursor from inside the cached lookup.
> 
>   5. cache->pag is a borrowed pointer. xfs_reflink_find_shared() does
>   xfs_perag_get()/xfs_perag_put() around every call, so the cached pointer
>   carries no reference of its own. It's safe — xfs_refcountbt_init_cursor() does
>   xfs_group_hold(pag_group(pag)) (xfs_refcount_btree.c:368) and the pointer is
>   only compared and NULLed — but nothing says so. Either comment it or compare
>   against cur->bc_group and drop the field. Same for cache->agf_bp, which
>   duplicates cur->bc_ag.agbp.
> 
>   6. Nits. xfs_btree_del_cursor(cur, error < 0 ? XFS_BTREE_ERROR : 
>   XFS_BTREE_NOERROR) — every other site in XFS just passes error. The
>   XFS_IS_CORRUPT/mark_sick/EFSCORRUPTED block appears three times; fold it into
>   an xfs_reflink_shared_next_rec() helper and the function gets much easier to
>   audit. _put reads as a refcount drop; _done or _free is clearer. The #include 
>   "xfs_types.h" in xfs_reflink.h departs from the xfs header convention (headers
>   rely on xfs.h ordering — only 5 of the fs/xfs/*.h files include anything) and
>   is unnecessary anyway, since every includer already has xfs_types.h.
> 
>   7. RT reflink gets nothing — xfs_reflink_find_rtshared() ignores the cache.
>   Not a bug, but the asymmetry will confuse the next reader.
> 
>   8. FIEMAP doesn't benefit at all. xfs_vn_fiemap() (xfs_iops.c:1247) goes through
>   iomap_fiemap(), which calls xfs_read_iomap_begin() once per iteration from
>   generic iomap code — the patch gives that site NULL, and there's no obvious
>   place to hang a cache without plumbing it through iomap. That matters because
>   the changelog's first sentence names filefrag as a caller, and filefrag uses
>   FIEMAP (FIBMAP with -B), not XFS_IOC_GETBMAPX. The real GETBMAPX users are
>   xfs_fsr, xfs_bmap, and xfs_io -c bmap. So the motivating example is wrong, and
>   the more widely used extent-reporting interface is untouched — which weakens
>   the case for the complexity further.
> 

