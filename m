Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796030637;
	b=Qdo6UGE071aaYUhiecD8SOEq2D+sq5QHt69Wrs3d63mpqYY6hVKSL7z4B3a01GwoscCM
	 zHRdzzDeb6Pxbrb4P8ETs4pqxqfuwqUVf+qIG0OWgV++aibNtS4Pu54lw8uudCEa9fMiX
	 B7UqH3cRFamibroQkdzMHi+yfJ9v7fWFZc9cdbyFn19GcCAjydjJeCIwJTK9yxtGSsTd7
	 qVJKeqAPIwXWnx52kcBGgrQIKLwSorGD7JU7BYCRWwE4ZEx82XgldFV3pgNCLIg65b0cz
	 VHELYxLNEqzNXZVmCSbS+lEXugl9SS7aL+lgIY7xXp7hXJL7GEa1ATxnr4dK2Ysgb1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030637;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:From:
	 Subject:To:References:Content-Language:Cc:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=iPoMig1rfJZ9wRp7FsVtixGcfN2U0InTiCzkR2kN24A=;
	b=JdL/coP1LcnSZ1WCdojbjW1qyVAoieTMdLHdycsakqQf2ZvM1EmWDiGkMeufAl1ZrCjs
	 qzeHnkg21DzV9WsH4t4xEbmohKwSJi0qUwcOIrax3oopLDGsxrT3jrEW/l+VfmmYF0/Qs
	 SIIeukTijaMR7zfAQqL5bGR7yVSpKMeeTtn1dkC9D0MYyfGIfxnfUDW0GRJXiN+HmNzjm
	 vSDmsSLIIbxmefaQErivZPNK6M5Dev5Wkwm/v710DMZeKYUVX64wj8xG2Lqg+m3PaGNZP
	 ztTiRx1rjYw4AfVYDDRWHOhRR4WlheYa3MT/qlVMAgQG27oNHTIbWNzoYAdjYKcSZWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="R/8QSU7G";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D28F9606A325;
	Mon, 30 Nov 2026 09:23:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R/8QSU7G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0510C1F00898;
	Mon, 30 Nov 2026 09:23:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796030637;
	bh=iPoMig1rfJZ9wRp7FsVtixGcfN2U0InTiCzkR2kN24A=;
	h=Date:From:Subject:To:References:Cc:In-Reply-To;
	b=R/8QSU7GI/GeOa8/d5kgpy+oCDekP+tTz2qSK46ct0AGqBMSqr2Ag4Le33P20uyVk
	 UBcAYh6Yx1iWKyvoFAFZE7cnxJfYcuQ7aaLllhI77wdkhiz+TvkfdfxN3mZtBvcmPH
	 3XPHx64cD73JvckmyvyJamAafy3IsNa/IBSMMqmHkkbKCaDtmb2ZRktboakPglNfZ9
	 Hfgo+Yt8b9sKx6VMKqIvJ+7x5rHeL/kr+Gkj8/b887iKmJsm7Z1+MhpL58xjngohCj
	 WUtzmGBgCpZX2iOWL9VSJe6hH2wHbYm2fqhi7WzYNjLUuH9wMWPNMlFMGao0U5EPvl
	 0omnaRXwehiiQ==
Message-ID: <5219b829-d42e-4c8d-a55e-24e14f0d2e15@kernel.org>
Date: Mon, 30 Nov 2026 17:23:54 +0800
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Anand Jain <asj@kernel.org>
Subject: Re: [PATCH 0/21] fstests: tests for cloned filesystem validation and
 f_fsid
To: Zorro Lang <zlang@kernel.org>
References: <cover.1791272793.git.asj@kernel.org>
 <768152d1-4215-4f27-a3ca-50252c5b5d9a@kernel.org>
 <awSPgGGZv7u6_SGM@zlang-mailbox>
Content-Language: en-US
Cc: linux-f2fs-devel@lists.sourceforge.net, fstests@vger.kernel.org,
 linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org,
 linux-xfs@vger.kernel.org
In-Reply-To: <awSPgGGZv7u6_SGM@zlang-mailbox>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Zorro,

Thanks for taking the time to look through despite the busy queue.
Sounds good to me, those two IMA related patches
(_require_security_ima() and the IMA isolation test)
are self-contained, so dropping them won't affect the rest of the
series. I'll drop them and send them separately later.

Rebased and sent v2 (along with any updates from this round's review).

Rb added.

Thanks, Anand

On 24/11/26 03:18, Zorro Lang wrote:
> On Mon, Nov 23, 2026 at 10:01:03AM +0800, Anand Jain wrote:
>> Zorro,
>>
>>  Could we merge the patches in stages? What's your plan?
> 
> Hi Anand,
> 
> Sorry for the long delay in reviewing v9 since the last round. The review
> queue has been getting quite heavy lately, so large patchsets with a lot
> of changes often end up getting pushed back. I just did a quick, high-level
> review of this series. If you agree to drop the two IMA-related patches from
> the next version (and send them separately later), that should help get the
> rest of this patchset merged much faster :)
> 
> Thanks,
> Zorro
> 
>>
>> Regards, Anand
>>
>>
>> On 6/10/26 16:55, Anand Jain wrote:
>>> This series continues the work from the earlier "test coverage for cloned
>>> filesystem ids" series (last posted as v8 [1]) and has been tested against
>>> the major filesystems: Btrfs, XFS, ext4, and f2fs.
>>>
>>> Although this version incorporates the review feedback received on v8, it
>>> expands substantially with additional infrastructure helpers, an extra test
>>> case to cover the recent regression report, and migration/cleanup of
>>> existing generic/744. Because the patch count grew from 13 to 21 patches,
>>> disrupting the previous patch numbering and scope, I have reset the
>>> versioning and updated the subject line to better reflect the broader
>>> validation coverage.
>>>
>>> The core motivation remains identical: testing that mounting a block-level
>>> cloned filesystem concurrently with the original filesystem behaves
>>> correctly across filesystems and VFS subsystems (fanotify, statfs/f_fsid,
>>> libblkid resolution, IMA measurement, exportfs file handles, and
>>> metadata_uuid handling).
>>>
>>> Summary of major changes since v8:
>>> - Added 1 new regression test case to verify statfs f_fsid derivation against FS UUID.
>>> - Dropped the test case verifying f_fsid persistence across mount cycles on
>>>   cloned filesystems, as this assumption is no longer valid following the Btrfs kernel
>>>   regression fix [2].
>>> - Introduced common helpers:
>>>   . _require_security_ima() and _require_metadata_uuid().
>>>   . _scratch_mkfs_uuid() and helpers for f_fsid verification.
>>> - Migrated generic/744 to utilize the new common clone helpers.
>>> - Worked on the review comments.
>>>
>>> Details of changes:
>>> - _create_cloned_loop_devs():
>>>   . Renamed from _loop_image_create_clone() to _create_cloned_loop_devs().
>>>   . Relocated backing image files from "$TEST_DIR/${seq}.*" to a dedicated
>>>     directory "$TEST_DIR/${seq}/*".
>>>   . Added internal call to _require_clone_mount().
>>>   . Switched from _create_loop_device() to _create_loop_device_like_bdev()
>>>     to guarantee identical logical/physical sector sizes (512 vs 4096)
>>>     between the original and cloned loop devices.
>>>   . Used an intermediate local setup step to ensure consistent Direct I/O
>>>     attributes across both loop devices (preventing the first device from
>>>     enabling DIO while the cloned device fell back to buffered mode).
>>>   . Added device geometry and DIO attribute dump to $seqres.full for debugging.
>>>   . Renamed teardown helper _loop_image_destroy() to _destroy_cloned_loop_devs().
>>> - _clone_mount_options():
>>>   . Renamed from _clone_mount_option() to _clone_mount_options().
>>> - _require_metadata_uuid():
>>>   . Factored out prerequisite checks from _change_metadata_uuid() into a new
>>>     dedicated helper _require_metadata_uuid() and invoked it accordingly.
>>> - _require_clone_mount():
>>>   . Introduced new helper to check kernel support for concurrent clone mounts.
>>>   . Removed obsolete _require_duplicate_fsid() in favor of _require_clone_mount().
>>> - _require_security_ima():
>>>   . Introduced new helper to check securityfs and IMA policy availability.
>>> - _create_loop_device_like_bdev():
>>>   . Removed unused local variable 'dev'.
>>>
>>> - Test Cases common update:
>>>   - Adjusted test groups: replaced 'clone' with 'tempfsid'.
>>>   - Standardized test exits: replaced open-coded "status=0; exit" with "_exit 0".
>>>   - Dropped stale "_require_block_device $TEST_DEV" checks left over from before
>>>     migrating tests to loop devices.
>>>   - Percolated helper renames across all tests:
>>>     . _loop_image_create_clone -> _create_cloned_loop_devs
>>>     . _loop_image_destroy      -> _destroy_cloned_loop_devs
>>>     . _clone_mount_option      -> _clone_mount_options
>>>   - Added cleanup of "$TEST_DIR/$seq" in test exit/cleanup handlers.
>>>
>>> - Test Cases Individual Updates:
>>>   - generic/744:
>>>     . Replaced _require_duplicate_fsid with _require_clone_mount().
>>>     . Migrated to common _create_cloned_loop_devs() and _clone_mount_options().
>>>   - generic/902:
>>>     . New regression test case added to verify statfs f_fsid derivation against filesystem UUID.
>>>   - generic/903:
>>>     . Added --noheadings flag to findmnt queries for cleaner output parsing.
>>>   - generic/904:
>>>     . Dropped 'auto' and 'quick' from test groups due to runtime and policy requirements.
>>>     . Updated referenced kernel commit IDs.
>>>
>>> [1] https://lore.kernel.org/fstests/cover.1784949154.git.asj@kernel.org
>>> [2] 72de4807ba84 ("btrfs: derive f_fsid with dev_t only when temp_fsid is active")
>>>
>>> Anand Jain (21):
>>>   fstests: introduce _require_clone_mount() helper
>>>   fstests: introduce _create_cloned_loop_devs() helper
>>>   fstests: add _clone_mount_options() helper
>>>   fstests: add FSNOTIFYWAIT_PROG
>>>   fstests: add _require_fanotify_function
>>>   fstests: add _require_unique_f_fsid() helper
>>>   fstests: add SEMANAGE_PROG
>>>   fstests: verify fanotify isolation on cloned filesystems
>>>   fstests: introduce helper _scratch_mkfs_uuid()
>>>   fstests: add helpers to verify the expected f_fsid
>>>   fstests: verify statfs f_fsid is derived from the filesystem UUID
>>>   fstests: verify libblkid resolution of duplicate UUIDs
>>>   fstests: introduce _require_security_ima() helper
>>>   fstests: verify IMA isolation on cloned filesystems
>>>   fstests: verify exportfs file handles on cloned filesystems
>>>   fstests: introduce _require_metadata_uuid() helper
>>>   fstests: add _change_metadata_uuid helper
>>>   fstests: test UUID consistency for clones with metadata_uuid
>>>   fstests: generic/744: use new helper _require_clone_mount()
>>>   fstests: generic/744: migrate to _create_cloned_loop_devs()
>>>   fstests: _create_loop_device_like_bdev() remove unused variable
>>>
>>>  common/config         |   2 +
>>>  common/rc             | 262 +++++++++++++++++++++++++++++++++++++++---
>>>  tests/generic/744     |  72 +++++-------
>>>  tests/generic/901     | 142 +++++++++++++++++++++++
>>>  tests/generic/901.out |   7 ++
>>>  tests/generic/902     |  38 ++++++
>>>  tests/generic/902.out |   2 +
>>>  tests/generic/903     |  71 ++++++++++++
>>>  tests/generic/903.out |   6 +
>>>  tests/generic/904     | 113 ++++++++++++++++++
>>>  tests/generic/904.out |  10 ++
>>>  tests/generic/905     |  79 +++++++++++++
>>>  tests/generic/905.out |   2 +
>>>  tests/generic/906     |  74 ++++++++++++
>>>  tests/generic/906.out |   6 +
>>>  15 files changed, 827 insertions(+), 59 deletions(-)
>>>  create mode 100644 tests/generic/901
>>>  create mode 100644 tests/generic/901.out
>>>  create mode 100644 tests/generic/902
>>>  create mode 100644 tests/generic/902.out
>>>  create mode 100644 tests/generic/903
>>>  create mode 100644 tests/generic/903.out
>>>  create mode 100644 tests/generic/904
>>>  create mode 100644 tests/generic/904.out
>>>  create mode 100644 tests/generic/905
>>>  create mode 100644 tests/generic/905.out
>>>  create mode 100644 tests/generic/906
>>>  create mode 100644 tests/generic/906.out
>>>
>>

