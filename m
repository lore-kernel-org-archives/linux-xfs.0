Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797164581;
	b=LzWrjXBLMA8+9TMKqwfrs5zRAS05xX2ukgJPPK6rgx9O+v6N0LAPqaSzP1KVS0rCjvlf
	 vMJgzyZ2PXkt6hDkSOT7N9MFVZtC8fa7lcOSdZHTvTEDK/hElbwlu2nnx/0CLy0+D/8zS
	 Lf6bv2UpsYc541pHaBOkH71eWrkMGe/3AVF0c1ZrwUFisSmgTqf0iyO43de8uK5VGY3pQ
	 jxg9+qkhZsKYGhlcr1ojfpnR3zoFgSgBHyejfKkI9grOKWP8sFhZFFzsV0g5JKY5EfNzP
	 vnkJ97jmXT2Zt4kEL6CBC9dBNKrxtO2Wh+6KbjzjuZlef5HEi1wQVsBLr+AxuEmpVhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797164581;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lepFx5+QGDI1HWYrJygbhGGwI+eewbb1ER8U5WaYVW0=;
	b=fHAwI5AmEwUE6Wwlx3Nz4JWCYtkHeZGJesJA6+3uPllDfE5uEfsBZUCdoiv5nWqxy+AT
	 eCbYvGAe+EzQ8Futyu1/3L9bM9d6gCL8PGzRs5wesyb6PReHbZpCg+WruO3D3ztDCjHqW
	 Nfi1MXN6Yby9SBygf8YzzNlcWRg4bMbr1tlBpWK3VQn311aTtc9t47pbWCz+6eVLS8iB1
	 tczGmoTDRy+ktrdIv457xTxoq6R9NWEGDfkyDWQjk55fQsuL1twl2Iuc4y6twUpMzKK82
	 S+cLTkC/YyyCywGQk8QKfCAVTjVtGYNoe+RofW8BiqAVQIexmYUkebG+0050pYR4I8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M2IiHAq5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A700F606A31D;
	Sun, 13 Dec 2026 12:23:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M2IiHAq5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23B361F00936;
	Sun, 13 Dec 2026 12:23:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797164581;
	bh=lepFx5+QGDI1HWYrJygbhGGwI+eewbb1ER8U5WaYVW0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M2IiHAq5wzYmFVMAEDVRIAddqdyUkONh9TSRDZ5tT7xf6qHklykTVRMDkurTaANI4
	 oA04qDvR7pybV6E4LUeT0MdN1FJdNCz0BLpakcF2KetjlW0CZICicV+WMeKJ4iD9Zm
	 JXaRFJk5tJLnHGu5bbh5OwLOQEYNVPjOALUNv2jJwhG0wgWBxiPK7Mdcv9o4TVmeQp
	 fpOw2zzBfhzBxThrGEsyDc387pMpv1QD3LDp8Yec/uKzgla7va009zzPwYuV5EbECv
	 q/E834ySDym3TLsLwPLRbyIyDF1wj7u1iqlZUlpsvygQtau3T4e7PvajMpT3kP+fi3
	 qYiSDHxMbaz4g==
Message-ID: <sashiko-outbox-266757@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/3] fs/dax: downgrade PMD entry on PTE CoW write
 fault
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ramon Nogueira" <ramon@echophase.com>
Cc: nvdimm@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261213-dax-shared-read-v2-v5-1-07b735608522@echophase.com>
References: <20261213-dax-shared-read-v2-v5-0-07b735608522@echophase.com>
 <20261213-dax-shared-read-v2-v5-1-07b735608522@echophase.com>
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
Date: Sun, 13 Dec 2026 12:23:00 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Critical] fs/dax: dax_downgrade_pmd_entry() resets compound PMD folio
  while pinned
- [Critical] fs/dax: dax_downgrade_pmd_entry() leaves shared folio
  compound for PTEs
- [Medium] fs/dax: OOM rollback in dax_downgrade_pmd_entry() leaves
  slots locked
--

commit de7977102b4eb91f998cb53ceb71023c1e217df9
Author: Ramon Nogueira <ramon@echophase.com>

fs/dax: downgrade PMD entry on PTE CoW write fault

This commit adds dax_downgrade_pmd_entry() to split an existing locked
real PMD XArray entry down to order-0 on a PTE CoW write fault before
dax_insert_entry() stores the new CoW entry.

> diff --git a/fs/dax.c b/fs/dax.c
> index 9d161d7ef3ef7..954828311376c 100644
> --- a/fs/dax.c
> +++ b/fs/dax.c

[ ... ]

> @@ -771,6 +773,135 @@ static void *grab_mapping_entry(struct xa_state *xa=
s,
>  	return xa_mk_internal(VM_FAULT_FALLBACK);
>  }

[ ... ]

> +static int dax_downgrade_pmd_entry(struct xa_state *xas,
> +				   struct address_space *mapping,
> +				   struct dax_device *dax_dev, void **entryp)
> +{

[ ... ]

> +		xas_unlock_irq(xas);
> +		if (!xas_nomem(&split_xas, gfp)) {
> +			int err =3D xas_error(&split_xas);
> +
> +			/*
> +			 * Fatal OOM: restore the original locked PMD entry
> +			 * (requires no allocations; frees any split subnodes).
> +			 */
> +			WARN_ON_ONCE(err !=3D -ENOMEM);
> +			xas_set_order(&split_xas, pmd_start, PMD_ORDER);
> +			xas_lock_irq(xas);
> +			xas_store(&split_xas, locked);
> +			WARN_ON_ONCE(xas_error(&split_xas));
> +			xas_unlock_irq(xas);
> +			xas_reset(xas);
> +			dax_read_unlock(id);
> +			return err;
> +		}
> +		xas_lock_irq(xas);
> +	}

[Severity: Medium]
Can xas_store() on the fatal OOM rollback still require an allocation and
leave split slots permanently locked?

When PMD_ORDER is a multiple of XA_CHUNK_SHIFT (for example s390x 4K pages
with PMD_ORDER =3D=3D 8 and CONFIG_BASE_SMALL=3Dy where XA_CHUNK_SHIFT =3D=
=3D 4), an
order-PMD_ORDER entry at pmd_start =3D=3D 0 sits in root->slots[0] at shift=
 8.

If another entry exists at index >=3D 256 and xas_try_split() fails with
-ENOMEM after installing a shift-4 child1 in root->slots[0], dropping
xa_lock lets a concurrent invalidation shrink the tree:

CPU0                                CPU1
dax_downgrade_pmd_entry()
  xas_try_split() -> installs child1
  xas_try_split() -> -ENOMEM
  xas_unlock_irq(xas)
                                    invalidate_inode_pages2_range()
                                      ... -> xas_shrink()
                                        promotes child1 to xa_head
                                        frees shift-8 root
  xas_nomem() -> false (fatal OOM)
  xas_set_order(..., 0, PMD_ORDER)
  xas_lock_irq(xas)
  xas_store(&split_xas, locked)
    xas_expand() -> xas_alloc()  <-- -ENOMEM, rollback aborted

Because xas_max() returns 256 while max_index(child1) is 255, xas_expand()
calls xas_alloc() with GFP_NOWAIT.  Under fatal OOM that fails, firing
WARN_ON_ONCE(xas_error(&split_xas)) and returning -ENOMEM while child1
still holds multiple DAX_LOCKED split entries.

The caller dax_iomap_pte_fault() then unlocks only the single slot at
index, leaving the remaining split slots in [0..255] permanently locked
and causing indefinite hangs on later faults, truncation, or eviction.

> +
> +	/*
> +	 * index now sits in a shift-0 leaf slot, so installing DAX_EMPTY and
> +	 * clearing the remaining split slots in [pmd_start, pmd_end] cannot
> +	 * allocate or fail.
> +	 */
> +	dax_disassociate_entry(entry, mapping, false);

[Severity: Critical]
Does dax_disassociate_entry() here reset the compound PMD folio while a
tail page still has an active GUP pin?

__xfs_write_fault() holds only XFS_MMAPLOCK_SHARED without calling
xfs_break_dax_layouts().  If a tail page Pk holds a read-only GUP pin
(such as O_DIRECT reading the mapped buffer), follow_huge_pmd() pins
the head folio P0 while returning Pk.

unmap_mapping_pages() drops mapcount to zero while P0's refcount remains
non-zero.  When this mapping is the last sharer, dax_folio_put() calls
dax_folio_reset_order(P0), clearing compound_head on all tail pages and
hitting WARN_ON_ONCE(folio_ref_count((struct folio *)page)).

When the GUP holder later calls unpin_user_pages() on Pk, page_folio(Pk)
resolves to Pk instead of P0.  That underflows Pk's refcount (or
prematurely frees Pk if it was re-faulted) and permanently leaks P0's
refcount, so future dax_break_layout() calls hang forever.

> +
> +	new_entry =3D dax_make_entry(0, DAX_EMPTY);
> +	xas_reset(xas);
> +	dax_lock_entry(xas, new_entry);
> +
> +	xas_for_each(&clear_xas, tmp, pmd_end) {
> +		if (clear_xas.xa_index =3D=3D index)
> +			continue;
> +		xas_store(&clear_xas, NULL);
> +	}

[Severity: Critical]
What happens on subsequent order-0 faults in this file when another file
still maps the same shared PMD extent?

When File A and File B share a 2MB PMD extent (P0->share =3D=3D 2),
dax_disassociate_entry() in File A only decrements P0->share to 1 and
leaves P0 as a compound PMD_ORDER folio, while clearing the other 511
sibling slots in File A's XArray forces later faults in File A to order 0.

When File A read-faults another page Pj in that 2MB range,
dax_associate_entry() resolves page_folio(Pj) to the compound head P0,
hitting WARN_ON_ONCE(dax_entry_order(entry) !=3D folio_order(folio)) and
incrementing P0->share to 2.

If File B then unmaps or truncates its PMD, P0->share drops to 1 while
the remaining extent in File A is no longer shared.  A later order-0
fault on page Pm in File A takes the non-shared path in
dax_associate_entry(), overwriting P0->share with P0->mapping and index.

Disassociating either PTE j or m then sees !dax_folio_is_shared(P0) and
runs dax_folio_reset_order(P0) while the other PTE is still mapped,
corrupting tail-page refcounts and mapcounts on unmap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-dax-shared=
-read-v2-v5-0-07b735608522@echophase.com?part=3D1
