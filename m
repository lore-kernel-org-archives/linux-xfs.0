Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661187;
	b=R0845X+4vh42wKFKnoF4ohYn4+sDq/rgeSINq3MJYQ/mpeU41zRJEalQ/r0jzGuvkM8O
	 WvXvg5DoZC8LExhi553Cw1ZV9uK74tr5NRcin3NH0CTNNXkHAH9MuSw8/cqk8EnaeHnZa
	 ETyAG8t+t3kxiBoHSNyiPdwO2pd/G8NURc30NYMClCxc6PieUm3esZZoEB31cJsGnGER1
	 jA4KzdHHXEuEYJOAF5C7xOtB9xv64eLpxCgBbIPmUl1qGTN6RECNEopRbfZ7Ikx4akWi8
	 LJLTcyTIveyRggMmhr5jkvYeT0i3oaffD4dw6Y8947WVFf+NcZIPZyQji53R45K0dNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661187;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Lq6pzhkj5BYM2hrHagGtYcX55m5vmtx4mareAPQIXtA=;
	b=tMBBTgvPAeoMMMegb0YEzSiyfaG95UhTandn3xchc4Nk36kQNZTZ2SLJwVhKn3RvGndb
	 or0aQau94RY6/f1SMrNUjRtktUHwSkgcp2siYw9/JGUbHVP20qtvEZcT/PxdqNLn39iAL
	 WcNvelJY0WZ2uQepeR2a36BftS1YxQijE5x7p5M/v0sDNdyjipjYq12cyGDW27FCaA6gi
	 fY6l0p+eUYqpAQSbCEktMQ3Ca6qBCujeXsNAE7mMHnpfjCP+sFOccz/NTlv0911HjjfMK
	 fntYt5j/zlNlZYjo9DLyg3TQRHch0067KxtN2dZzQ9/2chjDJ7dC3JdQ83RZuDFJaDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ORvi9iWr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D70F606A32D;
	Mon,  7 Dec 2026 16:33:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ORvi9iWr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 819A11F0093B;
	Mon,  7 Dec 2026 16:33:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796661186;
	bh=Lq6pzhkj5BYM2hrHagGtYcX55m5vmtx4mareAPQIXtA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ORvi9iWrQCNkpjTH8NU7LkLzWlvGBf+i/e1LLsZ5WCB96Oa7LKxGvKfcmlMpHxuSA
	 1vOXhNlXAuS9xZC1PgBB2Cu0MZtG85lbwSZl0z4ue8SFK+dUY8yIlRbPTx3mzanN6r
	 1PFsnE4n189H74lCnHtGJJuptQO/uxks4cLyPfVGtUrg6V4RUXrtWrFlmPLeOLNfCV
	 obx65tkxnJn7x1EnoYEeQnHo3Uy+tIxkt0QuUH5f6wNWb5Lp7P2zMzULc4PPmU6HmJ
	 wlvBz1p2PeB5K3FrtXd3aqGhctvG9yxG++CHrISdd/+bp56ltYmvnw0XBb55lGh64k
	 4bsE5fVivX8Og==
Date: Tue, 8 Dec 2026 00:32:58 +0800
From: Zorro Lang <zlang@kernel.org>
To: Anand Jain <asj@kernel.org>
Cc: fstests@vger.kernel.org, linux-btrfs@vger.kernel.org, 
	linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-f2fs-devel@lists.sourceforge.net
Subject: Re: [PATCH v2 16/20] fstests: test UUID consistency for clones with
 metadata_uuid
Message-ID: <axbfpLDe22_Peg2f@zlang-mailbox>
Mail-Followup-To: Anand Jain <asj@kernel.org>, fstests@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-f2fs-devel@lists.sourceforge.net
References: <20261130-f_fsid-v2-0-c11fd1a5eaeb@kernel.org>
 <20261130-f_fsid-v2-16-c11fd1a5eaeb@kernel.org>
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
In-Reply-To: <20261130-f_fsid-v2-16-c11fd1a5eaeb@kernel.org>

On Mon, Nov 30, 2026 at 07:03:18PM +0800, Anand Jain wrote:
> Btrfs and xfs uses the metadata_uuid superblock feature to change the
> on-disk UUID without rewriting every block header. This patch adds a
> sanity check to ensure UUID consistency when a filesystem with
> metadata_uuid enabled is cloned.
> 
> Signed-off-by: Anand Jain <asj@kernel.org>
> ---

Good to me,

Reviewed-by: Zorro Lang <zlang@kernel.org>

>  tests/generic/906     | 74 +++++++++++++++++++++++++++++++++++++++++++++++++++
>  tests/generic/906.out |  6 +++++
>  2 files changed, 80 insertions(+)
> 
> diff --git a/tests/generic/906 b/tests/generic/906
> new file mode 100644
> index 000000000000..66cdc1f23168
> --- /dev/null
> +++ b/tests/generic/906
> @@ -0,0 +1,74 @@
> +#! /bin/bash
> +# SPDX-License-Identifier: GPL-2.0
> +# Copyright (c) 2026 Anand Jain <asj@kernel.org>.  All Rights Reserved.
> +#
> +# FS QA Test No. 906
> +#
> +# Verify that the cloned filesystem UUID remains consistent, even when the
> +# `metadata_uuid` feature is enabled.
> +#
> +
> +. ./common/preamble
> +. ./common/filter
> +
> +_begin_fstest auto quick mount tempfsid
> +
> +_require_test
> +_require_loop
> +_require_metadata_uuid
> +
> +_cleanup()
> +{
> +	cd /
> +	rm -r -f $tmp.*
> +	_unmount $mnt1 $mnt2 2>/dev/null
> +	_destroy_cloned_loop_devs "${devs[@]}" 2> /dev/null
> +}
> +
> +filter_pool()
> +{
> +	sed -e "s|${devs[0]}|DEV1|g" -e "s|${mnt1}|MNT1|g" \
> +	    -e "s|${devs[1]}|DEV2|g" -e "s|${mnt2}|MNT2|g" | _filter_spaces
> +}
> +
> +rm -rf $TEST_DIR/$seq 2>/dev/null
> +mkdir -p $TEST_DIR/$seq
> +# Create base loop device and its clone, applying the metadata_uuid tuning
> +# callback to the base filesystem before the copy occurs.
> +devs=()
> +_create_cloned_loop_devs devs _change_metadata_uuid
> +mnt1=$TEST_DIR/$seq/mnt1
> +mnt2=$TEST_DIR/$seq/mnt2
> +mkdir -p $mnt1
> +mkdir -p $mnt2
> +
> +# Get the uuid from the source device
> +fsuuid=$(blkid -s UUID -o value ${devs[0]})
> +
> +# Mount both clone and baseline
> +_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[0]} $mnt1 || \
> +						_fail "Failed to mount dev1"
> +_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[1]} $mnt2 || \
> +						_fail "Failed to mount dev2"
> +
> +findmnt -o SOURCE,TARGET,UUID "${devs[0]}" | tail -n +2 | \
> +				sed -e "s/${fsuuid}/FSUUID/g" | filter_pool
> +findmnt -o SOURCE,TARGET,UUID "${devs[1]}" | tail -n +2 | \
> +				sed -e "s/${fsuuid}/FSUUID/g" | filter_pool
> +
> +# Cycle mounts and reverse the initialization order to ensure UUID tracking
> +# doesn't mismatch or flip when metadata_uuid optimization is active.
> +echo "**** mount cycle ****"
> +_unmount $mnt1
> +_unmount $mnt2
> +_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[1]} $mnt2 || \
> +						_fail "Failed to mount dev2"
> +_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[0]} $mnt1 || \
> +						_fail "Failed to mount dev1"
> +
> +findmnt -o SOURCE,TARGET,UUID "${devs[0]}" | tail -n +2 | \
> +				sed -e "s/${fsuuid}/FSUUID/g" | filter_pool
> +findmnt -o SOURCE,TARGET,UUID "${devs[1]}" | tail -n +2 | \
> +				sed -e "s/${fsuuid}/FSUUID/g" | filter_pool
> +
> +_exit 0
> diff --git a/tests/generic/906.out b/tests/generic/906.out
> new file mode 100644
> index 000000000000..b484c86d8e7f
> --- /dev/null
> +++ b/tests/generic/906.out
> @@ -0,0 +1,6 @@
> +QA output created by 906
> +DEV1 MNT1 FSUUID
> +DEV2 MNT2 FSUUID
> +**** mount cycle ****
> +DEV1 MNT1 FSUUID
> +DEV2 MNT2 FSUUID
> 
> -- 
> 2.43.0
