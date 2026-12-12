Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797104712;
	b=tpjqgX4wfmb5F5gSNnQpqaFpp7HDYl5q7ooBQkh4Ijo1yxUZQ9Xfeo8Ub22UmD1xYyCO
	 +dQaoUtHP0lWmuyYfWJj2jlZGdkDctYPM1EyTW9xqHV8YOBp4vNzOqp8rxPx80GkCLTey
	 dmaSqdS+X1+kjslWd8rIxYSttk7zn+4aHtERkyXNPCSvBXopHqNuECGCzJ9yn1gxEdyqv
	 h85RzyfrsagmMvoMESjD57N5r9QwC6B3uerAhb0EINph67DIjnC3gBiNQc7M2sq9F82mD
	 I/6L44e+CNdmr5gZVyRlP3ymJyttmA1ciFh7brBIpvaOKGZAqcYSOK6R3o2wOxFQ4cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797104712;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=V8RrY7VmB4TrVAqm1f3sVxw391eayaiDbERtlml3Ie4=;
	b=M0+kZwYsb6NP6xWVNeA33iRt39OSNdnnmqm8EKdtMEu4T2GVjw0TiIBFJNYbF43kmMOh
	 5xbi877bpzuAmuG5BkHR+RWKoz+B+IlH8qe4NoRn6k90jz4/GPazgkAA7k8K0XBjkdQVA
	 lsVfLsbIB/R07TCfnAOijUnfCESeB+MLJ0Qe3JXC6bQRoC+2vy/YxU19eEeqrOnTx7nxS
	 oGDb1OOSpSKQHtcI45hxZcvK7uX5HSFlxl+MenFzExM9UEisEEfkQb2XatVrRdCw3MXwM
	 wHQ97gvwBOZoZHJhisVTbMNvhBz/IK/rVyt5VCzq7QhY+V85YVz6nTirkXGm96Kbirg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RScs4i/d";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50E7F606A31D;
	Sat, 12 Dec 2026 19:45:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RScs4i/d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2B7E1F01562;
	Sat, 12 Dec 2026 19:45:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797104712;
	bh=V8RrY7VmB4TrVAqm1f3sVxw391eayaiDbERtlml3Ie4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RScs4i/dlUrKxKetZx0BB9j+Jy22V0WbI678Uou0xuX6vtcXbXsGEHfx2OgArAxS/
	 UpAYiTNOqJE8YCmgjLWjGkcy31HuxsBPxazFnhnBknGTdQdCc9nWMa3n+PlMr1f4xS
	 ichfcRkGziIc6Kn6nCiNiq+pUVvZrQ4Vbf91PzqHUQTIAwJvL6zRNPPb3BRrxC/02l
	 2ii3NpDk/BQXlZ27uf1FOigEOcd1Ke6I/Vlp92q0fXRRAH4SolVZubzBbtVuuyaxZi
	 76gjGjqPam5JgX7jivg1Y+sC1RdicLP5dYWtv/HnkkAH9aX7yICRljTFuoNjzM4p5p
	 chbkpUH4WKgSg==
Message-ID: <sashiko-outbox-265973@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] fs/dax: downgrade PMD entry on PTE CoW write
 fault
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ramon Nogueira" <ramon@echophase.com>
Cc: nvdimm@lists.linux.dev, linux-xfs@vger.kernel.org
In-Reply-To: <20261212-dax-shared-read-v2-v4-1-3de41170dc3a@echophase.com>
References: <20261212-dax-shared-read-v2-v4-0-3de41170dc3a@echophase.com>
 <20261212-dax-shared-read-v2-v4-1-3de41170dc3a@echophase.com>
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
Date: Sat, 12 Dec 2026 19:45:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] fs/dax: redundant unmap_mapping_pages() after
  dax_downgrade_pmd_entry()
--

commit 51e2440fd9a6edda46ed118e783e2b50ddde39c2
Author: Ramon Nogueira <ramon@echophase.com>

fs/dax: downgrade PMD entry on PTE CoW write fault

This commit adds dax_downgrade_pmd_entry() and calls it from
dax_fault_iter() to split and downgrade a locked real PMD entry to a
locked order-0 DAX_EMPTY entry before inserting a PTE CoW entry.

> diff --git a/fs/dax.c b/fs/dax.c
> index 9d161d7ef3ef7..954828311376c 100644
> --- a/fs/dax.c
> +++ b/fs/dax.c

[ ... ]

> @@ -1868,6 +1999,15 @@ static vm_fault_t dax_fault_iter(struct vm_fault *=
vmf,
>  	if (err)
>  		return pmd ? VM_FAULT_FALLBACK : dax_fault_return(err);
> =20
> +	if (!pmd && write && (iomap->flags & IOMAP_F_SHARED) &&
> +	    dax_is_pmd_entry(*entry)) {
> +		err =3D dax_downgrade_pmd_entry(xas,
> +					      vmf->vma->vm_file->f_mapping,
> +					      iomap->dax_dev, entry);
> +		if (err)
> +			return dax_fault_return(err);
> +	}
> +
>  	*entry =3D dax_insert_entry(xas, vmf, iter, *entry, pfn, entry_flags);

[Severity: Low]
Does this trigger a redundant unmap_mapping_pages() call on every PTE CoW
PMD downgrade?

dax_downgrade_pmd_entry() already unmaps the full PMD range and leaves a
locked DAX_EMPTY entry.  Because dax_insert_entry() checks shared without
excluding empty entries, it calls unmap_mapping_pages() again for the same
index, retaking i_mmap_lock_read() and walking overlapping VMAs.

Guarding the shared unmap check in dax_insert_entry() with
!dax_is_empty_entry(entry) would avoid the duplicate walk.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212-dax-shared=
-read-v2-v4-0-3de41170dc3a@echophase.com?part=3D1
