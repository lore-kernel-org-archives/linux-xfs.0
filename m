Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797104535;
	b=en4kaKxi24siRKriVzkrlHr8OuhKTQ9NNtXjQUDKsnea9WWu4TMYX8wPXtLykCd5LZcJ
	 zMzQrVDN1ARMY/rhXnRwW4trmvk4iL17kEvPk2EzG7e4SNvoI9QxDTyxCO/bZg4VRnF1c
	 HfaquB6vGotXmw4R+5CWOv6Gd8vyxqVc2MXgGsnpqS9PDmdPDd5SqvoWRBwj5CrRGnzb8
	 CbQAaRhmNWby2RBHqhs8dy8xYlCTa/hWknWMtlaKRyJZFRa54xvUrBhvWa+acPBuBTrGr
	 jSUhPEEu2WEeWN65T9KR8h8a2faIaVd1qfsTPkzX8f9h/QlANeNPUPk4wojBkcK6Lvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797104535;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DGtaNW6wHKqQKS+QYZSarz70Vf10NoSMfweuaxnJlzo=;
	b=hES7Y5e3zF6oNs2kAr+3QHBVVz+u2PXfzEdspwMY++BMYeB67DHp9XCowjFWT97q5alj
	 Y/Wfhiv61ZLSSmVe3jML2vwdTxK0EBneCnRIVtAp7qx80MlCZ5r9c00PMi8fALaxYahoE
	 kTnZUmrYayXZ4UZjC72IPYOnYd+6ECf/xzE52h2iMD8/D9WRBKeIU0TslbZoYYWaOyvtR
	 LSk0FIkPQVqXhnW8JKgGYrRlkiZ1p6JbH8zf4yhogf2LkttgAAVUiagwK+gke1SW08nZy
	 IvhVqt6ccRjb/dt0K8BaGuIlRH7luKX/YA5S84J/jMrGQKpoP9sESWvkMpb7pwRewtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KpZnWSq8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2B6F606A31A;
	Sat, 12 Dec 2026 19:42:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KpZnWSq8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AA651F00936;
	Sat, 12 Dec 2026 19:42:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797104535;
	bh=DGtaNW6wHKqQKS+QYZSarz70Vf10NoSMfweuaxnJlzo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KpZnWSq8WLzXba9HySwvAaFKziD5QumqLZscUFmOtcqjsgU9Js6Mh6foPzYtvaMm3
	 pgVkbUK50ths+CvEzsnjgDIjg5d/VDcb/bhWx8STdTP4VLoISEu4ffySMwj7s77OtV
	 vC7DgXOwkeWxTF9bZKl44OBfZ6M+RXAsA7txPcahRWgcel5hz4zyl6pW5/k6eQ0Qgp
	 Ds7QpKfJV3LxKPUz4YS0+LtCawGJE2E7MaExmK083sMGJZ25dMvoHgRl0l0+WFoyYG
	 M17bP5fNJGAOVEV0F69zFqQtWyKXED6e+hf8Q5o8txD7/5CU2XLL8W7oraycvpMlMu
	 gX0nS5XBP5GiA==
Message-ID: <sashiko-outbox-265972@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] fs/dax: do not replace existing shared DAX entry
 on read faults
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ramon Nogueira" <ramon@echophase.com>
Cc: nvdimm@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261212-dax-shared-read-v2-v4-2-3de41170dc3a@echophase.com>
References: <20261212-dax-shared-read-v2-v4-0-3de41170dc3a@echophase.com>
 <20261212-dax-shared-read-v2-v4-2-3de41170dc3a@echophase.com>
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
Date: Sat, 12 Dec 2026 19:42:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] fs/dax: failed PTE CoW leaves stale PFN unreplaced on shared
  read faults
--

commit 1d83a2eaec9eacdc4f2bd8466c71fae4ac6b43b0
Author: Ramon Nogueira <ramon@echophase.com>

fs/dax: do not replace existing shared DAX entry on read faults

This commit restores the cow =3D write && shared check in dax_insert_entry(=
) so
that shared read faults no longer unmap mappings or replace existing popula=
ted
XArray entries, while still passing shared to dax_associate_entry() for emp=
ty
or zero entries.

> diff --git a/fs/dax.c b/fs/dax.c
> index 954828311376c..2ee47832a4aa5 100644
> --- a/fs/dax.c
> +++ b/fs/dax.c
[ ... ]
> @@ -1209,11 +1209,12 @@ static void *dax_insert_entry(struct xa_state *xa=
s, struct vm_fault *vmf,
>  	bool write =3D iter->flags & IOMAP_WRITE;
>  	bool dirty =3D write && !dax_fault_is_synchronous(iter, vmf->vma);
>  	bool shared =3D iter->iomap.flags & IOMAP_F_SHARED;
> +	bool cow =3D write && shared;
[ ... ]
> @@ -1225,7 +1226,7 @@ static void *dax_insert_entry(struct xa_state *xas,=
 struct vm_fault *vmf,
> =20
>  	xas_reset(xas);
>  	xas_lock_irq(xas);
> -	if (shared || dax_is_zero_entry(entry) || dax_is_empty_entry(entry)) {
> +	if (cow || dax_is_zero_entry(entry) || dax_is_empty_entry(entry)) {
>  		void *old;
> =20
>  		dax_disassociate_entry(entry, mapping, false);

[Severity: High]
Can skipping entry replacement on shared read faults leave a stale CoW PFN
in mapping->i_pages after a failed CoW write fault?

In dax_fault_iter(), dax_insert_entry() installs the CoW PFN before
vmf_insert_page_mkwrite() runs.  If insert_page() -> get_locked_pte() fails
with VM_FAULT_OOM, dax_iomap_pte_fault() skips iomap_iter_advance() and
unlocks the CoW entry in mapping->i_pages.

xfs_dax_write_iomap_end() then sees !written and calls
xfs_reflink_cancel_cow_range(), freeing the CoW block without clearing
mapping->i_pages.  Before this change, the next shared read fault replaced
that stale entry with the data-fork PFN because replacement checked shared.

With cow gating replacement, dax_insert_entry() leaves the freed CoW entry
in *entry while xfs_read_iomap_begin() returns the data-fork PFN.
dax_fault_iter() then increments the refcount on dax_to_folio(*entry) while
passing pfn_to_page(pfn) to vmf_insert_page_mkwrite().

When the data-fork page has a zero refcount, validate_page_before_insert()
fails with persistent VM_FAULT_SIGBUS.  If XFS reallocates the freed CoW
block to another file, later read faults or eviction on this inode will
corrupt the new owner's folio refcount and metadata.

Should dax_insert_entry() still replace the entry when dax_to_pfn(entry)
does not match pfn, or should dax_fault_iter() roll back the entry on error?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-dax-shared=
-read-v2-v4-0-3de41170dc3a@echophase.com?part=3D2
