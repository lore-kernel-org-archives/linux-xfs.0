Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656290;
	b=kTjw2/uKb6VkjmuRjjLbEpzQG7LiP8ONmC1o2L6qW6lmmouvCxZhhltKxpgWWqiTnLbj
	 2ABBtHhm7cUIGEhLr1bfkrd5no3q5g+KYjlk1Wrd36ujNPk4CZL9Jr2CX/2SL7HBgOj8v
	 8L2UtXpUp1uqC7u7Lciyb4Y8EfuDrEV5VbO97aByw9IMz9DATDBFNhZ9nBJyl2RVzJcH8
	 2sRg+6q649w9O/rRNleknP7UVGsxHfcPnSncgf90Y6BeqrteXoelMKuMT/wSuNrFluXP8
	 J1wd36N348NuHMBic5WCMl6OhXjlxSw+6/yqkt7DkGdsdjWKiYr2xcmrYBKWM9kig+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656290;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=V2MOAwkQbjWXKzsiiqSD6DeQRaZU0D6Ufyx8JmXXoY4=;
	b=RziRzhJU8GuT6GuyEDyzZMrCLjcqvIIpRiPrd5qpyUpdPt9hnbbt4yYXvBkVY3qNFUEf
	 FUDBFm0zKA62GL/NO6Zq6qJ7upwFLgUKTcvwf1Fz4Txa4v2lpQg40H3DWI+XiqDmsJt0b
	 012lqnLa6iZzZ/tFaSbnWbQePEzjvmzg66R8rjHfCtaBXxxfB6lpTjanp5tLKK0gfmVHY
	 /nVwB1i6NCfFlR+G14uOeHZk0ARNeftCHq/WsePiBA99gnEyYCOuQ6vHD850QfU9Tcfp+
	 14YB3VaO554asorlbsoz2mpPxrNKMxtMNPytRX78XqAdM2ycgomnP+twn4jnGTF222Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=exdIg7Fb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F84C606A69A;
	Mon,  7 Dec 2026 15:11:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=exdIg7Fb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0BBA1F00A11;
	Mon,  7 Dec 2026 15:11:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656290;
	bh=V2MOAwkQbjWXKzsiiqSD6DeQRaZU0D6Ufyx8JmXXoY4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=exdIg7FbbXeVtZ99rw0CqGb8K9EGOoCdYK5EEv1z5mfEbTx01PRvkjd3tlF2RGrCH
	 XKHZlBK2GxXOXjl1XtAeJmpYERvFedD996iPJsFOb3yfJNxYSkqYZRulZdj1zz7kCx
	 KRM3PdlmjCTV/kxPGRjnFQ+oY4EoSqqX3T4qweYjHNri8IgUpEElii/0hZ2keUHpYu
	 Oyia0IdqgKp3QqseNRF2BujIvJtOn94Kn0Qc6RDun74Ne0v+Y4F5EQJzF5JFTKKkqy
	 sjnNnSlcGmnZgrQolOMRBUNPy9VOcRSfs6Jz20Ct3cmChz+xntv3bPvItjM19HrqCB
	 ZMbUHbnmlfjow==
Date: Mon, 7 Dec 2026 23:11:16 +0800
From: Zorro Lang <zlang@kernel.org>
To: Anand Jain <asj@kernel.org>
Cc: fstests@vger.kernel.org, linux-btrfs@vger.kernel.org, 
	linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-f2fs-devel@lists.sourceforge.net
Subject: Re: [PATCH v2 02/20] fstests: introduce _create_cloned_loop_devs()
 helper
Message-ID: <axbFsfAAcCQ2Dvk-@zlang-mailbox>
Mail-Followup-To: Anand Jain <asj@kernel.org>, fstests@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-f2fs-devel@lists.sourceforge.net
References: <20261130-f_fsid-v2-0-c11fd1a5eaeb@kernel.org>
 <20261130-f_fsid-v2-2-c11fd1a5eaeb@kernel.org>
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
In-Reply-To: <20261130-f_fsid-v2-2-c11fd1a5eaeb@kernel.org>

On Mon, Nov 30, 2026 at 07:03:04PM +0800, Anand Jain wrote:
> Introduce _create_cloned_loop_devs() and _destroy_cloned_loop_devs to mkfs an
> image file and clone it to another image file, and attach a loop device to
> them. And its destroy part.
> 
> Signed-off-by: Anand Jain <asj@kernel.org>
> ---

This version is good to me,

Reviewed-by: Zorro Lang <zlang@kernel.org>

>  common/rc | 66 +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 66 insertions(+)
> 
> diff --git a/common/rc b/common/rc
> index e6d2acf84dc6..02d9a3562c3d 100644
> --- a/common/rc
> +++ b/common/rc
> @@ -1534,6 +1534,72 @@ _scratch_resvblks()
>  	esac
>  }
>  
> +# Create a small loop image, run an optional tuning function ($2) on it,
> +# clone it, and attach both to loop devices, returned in ($1).
> +# Args:
> +#   $1: Nameref to return the array of allocated loop devices [base, clone].
> +#   $2: Optional callback function to tune the base filesystem before cloning.
> +_create_cloned_loop_devs()
> +{
> +	local -n _ret=$1
> +	local pre_clone_tune_func="$2"
> +	local img_file="$TEST_DIR/${seq}/orig.img"
> +	local img_file_clone="$TEST_DIR/${seq}/clone.img"
> +	local size=$(_small_fs_size_mb 128) # Smallest possible
> +	local temp_dev
> +	local loop_devs=()
> +
> +	# All current callers mount the original and the clone simultaneously.
> +	_require_clone_mount
> +
> +	# Since we copy the block device image, we keep its size small.
> +	_require_fs_space $TEST_DIR $((size * 1024 * 2))
> +
> +	_create_file_sized $((size * 1024 * 1024)) $img_file ||
> +				_fail "Failed: Create $img_file $size"
> +
> +	temp_dev="$(_create_loop_device_like_bdev $img_file ${TEST_DEV})"
> +	_mkfs_dev "${temp_dev}"
> +
> +	# Only execute if the function argument is not empty
> +	if [ -n "$pre_clone_tune_func" ]; then
> +		$pre_clone_tune_func "${temp_dev}"
> +	fi
> +
> +	# We are about to copy the loop device's backing file
> +	# Flush loop device's buffer cache
> +	blockdev --flushbufs "${temp_dev}"
> +	# Sync system's dirty pages including backing file's
> +	sync
> +	_destroy_loop_device "${temp_dev}"
> +
> +	cp $img_file $img_file_clone || _fail "Failed to copy cloned image"
> +
> +	loop_devs=("$(_create_loop_device_like_bdev $img_file ${TEST_DEV})")
> +	loop_devs+=("$(_create_loop_device_like_bdev $img_file_clone ${TEST_DEV})")
> +
> +	# Help debug
> +	losetup --list "${loop_devs[0]}" >> $seqres.full
> +	losetup --list "${loop_devs[1]}" >> $seqres.full
> +
> +	_ret=("${loop_devs[@]}")
> +}
> +
> +# Teardown loop devices and delete their underlying backing image files.
> +# Accepts a list of loop device paths (e.g., /dev/loop0 /dev/loop1).
> +_destroy_cloned_loop_devs()
> +{
> +	for d in "$@"; do
> +		# Retrieve the path of the backing file
> +		local f=$(losetup --noheadings --output BACK-FILE $d)
> +
> +		# Detach the loop device from the backing file
> +		_destroy_loop_device "$d"
> +
> +		# Clean up the backing disk image file
> +		[ -n "$f" ] && rm -f "$f"
> +	done
> +}
>  
>  # Repair scratch filesystem.  Returns 0 if the FS is good to go (either no
>  # errors found or errors were fixed) and nonzero otherwise; also spits out
> 
> -- 
> 2.43.0
