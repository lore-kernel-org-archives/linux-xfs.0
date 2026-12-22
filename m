Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797903348;
	b=qquFmBEJ9J9ouCdgZhQ8SvoCeBsAx2TFqaw/DXmSBf6sURRqY/q6LdERINlhJThjkJl/
	 HU3nT7T0Z40Kc+rzGUhnmE8hqYiS3b9B/ngIB0nNQswm4rZz384Wf06WtGhHtZyVn62uX
	 ELAEHIMzAVv1JEFN8vhC/zd29OndBR5UzPJmFpyVZVYKgQriUCGFXS2gyWFlsvRXX00ti
	 d8N0KLzarsQz569634atcCgaAntcVcRRYA3wLRsPEk4p2WtzQcv1v9jlMY3RQ/JHRJjqG
	 tHD2yP+/bXHRtfYST3bWvUgfYI0rYfUcKuC99S90rRh2+6sgMvCcG9NHmul+tFzXR1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797903348;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PGUtp+h677XADwKGH1AwtH/7iiA+2GamS8Vwrv9VHQs=;
	b=SW0+FYKWXf1NakBtUAoUEvmOofJhXqCQiXXFA3OtzsDLQ6EEOA2HX5pQ5fD68in7gOry
	 5vho4e3Bz2HQatlzPRJDfNQ+B0KAvRrLNtaJ/5p0GnhRl2plGN/A/nmkHJ61g/Axs6BUR
	 2aWbOqk8lkjFBMAMAOQ5vN30S7IQ4NB27iPGgsjErulEvZc1Ags2u6obQGXVXVoWNbDF6
	 80aVahNMJWlcRkC5pdhNtXjk6OxMHZiaahjSyhZpQjoEIxMo6+ASd/9l9t7DPVEhIKLQh
	 H8wT5V9veR6eJvHGXL0HL3t25uPRNJSsqy0srj8roxSQNvzlxeXELGROLgRaedYNiVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FGWIbwAD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0DBF606A31A;
	Tue, 22 Dec 2026 01:35:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FGWIbwAD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 666C01F000D9;
	Tue, 22 Dec 2026 01:35:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797903347;
	bh=PGUtp+h677XADwKGH1AwtH/7iiA+2GamS8Vwrv9VHQs=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=FGWIbwADZyjt6h7h5cWWDbVajd7QnSrUo5MovJXcq4ROh+hTT1MZwFy5wdgKFIL0F
	 nF9OP5VfeJXvqxtw9ww3kCpkj/I+gAL3Y0UssNYXE4zeibnXNQAg7LlQk/QdtsE0qp
	 dKhQ2yWzXQFXZE0/l0jZaHPSPsxpLsLA2cPIIEkpPaC6HE7l6cJFIYV3so8INDFWlR
	 xg16sUr8+CUVDuktuG9v6FcoTHLvWH3zusXG8lnnSPqDWhnuNCKIvInwzFmHwDVRaF
	 wtUkpVexMeHtEPikfz4WwYzOoyoGW9650DVFxtB9/+UNnhfwYuhHOqsvfOqkwxse3U
	 mN3NcGY7qSsCQ==
Message-ID: <sashiko-outbox-283600@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI/P2PDMA: Add interface for GPU DIO of sparse file
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xue He" <xue01.he@samsung.com>, linux-pci@vger.kernel.org, linux-xfs@vger.kernel.org
In-Reply-To: <20261221112449.1079529-1-xue01.he@samsung.com>
References: <CGME20261221112452epcas5p2bf2fcc4fed341b24aa28512fb0e2248d@epcas5p2.samsung.com>
 <20261221112449.1079529-1-xue01.he@samsung.com>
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
Date: Tue, 22 Dec 2026 01:35:46 +0000

Thank you for your contribution! Sashiko AI review found 17 potential
issues to consider:
- [Critical] PCI/P2PDMA: missing P2PDMA and ops checks cause type
  confusion and NULL deref
- [Critical] iomap: unconditional unpin_user_page() in
  iomap_dio_hole_is_p2pdma()
- [High] pci/p2pdma: missing linux/uio.h include and struct iov_iter
  forward decl
- [High] pci/p2pdma: p2pdma_fill_memory() misses export and
  page/RCU/NULL validation
- [High] PCI/P2PDMA: do_p2pdma_hole_iter() over-reverts iov_iter on
  mid-batch failure
- [High] PCI/P2PDMA: kfree() used on kvmalloc-allocated pages array from
  iov_iter
- [High] PCI/P2PDMA: unsynchronized p2pdma->ops teardown causes UAF and
  NULL deref
- [High] iomap: fallback to CPU iov_iter_zero() on P2PDMA pages hides
  errors
- [High] iomap: unconditional alloc and GUP pin/unpin on every DIO hole
  read
- [Medium] pci/p2pdma: inverted iomap layering and per-page synchronous
  fill_memory()
- [Medium] pci/p2pdma: WARN_ONCE in device_could_do_p2pdma() on optional
  NULL ops
- [Medium] PCI/P2PDMA: bare __rcu dereference and ops TOCTOU in
  device_could_do_p2pdma()
- [Medium] PCI/P2PDMA: user-triggerable WARN_ONCE() for optional
  fill_memory() callback
- [Medium] PCI/P2PDMA: per-page fill_memory() dispatch and per-batch
  pages reallocation
- [Medium] iomap: single-page probe in iomap_dio_hole_is_p2pdma() misses
  P2PDMA
- [Low] pci/p2pdma: unused exported pci_p2pdma_set_ops() API with no
  in-tree users
- [Low] pci/p2pdma: missing kernel-doc, undocumented contracts,
  inconsistent naming
--

commit b5c0bb38e951ab6c7870021cef6f9e719a704495
Author: Xue He <xue01.he@samsung.com>

PCI/P2PDMA: Add interface for GPU DIO of sparse file

This commit adds an optional per-device fill_memory() callback to PCI P2PDMA
and hooks iomap_dio_hole_iter() into it so O_DIRECT reads of sparse file
holes into P2PDMA buffers can be zeroed by the owning device.

> diff --git a/drivers/pci/p2pdma.c b/drivers/pci/p2pdma.c
> index 9e6e22542a922..b56a36ec2b7f4 100644
> --- a/drivers/pci/p2pdma.c
> +++ b/drivers/pci/p2pdma.c

[ ... ]

> @@ -38,6 +40,126 @@ static struct pci_p2pdma_pagemap *to_p2p_pgmap(struct=
 dev_pagemap *pgmap)
>  	return container_of(pgmap, struct pci_p2pdma_pagemap, pgmap);
>  }
> =20
> +int pci_p2pdma_set_ops(struct pci_dev *pdev, const struct p2pdma_ops *op=
s)
> +{
> +	struct pci_p2pdma *p2pdma;
> +
> +	p2pdma =3D rcu_dereference_protected(pdev->p2pdma, 1);
> +	if (!p2pdma)
> +		return -ENODEV;
> +	p2pdma->ops =3D ops;
> +	return 0;
> +}
> +EXPORT_SYMBOL_GPL(pci_p2pdma_set_ops);

[Severity: Low]
Are there any in-tree callers of pci_p2pdma_set_ops() or providers
implementing struct p2pdma_ops? Neither existing P2PDMA provider (nvme_map_=
cmb
or habanalabs) registers ops, leaving the new exported API surface dead and
untested in-tree.

[Severity: Low]
Documentation/driver-api/pci/p2pdma.rst pulls exported symbols from
drivers/pci/p2pdma.c via kernel-doc :export:, so pci_p2pdma_set_ops() and
do_p2pdma_hole_iter() (as well as p2pdma_fill_memory() and struct p2pdma_op=
s)
need kernel-doc comments documenting ordering against pcim_p2pdma_init() and
driver remove(), locking, sleepability, and synchronous completion
expectations. Also, do_p2pdma_hole_iter() and p2pdma_fill_memory() drop the
pci_ prefix used by the rest of include/linux/pci-p2pdma.h.

[Severity: High]
Can clearing p2pdma->ops during driver remove() cause a use-after-free in
p2pdma_fill_memory()?

In __device_release_driver(), device_remove() invokes the PCI driver's
->remove() before device_unbind_cleanup() runs devm_memremap_pages_release()
and waits on pgmap->ref. Because pci_p2pdma_set_ops(pdev, NULL) does not
wait for in-flight ops->fill_memory() calls to finish, driver teardown can
free hardware state or unload the module while a fill is running:

CPU0                              CPU1
                                  do_p2pdma_hole_iter()
                                    p2pdma_fill_memory()
                                      ops =3D p2pdma->ops
__device_release_driver()
  device_remove(dev)
    drv->remove()
      pci_p2pdma_set_ops(..., NULL)
      /* free driver state */
                                      ops->fill_memory(...) <-- UAF
  device_unbind_cleanup(dev)
    devm_memremap_pages_release()

If pci_p2pdma_set_ops(pdev, NULL) runs between device_could_do_p2pdma() and
p2pdma_fill_memory(), the reload of p2pdma->ops also hits a NULL pointer
dereference. In addition, p2pdma->ops is stored with no release barrier, and
both pci_p2pdma_set_ops() and p2pdma_fill_memory() pass a hardcoded 1 to
rcu_dereference_protected(pdev->p2pdma, 1) without holding a lock or RCU re=
ad
lock. A sleepable primitive such as SRCU or an rwsem with a synchronous dra=
in
in pci_p2pdma_set_ops() is needed here, as device_lock() would deadlock with
devm_memremap_pages_release() waiting on pgmap->ref.

> +int p2pdma_fill_memory(struct page *page, unsigned long offset,
> +			size_t len, u8 value)
> +{
> +	struct dev_pagemap *pgmap;
> +	struct pci_p2pdma_pagemap *p2p_pgmap;
> +	struct pci_p2pdma *p2pdma;
> +	struct p2pdma_provider *provider;
> +	struct pci_dev *pdev;
> +	const struct p2pdma_ops *ops;
> +	int ret;
> +
> +	if (!IS_ENABLED(CONFIG_PCI_P2PDMA))
> +		return -EOPNOTSUPP;
> +
> +	if (len =3D=3D 0)
> +		return 0;
> +
> +	/* Get dev_pagemap and the owning device */
> +	pgmap =3D page_pgmap(page);
> +	p2p_pgmap =3D to_p2p_pgmap(pgmap);
> +	provider =3D p2p_pgmap->mem;
> +	pdev =3D to_pci_dev(provider->owner);
> +	p2pdma =3D rcu_dereference_protected(pdev->p2pdma, 1);
> +	ops =3D p2pdma->ops;
> +
> +	ret =3D ops->fill_memory(provider->owner, page, offset, len, value);
> +
> +	return ret;
> +}

[Severity: High]
Why is p2pdma_fill_memory() declared in include/linux/pci-p2pdma.h with a
!CONFIG_PCI_P2PDMA inline stub but not exported via EXPORT_SYMBOL_GPL()? Any
modular caller will fail at modpost.

Also, p2pdma_fill_memory() dereferences page_pgmap(page), pdev->p2pdma,
p2pdma->ops, and ops->fill_memory without checking is_pci_p2pdma_page(page),
holding rcu_read_lock(), or checking for NULL; do_p2pdma_hole_iter() only
validates pages[0], so unvalidated pages[i] can cause wild-pointer or NULL
pointer dereferences. Finally, the IS_ENABLED(CONFIG_PCI_P2PDMA) check is
dead code since p2pdma.o is only built when CONFIG_PCI_P2PDMA is enabled.

> +static bool device_could_do_p2pdma(struct page *page)
> +{
> +	struct dev_pagemap *pgmap;
> +	struct pci_p2pdma_pagemap *p2p_pgmap;
> +	struct pci_dev *pdev;
> +
> +	pgmap =3D page_pgmap(page);
> +	p2p_pgmap =3D to_p2p_pgmap(pgmap);
> +	pdev =3D to_pci_dev(p2p_pgmap->mem->owner);
> +
> +	if (!pdev->p2pdma->ops || !pdev->p2pdma->ops->fill_memory) {
> +		WARN_ONCE(1, "p2pdma: dev %s doesn't support zero-filling, ops=3DNULL\=
n",
> +					dev_name(&pdev->dev));
> +		return false;
> +	}
> +	return true;
> +}

[Severity: Medium]
Does this directly dereference the __rcu pointer pdev->p2pdma without RCU
protection or a NULL check, and load pdev->p2pdma->ops twice? If
pci_p2pdma_set_ops(pdev, NULL) clears ops between the two loads in the if
condition, the second load dereferences NULL.

[Severity: Medium]
Should device_could_do_p2pdma() emit WARN_ONCE() when ->fill_memory() is
documented in the commit message as an optional callback? Neither existing
in-tree P2PDMA provider registers ops, so normal O_DIRECT sparse-hole reads
into existing P2PDMA memory taint the kernel and panic systems configured
with kernel.panic_on_warn=3D1.

[Severity: Medium]
Can any local user with access to a P2PDMA mapping (such as group access to
p2pmem/allocate) trigger this WARN_ONCE() on demand via a normal O_DIRECT
read of a sparse hole? In addition, the warning string prints ops=3DNULL ev=
en
when ops is non-NULL and only ops->fill_memory is NULL.

> +loff_t do_p2pdma_hole_iter(struct iov_iter *iter, loff_t length)
> +{
> +	bool will_pin =3D iov_iter_extract_will_pin(iter);
> +	size_t offset0, remaining =3D length;
> +	ssize_t extract_ret;
> +	loff_t total =3D 0;
> +	int i;

[Severity: High]
Does drivers/pci/p2pdma.c fail to compile when CONFIG_PCI_P2PDMA=3Dy? It us=
es
iov_iter_extract_will_pin(), iov_iter_extract_pages(), UIO_MAXIOV,
ITER_ALLOW_P2PDMA, and iov_iter_revert(), none of which are pulled in becau=
se
linux/uio.h is not included.

In addition, include/linux/pci-p2pdma.h references struct iov_iter in the
prototype and stub of do_p2pdma_hole_iter() without a struct iov_iter forwa=
rd
declaration, causing visibility warnings and type mismatches in files such =
as
drivers/gpu/drm/xe/xe_svm.c that include linux/pci-p2pdma.h first.

> +	while (remaining > 0) {
> +		struct page **pages =3D NULL;
> +		size_t cumulative =3D 0;
> +
> +		extract_ret =3D iov_iter_extract_pages(iter, &pages, remaining,
> +					UIO_MAXIOV, ITER_ALLOW_P2PDMA, &offset0);
> +
> +		if (extract_ret <=3D 0) {
> +			kfree(pages);
> +			break;
> +		}

[Severity: High]
Should pages be freed with kvfree() instead of kfree() here (and on the oth=
er
exit paths in do_p2pdma_hole_iter() and iomap_dio_hole_is_p2pdma())?

iov_iter_extract_pages() allocates *pages via kvmalloc_objs() in
want_pages_array(). With maxpages set to UIO_MAXIOV (8 KiB on 64-bit),
kvmalloc() falls back to vmalloc() under order-1 fragmentation, where kfree=
()
calls virt_to_page() on a vmalloc address and corrupts memory or panics.

> +		/* Calculate page count for this batch */
> +		int nr_pages =3D DIV_ROUND_UP(extract_ret + offset0, PAGE_SIZE);
> +
> +		if (!device_could_do_p2pdma(pages[0])) {
> +			if (will_pin)
> +				unpin_user_pages(pages, nr_pages);
> +			iov_iter_revert(iter, extract_ret);
> +			kfree(pages);
> +			break;
> +		}
> +
> +		/* Call device fill for each page in the batch */
> +		for (i =3D 0; i < nr_pages; i++) {
> +			size_t full_len =3D (i =3D=3D 0 && offset0 !=3D 0) ? PAGE_SIZE - offs=
et0 : PAGE_SIZE;
> +			size_t this_len =3D min(full_len, (size_t)extract_ret - cumulative);
> +			unsigned long page_off =3D (i =3D=3D 0) ? offset0 : 0;
> +
> +			/* Call P2PDMA device fill API */
> +			int rc =3D p2pdma_fill_memory(pages[i], page_off, this_len, 0);

[Severity: Critical]
Can a mixed P2PDMA+RAM buffer or a multi-device P2PDMA buffer cause type
confusion or a NULL pointer dereference here?

do_p2pdma_hole_iter() only checks device_could_do_p2pdma(pages[0]) once per
batch, and neither device_could_do_p2pdma() nor p2pdma_fill_memory() verifi=
es
is_pci_p2pdma_page(page). If pages[0] is P2PDMA and a later page is normal
RAM (or if userspace remaps pages[0] after iomap_dio_hole_is_p2pdma() unpins
it), page_pgmap() reads folio->lru.next as a struct dev_pagemap *, chasing
type-confused pointers into an indirect call at ops->fill_memory(). If a
later page belongs to a second P2PDMA device without ops, p2pdma_fill_memor=
y()
immediately dereferences NULL.

[Severity: Medium]
Does placing do_p2pdma_hole_iter() in drivers/pci/p2pdma.c invert the
layering between PCI P2PDMA and fs/iomap? PCI infrastructure now embeds
filesystem sparse-hole semantics (hardcoding zero), user-page pinning, and
iov_iter rollback, while fs/iomap/direct-io.c directly couples to PCI P2PDMA
instead of handling device-memory zeroing through an iov_iter or dev_pagemap
abstraction. Furthermore, struct p2pdma_ops::fill_memory() takes a single
struct page, preventing drivers from coalescing contiguous ranges into bulk
device fills.

[Severity: Medium]
Does calling p2pdma_fill_memory() one PAGE_SIZE page at a time defeat the
commit's goal of reducing CPU and PCIe overhead on hole-heavy reads?
p2pmem_alloc_mmap() allocates contiguous BAR ranges via
gen_pool_alloc_owner(), yet the loop submits a separate fill_memory() call
for every 4 KiB page without coalescing consecutive PFNs on the same pgmap.
In addition, resetting pages =3D NULL inside the while (remaining > 0) loop
allocates and frees an 8 KiB pointer array on every batch instead of reusing
a single buffer.

> +			if (rc < 0) {
> +				if (will_pin)
> +					unpin_user_pages(pages, nr_pages);
> +				iov_iter_revert(iter, extract_ret);
> +				kfree(pages);
> +				return total;
> +			}
> +			cumulative +=3D this_len;
> +			remaining -=3D this_len;
> +			total +=3D this_len;
> +		}

[Severity: High]
Does iov_iter_revert(iter, extract_ret) over-revert iter when
p2pdma_fill_memory() fails after the first page in a batch?

When i > 0, total already includes cumulative bytes zeroed in this batch, so
reverting all extract_ret bytes leaves dio->submit.iter lagging cumulative
bytes behind dio->size and iomi.pos. Subsequent extents will overwrite
already-zeroed bytes in the destination buffer, or a later alignment/EOF
revert in iomap_dio_hole_iter() or __iomap_dio_rw() will rewind past the
start of an ITER_UBUF iterator and hit BUG() in iov_iter_revert(). Should
this revert extract_ret - cumulative instead?

> diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
> index a6229be2c19df..5060c81df556d 100644
> --- a/fs/iomap/direct-io.c
> +++ b/fs/iomap/direct-io.c

[ ... ]

> @@ -599,9 +600,44 @@ static int iomap_dio_bio_iter(struct iomap_iter *ite=
r, struct iomap_dio *dio)
>  	return ret;
>  }
> =20
> +static bool iomap_dio_hole_is_p2pdma(struct iomap_dio *dio, loff_t lengt=
h)
> +{
> +	struct iov_iter *iter =3D dio->submit.iter;
> +	struct iov_iter tmp_iter =3D *iter;
> +	struct page **pages =3D NULL;
> +	ssize_t ret;
> +	size_t offset0;
> +	bool is_p2p =3D false;
> +
> +	/* Extract pages, allowing P2PDMA pages */
> +	ret =3D iov_iter_extract_pages(&tmp_iter, &pages, length, 1, ITER_ALLOW=
_P2PDMA, &offset0);

[Severity: High]
Won't this regress every O_DIRECT hole and unwritten-extent read across all
iomap filesystems, even on normal RAM buffers and kernels built with
CONFIG_PCI_P2PDMA=3Dn?

With pages =3D NULL, iomap_dio_hole_is_p2pdma() performs a heap allocation,
pin_user_pages_fast(), unpin_user_page(), and free on every hole extent, and
on P2PDMA hits do_p2pdma_hole_iter() immediately extracts and pins page 0 a
second time. Gating this on IS_ENABLED(CONFIG_PCI_P2PDMA) and a static bran=
ch
enabled only when a device registers ops (and using a stack struct page *
slot) would avoid the hot-path cost.

> +	if (ret <=3D 0)
> +		goto out_free_pages;
> +
> +	if (!is_pci_p2pdma_page(pages[0]))
> +		goto out_free_pages;

[Severity: Medium]
What happens if an O_DIRECT read buffer starts in regular RAM and continues
into P2PDMA memory? Probing only pages[0] (maxpages =3D 1) returns false, so
iomap_dio_hole_iter() sends the entire extent to iov_iter_zero(), performing
direct CPU writes to the trailing P2PDMA MMIO pages.

> +	is_p2p =3D true;
> +
> +out_free_pages:
> +	if (pages) {
> +		unpin_user_page(pages[0]);
> +		kfree(pages);
> +	}
> +	return is_p2p;
> +}

[Severity: Critical]
Can this unconditional unpin_user_page(pages[0]) corrupt folio refcounts and
cause a page use-after-free for non-user-backed iterators?

iov_iter_extract_pages() only pins pages when iov_iter_extract_will_pin(ite=
r)
is true. For an ITER_BVEC iterator such as unprivileged io_uring
IORING_OP_READ_FIXED (io_import_fixed()), no pin is taken, so
unpin_user_page() drops io_uring's registration pin (subtracting
GUP_PIN_COUNTING_BIAS from folio->_refcount) and lets userspace free the pa=
ge
while io_uring retains a dangling reference, even when CONFIG_PCI_P2PDMA=3D=
n.
Additionally, out_free_pages does not check ret > 0: if
iov_iter_extract_bvec_pages() allocates *pages and returns 0 on an exhausted
final segment, pages[0] is an uninitialized pointer passed to
unpin_user_page().

>  static int iomap_dio_hole_iter(struct iomap_iter *iter, struct iomap_dio=
 *dio)
>  {
> -	loff_t copied =3D iov_iter_zero(iomap_length(iter), dio->submit.iter);
> +	loff_t length =3D iomap_length(iter);
> +	loff_t copied =3D 0;
> +
> +	/* Check if the destination buffer is P2PDMA memory */
> +	if (iomap_dio_hole_is_p2pdma(dio, length))
> +		/* Use device engine for zero-fill */
> +		copied =3D do_p2pdma_hole_iter(dio->submit.iter, length);
> +	if (!copied)
> +		copied =3D iov_iter_zero(length, dio->submit.iter);

[Severity: High]
Does falling back to iov_iter_zero() when do_p2pdma_hole_iter() returns 0
swallow fill_memory() errors and perform forbidden CPU MMIO writes?

do_p2pdma_hole_iter() returns 0 both when the device lacks fill_memory() and
when p2pdma_fill_memory() returns a negative error on the first page.
Falling through to iov_iter_zero() hides the hardware error and issues dire=
ct
CPU memset() or clear_user() stores against non-cached MEMORY_DEVICE_PCI_P2=
PDMA
BAR pages (MT_DEVICE_nGnRnE on arm64), which fault on dc zva, unaligned
stores, or MOPS instructions and violate Documentation/driver-api/pci/p2pdm=
a.rst.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221112449.1079=
529-1-xue01.he@samsung.com?part=3D1
