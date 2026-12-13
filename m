Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797163446;
	b=k5fKTpqjSe0knpGbE76wXek3xOQz17oun0MpV1nDHEROCsAtvuh1XVbOQ8PAWiPmF9XN
	 t7zkgsK3yKcnqbYi0UsAVy+v0XWnaCqoXnt/VbBoOv5cSAzHL5ivxzeHADrYK9Zie5gwO
	 4P3juvZzYXXMHDOSo9MJ/Onre4DCH7uhWSsOIq1C35E7iKvXSeXJBK4tACq+KHrYWi4Ts
	 lzdqED/2HjThxLx0/rQEGjNF2rVp/6F7bUDj8ZcNjd5UHE3tOP8DTY046vRhxFVA2TvDl
	 rhrpVfml9nX/0ELUMdQuR1jSu5rCZorXA6kw4CXhr5QzOkwAVbd+RQxR3u0ZJM0xPQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797163446;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=e0wr9BRkiEWXZRY0LasuVXTsKq/CdPdZcnBgbXBbu30=;
	b=OwzrkLlt28jn8u8l7o5qzzm0TDMFwD9thvGlumqT/N4hgyGnYWRW6hIEcR+bPiUdSgoc
	 MzXrvgcvih2XR33ZgONKiEnPl7hPNxap/3ONPCCaryJrk1R43RoOc/6RW/X8E7GVHQn9T
	 uV7Pxk7ihGtzqjPMLTfFYDibyo4c2ulHVaEsoZ22ICYHddMQte+cmeEFRkIvsvXXJ7JOF
	 hMaUrpadH09EZKr9C2oi0QEMbwe0086ED5Qemmj0nw4Fj9S+5eIeH84S5VnL0W3G5KsEu
	 tcpTkekNG7Wr7lGb71Q2ASF+EEiIQ/NMj3omCvlcQmoGU1geq55aqHCKLMMMjcZWKhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HAY+Rztp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D9C606A31D;
	Sun, 13 Dec 2026 12:04:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HAY+Rztp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797163446;
	b=PA/CTb75sifUmdM1mrZPb0KlFKJYheNoQWxejXMm5yI3QIWp0sXvpHi1w0nXishwfSiV
	 zy9TGuTvrMfipnjAU36os6J1sDlgkhAdEYMBZyVahdl7rWy0SWOe1KqTEXzOpvI2CmfDN
	 2ubBaho5wmgblNJmsglhy4xaIU20ADJ/h6tydBBDjCh17WxrPQsfQST1deszrQ2TuT0nM
	 3ovOAJB7MzmAj+J57Jb1NJpKbkJeLCGT4kuGo4jzNf959nsF4/JNDYRQQzeIlkkCdcww2
	 r0J8E7KtbRQ41g9z9NatFSah1PuoEmkGw3wx9UnFoK4wkpegsj8xYiniEiqW+s3mEZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797163446;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=e0wr9BRkiEWXZRY0LasuVXTsKq/CdPdZcnBgbXBbu30=;
	b=qvo5vjRG6ruzCBPYLB8ybhMA33Ayu9OVjwcb0UE2ifdLf1uo/mxfsTM3UHhUj9pjHNrJ
	 /TIttzUvvWEncP2DRq37+KMPN5CdVgoe1uIF17bOQtafNNn2zUEQ19lM6218imkGA4fmx
	 QJaMSj0A8YIfj4C4V3D0PuCjgjAePDYgMCSqitlnM9bdFNxDpyLfaoeQWkmT4KNVt01Cg
	 LWyRXjjp2CWEkOybmnf5XfJL7M86qBpR01U/mJJpxmK0kJ1wq2iBO+ZslJEgbttyEbhv/
	 TfKxkhL7Cv2RZQ80Y7CkI8uPzp5hyWgA6hoIZ1ZxW4LLBAIu3Ji6gahLWuJ5Ori5JXQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 423981F00936;
	Sun, 13 Dec 2026 12:04:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797163446;
	bh=e0wr9BRkiEWXZRY0LasuVXTsKq/CdPdZcnBgbXBbu30=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=HAY+RztpLe5MA85Lcb3/XZagVwNCbwMI1yG8bJcxABLb/2Kt5kUACn5iJaC1O4Pz9
	 SyNHX8XVmW5HWbCIanDXfFy4lBGCsoq7aSKWeTAe07h8UsfBi7NsNLDyZdr1IpDSCn
	 LFqyPmjHbDpkc6MNkgSdXwhukWWNWNVPHykvS1G4uoMJQFLLY2pKfp/Frmkcsn4rbb
	 Rm6iXR/qLiloWyHa72PiRnp0AZhrYsaHBpjJU3I3GtN29JQzQBm/QiIpbmaGr7+72o
	 klzXrJRvln2+WGTHP++jAylKqYTmsKhpYwKvVqKKhZT6Mlm7sy4A1bknYI3b65YM4p
	 IMIJREEaRhP6w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 96EF953479;
	Sun, 13 Dec 2026 12:04:04 +0000 (UTC)
From: Ramon Nogueira via B4 Relay <devnull+ramon.echophase.com@kernel.org>
Subject: [PATCH v5 0/3] fs/dax: fix PMD CoW downgrade, CoW fault rollback,
 and shared read faults
Date: Sun, 13 Dec 2026 07:04:03 -0500
Message-Id: <20261213-dax-shared-read-v2-v5-0-07b735608522@echophase.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XOXUvDMBQG4L8ycm2kSfqxerUqKiitHwPdFJEs5
 7SNuHUmtauO/nfTejHBoRACL5zznHdLLBqNlhyNtsRgo62uVi4EByOiSrkqkGpwmXCPh4wzRkG
 21JbSIFCDEmjDqRyDDEQUixiQuMW1wVy3A/r49J3t++IFVd1L/USpbV2Zj+Fqw/o5cpKkaRxe8
 FSKYrp5SOozPuWz7L699jfHdRbctfPb+fPlzZXI37Lzz9qcJpOl1K+HxfCrakn6Ww0ftL/qusf
 oGH2mFpIBgpygKqt1KS3uGPGT4XsZQT3KQhS5ggj8mO9j/P8Z3zECXB0WeaDErzZd130B1278u
 qYBAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797163444; l=9442;
 i=ramon@echophase.com; s=20261211; h=from:subject:message-id;
 bh=1fRrzaAlM0H/uE1LsUrkig9dUOMKYMBFlXZnN0QTbFU=;
 b=oazjVr8SZE2z3sgmhnvfWUhJxdXaER1awaddznvjsprumODX4NM19aqtOtLOJqxDq2TvnDRxY
 K+UwvGBx4YuBvXhLGeBV/ogY+qL40XyyaLETbR191uBU085YJJdVZcy
X-Developer-Key: i=ramon@echophase.com; a=ed25519;
 pk=tmzoYO1G402Qps9rZlcG4vaSDp0y0tqBrj+iSsGq93s=
X-Endpoint-Received: by B4 Relay for ramon@echophase.com/20261211 with
 auth_id=1837
X-Original-From: Ramon Nogueira <ramon@echophase.com>
Reply-To: ramon@echophase.com

This three-patch series fixes two pre-existing CoW XArray bugs exposed
by testing and review of earlier revisions, followed by the original fix
to stop replacing existing shared DAX entries on read faults.

1. Patch 1 ("fs/dax: downgrade PMD entry on PTE CoW write fault") fixes
   a pre-existing bug introduced by commit e5d6df73302c ("fsdax: replace
   mmap entry in case of CoW") and exposed by Alison Schofield's v2
   testing. When a 4K PTE CoW write fault hits an existing real PMD
   entry, dax_insert_entry() overwrote the canonical slot of the
   multi-index PMD entry with an order-0 CoW entry without first
   clearing its sibling slots or updating mapping->nrpages. Subsequent
   reads of other pages in that PMD range then loaded the stale CoW
   entry (hitting WARN_ON_ONCE in dax_folio_put() before Patch 3, or
   VM_FAULT_SIGBUS with Patch 3), and eviction triggered
   BUG_ON(inode->i_data.nrpages) in clear_inode(). Fix this in
   dax_downgrade_pmd_entry() by splitting the locked PMD entry in place
   with xas_try_split() down to a shift-0 leaf slot under
   dax_read_lock()/dax_alive(), installing a locked order-0 DAX_EMPTY
   entry before clearing sibling slots and waking PMD waiters.

2. Patch 2 ("fs/dax: revert CoW entry on fault failure") fixes a
   pre-existing bug flagged by Sashiko review of v4: dax_fault_iter()
   installs the newly allocated CoW PFN into mapping->i_pages via
   dax_insert_entry() before dax_iomap_copy_around() and
   vmf_insert_page_mkwrite() / vmf_insert_folio_pmd() run. If those
   steps fail (for example -EIO during copy-around or VM_FAULT_OOM in
   get_locked_pte()), XFS cancels and frees the CoW block when
   written == 0 while mapping->i_pages still holds the freed CoW PFN,
   risking folio metadata corruption and causing persistent
   VM_FAULT_SIGBUS on subsequent shared reads once Patch 3 stops read
   faults from overwriting existing entries. Fix this by reverting the
   locked CoW entry to a locked DAX_EMPTY entry of the same order in
   dax_revert_cow_entry() (flushing a replaced dirty entry first so
   unflushed stores on the original block are preserved before dirty
   marks are cleared), and tighten dax_iomap_pmd_fault() to check
   !(ret & VM_FAULT_ERROR) before calling iomap_iter_advance().

3. Patch 3 ("fs/dax: do not replace existing shared DAX entry on read
   faults") is the original v2 fix: restore cow = write && shared in
   dax_insert_entry() so shared read faults do not zap other VMAs or
   overwrite existing entries, with Jan Kara's Reviewed-by retained.

Testing:
- Tested on arm64 and x86_64 QEMU VMs with XFS (-m reflink=1
  -d su=2m,sw=1, mounted -o dax=always), CONFIG_FS_DAX_PMD=y,
  CONFIG_PROVE_LOCKING=y, CONFIG_DEBUG_VM=y,
  CONFIG_DEBUG_ATOMIC_SLEEP=y, CONFIG_XFS_DEBUG=y, CONFIG_FAILSLAB=y,
  and CONFIG_FAIL_PAGE_ALLOC=y.
- Reproduced the v4 failed-CoW stale-entry VM_FAULT_SIGBUS on x86_64 via
  fail_page_alloc (failing pte_alloc_one() inside
  vmf_insert_page_mkwrite() -> get_locked_pte()) and verified v5 passes
  on both arm64 and x86_64 across existing shared PTE and downgraded PMD
  paths, as well as dirty-entry rollback under always_cow=1.
- Verified concurrent CoW pwrite(2) + MAP_SHARED write faults during
  invalidate_inode_pages2_range() produce zero SIGBUS and zero
  insert_page_into_pte_locked() warnings on both arm64 and x86_64.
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
  CONFIG_FS_DAX_PMD=y and CONFIG_FS_DAX_PMD=n (including per-patch
  bisect builds on x86_64).
- Model-checked the XArray split/clear/rollback sequence against
  lib/xarray.c (tools/testing/radix-tree with ASan, UBSan, and
  XA_DEBUG) across orders 1..13 and XA_CHUNK_SHIFT 6/4/3 (~167k
  scenarios, 0 failures, 0 leaked nodes).

Known pre-existing limitations:
- If two reflinked files map the same shared extent at mixed PMD and
  PTE orders (whether a peer still holds a compound PMD folio when the
  downgraded file re-faults neighboring pages as PTEs, or a peer later
  PMD-faults over an extent already mapped as PTEs), dax_associate_entry()
  and dax_folio_init() trigger WARN_ON_ONCE due to pre-existing
  shared-folio order-mismatch handling (reproducible on base-commit
  below as well, as with any mixed PMD/PTE mapping of a shared extent).
- Other pre-existing stale-entry edge cases outside the scope of this
  series are no longer silently masked by shared read faults replacing
  existing entries: an xfs_reflink_end_cow() failure after a successful
  fault where iomap_iter_continue() discards the end error (typically
  during filesystem shutdown), a concurrent CoW write(2) and mmap fault
  sharing a CoW-fork extent where cancellation uses cancel_real=true,
  and dax_insert_pfn_mkwrite() not re-validating an entry against its
  PFN.

Signed-off-by: Ramon Nogueira <ramon@echophase.com>
---
Changes in v5:
- Add Patch 2 ("fs/dax: revert CoW entry on fault failure") to fix the
  failed-CoW-fault stale-entry bug flagged by Sashiko review of v4:
  revert the locked CoW entry to a locked DAX_EMPTY entry of the same
  order on VM_FAULT_ERROR after dax_insert_entry() (flushing a replaced
  dirty entry first), and check !(ret & VM_FAULT_ERROR) before
  iomap_iter_advance() in dax_iomap_pmd_fault().
- Patch 1: no code changes since v4. Evaluated Sashiko's v4 suggestion
  to skip unmap_mapping_pages() in dax_insert_entry() when the existing
  entry is DAX_EMPTY, but kept it unconditional: during CoW write(2),
  invalidate_inode_pages2_range() removes DAX entries before unmapping
  page tables, so a concurrent write fault can observe DAX_EMPTY while
  a read-only PTE to the old shared block is still installed; skipping
  the unmap triggers WARN_ON_ONCE(!is_zero_pfn()) in
  insert_page_into_pte_locked() and fails with VM_FAULT_SIGBUS.
- Patch 3: no functional changes since v2 (stable backport note updated
  to reference both preceding patches; Jan Kara's Reviewed-by retained).
- Link to v4: https://patch.msgid.link/20261212-dax-shared-read-v2-v4-0-3de41170dc3a@echophase.com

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
Ramon Nogueira (3):
      fs/dax: downgrade PMD entry on PTE CoW write fault
      fs/dax: revert CoW entry on fault failure
      fs/dax: do not replace existing shared DAX entry on read faults

 fs/dax.c | 256 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 234 insertions(+), 22 deletions(-)
---
base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48
change-id: 20261211-dax-shared-read-v2-a8da537939de

Best regards,
--  
Ramon Nogueira <ramon@echophase.com>


