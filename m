Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797103694;
	b=R95is9F+zLsiEna4Cgvzag0Z8WA0+N+L/8fPPSJKXeOPoplKX9yQEmISK5fuLANcGxWj
	 jjPpURXG8OES4SAVdJq9Bg0vVFlqlzM/vH4SLcmpxOgeee79XCy9P+bOiHInKx6d/wuhS
	 iXYN9jOGSYceqpL67Fx1pGPHbFkue2dENjhjN3UJZhlwlbKq/hM0wytmapxMu0ON/1hly
	 rpG2DVjr/gUwUodPQR3l7D3ALeEhbPa+4UsyeciG2yM5jeQ3LSQ0q95I98ow2mOWWs4+D
	 i8Meq4d9M7nWK1iJZa4e8cVBYXfEy7mKOSvWOTXCowl+vYUYV+ahNtNZxEOnYgh6bdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797103694;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=rdcH+FAO3f+ofUQZuU9j712atqlNmcAOk1W+/2X43Tc=;
	b=0ouPmGqzBld6uKO0Yq4fggcieTbgQtnsr+p2x0PF3JnQjXxwbHlQRZu9LFV8U2L5jCRW
	 /fPqNihOyWquFib4hjIcY5aVgRC9FLbuVWA1nTiScjzrCz3N/zZeaO9cva1Nzvv2izFLA
	 hovPnTS06ESj/c/WdMt7wWvU5KhAAscuLhq+mJ4AOsKkgyektS2AnV8I+B81a7kcBtgYL
	 9qOsJEpcUUhUsXaEWWzdCDD22vM/l6bcMtV3fCjQfxTWdkResea0wNis8h9gVwKFqW87X
	 vsfLAAJz5a+dvR4ojPIKNMVkMGOjiAktmdouRFzpZeQZMCF/4WMvauhwYBfWB0nJ6Hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g6RWeDGH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 451CF606A31A;
	Sat, 12 Dec 2026 19:28:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g6RWeDGH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797103693;
	b=oAsZvT6EmzBBaKLajRm1WkE0Xh9Xhr3085HJM0Ndg0WqY2LtM3nxCkFvvWEQy2gldzEf
	 Yc3u9d25yAY9f+sC32Qph6nCN8f8XoBE84jtT6faUdUlzggEUq5go+bqCj4+TVXj3EJnq
	 nFZgD/5OHbSCAWxcT79ziSUIMDgmVxdPCuPb4Xq7Xm5xzgwV8Yk4q+VQ5T9mf46e5qzY0
	 IkN2duaXWTxYNXXGVSoJsjQhJk9djBlJIt1lQkbwesgkR9BozICrFxC/TvZq3j0cVkBS4
	 6+huX8wd6DI2fy+DMtW8pIya8dPgLS9aQwlYtXIVvn5Vu3ChVZpK5QoFyb+0XppdopQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797103693;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=rdcH+FAO3f+ofUQZuU9j712atqlNmcAOk1W+/2X43Tc=;
	b=eNHenbMd2K3Xqy9PdjCAV/B4ixonPNn5chbY7Yg/KdAcPqak0nog+neKZtWPVwcHJk+C
	 DMwLhXDJQWZ6FrjhhxCBdlLg5PhYuPmMsBs5bETRdG+T1NagysSp748H1qEKeMhWAQGxV
	 chCGXvECz4Xpe0VA2/TcNwCGfSPsiFqYEPsoEs15jA8P7l6ZJl7ZSuACEo3EHe05U5mpg
	 wS5zlyDJoMSvxhOVP4g9ZdpawSQHjGPE3QQ7bSYttOOyw2HUqBklBZCP0vH0mZc8Foyhk
	 UqyyDF0xsM/gIa/amp8sS2nAm0qjdxp3IHYB8/3Afqpt8v0X+4N4AnPT6W0jSzxzQ4g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2E51A1F00936;
	Sat, 12 Dec 2026 19:28:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797103693;
	bh=rdcH+FAO3f+ofUQZuU9j712atqlNmcAOk1W+/2X43Tc=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=g6RWeDGH6dZoHiyuVn35vTLvF1x9jXE6X+OX75HjHI/HVFHkUQAgStLqklSp3ADrL
	 bXXdNpapU42KDsGniO1T7SsiXzfeNRi0RSDW2qfjOKlRq8mrEAsgpVuBd3Qw4b4aAH
	 pbWnwmFxgDYSXYU1n5udYBlby+svSiR7yy3yUDuESf++xZFedgYVEzR3uVL40Vexo2
	 GlMqdQN8WChzHfLk5GRn/tfM9QWEOliZVd5GnvRYmAvPyuktbE78b565OuaVPy5ktU
	 iFgJCrVFiyfouusxdO9usdymDrY7qRp9MyXUhSE1zpgBIKOB2UgVOsFxmfW5nhdSD+
	 7TpiPDoghqzSg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7709D5303B;
	Sat, 12 Dec 2026 19:28:12 +0000 (UTC)
From: Ramon Nogueira via B4 Relay <devnull+ramon.echophase.com@kernel.org>
Subject: [PATCH v4 0/2] fs/dax: fix PMD downgrade on PTE CoW and shared
 read fault replacement
Date: Sat, 12 Dec 2026 14:27:56 -0500
Message-Id: <20261212-dax-shared-read-v2-v4-0-3de41170dc3a@echophase.com>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32O3UrDQBBGX6XstSvd3TRtvGoUFZTEn4JaRWS6M
 8mu2KbuxjS15N1N4kVFRBgGDnxzvtkxT86SZ0eDHXNUWW+LVQvBwYBpA6ucuMWWmRzKUEghOEL
 NvQFHyB0B8kpymCCM1DhSERJrD9eOMlv30qfnb/Yfi1fSZWfqEsb6snDbvrUSXY6dxEkShRcyA
 ZXPNo9xeSZn8iG9r6+DzXGZju7q+e385fLmSmXv6fln6U7j6RLs22Heb10sWddVyd7237vtCD6
 hQOgFCCSEKWlTrA142mvUT438U6P4kIuQVKZxjEEkf2uapvkCRNISeF8BAAA=
X-Change-ID: 20261211-dax-shared-read-v2-a8da537939de
To: Dan Williams <djbw@kernel.org>, Matthew Wilcox <willy@infradead.org>, 
 Jan Kara <jack@suse.cz>, Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, 
 Alistair Popple <apopple@nvidia.com>, 
 Ritesh Harjani <ritesh.list@gmail.com>, 
 Goldwyn Rodrigues <rgoldwyn@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: Alison Schofield <alison.schofield@intel.com>, 
 Shiyang Ruan <ruansy.fnst@fujitsu.com>, 
 "Darrick J. Wong" <djwong@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 linux-fsdevel@vger.kernel.org, nvdimm@lists.linux.dev, 
 linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Ramon Nogueira <ramon@echophase.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797103692; l=5949;
 i=ramon@echophase.com; s=20261211; h=from:subject:message-id;
 bh=QsUIuvyuA1leqVsspIHgwMp9d7cfConi2jXbYVZVgho=;
 b=3JOl9aABaC9sVXjzaIj4knd8lQzMypYafBTWRG6RGHEilTmXSo2FsBEn7FXbWTJN9Xub7KKFw
 QL0sLe3n1VOCHDiC6tjTWL6K5kP8tLKbVPs/6P+Uy3af7OaWPLZqTFS
X-Developer-Key: i=ramon@echophase.com; a=ed25519;
 pk=tmzoYO1G402Qps9rZlcG4vaSDp0y0tqBrj+iSsGq93s=
X-Endpoint-Received: by B4 Relay for ramon@echophase.com/20261211 with
 auth_id=1837
X-Original-From: Ramon Nogueira <ramon@echophase.com>
Reply-To: ramon@echophase.com

This two-patch series fixes a pre-existing PMD-to-PTE CoW XArray bug
exposed by testing v2, followed by the original fix to stop replacing
existing shared DAX entries on read faults.

1. Patch 1 ("fs/dax: downgrade PMD entry on PTE CoW write fault") fixes
   a pre-existing bug introduced by commit e5d6df73302c ("fsdax: replace
   mmap entry in case of CoW") and exposed by Alison Schofield's v2
   testing. When a 4K PTE CoW write fault hits an existing real PMD
   entry, dax_insert_entry() overwrote the canonical slot of the
   multi-index PMD entry with an order-0 CoW entry without first
   clearing its sibling slots or updating mapping->nrpages. Subsequent
   reads of other pages in that PMD range then loaded the stale CoW
   entry (hitting WARN_ON_ONCE in dax_folio_put() before Patch 2, or
   VM_FAULT_SIGBUS with Patch 2), and eviction triggered
   BUG_ON(inode->i_data.nrpages) in clear_inode(). Fix this in
   dax_downgrade_pmd_entry() by splitting the locked PMD entry in place
   with xas_try_split() down to a shift-0 leaf slot under
   dax_read_lock()/dax_alive(), installing a locked order-0 DAX_EMPTY
   entry before clearing sibling slots and waking PMD waiters.

2. Patch 2 ("fs/dax: do not replace existing shared DAX entry on read
   faults") is the original v2 fix: restore cow = write && shared in
   dax_insert_entry() so shared read faults do not zap other VMAs or
   overwrite existing entries, with a minor comment wording fix noted by
   Sashiko.

Testing:
- Tested on arm64 and x86_64 QEMU VMs with XFS (-m reflink=1
  -d su=2m,sw=1, mounted -o dax=always), CONFIG_FS_DAX_PMD=y,
  CONFIG_PROVE_LOCKING=y, CONFIG_DEBUG_VM=y,
  CONFIG_DEBUG_ATOMIC_SLEEP=y, CONFIG_XFS_DEBUG=y, and
  CONFIG_FAILSLAB=y.
- Exercised 4K CoW writes into PMD-mapped reflinked files across XArray
  boundary offsets (0, 1, 31, 32, 63, 64, 65, 511), multi-page writes,
  4 MiB files downgrading the second PMD [512..1023] with the first PMD
  intact, concurrent readers, concurrent 4K CoW writers and concurrent
  PMD contenders under radix_tree_node failslab (GFP_NOWAIT retries),
  concurrent pwrite(2) + 4K CoW mmap writes, fatal-OOM rollback
  (failslab with ignore-gfp-wait=0 verifying intact PMD rollback and
  successful retry), dirty-PMD dax_flush()/mark clearing under XFS
  always_cow=1 with concurrent fsync(), shared read ping-pong (0 extra
  minor faults, PMD preserved), non-CoW PMD writes, and clean umount
  with zero LOCKDEP/VM/XFS/dmesg warnings.
- Compile-tested fs/dax.o with W=1 on arm64 and x86_64 for both
  CONFIG_FS_DAX_PMD=y and CONFIG_FS_DAX_PMD=n.
- Model-checked the XArray split/clear/rollback sequence against
  lib/xarray.c (tools/testing/radix-tree with ASan, UBSan, and
  XA_DEBUG) across orders 1..13 and XA_CHUNK_SHIFT 6/4/3 (~167k
  scenarios, 0 failures, 0 leaked nodes).

Known pre-existing limitation:
- If two reflinked files map the same shared extent at mixed PMD and
  PTE orders (whether a peer still holds a compound PMD folio when the
  downgraded file re-faults neighboring pages as PTEs, or a peer later
  PMD-faults over an extent already mapped as PTEs), dax_associate_entry()
  and dax_folio_init() hit pre-existing order-mismatch handling on the
  shared folio (reproducible on base-commit below as well, as with any
  mixed PMD/PTE mapping of a shared extent).

Signed-off-by: Ramon Nogueira <ramon@echophase.com>
---
Changes in v4:
- Patch 1: rewrite dax_downgrade_pmd_entry() to split the locked PMD
  entry in place with xas_try_split() inside dax_fault_iter(), resolving
  the issues flagged by Sashiko on v3:
  * No longer aborts a live CoW iomap with written == 0 on the normal
    or allocation-retry path (fatal OOM or a dead DAX device still
    fails the fault like every other dax_fault_iter() error).
  * Never drops i_pages.xa_lock with the PMD range empty before waking
    PMD waiters (avoiding PMD fault livelock and tearing down a newly
    installed private PMD), while keeping all split slots locked across
    xas_nomem() retries and restoring the original PMD on fatal OOM.
  * Hold dax_read_lock() and check dax_alive(dax_dev) across the
    downgrade's unmap, dax_flush(), and dax_disassociate_entry() calls
    to serialize the downgrade itself against concurrent kill_dax() /
    memunmap_pages().
- Both patches: update Cc: stable tags to note that Patch 1 uses
  xas_try_split() (v6.15+) and both patches need adjustments for <= 6.14
  so Patch 2 is not backported alone.
- Patch 2: no code changes since v3 (stable tag note only).
- Link to v3: https://patch.msgid.link/20261212-dax-shared-read-v2-v3-0-16e3fcd7d492@echophase.com

Changes in v3:
- Add Patch 1 to downgrade existing PMD entries on PTE CoW write faults,
  fixing the SIGBUS reported by Alison Schofield (and the accompanying
  mapping->nrpages leak).
- In Patch 2, update the dax_insert_entry() comment from "on a read
  fault" to "on a non-CoW fault" (per Sashiko review) and note the
  stable backport dependency on Patch 1.
- Link to v2: https://patch.msgid.link/20261211-dax-shared-read-v2-v2-1-8e41cba1deda@echophase.com

Changes in v2:
- No code changes; resend uncorrupted via b4 (v1 was line-wrapped by Gmail's REST API).
- Pick up Reviewed-by from Jan Kara.
- Add Alistair Popple and Alison Schofield to recipients.
- Link to v1: https://patch.msgid.link/CAMM96J2Ma3gSwZAtF2S2XNWxP4wBtN5VxYRY_KQO3fqNGztrEA@mail.gmail.com

---
Ramon Nogueira (2):
      fs/dax: downgrade PMD entry on PTE CoW write fault
      fs/dax: do not replace existing shared DAX entry on read faults

 fs/dax.c | 172 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 157 insertions(+), 15 deletions(-)
---
base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48
change-id: 20261211-dax-shared-read-v2-a8da537939de

Best regards,
--  
Ramon Nogueira <ramon@echophase.com>


