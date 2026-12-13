Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797164223;
	b=SWQup8HmYIRGZtWfLC9LqufHAYqJxwJv7f7cGz3HK9MVDa7sgXXEMQ0Ame09GggBIkpY
	 1RzyMsE9IQSoVOx/RQTZ/giPqlHsFD3gISO64O4jsg5QE1pidjMIz+6dLC4WJSDkoKRnm
	 vTpLz9e5fIB+CYTenCvnTlAojyYpiShbuDL77XaBDqDucoVkzHELP6usePU+iM/i6fcpY
	 B7RxySZHkyWcS0dH2HRwzkfin1pqYw6xMCFHW9Wrpo1XQqRDCkdHUAAxU2x7hq4uv21aD
	 iQRD8kpE79XdJQmBa+H2Aj1tymsGbOw2fqYliBS5Po/8NKo+vkg2VVKQc7hMtEJWQ2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797164223;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JmQ89kvywt0BbnKHvf8sMRjg+TsVvfaUURFiFw7P7rQ=;
	b=zP/BWp+R8ME3+Be4kEP/JP+Ut7UAsQJzQRv/5MnXM1WtDA721fmhgWlgMl/roqOGs157
	 Xjg4gvejvJAd0UHTpNF8pjnxo6xW9c0Ll7SykoOD2LICWW41XbrEBQLxP6kDexh6w1Xoq
	 iz+I/XZ2zbBOubnyAK7fxiNEM6hXdQOqo//XwON70n+3BwvT3SGU/7UIOVMIITLAOae0j
	 jSUOjfLxSdVwAZW4pJBVX+SwrXSKONc0BMmRxpp2+fNbap/ItUDfALrVcMct285FRN/T8
	 lR9k8FBt2xf9VBlrQweMMCfoflHPlloF4aev/BJ0Dzv4bFDEJkj77gN4PbWn1HpXNoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nW0D0SpG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF72E606A31D;
	Sun, 13 Dec 2026 12:17:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nW0D0SpG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A65371F00936;
	Sun, 13 Dec 2026 12:17:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797164222;
	bh=JmQ89kvywt0BbnKHvf8sMRjg+TsVvfaUURFiFw7P7rQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nW0D0SpGb4is0AtCAjvQW6md1ifr7qACLJacuSXxVQ8neAj+Al5Tlel3DkgfpXD7w
	 1sg4AIA1dzw/dUJUCy8IO/n2FPFrXBS2Yq625VVTeTe2ebS0mq6fVzPkRAYpzWv5mk
	 DFh0M0B1y0FKIwGv3g1JGzSqa+fyGUfimAnvm95lsN958CBeeiDvGfhI9WiBdGtE96
	 MhSrIYXwH0EyJ1d/REeT9/aDFWswBl5x+eQ0jDKdzE9xp4gDO0jQUAbj91CD0ErvIb
	 KhZiLFWdwzjhTX459/Pb/keOaYM6hX811GfIVNkQZ9jzghdlNQ/O/Nrbk+VUMFoSFD
	 ekYYMhw1sQwkA==
Message-ID: <sashiko-outbox-266753@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/3] fs/dax: revert CoW entry on fault failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ramon Nogueira" <ramon@echophase.com>
Cc: nvdimm@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261213-dax-shared-read-v2-v5-2-07b735608522@echophase.com>
References: <20261213-dax-shared-read-v2-v5-0-07b735608522@echophase.com>
 <20261213-dax-shared-read-v2-v5-2-07b735608522@echophase.com>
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
Date: Sun, 13 Dec 2026 12:17:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] fs/dax: dax_revert_cow_entry() flushes poisoned dirty_entry
  causing kernel #PF
- [Medium] fs/dax: redundant i_pages lock and XArray walk in
  dax_fault_iter()
--

commit e883110e4aa4a39f13c59b1a7561c4d30c280142
Author: Ramon Nogueira <ramon@echophase.com>

fs/dax: revert CoW entry on fault failure

This commit adds dax_revert_cow_entry() to roll back a newly inserted CoW
entry to a locked DAX_EMPTY entry when dax_fault_iter() fails with
VM_FAULT_ERROR, and tightens the iterator advance check in
dax_iomap_pmd_fault().

> diff --git a/fs/dax.c b/fs/dax.c
> index 954828311376c..a7c4ab097edec 100644
> --- a/fs/dax.c
> +++ b/fs/dax.c
> @@ -1258,6 +1258,55 @@ static void *dax_insert_entry(struct xa_state *xas=
, struct vm_fault *vmf,

[ ... ]

> +static void dax_revert_cow_entry(struct xa_state *xas,
> +				 struct address_space *mapping,
> +				 struct dax_device *dax_dev, void **entryp,
> +				 void *dirty_entry)
> +{
> +	void *entry =3D *entryp;
> +	bool pmd =3D dax_is_pmd_entry(entry);
> +	void *empty =3D dax_make_entry(0, DAX_EMPTY | (pmd ? DAX_PMD : 0));
> +	bool alive;
> +	void *old;
> +	int id;
> +
> +	id =3D dax_read_lock();
> +	alive =3D dax_alive(dax_dev);
> +	if (alive && dirty_entry)
> +		dax_flush(dax_dev,
> +			  page_address(pfn_to_page(dax_to_pfn(dirty_entry))),
> +			  pmd ? PMD_SIZE : PAGE_SIZE);

[Severity: High]
Can dax_flush() here trigger an unhandled kernel page fault when dirty_entry
points to a hardware-poisoned page?

After a memory error on a dirty DAX page, mf_dax_kill_procs() sets
PageHWPoison while xfs_dax_failure_fn() leaves the entry and its dirty marks
in mapping->i_pages (outside MF_MEM_PRE_REMOVE).  x86 MCE handling then
unmaps the PFN from the direct map via set_mce_nospec() -> set_memory_np().

On a later CoW write fault, dax_fault_iter() sets dirty_entry,
dax_iomap_copy_around() fails with -EIO, and dax_revert_cow_entry() calls
dax_flush() -> clwb().  Because clwb/clflushopt/clflush has no exception
table fixup, flushing the not-present address causes a kernel Oops.

Skipping the flush when any page in dirty_entry has PageHWPoison set (or wh=
en
the failure came from dax_iomap_copy_around()) avoids touching the unmapped
direct-map page.

[ ... ]

> @@ -2008,17 +2059,31 @@ static vm_fault_t dax_fault_iter(struct vm_fault =
*vmf,
>  			return dax_fault_return(err);
>  	}
> =20
> +	if (cow && !dax_is_empty_entry(*entry) && !dax_is_zero_entry(*entry)) {
> +		xas_reset(xas);
> +		xas_lock_irq(xas);
> +		xas_load(xas);	/* Walk the xa_state */
> +		if (xas_get_mark(xas, PAGECACHE_TAG_DIRTY) ||
> +		    xas_get_mark(xas, PAGECACHE_TAG_TOWRITE))
> +			dirty_entry =3D *entry;
> +		xas_unlock_irq(xas);
> +	}
> +
>  	*entry =3D dax_insert_entry(xas, vmf, iter, *entry, pfn, entry_flags);

[Severity: Medium]
Is this extra xas_lock_irq() and XArray walk needed before
dax_insert_entry()?

Every CoW write fault on an existing real entry now takes
mapping->i_pages.xa_lock with IRQs disabled an extra time (4 instead of 3)
and walks the tree twice in a row.

dax_insert_entry() immediately takes the same lock and calls dax_lock_entry=
()
-> xas_store(), which preserves existing marks on non-NULL stores.  Checking
PAGECACHE_TAG_DIRTY and PAGECACHE_TAG_TOWRITE inside dax_insert_entry() via
an optional out-parameter avoids the extra lock round-trip on the hot path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-dax-shared=
-read-v2-v5-0-07b735608522@echophase.com?part=3D2
