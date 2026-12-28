Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468380;
	b=1UmD2adtWuZ61iGbO+pPEK+XchmiTY+uw0PrATrOkp0VUcfPgIremthczkcqs8O/oK7s
	 AG1wquH9TAeOzkFklwV6yvH8GY2HG1yNdZ/9AXlpxs18EOXRrFd8aX88dxzMZU3VqrAkU
	 Ur+COUSS2h+J4nNLgd7Tbm/NnTWbmzCK3tYnOPagIX7PDixV2y4VZXTf15HFb/6ePF0bf
	 YodO0HaRp/V1G91EH6fcfmahGvwJH4znC5YFkZv2e6LCpf9F6kT5shx9TN5iRy5k6bogh
	 rwgQ0KweUiMmGk4l6H+R9Pmomut73xrK81dKGe/llUi+PEz6shNa2UrO7DVVol3jxbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468380;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=dwy2iZdk7wgacDDYo1NSm5YM6b2CfVNO8Fl652rtPws=;
	b=B1WZ8iAOg08juabT0ilhI7p5zVe0SnFmgJRbbGM455/xd1p2zqhoKIEEqjYlBYYxMmdt
	 5nI5NN0aGi1SbNPWSsPkYCIhrTM+XAlbhjk0ijmkgqvlWvjm1DJG9JHNwVckoQ7lqP/AT
	 5BzT8PdZ2MoQKV0FU12xNNQjVT7Epnn7+nPuqZuaZRZf7iknBf4WX/3XixbF33V6z7F1P
	 uKvD9l2wZt7MB0eRNJIhCJP1KCvEBfDmAagwDtoubSoOMMGErROv5VN7IaNhuczv9FNa/
	 IpR9hXicou7mAATRopAQC+4ExseSnP6D1i2Rzd93xkFwYka4whX4gBgE+hTiSwjw1gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dF7ew02/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADE91606A31F;
	Mon, 28 Dec 2026 14:33:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dF7ew02/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D8F31F000DA;
	Mon, 28 Dec 2026 14:32:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798468380;
	bh=dwy2iZdk7wgacDDYo1NSm5YM6b2CfVNO8Fl652rtPws=;
	h=Date:Subject:To:References:From:In-Reply-To;
	b=dF7ew02/LMQTPwvrsmbI9Ke163mWwjK2d2Yf8F7eRXV4tkOmpQ5I/LS+4NIov+xcP
	 CVDidwMfEpUKtCRSWDhLqoiyNcbWRDIpL7MzJdItqvk0B6n65Kya+v8wCFjLjtYsll
	 qCz0mInnEDB0E+zOuw4EEdp03q2o2kK5b9YJiosYniUN1DVIK5a07n0zxtBE1UI269
	 winbKpKsp1/4AWn/Tn0vZODXccII/911YUKaLjF3zwazlRrN07JSouIPUeS3fAXVwR
	 xyukNnQluc4Su+vZm1gEke40F6lk8f8GLyUITXC15yZXLl+ZAs5lgXirmf1RjUEUSN
	 s8eyXEjS0kE8Q==
Message-ID: <c512dabe-7217-4d1b-b9f1-522a50be1c20@kernel.org>
Date: Mon, 28 Dec 2026 22:32:56 +0800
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
Subject: Re: [PATCH v3 08/20] fstests: verify fanotify isolation on cloned
 filesystems
To: Anand Jain <asj@kernel.org>, fstests@vger.kernel.org,
 linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org,
 linux-xfs@vger.kernel.org, linux-f2fs-devel@lists.sourceforge.net
References: <20261213-f_fsid-v3-0-528f214bf54b@kernel.org>
 <20261213-f_fsid-v3-8-528f214bf54b@kernel.org>
 <ayqXqT7vOmRtL-GW@zlang-mailbox>
Content-Language: en-US
From: Anand Jain <asj@kernel.org>
In-Reply-To: <ayqXqT7vOmRtL-GW@zlang-mailbox>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 23/12/26 00:41, Zorro Lang wrote:
> On Sun, Dec 13, 2026 at 11:20:11PM +0530, Anand Jain wrote:
>> Verify that fanotify events are correctly routed to the appropriate
>> watcher when cloned filesystems are mounted.
>> Helps verify kernel's event notification distinguishes between devices
>> sharing the same FSID/UUID.
>>
>> Signed-off-by: Anand Jain <asj@kernel.org>
>> ---
>>  tests/generic/901     | 143 ++++++++++++++++++++++++++++++++++++++++++++++++++
>>  tests/generic/901.out |   7 +++
>>  2 files changed, 150 insertions(+)
>>
>> diff --git a/tests/generic/901 b/tests/generic/901
>> new file mode 100644
>> index 000000000000..b2ff92bd3248
>> --- /dev/null
>> +++ b/tests/generic/901
>> @@ -0,0 +1,143 @@
>> +#! /bin/bash
>> +# SPDX-License-Identifier: GPL-2.0
>> +# Copyright (c) 2026 Anand Jain <asj@kernel.org>.  All Rights Reserved.
>> +#
>> +# FS QA Test No. 901
>> +# Verify fanotify FID functionality on cloned filesystems by setting up
>> +# watchers and making sure notifications are in the correct logs files.
>> +
>> +. ./common/preamble
>> +
>> +_begin_fstest auto quick mount tempfsid
>> +
>> +_require_test
>> +_require_loop
>> +_require_command "$SEMANAGE_PROG" semanage
> 
> There's an interesting catch here: you need this command to handle SELinux
> in enforcing mode, yet if a system doesn't have the SELinux tools, it probably
> doesn't have SELinux enabled either :-D
> 
>> +_require_command "$FSNOTIFYWAIT_PROG" fsnotifywait
>> +_require_fanotify_fid
>> +_require_unique_f_fsid
>> +
>> +_cleanup()
>> +{
>> +	cd /
>> +	[[ -n $pid1 ]] && { kill -TERM "$pid1" 2> /dev/null; wait $pid1; }
>> +	[[ -n $pid2 ]] && { kill -TERM "$pid2" 2> /dev/null; wait $pid2; }
>> +
>> +	if [ "$semanage_added" = "yes" ]; then
>> +		$SEMANAGE_PROG permissive -d unconfined_t >/dev/null 2>&1 || true
>> +	fi
>> +
>> +	_unmount $mnt1 $mnt2 >/dev/null 2>&1
>> +	_destroy_cloned_loop_devs "${devs[@]}" 2> /dev/null
>> +	rm -r -f $tmp.*
>> +}
>> +
>> +# Run fsnotifywait in unbuffered mode to watch filesystem-wide create events
>> +monitor_fanotify()
>> +{
>> +	local mmnt=$1
>> +	exec stdbuf -oL $FSNOTIFYWAIT_PROG -m -F -S -e create "$mmnt" 2>&1
>> +}
>> +
>> +# Transform f_fsid into the hi.lo format used in fanotify FID logs
>> +fsid_to_fid_parts()
>> +{
>> +	local fsid=$1
>> +	# Pad to 16 hex chars (64-bit), then split into two 32-bit halves
>> +	local padded=$(printf '%016x' "0x${fsid}")
>> +	local hi=$(printf '%x' "0x${padded:0:8}")   # strips leading zeros
>> +	local lo=$(printf '%x' "0x${padded:8:8}")   # strips leading zeros
>> +	echo "${hi}.${lo}"
>> +}
>> +
>> +rm -rf $TEST_DIR/$seq 2>/dev/null
>> +mkdir -p $TEST_DIR/$seq
>> +# Create base loop device and its clone
>> +devs=()
>> +_create_cloned_loop_devs devs
>> +mnt1=$TEST_DIR/$seq/mnt1
>> +mnt2=$TEST_DIR/$seq/mnt2
>> +mkdir -p $mnt1
>> +mkdir -p $mnt2
>> +
>> +# Mount both base and clone filesystems using required clone mount options
>> +_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[0]} $mnt1 || \
>> +						_fail "Failed to mount dev1"
>> +_mount $(_common_dev_mount_options) $(_clone_mount_options) ${devs[1]} $mnt2 || \
>> +						_fail "Failed to mount dev2"
>> +
>> +# Fetch filesystem IDs to verify the kernel can differentiate between them
>> +fsid1=$(stat -f -c "%i" $mnt1)
>> +fsid2=$(stat -f -c "%i" $mnt2)
>> +
>> +log1=$tmp.fanotify1
>> +log2=$tmp.fanotify2
>> +
>> +pid1=""
>> +pid2=""
>> +echo "Setup FID fanotify watchers on both mnt1 and mnt2"
>> +
>> +# Permit unconfined_t domains when SELinux is enforcing to prevent fanotify
>> +# blockages
>> +semanage_added="no"
>> +if [ "$(getenforce 2>/dev/null)" = "Enforcing" ]; then
>> +	if ! $SEMANAGE_PROG permissive -l | grep -q "unconfined_t"; then
>> +		$SEMANAGE_PROG permissive -a unconfined_t >/dev/null 2>&1 && \
>> +							semanage_added="yes"
> 
> In fstests, modifying global SELinux state inside a single test is generally
> discouraged because it can cause side effects, is there a less intrusive
> approach? Also, we can't assume SELinux is present or configured a certain way
> in users' test environments.
> 
> Maybe just _notrun if getenforce gets Enforcing?
>   grep -q "Enforcing" <(getenforce 2>/dev/null) && _notrun "..."
> 


Yeah, calling _notrun() when SELinux is in enforcing mode is better.
I've updated that along with the other suggestions here and in patch 05.

Thanks, Anand


>> +	fi
>> +fi
>> +
>> +# Start asynchronous fanotify monitors
>> +( monitor_fanotify "$mnt1" > "$log1" ) &
>> +pid1=$!
> 
> pid1=$! captures the subshell PID of ( monitor_fanotify ... ) &, so killing
> $pid1 does not guarantee that fsnotifywait won't be left behind.
> 
>> +( monitor_fanotify "$mnt2" > "$log2" ) &
> 
> same
> 
>> +pid2=$!
>> +sleep 2
>> +
>> +if ! kill -0 "$pid1" 2>/dev/null || ! kill -0 "$pid2" 2>/dev/null; then
> 
> Even if kill -0 says $pid1 and $pid2 are alive, that doesn't guarantee
> fsnotifywait has already set up its fanotify watch.
> 
> If you don't want this patch to block the whole patchset, we can group it
> with the previous high-risk one for follow-up review. Once you update
> patch 05/20 and rebase, we can merge this series right away. It's already
> pretty big and has been sitting around long enough. What do you think?
> 
> Thanks,
> Zorro
> 
>> +	cat "$log1"
>> +	cat "$log2"
>> +	_fail "$FSNOTIFYWAIT_PROG setup failed"
>> +fi
>> +
>> +echo "Trigger file creation on mnt1"
>> +touch $mnt1/file_on_mnt1
>> +sync
>> +sleep 1
>> +
>> +echo "Trigger file creation on mnt2"
>> +touch $mnt2/file_on_mnt2
>> +sync
>> +sleep 1
>> +
>> +echo "Verify fsid in the fanotify"
>> +kill $pid1 $pid2
>> +wait $pid1 $pid2 2>/dev/null
>> +pid1=""
>> +pid2=""
>> +
>> +e_fsid1=$(fsid_to_fid_parts "$fsid1")
>> +e_fsid2=$(fsid_to_fid_parts "$fsid2")
>> +
>> +# Dump debug details to the full log
>> +echo $fsid1 $e_fsid1 $fsid2 $e_fsid2 >> $seqres.full
>> +cat $log1 >> $seqres.full
>> +cat $log2 >> $seqres.full
>> +
>> +# Ensure monitor 1 only captured events belonging to mnt 1 and fsid 1
>> +if grep -qF "$e_fsid1" "$log1" && ! grep -qF "$e_fsid2" "$log1"; then
>> +	echo "SUCCESS: mnt1 events found"
>> +else
>> +	[ ! -s "$log1" ] && echo "  - mnt1 received no events."
>> +	grep -qF "$e_fsid2" "$log1" && echo "  - mnt1 received event from mnt2."
>> +fi
>> +
>> +# Ensure monitor 2 only captured events belonging to mnt 2 and fsid 2
>> +if grep -qF "$e_fsid2" "$log2" && ! grep -qF "$e_fsid1" "$log2"; then
>> +	echo "SUCCESS: mnt2 events found"
>> +else
>> +	[ ! -s "$log2" ] && echo "  - mnt2 received no events."
>> +	grep -qF "$e_fsid1" "$log2" && echo "  - mnt2 received event from mnt1."
>> +fi
>> +
>> +_exit 0
>> diff --git a/tests/generic/901.out b/tests/generic/901.out
>> new file mode 100644
>> index 000000000000..414e12d10b27
>> --- /dev/null
>> +++ b/tests/generic/901.out
>> @@ -0,0 +1,7 @@
>> +QA output created by 901
>> +Setup FID fanotify watchers on both mnt1 and mnt2
>> +Trigger file creation on mnt1
>> +Trigger file creation on mnt2
>> +Verify fsid in the fanotify
>> +SUCCESS: mnt1 events found
>> +SUCCESS: mnt2 events found
>>
>> -- 
>> 2.43.0
>>

