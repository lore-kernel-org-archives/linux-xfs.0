Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665612;
	b=UaUKXw5+d15lBsguRsd6ZdRdxBWMoZnl7DcZWb5AYhlA9TU1b49GT+2KG1lNMDKaFYky
	 OK0VkzCYinkr89qr1Foj7cuDW67ffJJ1QHM62S9tYPCTh02++Pp8zmGFK+iGvpYWjq6ql
	 f1MiEZbFpMh3zgXXJFYh21t3ye7bX/T/UwsReTA2Kzz2hmBS/kFjn9SpnaStwA0Erbfqb
	 0S3vDFEi598CB/5DNTKiKdi6DqDuwSpGsr5IUd2uS25u8/YU23VxhjDKP92qYiD0lge3Y
	 WAz5RYhuMdbO65uRN8Q5NaWLS2Sgz/t04U7dPwjMdV6ETvxqRko15ZXmAD09tsdxs/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665612;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=e6BpEZFbG4YHGikiLTRUl6D3VGxFz2I3XShVq/VupxU=;
	b=ktGQ/jN+pCCz//aTXoF3djwXnsWcyGLyz7KoKd3kfQGosbZ3kOQF1ocwZoDYcuO5RJ52
	 8oHK+wEJfp2T/Q2rw1MnGG0MdsvY/LjONlhb/QoFnVcXu/EKIed48QcyceMVmmRn4ueJf
	 5RQyRk9AsF5J2lN3OSnUvX9e5XJsTQTcB5EpshnzAXEF5QByjCt1yrt/haPkVsl1gCd74
	 Jj5/N9xMF46ysqotOdHiCl6fo8Khbeozf958vB4/11M0C6f+3NINsI9taL35365Qfw9H2
	 jjZj7xGUY52ZjHYmjdMTzDWwHDOUcHZutacSM8dDrdRkrmeYeBmAb4kdnT1+6+pu24A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="npB4Cc//";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC461606A31D;
	Mon,  7 Dec 2026 17:46:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=npB4Cc//
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27A461F00936;
	Mon,  7 Dec 2026 17:46:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665612;
	bh=e6BpEZFbG4YHGikiLTRUl6D3VGxFz2I3XShVq/VupxU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=npB4Cc//7eC6LHD9nWhy3mlnKjb5WwiQ0pp1kM6CUHewL7rsuIeaVKfNK765LXolm
	 Y4mXPPBL2KrhtldYiohlgzPXzti32xUrz0PTQM5zvmXtGENaLqZqrZ1eZBcElSTgad
	 u+KSLwAU/QQmlqlKb4EgaMtRt6giV0aO5wYx72BOWEauXqpCk/HsqO6me5BV0iy45r
	 wecDQN2wgytX1XpMSJHYiYeUI2soJzeKDhwgu1OTOZRHo2cGx47KpJ54tV0UbdcQ2E
	 q3hO4JkYoKGFcqwyYjEhP89/Ug4sAIx3dsT+EO3+gPAHlpTtgx+WqOJezN0Ofan4c5
	 XB//9fa+3bPFA==
Date: Tue, 8 Dec 2026 01:46:43 +0800
From: Zorro Lang <zlang@kernel.org>
To: Anand Jain <asj@kernel.org>
Cc: fstests@vger.kernel.org, linux-btrfs@vger.kernel.org, 
	linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-f2fs-devel@lists.sourceforge.net
Subject: Re: [PATCH v2 20/20] fstests: verify f_fsid for cloned filesystems
Message-ID: <axbjDFRo6Mfu07xl@zlang-mailbox>
Mail-Followup-To: Anand Jain <asj@kernel.org>, fstests@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-f2fs-devel@lists.sourceforge.net
References: <20261130-f_fsid-v2-0-c11fd1a5eaeb@kernel.org>
 <20261130-f_fsid-v2-20-c11fd1a5eaeb@kernel.org>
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
In-Reply-To: <20261130-f_fsid-v2-20-c11fd1a5eaeb@kernel.org>

On Mon, Nov 30, 2026 at 07:03:22PM +0800, Anand Jain wrote:
> Verify that the cloned filesystem provides an f_fsid that is persistent
> across mount cycles, yet unique from the original filesystem's f_fsid.
> 
> Signed-off-by: Anand Jain <asj@kernel.org>
> ---
>  tests/generic/908     | 88 +++++++++++++++++++++++++++++++++++++++++++++++++++
>  tests/generic/908.out |  2 ++
>  2 files changed, 90 insertions(+)
> 
> diff --git a/tests/generic/908 b/tests/generic/908
> new file mode 100644
> index 000000000000..ae30c0c263e4
> --- /dev/null
> +++ b/tests/generic/908
> @@ -0,0 +1,88 @@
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
> +	rm -r -f $tmp.*

Do this after _destroy_cloned_loop_devs. And you might want to remove
TEST_DIR/$seq as well.

> +	umount $mnt1 $mnt2 2>/dev/null
    ^^^^^^
_unmount

> +	_destroy_cloned_loop_devs "${devs[@]}" 2> /dev/null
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

Should we check that fsid_scratch and fsid_clone are not equal here?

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
> +fsid_mnt1=$(stat -f -c "%i" $mnt2)
> +fsid_mnt2=$(stat -f -c "%i" $mnt1)

Assigning $mnt2 to fsid_mnt1 (and $mnt1 to fsid_mnt2) is quite confusing.
How about naming them fsid_first and fsid_second (or others you feel better).

Also, it looks like fsid_mnt2 isn't used anywhere later on. Shouldn't we
check it?

Thanks,
Zorro

> +
> +case "$FSTYP" in
> +btrfs)
> +	[[ "$fsid_mnt1" != "$fsid_scratch" ]] && \
> +		_fail "fsid does not match the original filesystem"
> +	;;
> +xfs|f2fs|ext4)
> +	[[ "$fsid_mnt1" != "$fsid_clone" ]] && \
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
