Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999999;
	b=vP8AGncjSil8owIxZrquZ5+/aHIrVwvcAphfY80Bl9260OPYPTqvzyt+BTSP6MB3MfF0
	 5nes1eGP6yhDKi2cxmTNOjK4hlO8ccpwSrN3NhRBWfiwqnXKwfCk2QV7HC+KqNoY7PVBe
	 yvc/Un6TpnFMZEDGOp5jaBUCegc+3NEbrQnOSeiVnwjNsWmYHBPgou2JhTOvTkHgh2aaB
	 tLAtS7i4SB1QoRvDHIJW21XQiEhWMfMB/+hEvOxZTXkZo9fOsfBRprroA+xvSm8RCjnul
	 uoMjz7x+ZpuurV4KdPRgWzAFOKwQt/aQFO1CtTmMTzP1rmiWjbtolaNfK1S8SCE/mCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999999;
	h=Received:DKIM-Signature:Date:From:To:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9ca98YI7e6TJonI0+YNQFysUBH7lEX3BaZCW1lpWj8o=;
	b=MJkIszFOu/rXqnfLWfwBFkE0kFm9GwcnHeEpHIFQ8Hvwu2l2R2g5NJkPdWk2yVj3HsA4
	 VbG5yLpCm128wvRoX0RBVcAiEvI2tDob3QE0QlTAuqC9g5YKKm9loozyuxA5ZUC2KIFpX
	 OIpUa6l1kFkcAdoXJh8ZnhYNI0HSzRxicmw63yUBXSRp/J621SMYLzyawJLfLPwgTGi+k
	 Es+h180x7Og0x/KMl0KDpEtc43CVmwYHqyiY9T1dinOLuhBFnFsQZEBVNJFo4BrL27qwD
	 97XdNKRYmCZUSLtNidY7Q0glpwdIcTEi/xSQMG4D9Q5FpM5Vffrfo0mDzDxyBIFCw8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B3Bj9zUj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EEF2606A31A;
	Fri, 11 Dec 2026 14:39:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B3Bj9zUj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14BA21F01562;
	Fri, 11 Dec 2026 14:39:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796999998;
	bh=9ca98YI7e6TJonI0+YNQFysUBH7lEX3BaZCW1lpWj8o=;
	h=Date:From:To:Subject:References:In-Reply-To;
	b=B3Bj9zUjUVokdWnKpOfQH/9ZX8cGJl946IpUYoYNQhUZ+il96aMDE3nHoCLXmScHL
	 ar3WkfrTCU+v/WakWMTnzRxmY63Fpc/cUyfM4xP3SN7cx+OfObSdcwtAwt5sUZ7zmi
	 jnBk3lJ0H6+EMSdABYUoEi57qoDYNz1hKK+UIRNow0ZbFEj7sMRqtnKjOsrjEFcSFZ
	 Y2su9kCB8Qfd4G2T6/vu2C48mouW0WEhXmSk7wVYa+Z5nfvFxfVY0L6QEy/SNlFbaG
	 8vu/uwuRcw/KIjMN9Spk7uiYB4eo/cEge3cBWGafZdS3EgRpUNcYuoiDVgoAMts9XI
	 HnPWexsArblew==
Date: Fri, 11 Dec 2026 15:39:53 +0100
From: Carlos Maiolino <cem@kernel.org>
To: fstests@vger.kernel.org, Andrey Albershteyn <aalbersh@redhat.com>,
	Dave Chinner <david@fromorbit.com>, linux-xfs@vger.kernel.org,
	linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org
Subject: Re: [PATCH 0/6] Add test hook infrastructure
Message-ID: <axwLOTj_GTNuQ9p9@cronus.toxiclabs.cc>
References: <20261125212823.3389430-1-zlang@kernel.org>
 <axb_uMhr3dL8U-IO@zlang-mailbox>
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
In-Reply-To: <axb_uMhr3dL8U-IO@zlang-mailbox>

On Tue, Dec 08, 2026 at 02:49:55AM +0800, Zorro Lang wrote:
> Friendly ping here! Any thoughts or review comments?

Sorry, I'm overloaded with other stuff I couldn't come to this yet (same
reason why I didn't follow up on your replies to my tmt patch.

> 
> On Thu, Nov 26, 2026 at 05:28:17AM +0800, Zorro Lang wrote:
> > Hi all,
> > 
> > This series adds test hook support to fstests, allowing users to
> > customize a test run (e.g., collecting traces, capturing extra debug
> > data, or reporting results to an external framework) without modifying
> > fstests itself.  It is inspired by Dave Chinner's earlier hook
> > infrastructure RFC [1] and also addresses the use cases from a recent
> > fstests mailing list discussion [2], supporting both in-process and
> > out-of-process hooks as well as a post-result event.
> > 
> > Hooks are registered on the command line via --hook-pre-test, --hook-post-test,
> > and --hook-post-result:
> > 
> > 	--hook-<event> path=/path/to/hook[,mode=in|out][,match=<glob>]...
> > 
> > Options can be repeated and hooks run in the order given.  Optional
> > match=<glob> patterns restrict a hook to matching test names; without
> > them, the hook runs for every test.
> > 
> > Two execution modes are supported:
> > 
> >   - mode=in (default): a bash script defining hook_execute(), sourced
> >     in a subshell with full access to the test environment and fstests
> >     helpers.
> > 
> >   - mode=out: a standalone executable written in any language, invoked
> >     via env(1) with the test variables in HOOK_ENV_LIST and the hook
> >     context.
> > 
> > All hook output is appended to $seqres.hooks, and hook failures are
> > logged there without affecting the test result.
> > 
> > Series overview:
> > 
> >   - Patch 1 adds the core hook infrastructure (mode=in) in common/hooks.
> >   - Patch 2 adds out-of-process hook support (mode=out).
> >   - Patches 3-5 wire up the pre-test, post-test, and post-result events
> >     and CLI options in check.
> >   - Patch 6 adds README.hooks documenting usage and examples.
> > 
> > [1] https://lore.kernel.org/all/20210722064725.3077558-1-david@fromorbit.com/
> > [2] https://lore.kernel.org/fstests/20261119123910.294544-1-cem@kernel.org/
> > 
> > Feedback and reviews are welcome.
> > 
> > Thanks,
> > Zorro
> > 
> > Dave Chinner (1):
> >   common: add builtin test hook infrastructure
> > 
> > Zorro Lang (5):
> >   common: add out-of-process hook mode
> >   check: introduce pre-test hook and CLI option
> >   check: introduce post-test hook and CLI option
> >   check: introduce post-result hook and CLI option
> >   doc: document the test hooks
> > 
> >  README.hooks | 156 ++++++++++++++++++++++++++++++++++
> >  check        |  30 ++++++-
> >  common/hooks | 230 +++++++++++++++++++++++++++++++++++++++++++++++++++
> >  3 files changed, 414 insertions(+), 2 deletions(-)
> >  create mode 100644 README.hooks
> >  create mode 100644 common/hooks
> > 
> > -- 
> > 2.56.0
> > 
> > 
