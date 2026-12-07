Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669405;
	b=0UxAOGaXvCVe4GClXbSeArSf1skiyZTjG+O4PSYA/aE8MkId9/uS2CwMSzalzOZZppN4
	 KGVcB5Z+qBr8DCX76jGbfMX2TBQ8wJwCuf4f9KW1aox72mn/Pe7hL5qN3KA+J927wH7tS
	 5+JEC06APIC20piDzzuJOKyz8L0ehIWkAbvA0qLM1qm837B8bTtYYOx0Tn5tvpeTcj3MA
	 /ojrx+4BdLBQs1s5LCyFNcohzu+6dPNL+qE1WtwQ8PHz0tiD3AlCCLYZ7uVP7sSqTtcVY
	 qPj1Ov6m9K9UT/xD5AnMK06Lm3yJmIXMCWvtNLjwKtEnO7+Vxc19Im5IGfpaAE40tLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669405;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=x3z1ac0670VeS+Zn3ZfdMrSdn5Ve1qtIRDIdd24aN8k=;
	b=tB334Tu8cWVOFupkQ87GJKHBJN3dzEJCvzuivPJu1kiDxUcATBptwX5AbbHGfi0bbQrn
	 M1p/GVkHCwYFwf91yOjFJbAqATMZ9E39X3WhuFtABHhA1U39vObXZqaImDPBHnjDd3Hds
	 NQ8VMgB41gMSI4h2mt8P/dUFG4vSneNOVcqDXvqu5ZWWrTeHCDPBa05X6bD179PSvum4D
	 XA5zgzTaX/eDLqDzEOApE26eAe3LnLzdbOq+06yjgdnU7W2yAynYF3WyS7W+OXzPN2Ymr
	 a04tPavybfmuVHxbEbMeaVMYrdiX2/4Iwb6ohNDCnqSTBU/Oe2LlB4CKFsD5loUHwUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JjgQpMis;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D191606A31D;
	Mon,  7 Dec 2026 18:50:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JjgQpMis
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9AAA1F00936;
	Mon,  7 Dec 2026 18:50:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669405;
	bh=x3z1ac0670VeS+Zn3ZfdMrSdn5Ve1qtIRDIdd24aN8k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JjgQpMisY+HN3aesIGfQqGznuEpBbFp6XnOTTnDZJuS2jNGQWqycSRNOTkIhhhh5E
	 98WL6b7eZMzOmBQEyBGoAY7Yu8hiX4kbldVmao/RCCihaq3VTskuvCbBfRcFD80lr5
	 cAMu9rwlxyxHa7TnicuSXk6IMPgcGRyuTkJOJ1b/kgB1iwNc4zHpOXyOOKEBzW5Ess
	 98Hj86TDeYpg43nUbShvIkiVZua4Fxv9LNZUZpECeq/66Rq48Qz7Kgx6q7EeF60QY1
	 afl8b3PT0gjKEapG5XvkrfdR3tpKQHyBQ4pvXHlGfneJWpqLwvlckq+csCqlnMT1ly
	 DDxVj175AQV8w==
Date: Tue, 8 Dec 2026 02:49:55 +0800
From: Zorro Lang <zlang@kernel.org>
To: fstests@vger.kernel.org
Cc: Andrey Albershteyn <aalbersh@redhat.com>, cem@kernel.org, 
	Dave Chinner <david@fromorbit.com>, linux-xfs@vger.kernel.org, linux-btrfs@vger.kernel.org, 
	linux-ext4@vger.kernel.org
Subject: Re: [PATCH 0/6] Add test hook infrastructure
Message-ID: <axb_uMhr3dL8U-IO@zlang-mailbox>
Mail-Followup-To: fstests@vger.kernel.org, 
	Andrey Albershteyn <aalbersh@redhat.com>, cem@kernel.org, Dave Chinner <david@fromorbit.com>, 
	linux-xfs@vger.kernel.org, linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org
References: <20261125212823.3389430-1-zlang@kernel.org>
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
In-Reply-To: <20261125212823.3389430-1-zlang@kernel.org>

Friendly ping here! Any thoughts or review comments?

On Thu, Nov 26, 2026 at 05:28:17AM +0800, Zorro Lang wrote:
> Hi all,
> 
> This series adds test hook support to fstests, allowing users to
> customize a test run (e.g., collecting traces, capturing extra debug
> data, or reporting results to an external framework) without modifying
> fstests itself.  It is inspired by Dave Chinner's earlier hook
> infrastructure RFC [1] and also addresses the use cases from a recent
> fstests mailing list discussion [2], supporting both in-process and
> out-of-process hooks as well as a post-result event.
> 
> Hooks are registered on the command line via --hook-pre-test, --hook-post-test,
> and --hook-post-result:
> 
> 	--hook-<event> path=/path/to/hook[,mode=in|out][,match=<glob>]...
> 
> Options can be repeated and hooks run in the order given.  Optional
> match=<glob> patterns restrict a hook to matching test names; without
> them, the hook runs for every test.
> 
> Two execution modes are supported:
> 
>   - mode=in (default): a bash script defining hook_execute(), sourced
>     in a subshell with full access to the test environment and fstests
>     helpers.
> 
>   - mode=out: a standalone executable written in any language, invoked
>     via env(1) with the test variables in HOOK_ENV_LIST and the hook
>     context.
> 
> All hook output is appended to $seqres.hooks, and hook failures are
> logged there without affecting the test result.
> 
> Series overview:
> 
>   - Patch 1 adds the core hook infrastructure (mode=in) in common/hooks.
>   - Patch 2 adds out-of-process hook support (mode=out).
>   - Patches 3-5 wire up the pre-test, post-test, and post-result events
>     and CLI options in check.
>   - Patch 6 adds README.hooks documenting usage and examples.
> 
> [1] https://lore.kernel.org/all/20210722064725.3077558-1-david@fromorbit.com/
> [2] https://lore.kernel.org/fstests/20261119123910.294544-1-cem@kernel.org/
> 
> Feedback and reviews are welcome.
> 
> Thanks,
> Zorro
> 
> Dave Chinner (1):
>   common: add builtin test hook infrastructure
> 
> Zorro Lang (5):
>   common: add out-of-process hook mode
>   check: introduce pre-test hook and CLI option
>   check: introduce post-test hook and CLI option
>   check: introduce post-result hook and CLI option
>   doc: document the test hooks
> 
>  README.hooks | 156 ++++++++++++++++++++++++++++++++++
>  check        |  30 ++++++-
>  common/hooks | 230 +++++++++++++++++++++++++++++++++++++++++++++++++++
>  3 files changed, 414 insertions(+), 2 deletions(-)
>  create mode 100644 README.hooks
>  create mode 100644 common/hooks
> 
> -- 
> 2.56.0
> 
> 
