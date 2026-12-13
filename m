Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182689;
	b=DkLMsBERYaVaQ8rBm1QMrh5+DBq+dQcdKT1oyQG6jzkvlJSjlTqWs3gfkvBvPIOZsSC6
	 K0NxUMxwBoRgpOgNzD6z5plvZBYoA+jF/8pFGclfoLxynHIUqCStLAGuWUB1uAOGHyKAH
	 B6RtD9MgFQn5vs2gi3ZxZmQoMVs4XOfKEbzQeZI7QZO80lTjTnuBJQuRODcvCYAzcxKZh
	 KY6cJtpqpQd3JbTRIXeF21h2xXiimMCfeYcObaSfKIuC4vXXPVSKpMEu2o+jTcu/FJtPD
	 EMsF3QyprqD/22DCJIq25dJIZmWlo1ZxDRnMWIAAR1Md0/qaoUaPhR813+XUER22kxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182689;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:Cc:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Ban0nBlxmbfnNTy+shaLH2l5j+Tr293I8ZSGJc9AxUY=;
	b=N2cft5cQKuYK3XdCxs5xZisMdR71MJaCSOMSsuZk5C94P0c+CWLOTencZnpa7InpScnp
	 45UYhu4Tn7KXD6JMf8IfT9gFSGUypg7FEDXql/DjaiiMi/AkWxr7eNveNCAq16j/8h6n/
	 iCfCtL55MyyQLXhW1myK8kw1tTr2DcdZPKVqaq65GAKkd3rBum3abXqFRf0x7VPOohLgc
	 BeAs05xxd1HppPgOfOPtaVGzu7iVJEl2+C7gsMknGKnVG7NI27WmDB9i+Tm1GyRDufYQX
	 sCO6tbr1Vpn9ilqjIVj2u77nN/K6HoaiS6A58GTIW2L1ZArg9BiOM8isatchRIldumw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KMjdZ9Kb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84202606A31D;
	Sun, 13 Dec 2026 17:24:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KMjdZ9Kb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 258491F00936;
	Sun, 13 Dec 2026 17:24:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182689;
	bh=Ban0nBlxmbfnNTy+shaLH2l5j+Tr293I8ZSGJc9AxUY=;
	h=Date:Subject:To:References:Cc:From:In-Reply-To;
	b=KMjdZ9KbeRUAzPi9bPhDKNiVVY5vSBQA1a6NTZcdKVi+j84MkPAk1qhwa9ZmVYo9e
	 v4qp1VvflLsrfPHJDDHOtMoEXYKlVJlsZh6Z16RKlki+406hsgSDpKl+w8zWrcgCFG
	 cx7UR6vFlkkC3NdanO+uDEk6FWjtj35WAN78frhiSBsdsI00mzUS5dqJ2mquAwsroV
	 prcUp/oTF89doJDpK+GRcP592iKGCVR38+PYw69cTMqnnJRgqxR1vKBLvNPVQRhTA9
	 whN65K8JdTgdoUcARRYPEzIVn+K8gbk1S7/SxWeRfytkoOkAQhl653Eu6GnF7V3KBZ
	 d0TGptRWwWD9w==
Message-ID: <109d3e10-0b5a-4c07-b19a-e43c3381b6f3@kernel.org>
Date: Sun, 13 Dec 2026 22:54:44 +0530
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
Subject: Re: [PATCH v2 20/20] fstests: verify f_fsid for cloned filesystems
To: Zorro Lang <zlang@kernel.org>
References: <20261130-f_fsid-v2-0-c11fd1a5eaeb@kernel.org>
 <20261130-f_fsid-v2-20-c11fd1a5eaeb@kernel.org>
 <axbjDFRo6Mfu07xl@zlang-mailbox>
Content-Language: en-US
Cc: linux-f2fs-devel@lists.sourceforge.net, linux-ext4@vger.kernel.org,
 fstests@vger.kernel.org, linux-btrfs@vger.kernel.org,
 linux-xfs@vger.kernel.org
From: Anand Jain <asj@kernel.org>
In-Reply-To: <axbjDFRo6Mfu07xl@zlang-mailbox>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 7/12/26 23:16, Zorro Lang wrote:
> On Mon, Nov 30, 2026 at 07:03:22PM +0800, Anand Jain wrote:
>> Verify that the cloned filesystem provides an f_fsid that is persistent
>> across mount cycles, yet unique from the original filesystem's f_fsid.
>>
>> Signed-off-by: Anand Jain <asj@kernel.org>
>> ---
>>  tests/generic/908     | 88 +++++++++++++++++++++++++++++++++++++++++++++++++++
>>  tests/generic/908.out |  2 ++
>>  2 files changed, 90 insertions(+)
>>
>> diff --git a/tests/generic/908 b/tests/generic/908
>> new file mode 100644
>> index 000000000000..ae30c0c263e4
>> --- /dev/null
>> +++ b/tests/generic/908
>> @@ -0,0 +1,88 @@
>> +#! /bin/bash
>> +# SPDX-License-Identifier: GPL-2.0
>> +# Copyright (c) 2026 Anand Jain <asj@kernel.org>.  All Rights Reserved.
>> +#
>> +# FS QA Test No. 908
>> +# Check that the cloned filesystem provides an f_fsid that is persistent
>> +# across mount cycles if the block device maj:min remains unchanged.
>> +#
>> +# Currently, there are three different approaches for deriving statfs f_fsid:
>> +#   - XFS and F2FS: f_fsid is a hash of the uuid and dev_t.
>> +#   - Ext4: f_fsid is a hash of the uuid only.
>> +#   - Btrfs: f_fsid is a hash of the uuid for the original filesystem,
>> +#            and a hash of the uuid and dev_t for cloned filesystems.
>> +#            Mount order determines which is identified as the original
>> +#            versus the cloned filesystem.
>> +#
>> +# For Btrfs and Ext4, use external tools to update the uuid
>> +# and ensure a unique/consistent f_fsid for cloned filesystems.
>> +
>> +. ./common/preamble
>> +
>> +_begin_fstest auto quick mount tempfsid
>> +
>> +_require_test
>> +_require_loop
>> +
>> +_fixed_by_fs_commit btrfs df84f6c77377 \
>> +        "btrfs: use on-disk uuid for s_uuid in temp_fsid mounts"
>> +_fixed_by_fs_commit btrfs c2a74ed0494c \
>> +        "btrfs: derive f_fsid from on-disk fsuuid and dev_t"
>> +_fixed_by_fs_commit btrfs 72de4807ba84 \
>> +        "btrfs: derive f_fsid with dev_t only when temp_fsid is active"
>> +
>> +_cleanup()
>> +{
>> +	cd /
>> +	rm -r -f $tmp.*
> 
> Do this after _destroy_cloned_loop_devs. And you might want to remove
> TEST_DIR/$seq as well.
> 
>> +	umount $mnt1 $mnt2 2>/dev/null
>     ^^^^^^
> _unmount
> 
>> +	_destroy_cloned_loop_devs "${devs[@]}" 2> /dev/null

 fixed.

>> +}
>> +
>> +rm -rf $TEST_DIR/$seq 2>/dev/null
>> +mkdir -p $TEST_DIR/$seq
>> +# Setup base loop device and its clone
>> +devs=()
>> +_create_cloned_loop_devs devs
>> +mnt1=$TEST_DIR/$seq/mnt1
>> +mnt2=$TEST_DIR/$seq/mnt2
>> +mkdir -p $mnt1
>> +mkdir -p $mnt2
>> +
>> +# Mount both filesystems simultaneously using mandatory clone mount options
>> +_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[0]} $mnt1 || \
>> +						_fail "Failed to mount dev1"
>> +_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[1]} $mnt2 || \
>> +						_fail "Failed to mount dev2"
>> +
>> +# Capture baseline filesystem IDs for comparison
>> +fsid_scratch=$(stat -f -c "%i" $mnt1)
>> +fsid_clone=$(stat -f -c "%i" $mnt2)
> 
> Should we check that fsid_scratch and fsid_clone are not equal here?
> 

fsid_scratch and fsid_clone can be the same for filesystem
like ext4.
I have updated the case below to handle filesystem-specific
differences.

>> +
>> +# Verify that the fsids remain stable after a mount cycle, even when the
>> +# mount order is reversed.
>> +_unmount $mnt1
>> +_unmount $mnt2
>> +_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[1]} $mnt2 || \
>> +						_fail "Failed to mount dev2"
>> +_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[0]} $mnt1 || \
>> +						_fail "Failed to mount dev1"
>> +
>> +# Compare post mount-cycle values against the baseline
>> +fsid_mnt1=$(stat -f -c "%i" $mnt2)
>> +fsid_mnt2=$(stat -f -c "%i" $mnt1)
> 
> Assigning $mnt2 to fsid_mnt1 (and $mnt1 to fsid_mnt2) is quite confusing.
> How about naming them fsid_first and fsid_second (or others you feel better).
> 
> Also, it looks like fsid_mnt2 isn't used anywhere later on. Shouldn't we
> check it?
> 

Since filesystems manage the original and cloned f_fsid differently,
I will encode that in the case statement below.

Thanks, Anand


> Thanks,
> Zorro
> 
>> +
>> +case "$FSTYP" in
>> +btrfs)
>> +	[[ "$fsid_mnt1" != "$fsid_scratch" ]] && \
>> +		_fail "fsid does not match the original filesystem"
>> +	;;
>> +xfs|f2fs|ext4)
>> +	[[ "$fsid_mnt1" != "$fsid_clone" ]] && \
>> +		_fail "Cloned filesystem f_fsid is inconsistent"
>> +	;;
>> +esac
>> +
>> +echo Silence is golden
>> +
>> +_exit 0
>> diff --git a/tests/generic/908.out b/tests/generic/908.out
>> new file mode 100644
>> index 000000000000..e07ef7c28d50
>> --- /dev/null
>> +++ b/tests/generic/908.out
>> @@ -0,0 +1,2 @@
>> +QA output created by 908
>> +Silence is golden
>>
>> -- 
>> 2.43.0

