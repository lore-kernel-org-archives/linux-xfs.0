Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797096088;
	b=ffTJPWz3FBsVSX5wiAFTnqaWhhBtAYBdisbOnrrCYPRWSRJtXxEIo+Ppf9nTcA0sUvnl
	 DAcK2DV1QVlEwZRlx+eomTPg6ckRBE1uHLQ61dGzlb6PQGcnRU61hU+BnxHYIp036HM2f
	 IpNWCKm1I2/oF+KyO+Htla31wu0bf/RSlWXMJH2e4oaroBsPk4vzpJXcifax3lNb5ryJM
	 teFgjfY10KbbtHDDY12HAfh1P/m7tVfEfDGygqNyCSjOKViIXXqObKNoHITnnxBYmR7hv
	 zxrTi/Ji1DuPTA/8Qx6d2KSBozYF+zPKe/CCywVxte8/F12jfImf0iVCn2ybhEZrB5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797096088;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JdxPVexz/5R6dDxwM7PiLec3PIn+oRCUBv04AOQl1HQ=;
	b=ad9NZPjLCZI+i+b80eBSA4DFe/AwfIXH+MXRhhXqV9ugBKsAbCFybJt1nxJWMjlkHaUA
	 Z2ANGd/d3K/QJF+vQEE7IkYK7KEFfZXgZqLzn33tbrxME8g1XVJ64OSKZdkqPUlsk+ZlK
	 OxbXGbh1tmGqKgne5P64Pn9XI22VJEfNckluhT03apaDHfitjkMyJrBbfd8WItnxhQZJU
	 3IUqTgRlJehy8Nr8Lc4UcQ5/mcKrqSkJDOos/9Szo/JIM5cFL9qDCjk0hTqf40lmwJsOc
	 W3U6BC+NuFFOgE7uZ7kB6iTwlfMxrkW0sauQKuEOLuCA6FDFWVjlP5gdxtJBzC/22Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eETjTQVb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEABE606A31D;
	Sat, 12 Dec 2026 17:21:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eETjTQVb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A04EF1F00936;
	Sat, 12 Dec 2026 17:21:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797096088;
	bh=JdxPVexz/5R6dDxwM7PiLec3PIn+oRCUBv04AOQl1HQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eETjTQVbQR7WFHQONFtS3BhkRABK8YEhEWALIE1XZF9VYIOYXlpj8g7ML1vWDcUDW
	 474Dfzt5RL74EK/Ie7NEOwJvxYIsI+A20ZMGsGohKIgijB/tfRk+k+PuZAaDV/wnys
	 1jEVayA4tN+CyXBiUcStRtlfF4WWP5ewc5CVTRiEF1taRrXXFA3Q3/weUkdat5A1ny
	 p/ML1VYW7aslHwuVQ/lFpEoDc+5zTr3wbx9Xew1g8QtCeziIPU/cC/hT6As2XINbSw
	 rWSVTAAwQ8vgL48FTAM6nFOfVx4xy+8hH2tx85R3IxYZqh9gBq0V6pCCvcnpgsUrAJ
	 HOOI1bVc1GoOg==
Message-ID: <sashiko-outbox-265832@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] fs/dax: downgrade PMD entry on PTE CoW write
 fault
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ramon Nogueira" <ramon@echophase.com>
Cc: nvdimm@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261212-dax-shared-read-v2-v3-1-16e3fcd7d492@echophase.com>
References: <20261212-dax-shared-read-v2-v3-0-16e3fcd7d492@echophase.com>
 <20261212-dax-shared-read-v2-v3-1-16e3fcd7d492@echophase.com>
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
Date: Sat, 12 Dec 2026 17:21:28 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Critical] fs/dax: PMD downgrade CoW cancel frees live blocks of
  concurrent DAX write
- [High] fs/dax: dax_downgrade_pmd_entry() unlocked empty window causes
  PMD livelock
- [Medium] fs/dax: missing dax_read_lock() and dax_alive() in
  dax_downgrade_pmd_entry()
--

commit 4e0a318500bee4c695edfb43885f5044448a10f3
Author: Ramon Nogueira <ramon@echophase.com>

fs/dax: downgrade PMD entry on PTE CoW write fault

This commit adds dax_downgrade_pmd_entry() and updates
dax_iomap_pte_fault() to downgrade an existing real PMD XArray entry
before retrying a PTE CoW write fault.

> diff --git a/fs/dax.c b/fs/dax.c
> index 9d161d7ef3ef7..caac1b238f5b0 100644
> --- a/fs/dax.c
> +++ b/fs/dax.c

[ ... ]

> @@ -771,6 +784,54 @@ static void *grab_mapping_entry(struct xa_state *xas,
>  	return xa_mk_internal(VM_FAULT_FALLBACK);
>  }
> =20

[ ... ]

> +static void *dax_downgrade_pmd_entry(struct xa_state *xas,
> +				     struct address_space *mapping,
> +				     struct dax_device *dax_dev, void *entry)
> +{
> +	unsigned long index =3D xas->xa_index;
> +
> +	while (dax_is_pmd_entry(entry)) {
> +		unmap_mapping_pages(mapping, index & ~PG_PMD_COLOUR,
> +				    PG_PMD_NR, false);
> +
> +		xas_reset(xas);
> +		xas_lock_irq(xas);
> +		xas_load(xas);	/* Walk the xa_state */
> +		if (xas_get_mark(xas, PAGECACHE_TAG_DIRTY) ||
> +		    xas_get_mark(xas, PAGECACHE_TAG_TOWRITE)) {
> +			xas_unlock_irq(xas);
> +			dax_flush(dax_dev,
> +				  page_address(pfn_to_page(dax_to_pfn(entry))),
> +				  PMD_SIZE);
> +			xas_reset(xas);
> +			xas_lock_irq(xas);
> +		}

[Severity: Medium]
Can dax_flush() and dax_delete_pmd_entry() here access unmapped PMEM
direct-map or vmemmap memory if the DAX device is unbound concurrently?

CPU0                              CPU1
dax_iomap_pte_fault()
  dax_downgrade_pmd_entry()
                                  pmem_release_disk()
                                    kill_dax()
                                      clear_bit(DAXDEV_ALIVE, ...)
                                      synchronize_srcu(&dax_srcu)
                                    memunmap_pages()
                                      pageunmap_range()
    dax_flush(dax_dev, ...)  <-- faults on unmapped direct map
    dax_delete_pmd_entry()   <-- faults on unmapped vmemmap

On XFS mounted with DAX and reflink but without rmapbt,
xfs_dax_notify_dev_failure() returns -EOPNOTSUPP without freezing the
filesystem, and kill_dax() ignores that error and only synchronizes
against dax_read_lock() via dax_srcu.  Because dax_downgrade_pmd_entry()
neither holds dax_read_lock() nor checks dax_alive(dax_dev),
memunmap_pages() can tear down the direct mapping and vmemmap before
dax_flush() and dax_disassociate_entry() run, causing a kernel page fault.

Wrapping the flush and entry teardown in dax_read_lock() with a
dax_alive(dax_dev) check would serialize against kill_dax().

> +		dax_delete_pmd_entry(xas, mapping, entry);
> +		xas_set(xas, index);
> +		xas_unlock_irq(xas);
> +
> +		entry =3D grab_mapping_entry(xas, mapping, 0);
> +		if (xa_is_internal(entry))
> +			return entry;
> +	}
> +	return entry;
> +}

[Severity: High]
Can dropping i_pages.xa_lock with the PMD range empty cause an unbounded
livelock against concurrent PMD faults?

CPU0                              CPU1
dax_downgrade_pmd_entry()
  unmap_mapping_pages(...)
                                  dax_iomap_pmd_fault()
                                    grab_mapping_entry(..., PMD_ORDER)
                                      sleeps on PMD waitqueue
  xas_lock_irq(xas)
  dax_delete_pmd_entry(...)
    xas_store(xas, NULL)
    dax_wake_entry(..., WAKE_ALL)
                                    wakes, queues on FIFO xa_lock
  xas_unlock_irq(xas)
                                    acquires xa_lock, installs PMD
                                    maps PMD and unlocks entry
  grab_mapping_entry(..., 0)
    returns new PMD entry  <-- loops indefinitely

dax_delete_pmd_entry() wakes all PMD waiters while i_pages.xa_lock is
still held, so they queue on the FIFO qspinlock ahead of
grab_mapping_entry(xas, mapping, 0).  Unlike grab_mapping_entry(), which
inserts a locked order-0 DAX_EMPTY entry before unlocking so woken PMD
waiters hit dax_is_conflict() and fall back, this leaves the 2MB range
empty across the unlock.  An unprivileged local user with two threads can
keep the loop spinning indefinitely with repeated 2MB TLB shootdowns and
flushes.

Also, if a concurrent PMD CoW write fault wins that window and installs a
new private unshared PMD entry, the loop unconditionally tears it down
without re-checking whether the extent is still shared.

Installing a locked order-0 DAX_EMPTY entry under the same xas_lock_irq()
section as dax_delete_pmd_entry() and re-checking iomap state on retry
would avoid both issues.

[ ... ]

> @@ -1936,12 +1992,31 @@ static vm_fault_t dax_iomap_pte_fault(struct vm_f=
ault *vmf, unsigned long *pfnp,
>  		goto unlock_entry;
>  	}
> =20
> +	iter =3D (struct iomap_iter){
> +		.inode		=3D mapping->host,
> +		.pos		=3D (loff_t)vmf->pgoff << PAGE_SHIFT,
> +		.len		=3D PAGE_SIZE,
> +		.flags		=3D IOMAP_DAX | IOMAP_FAULT,
> +	};
> +	if ((vmf->flags & FAULT_FLAG_WRITE) && !vmf->cow_page)
> +		iter.flags |=3D IOMAP_WRITE;
> +
> +	dax_dev =3D NULL;
> +	downgrade =3D false;
>  	while ((error =3D iomap_iter(&iter, next)) > 0) {
>  		if (WARN_ON_ONCE(iomap_length(&iter) < PAGE_SIZE)) {
>  			iter.status =3D -EIO;	/* fs corruption? */
>  			continue;
>  		}
> =20
> +		if ((iter.flags & IOMAP_WRITE) &&
> +		    (iter.iomap.flags & IOMAP_F_SHARED) &&
> +		    dax_is_pmd_entry(entry)) {
> +			dax_dev =3D iter.iomap.dax_dev;
> +			downgrade =3D true;
> +			continue;
> +		}

[Severity: Critical]
Can aborting the iomap iteration with zero bytes written here free
physical CoW blocks still in use by a concurrent DAX write(2)?

CPU0 (write(2))                   CPU1 (mmap faults)
xfs_file_dax_write()
  holds XFS_IOLOCK_EXCL only
  xfs_direct_write_iomap_begin()
    allocates CoW extent B_cow
  dax_iomap_iter()
    gets kaddr for B_cow
    dax_copy_from_iter() (pauses)
                                  PMD read fault (XFS_MMAPLOCK_SHARED)
                                    installs real PMD entry
                                  PTE write fault (XFS_MMAPLOCK_SHARED)
                                    xfs_direct_write_iomap_begin()
                                      returns B_cow (IOMAP_F_SHARED)
                                    sets downgrade =3D true, written =3D 0
                                    xfs_dax_write_iomap_end(..., 0)
                                      xfs_reflink_cancel_cow_range(...)
                                        frees B_cow to free space
  resumes dax_copy_from_iter()
    writes to kaddr  <-- block use-after-free

xfs_file_dax_write() holds only XFS_IOLOCK_EXCL and never takes
XFS_MMAPLOCK, so concurrent DAX faults can run while dax_copy_from_iter()
is paused, for example via userfaultfd.  When the PTE write fault aborts
without advancing iter, xfs_dax_write_iomap_end() sees written =3D=3D 0 and
calls xfs_reflink_cancel_cow_range(ip, pos, length, true), freeing the
live CoW extent back to XFS free space.

Once that block is reallocated to another user's file or filesystem
metadata, the resumed write overwrites it through the stale kaddr,
causing cross-user and filesystem data corruption.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-dax-shared=
-read-v2-v3-0-16e3fcd7d492@echophase.com?part=3D1
