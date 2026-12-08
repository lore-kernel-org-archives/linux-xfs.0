Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717206;
	b=POHOagKNaEkiXMmI01rS/xyB5pl67POp9+eVIDqgFwX2ueyEqRQfLtPPfllnKhJHGC8R
	 VJCrB2z7sMcwYGmsfJuD71dewidnUuwgYrOZebM3dQWi0iDi5cNCH2bSEpR9Kd10Ss7Cm
	 dmEwATiA0ZMi8SguiU2kcsTnxkT2rzcs+rNia2LlqG5Uqk5EiuEFaUzbDuaWIUU2LJRA5
	 iQpZeIoOnIE6XSznOwnbMee2w1c/dvzedS2dobYMHJIHekaOXOP/dJUiSKVfeenwlPgmd
	 1JJk2v8TAE61Nw97NsE0gPWvKfE7d1qTwBrXYsjG6nu16rna6qFgqjPrh3VrG0uITcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717206;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=tnbmoZtuLSyPVDqxwL31a16C+q/RGtMjODcpYggFxSw=;
	b=J7S+3AXAqeS5snv8/JyXs1rrLh9ldcqKaC1bB2uKDS04TYLobWZCaHKAJ9TgLXvfnGIA
	 dFEtFNsAJFk4bFhqviUC/QmBrpqpBaa0HmbVYj6CMeDeUtpBytK0YQ8e8i5gCLxzivHOY
	 7f1dAhSwOYz6xqddic8zP55/aSKPwsLlvXfNEGWYFk5ayE56cOLh/TOi7+fsdTvU21MQ/
	 pzqTBk20uCi62u0f5veSdGURqwVX7tIzI8b40S0Zs918k6PoXLF8vlteqh4VPM7UJScoy
	 Iz7hd7Lvw/qTfqtcHWKXkt1Brqlehzo79mM/leEMaygwEwsjro+BeTpLCTVfyJ9/1Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FBF2606A31D;
	Tue,  8 Dec 2026 08:06:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FBF2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id A1D7068CFE; Tue,  8 Dec 2026 09:06:41 +0100 (CET)
Date: Tue, 8 Dec 2026 09:06:41 +0100
From: Christoph Hellwig <hch@lst.de>
To: Christian Brauner <brauner@kernel.org>
Cc: Theodore Ts'o <tytso@mit.edu>, Carlos Maiolino <cem@kernel.org>,
	Fengnan Chang <changfengnan@bytedance.com>,
	linux-ext4@vger.kernel.org, linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: Re: optimize iomap simple dio reads v2
Message-ID: <20261208080641.GA30525@lst.de>
References: <20261204091101.2533591-1-hch@lst.de>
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
In-Reply-To: <20261204091101.2533591-1-hch@lst.de>
User-Agent: Mutt/1.5.17 (2007-11-01)

I want to resend this, but the problem is that the vfs iomap branch
for 7.5 has conflicting changes, but on the other hand anything
non-trivial in iomap including this series needs the changes to
remove iomap_ops that are only in mainline, but not in the branch.

Christian, any chance you could either pull mainline into the iomap 7.5
branch, or rebase the few small patches on it to current mainline?

This would be really helpful.

On Fri, Dec 04, 2026 at 10:10:54AM +0100, Christoph Hellwig wrote:
> Hi all,
> 
> this series remove a bit of dead code and then optimizes the iomap
> simple dio read path.
> 
> Changes since v2:
>  - combine the two previously sent patches into a series
>  - improve the commit log of the second patch
> 
> Diffstat:
>  fs/ext4/ext4.h        |    3 ---
>  fs/ext4/file.c        |   35 ++++++++++++++++++++++++++++++++++-
>  fs/ext4/inode.c       |    3 +--
>  fs/iomap/direct-io.c  |   33 ++++++++++++++-------------------
>  fs/xfs/xfs_file.c     |   49 ++++++++++++++++++++++++++++++++++++++++++++++++-
>  fs/xfs/xfs_iomap.c    |    2 +-
>  fs/xfs/xfs_iomap.h    |    4 ----
>  include/linux/iomap.h |   37 ++++++++++++++++++-------------------
>  8 files changed, 116 insertions(+), 50 deletions(-)
---end quoted text---
