Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796030191;
	b=K9Z/LLwifDY0MDgNCugB7EpJ35iXOZz+RAE5ceKPh7HlfOht1hFwVAXpZPOwJT21qbJH
	 1lUaJJcN7xPHIoaTzs+1GzonzHqmocIMJevrYY1lrTueL7trKAelxGWV1jZeEpEwHEvC2
	 O8FJKT0quWCDsgrIXIesW4ktrOAmrYDwa9cl6k5GqWz0oBt1fjZaodBz36ZwlYmADLyDc
	 Q5RAQeQjPe9610GbQmvL0dY8SSr2SEvsdS0/wvzNU+nL20kESmBlMhtd0raSvNP/514tQ
	 rBRwIdmzDRjjj9Xe1pSxI5zA9PWawiWJFalKchIUF0QFXA9dlHCfiWhO3hpmSFzZIwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030191;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:From:
	 Subject:To:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xiuZuPIqPHZq///g/KTKO8fO01SUjw5OPtfxQX15Yvg=;
	b=Itnxz3xpM/jKP2YPBHr2f9wG9IHlqgzjHvJo8vPDiKEUGRacrHd7wklxS//gapmGe4Qd
	 A7Pg3rm0UvqOoblel1MFIK7MwwmD3NJs0jBRIFFsYZR/JBcXYKPLTEJfSqM03sdYJcDpO
	 MOHDLFgs3Stn599pfZAyjvJTcGHK6ZwbPZ/m08j6ZDuJBYT5vCLWmx3+x7Ovta3jn8c+p
	 6S6z0WlxOlPtS6wmkuk4q+MgwE+ncVODeL70qfC6Smcje8EIpR8ih1OlAb20irQaEBG64
	 eTWkN3qEMMzNINzaLN4TiPAyTwe7vf0Zo1wbV6Xd/dT8iVGg3/0b69A2w0BW9Rka+eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QiGmCwqR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE2E606A32A;
	Mon, 30 Nov 2026 09:16:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QiGmCwqR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D47E1F000C1;
	Mon, 30 Nov 2026 09:16:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796030191;
	bh=xiuZuPIqPHZq///g/KTKO8fO01SUjw5OPtfxQX15Yvg=;
	h=Date:From:Subject:To:References:In-Reply-To;
	b=QiGmCwqR87zuJ/ks4x36aANYjR56mQb5A88MLm++ViQOfXecgmi50VBJvuFfOnP8G
	 karZkLCD8mQP9YWRZFdA/tGHL0E8+pFSxlh6CacDHwurrh7PvY99Aiw98JJDGnjIGK
	 cGe+2gDge0cQxFcvrF91Scs3CfMq+1orowkXg0K1vkEhj4G/pOy36be1pIfVKRGBEa
	 v209TeIR2LWD+uiVTblNDd7SIEHv4CJH0y3N1HZSIcgUeDtqXEXp9zjmFD2958dJLd
	 YdYZsWn7n7XdABe/4mGa6KFxgL6cDECjQnSt+TQ7ug4v/v5Edkii1yF+mcuHXL73zV
	 ZRaAfX6ik5GRA==
Message-ID: <47e0880e-d8b6-4831-af8f-3b3a66eac5a1@kernel.org>
Date: Mon, 30 Nov 2026 17:16:28 +0800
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
Subject: Re: [PATCH 02/21] fstests: introduce _create_cloned_loop_devs()
 helper
To: fstests@vger.kernel.org, linux-btrfs@vger.kernel.org,
 linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net
References: <cover.1791272793.git.asj@kernel.org>
 <d97b87a346488157df940edbf89c62b71bbd0340.1791272793.git.asj@kernel.org>
 <awR26muFLJ2qF5qN@zlang-mailbox>
Content-Language: en-US
In-Reply-To: <awR26muFLJ2qF5qN@zlang-mailbox>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


>> +	temp_dev=("$(_create_loop_device_like_bdev $img_file ${TEST_DEV})")
>              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> You defined this as an array here, but later you treat it as a regular variable.
> If an array isn't needed here, just declare it as a normal variable.

Done, changed temp_dev to a normal variable.



