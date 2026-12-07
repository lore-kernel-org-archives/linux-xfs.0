Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660850;
	b=GalHGDuJioDCux+14ytHjItkbYZGK/opIc6irmjHilx32kfJkIwvSqoKpns/z1KffG99
	 guosMp9Jgfc+ekJHPBbF1+tRyA7l/JcOpHgIM4fNXgImGubecExSCJl45R0/SQ+LbLcUe
	 6LDiJwl993NCUqxtXqWBEmRFyPf3c6qu2hPck60lHIgPNrPKWkPGEwFcx6tOteoaFy2Nx
	 pjijxgyS29nhWc1AA6pGJ0BAjWbkxnkG48/3rxs5kPEk4llzTFeIUPDA7U6nT7guRE5aP
	 JM7qTUybB7u7Dt8eab+Gbq6ZPiyOO+9GaRiBrqgxivklOsc96bTTH5z7LH1+gFmkjNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660850;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=s5MCo71bb4n05WpMbG8o9DsVi2nPwaBSbimSP27FIEk=;
	b=FC3Bfp9DKFzY0gUGaOw4l0vvhf9ZG/I9pts7Y5kgwoUJ+uIA1GfFb5jAEZqTe3f/DSSN
	 VTO3o0OoYOOaiY/v3dWlkiGEOp4GCiJEZTPquqKBNQAjGBQuAmsNtyHnzDLO1Q6Xl98uA
	 MAUFOZNVzk4Wa8keaauJwgSk3OYmWmjIHUfwhrMV1TH3DMyVgR6mcQK4M19zRniVvSJfh
	 ARtu+ECJd9B3g/zHAxh7qUPleDTch3sB/BbguFVTRT/Xt6YcgXCR0KD+WGyfzvzk99b8D
	 dGt/fthUmIxw2YXdU3dgn0ZEMfb/7cw+WQ9/AEgmU4WsjCb3UyTRGIrriMG7mdUURhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tork9ya+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7FAC606A336;
	Mon,  7 Dec 2026 16:27:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tork9ya+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 247A41F00936;
	Mon,  7 Dec 2026 16:27:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796660849;
	bh=s5MCo71bb4n05WpMbG8o9DsVi2nPwaBSbimSP27FIEk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Tork9ya+aXWEM9nlUGlJms2jTX0cz8cd6WVBnB0dd18iaBQunx2ImBEa9NFLtSxp7
	 3qpgMypqjh3ow6sCkI4z9AEoKd6EgkT/g66d69EX4m9PyeYWUI4hXKU8A8AjnVymS2
	 4ShZXX537qlvWtc4g9Mgbn7ebvGI5UQXPbkcaSFgDxTCWJqRJOjXTyvr32zmFlAaYm
	 O1djD7CytMFS7mlskEyuUWUAdJZK+4RZhh+qwfAM0ElocI10RQ/hENmm4YM1vk3qrL
	 KI60In/cT6ijI3dIMB9hkASNBr+9L51stOSa7PYzUlURaH7d9z17pbGj9fKlWlmwhc
	 68ZGXP8zQ6BsA==
Date: Tue, 8 Dec 2026 00:27:17 +0800
From: Zorro Lang <zlang@kernel.org>
To: Anand Jain <asj@kernel.org>
Cc: fstests@vger.kernel.org, linux-btrfs@vger.kernel.org, 
	linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-f2fs-devel@lists.sourceforge.net
Subject: Re: [PATCH v2 12/20] fstests: verify libblkid resolution of
 duplicate UUIDs
Message-ID: <axbeTXL-HzZifSxv@zlang-mailbox>
Mail-Followup-To: Anand Jain <asj@kernel.org>, fstests@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-f2fs-devel@lists.sourceforge.net
References: <20261130-f_fsid-v2-0-c11fd1a5eaeb@kernel.org>
 <20261130-f_fsid-v2-12-c11fd1a5eaeb@kernel.org>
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
In-Reply-To: <20261130-f_fsid-v2-12-c11fd1a5eaeb@kernel.org>

On Mon, Nov 30, 2026 at 07:03:14PM +0800, Anand Jain wrote:
> Verify how findmnt, df (libblkid) resolve device paths when multiple
> block devices share the same FSUUID.
> 
> Signed-off-by: Anand Jain <asj@kernel.org>
> ---

Good to me,
Reviewed-by: Zorro Lang <zlang@kernel.org>

>  tests/generic/903     | 71 +++++++++++++++++++++++++++++++++++++++++++++++++++
>  tests/generic/903.out |  6 +++++
>  2 files changed, 77 insertions(+)
> 
> diff --git a/tests/generic/903 b/tests/generic/903
> new file mode 100644
> index 000000000000..915a0a07f476
> --- /dev/null
> +++ b/tests/generic/903
> @@ -0,0 +1,71 @@
> +#! /bin/bash
> +# SPDX-License-Identifier: GPL-2.0
> +# Copyright (c) 2026 Anand Jain <asj@kernel.org>.  All Rights Reserved.
> +#
> +# FS QA Test No. 903
> +# Check if the mountinfo based findmnt would resolve to the common uuid
> +# as per the blkid (libblkid based).
> +
> +. ./common/preamble
> +. ./common/filter
> +
> +_begin_fstest auto quick mount tempfsid
> +
> +_require_test
> +_require_loop
> +
> +_cleanup()
> +{
> +	cd /
> +	rm -r -f $tmp.*
> +	_unmount $mnt1 $mnt2 2>/dev/null
> +	_destroy_cloned_loop_devs "${devs[@]}" 2> /dev/null
> +}
> +
> +# Normalize pool devices and mount points names
> +filter_pool()
> +{
> +	sed -e "s|${devs[0]}|DEV1|g" -e "s|${mnt1}|MNT1|g" \
> +	    -e "s|${devs[1]}|DEV2|g" -e "s|${mnt2}|MNT2|g" | _filter_spaces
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
> +# Get the uuid from the source device
> +fsuuid=$(blkid -s UUID -o value ${devs[0]})
> +
> +# Mount both identical UUID filesystems simultaneously
> +_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[0]} $mnt1 || \
> +						_fail "Failed to mount dev1"
> +_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[1]} $mnt2 || \
> +						_fail "Failed to mount dev2"
> +
> +findmnt --noheadings -o SOURCE,TARGET,UUID "${devs[0]}" | \
> +				sed -e "s/${fsuuid}/FSUUID/g" | filter_pool
> +findmnt --noheadings -o SOURCE,TARGET,UUID "${devs[1]}" | \
> +				sed -e "s/${fsuuid}/FSUUID/g" | filter_pool
> +
> +# Btrfs assigned a random uuid for the clone fs before the fix.
> +# Cycle mounts and reverse the initialization (source and clone fs) order.
> +echo "**** mount cycle ****"
> +_unmount $mnt1
> +_unmount $mnt2
> +_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[1]} $mnt2 || \
> +						_fail "Failed to mount dev2"
> +_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[0]} $mnt1 || \
> +						_fail "Failed to mount dev1"
> +
> +findmnt --noheadings -o SOURCE,TARGET,UUID "${devs[0]}" | \
> +				sed -e "s/${fsuuid}/FSUUID/g" | filter_pool
> +findmnt --noheadings -o SOURCE,TARGET,UUID "${devs[1]}" | \
> +				sed -e "s/${fsuuid}/FSUUID/g" | filter_pool
> +
> +_exit 0
> diff --git a/tests/generic/903.out b/tests/generic/903.out
> new file mode 100644
> index 000000000000..7683506e1c94
> --- /dev/null
> +++ b/tests/generic/903.out
> @@ -0,0 +1,6 @@
> +QA output created by 903
> +DEV1 MNT1 FSUUID
> +DEV2 MNT2 FSUUID
> +**** mount cycle ****
> +DEV1 MNT1 FSUUID
> +DEV2 MNT2 FSUUID
> 
> -- 
> 2.43.0
