Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950836;
	b=2SaYX0DZ+Wo3XtChjJGQ7xMibitFsiii+WdjgGzbGgRbA/53mLJ8qOfb1+1rux+/rqEw
	 oyVI2Z5PDqPPterEUgVL4MVuhgbiLywgSeQ6htqFHI5oSI7xIsETfTWsEN+ZrsMavdOe9
	 axo7adryFS6CJf2dvTO+2Ht2dh17R0CGlJ0UN1YIgjSdl2Pb6qg95KkOLORp7LTDWqAEW
	 xH7emMWYMromPfeB7izpPt0Tj2JacNz8t8D4XDDOcm1iLHT0ojVxNEtNodrH8VkZByjKY
	 Kjt3SUJBX/hv1D4N891CqCWjlCcjqMLSuJLaTaT7wwYphzKb3bHaA0uU4bYHVsvtbFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950836;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=I2zjOG2Fuf+6ymov05weGR/aDftlPxkw85y9hIMprkw=;
	b=UXw8kY1qGkbna7dLa0PIf1mX2LhYEt17vGpVoqWyeT/Id+oQmvBepXOmX70t5IHzbXdh
	 +X6t5N67GKu240Cwbo5hfFkZz3cToeQQNuaVdeBdkm4nauDhYA4OWDu3V734P2ZFFqH03
	 5BZ8DQQAfDMUhoV5wdyTv2rU1XCP1iStQUhGldPUIl7b4rjjNHARdnyvPHWnohuoyrh42
	 vCsrcIwKINCCfnQnmO7kZQGnvxFgu5vXGzx8HK4NPH4sBgD/qhS3+WvOTC8QIy4WGQ86k
	 DBoT/VRgVF08/01RcoKHxeFu9Ki1LGWrO71OsNkc+xSpp9nZK8OnL7ZRZPSxWq+8aDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OVn3sCQ7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D20E8606A333;
	Tue, 22 Dec 2026 14:47:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OVn3sCQ7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E020B1F000D9;
	Tue, 22 Dec 2026 14:47:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797950836;
	bh=I2zjOG2Fuf+6ymov05weGR/aDftlPxkw85y9hIMprkw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OVn3sCQ7httdFHvCHdM8Xj3HT1HDlYqxOyQldlDvDuAsTkCzKhQtBwfIpLlNJhQ6c
	 qOh3tV0VOJSOPp8vwg9VJfRJPQRaSdroeu5yd4/zuu/GchpKIRSCnIVMrIuqTW4ouf
	 gB7xLb+JURcAWDP3aZyZRdvvnJv3Gj31+omKweumDdHTfIFeo/YVoqMbFljPtIYm2o
	 xiOwAwFZsmfLIXI3dWTbkwyxTwH1mT4AZAETl/bqPErYkvPgSzsU0BCaJSE5NcCghf
	 tbNLXBAxpahKHuaX6KN7npgZtT+pHtl9Wl6MRrtQCD1/1VgJcuJMouvAqqPTmCtYcL
	 CSZsqNKKxmppA==
Date: Tue, 22 Dec 2026 22:47:10 +0800
From: Zorro Lang <zlang@kernel.org>
To: Anand Jain <asj@kernel.org>
Cc: fstests@vger.kernel.org, linux-btrfs@vger.kernel.org, 
	linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-f2fs-devel@lists.sourceforge.net
Subject: Re: [PATCH v3 20/20] fstests: verify f_fsid for cloned filesystems
Message-ID: <ayqNXUEx4LG-vhSs@zlang-mailbox>
Mail-Followup-To: Anand Jain <asj@kernel.org>, fstests@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-f2fs-devel@lists.sourceforge.net
References: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
 <20261213-f_fsid-v3-20-528f214bf54b@kernel.org>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213-f_fsid-v3-20-528f214bf54b@kernel.org>

On Sun, Dec 13, 2026 at 11:20:23PM +0530, Anand Jain wrote:
> Verify that the cloned filesystem provides an f_fsid that is persistent
> across mount cycles, yet unique from the original filesystem's f_fsid.
> 
> Signed-off-by: Anand Jain <asj@kernel.org>
> ---

This version is good to me,
Reviewed-by: Zorro Lang <zlang@kernel.org>

>  tests/generic/908     | 103 ++++++++++++++++++++++++++++++++++++++++++++++++++
>  tests/generic/908.out |   2 +
>  2 files changed, 105 insertions(+)
> 
> diff --git a/tests/generic/908 b/tests/generic/908
> new file mode 100644
> index 000000000000..cbbf11288cdc
> --- /dev/null
> +++ b/tests/generic/908
> @@ -0,0 +1,103 @@
> +#! /bin/bash
> +# SPDX-License-Identifier: GPL-2.0
> +# Copyright (c) 2026 Anand Jain <asj@kernel.org>.  All Rights Reserved.
> +#
> +# FS QA Test No. 908
> +# Check that the cloned filesystem provides an f_fsid that is persistent
> +# across mount cycles if the block device maj:min remains unchanged.
> +#
> +# Currently, there are three different approaches for deriving statfs f_fsid:
> +#   - XFS and F2FS: f_fsid is a hash of the uuid and dev_t.
> +#   - Ext4: f_fsid is a hash of the uuid only.
> +#   - Btrfs: f_fsid is a hash of the uuid for the original filesystem,
> +#            and a hash of the uuid and dev_t for cloned filesystems.
> +#            Mount order determines which is identified as the original
> +#            versus the cloned filesystem.
> +#
> +# For Btrfs and Ext4, use external tools to update the uuid
> +# and ensure a unique/consistent f_fsid for cloned filesystems.
> +
> +. ./common/preamble
> +
> +_begin_fstest auto quick mount tempfsid
> +
> +_require_test
> +_require_loop
> +
> +_fixed_by_fs_commit btrfs df84f6c77377 \
> +        "btrfs: use on-disk uuid for s_uuid in temp_fsid mounts"
> +_fixed_by_fs_commit btrfs c2a74ed0494c \
> +        "btrfs: derive f_fsid from on-disk fsuuid and dev_t"
> +_fixed_by_fs_commit btrfs 72de4807ba84 \
> +        "btrfs: derive f_fsid with dev_t only when temp_fsid is active"
> +
> +_cleanup()
> +{
> +	cd /
> +	_unmount $mnt1 $mnt2 2>/dev/null
> +	_destroy_cloned_loop_devs "${devs[@]}" 2> /dev/null
> +	rm -rf $TEST_DIR/$seq 2>/dev/null
> +	rm -r -f $tmp.*
> +}
> +
> +rm -rf $TEST_DIR/$seq 2>/dev/null
> +mkdir -p $TEST_DIR/$seq
> +# Setup base loop device and its clone
> +devs=()
> +_create_cloned_loop_devs devs
> +mnt1=$TEST_DIR/$seq/mnt1
> +mnt2=$TEST_DIR/$seq/mnt2
> +mkdir -p $mnt1
> +mkdir -p $mnt2
> +
> +# Mount both filesystems simultaneously using mandatory clone mount options
> +_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[0]} $mnt1 || \
> +						_fail "Failed to mount dev1"
> +_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[1]} $mnt2 || \
> +						_fail "Failed to mount dev2"
> +
> +# Capture baseline filesystem IDs for comparison
> +fsid_scratch=$(stat -f -c "%i" $mnt1)
> +fsid_clone=$(stat -f -c "%i" $mnt2)
> +
> +# Verify that the fsids remain stable after a mount cycle, even when the
> +# mount order is reversed.
> +_unmount $mnt1
> +_unmount $mnt2
> +_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[1]} $mnt2 || \
> +						_fail "Failed to mount dev2"
> +_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[0]} $mnt1 || \
> +						_fail "Failed to mount dev1"
> +
> +# Compare post mount-cycle values against the baseline
> +fsid_mnt1=$(stat -f -c "%i" $mnt1)
> +fsid_mnt2=$(stat -f -c "%i" $mnt2)
> +
> +case "$FSTYP" in
> +btrfs)
> +	# First-mounted btrfs device gets a consistent UUID-based f_fsid;
> +	# subsequent mounts get a dev_t-based f_fsid.
> +	[[ "$fsid_mnt2" == "$fsid_scratch" ]] || \
> +		_fail "Original filesystem f_fsid is inconsistent"
> +	;;
> +ext4)
> +	# f_fsid is always derived from the UUID for both the original
> +	# and cloned devices, they all same.
> +	[[ "$fsid_mnt1" == "$fsid_scratch" && \
> +	"$fsid_mnt2" == "$fsid_clone" && \
> +	"$fsid_mnt1" == "$fsid_mnt2" ]] || \
> +		_fail "f_fsid is inconsistent"
> +	;;
> +xfs|f2fs)
> +	# The f_fsid remains the same (UUID and devt based) regardless of the
> +	# mount order.
> +	[[ "$fsid_mnt1" != "$fsid_scratch" ]] && \
> +		_fail "Scratch filesystem f_fsid is inconsistent"
> +	[[ "$fsid_mnt2" != "$fsid_clone" ]] && \
> +		_fail "Cloned filesystem f_fsid is inconsistent"
> +	;;
> +esac
> +
> +echo Silence is golden
> +
> +_exit 0
> diff --git a/tests/generic/908.out b/tests/generic/908.out
> new file mode 100644
> index 000000000000..e07ef7c28d50
> --- /dev/null
> +++ b/tests/generic/908.out
> @@ -0,0 +1,2 @@
> +QA output created by 908
> +Silence is golden
> 
> -- 
> 2.43.0
> 
