Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796588899;
	b=RHuT5Q4c0B4mcXi2ZQvjDPXD+V7pG0WOnB3/SbNIneMB7mHQG/FPp+YKbT+nn5I35wxW
	 9mpnFBbqaPy84Xfh4YnYO0DzHTSYyfwq34ZWevpNytpcL77kiZBlCg68WOBoWzbipaxoo
	 fWMgJKgSkp2q0E427/ka312mJHJZc3R/4IrvTalORWJ3pAry6WlA13K1Z17fpCpjUJadM
	 KtTtkbo2mi6G7tt858zq2ahzUxniNMxw75Ltd6fbUVO8WnLU+WR6vJkWwNziGXlK4MIPg
	 IsAjPsXuLJc96ozVQDqe973NMsE2sIQakW7qNPGmLHXxTxLxVDYs+RoomrJVo6g8zXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796588899;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2ulbyx5BCo7CZpK89q+nUhvLTbpFA9jWGAoIxLt7MUc=;
	b=HYTPshHpeVv8Ywfdr1XsCHq6QzQxoLurHG7yB/4hqywOnDazz7aPdEXcD/rErVTaYShc
	 mAHLXSkYLTgi0Q3ggxUH3j6siliqCP1Q/JCQgaCpBQ+fR8Qe5Dl0PDIZ1SRC/UsOt9aPv
	 2Zxw1bN9cBzj/IUN/TJF1B+GIQsd6YL2oh5lPJyj/lLL8nDxbZXVfHf13O5kpYcOhlSeg
	 YxOuxrs3PIYAGEcNFjuhcXuUrjDeqsQJXG1ObTSC8BD03rHKUP0SEhpyhw2FdWYpHtsx7
	 AfqTtX5GssyY1KVN5utZF6xDdTsRBDEo8bC9DlGHnQZlZykojbFiKPaeyvwDRS6Wp7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N1sBHstn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB102606A31F;
	Sun,  6 Dec 2026 20:28:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N1sBHstn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC2501F0092B;
	Sun,  6 Dec 2026 20:28:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796588899;
	bh=2ulbyx5BCo7CZpK89q+nUhvLTbpFA9jWGAoIxLt7MUc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=N1sBHstnbXFogAE7M+l4KP5aKdYoGSRrAUBO67sj6URomxndurusNkpGkh1pSuu2h
	 xLUzcXmfyRYSS+C4dSaStMchackJ/xzgwmkhEUreFOFjKSt1K/x2r5B3e8/S+Q6GKc
	 uWYNjqE3TFTTH6e5zZ31/OlEPg8xUXHjMa74GBhm6geofJyddLLHyZxW37topK4fAb
	 UyOoWzFikgIWQwjtlI2XQHczHAcAI31sqcZ8BEJrScxR1MbF7FR5bjMa6o6GPFE9Kf
	 xsIFkurfZj4ekKkZcbqkMdsFTbgWBnATFQ3I9s+sicSgETSJeUyBdD5sJMh4af+Wis
	 FgBvjP1XnUkug==
Date: Mon, 7 Dec 2026 07:28:10 +1100
From: Dave Chinner <dgc@kernel.org>
To: Piyus Kedia <piyus@iiitd.ac.in>
Cc: Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org,
	"Darrick J . Wong" <djwong@kernel.org>,
	Aldo Ariel Panzardo <qwe.aldo@gmail.com>,
	linux-kernel@vger.kernel.org, Kapil Vaswani <kapil@presceralabs.ai>
Subject: Re: [BUG] xfs: log recovery copies a logged fork root by its own
 record count, into a fork sized by an unchecked di_forkoff
Message-ID: <axXFWpY0WytxFbkh@dread>
References: <xfs-log-fork-root.20261206@iiitd.ac.in>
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
In-Reply-To: <xfs-log-fork-root.20261206@iiitd.ac.in>

On Sun, Dec 06, 2026 at 02:52:52PM +0530, Piyus Kedia wrote:
> Hi,
> 
> When log recovery replays an inode whose data or attr fork root was
> logged (XFS_ILOG_DBROOT, XFS_ILOG_ABROOT), it converts the logged incore
> root into the inode with xfs_bmbt_to_bmdr(), which copies as many keys
> and pointers as the logged root says it has:

Oh, that bug.

I'm just going to say this once, because it applies to all the
journal corruption reports you've just made: Please retest against
this series:

https://lore.kernel.org/linux-xfs/20261116231707.3625263-1-dgc@kernel.org/

and tell me which of the issues you have reported are not correctly
handled. Please reply in this thread with a brief summary, I don't
need explanations of why something was not fixed.

Secondly: Don't make developers have to read a 300 line essay for a
simple bug report.

This could have been explained sufficiently in just a couple of
short paragraphs, and saved a whole lot of time for anyone needing
to determine if the bug is real or not. e.g. I recognised what bug
your fuzzer tripped over from the first three lines of this
report...

> A patch follows in reply to this mail.

No, do not do this. For a single patch, all the relevant information
should be in the commit message for that fix, and it should not
require a cover letter that largely duplicates the same information.

> This was found by AI-driven fuzzing built on top of syzkaller;

<sigh>

Please read:

https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/Documentation/process/security-bugs.rst

Especially the part about "Responsible use of AI to find bugs".

This is not a security issue, but the guidelines for LLM driven bug
reports (especially their verbosity) are directly relevant here.

-Dave.
-- 
Dave Chinner
dgc@kernel.org
