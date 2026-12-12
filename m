Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797080253;
	b=vGtDOsoaZE+NJzApsh1XX+QcxPykzxKc7OzVJYGA7pL5Aa+Il68aWyNNZpB75MKNn02O
	 XYgO5Yvf0TBtdqnHIjqu38AKOhEUvXsXG2EgerUxaAU+vWTVA4Cz3dO10pqJe/Q7RHReI
	 0AwaGYMLP6kABb6S7VVUcPvo0nXFBXN4RxqlSIAHKCG1gpbE1BCLnAybqNcbJRmcyjSrS
	 QY10qEohmdZePnNMvr07XPgk9Kn/57SKjaeWkj6kqMIgC993akFeN0sCtd8DfksV0nsY5
	 8I4LwcozPjrA9L+kunaXxz769TbKolie21Zrsm7gSeqJiQlcB+eqfdlR6+JJ9GUSACg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080253;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=Qez0ZS+R27y+yhRKzIpji9LDiCux49X75InG6c3ustU=;
	b=sdMKPgs7Vzj4uvBEAXwT5w5qeeXbihuSf4tID+8aZ+VCW0TmJIZoFYNxkGrppQygrM35
	 ht1VAJF/WiKf6IspmeHtLa/CVv7sIQ7QkeS43IpBynczsqVf8dJyzQXyIvOztC9T6PRqF
	 774Rf5vzQ+/Mv9vhg0omO91dzvR2tuVoGD8zmGdnkwr4+Hy7tThNEdrx1skMPnlNsqa6E
	 JV8LOV/MQF10RqqW258PwGU3tVymWPn+Eo19gu0WPcYhd7jmHxSAIvlKvB0ZPsq2UP3dJ
	 KrceFq+KFT+v49Zv1CB5CXbvO6bdAHA1G0lPSwQlYccOPuFxpTt6wZkf7NE8s7uXYvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lnX9PZdx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E568606A31A
	for <linux-xfs@vger.kernel.org>; Sat, 12 Dec 2026 12:57:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lnX9PZdx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A03CC1F01562;
	Sat, 12 Dec 2026 12:57:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797080252;
	bh=Qez0ZS+R27y+yhRKzIpji9LDiCux49X75InG6c3ustU=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=lnX9PZdxuihoWdFcDQ5tS+qHRZIZ1L9931oHr/7pai4rlxZemOJtNarzH40sHRZxZ
	 JSQUk+BH6FphBBDA0OEMRaShnbgChsFAvrI1jQkszFdWfkgbUn78Mr3ubY9EbCWudf
	 kQg7Py40coIM5IAv95UM2Lb5lqgHKOSBAxKUjNjY8jWaNvsDvbRu8Pnejllia+eatb
	 FCNzRx3KW/6qNEHmx6S7lzs0Zmu9uovC7JbHCVdM6YJgFull7CV6LD3NgDy6e1Voy9
	 cEeDvz4V7RnmG718HU5r+SChQrNC48uOJuvvK1VnJH+KiA2x4BpCZVZP4FhMsODw+z
	 dIE1TCvveX8Pw==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 0826E780043;
	Sat, 12 Dec 2026 07:57:32 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Sat, 12 Dec 2026 07:57:32 -0500
X-ME-Sender: <xms:u0QdazoquD96jRdOE6xtwZmMpmSANx3c2x1r9DR9UagdmD_yG0wfIg>
    <xme:u0Qda4fqYKwtgy6aEha7l0h0ReXJLkTleI_WAQEKO2v_331HheeZV4lxpvBAqjBTI
    pMAl0EYL0rLhuU7uRrwincicieRyq82E5bkv1wc1nWScFqzDHIfOvPr>
X-ME-Proxy-Cause: dmFkZTEvdAfvPQB/VKV8fIQoV8GnOFUyGZ4ZdgB/NxQI5PAexH6X8kLwNi9LAHIao0ERbl
    Zu+2t7oKksHRjpKW7BtIj7rVqeygFBejdX1XRraIWofQAZ8pMCyICd6lzbDM2OkN2BhezM
    c1VqXFh99Y/7uLOpTq+cFXC2XsMoHmQd2vxQNYXK2HnUMAubcRYd/nij4sesJahCgt2tXO
    ZQNjU3Pp0IWkKhuCtqmkueKn93XInrOzeY0u7+J4NF7PXY2FV01leQoPrYu63E/aqslVhC
    nMNehxA57ZlJ0k0d7AhdEufHb6lOkiITR940rhH385KIX2taPrBUezE4qZvMJcncQmCABT
    z5RNppSme1asjSazEakOUT/RtAQZX1/qYftlGKIFyrOJ6dtPnDtV26jcRP9kc8H+9llINU
    RQyNnle4XgrYsgkep9qariDkyRN6feyzkDUCqsXHdWVK2lZ+Ofqk6G1HKk5ifMZZRNP/bx
    5YA8zYc/tZcqtwHygyAg5pgFPwJklfc6F/C/6ekctiaWSPIXy8gS5uheKWhZZd7l3LrYnM
    NU3NTatwymdMigcSDvpvTV5S5joPlHWCF0wBH0/hLSGnMnVjKCU8tSeAUrqAYNa0JuG30Z
    m6hienJhKh9iz1hQg0UwsI6jlQgZOVVYPwSLVer3WqIN+dCNatRPdhph780g
X-ME-Proxy: <xmx:u0Qda4gp_IVBzcyQ4dhlB-O-JIvwyGYG5xJu2kQMcSiD9QihRuxeGw>
    <xmx:u0Qda5KwDP69hcrCaVIPM54gsY08gGMenEOe2e3mN_mB0KP4dXDorw>
    <xmx:u0Qda_lnO77OX_lLsW0OjQ0Jju83w2ahkhAzXLzHNpWI8ny8hFybKg>
    <xmx:u0Qda5N5q3hPuD6H6qzDLnjQSZdXkiMsRaSYxZu1kel2rApFwOBI3Q>
    <xmx:vEQdax73sHrdniQ2piN-1vKhHN_R_qB91i_dl4F1IqRdNoWwun7JRY7u>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id A50F7F60088; Sat, 12 Dec 2026 07:57:31 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 07:57:11 -0500
From: "Chris Mason" <mason@kernel.org>
To: "John Hubbard" <jhubbard@nvidia.com>
Cc: "Christoph Hellwig" <hch@lst.de>, "Carlos Maiolino" <cem@kernel.org>,
 linux-xfs@vger.kernel.org, "Darrick J. Wong" <djwong@kernel.org>,
 "Dave Chinner" <david@fromorbit.com>, linux-fsdevel@vger.kernel.org,
 "Jason Gunthorpe" <jgg@ziepe.ca>, "Mike Rapoport" <rppt@kernel.org>,
 "David Hildenbrand" <david@kernel.org>, "Peter Xu" <peterx@redhat.com>,
 linux-mm@kvack.org
Message-Id: <1797043635.1.22966.0@kernel.org>
In-Reply-To: <9603d0b4-ef29-4b14-a2e3-7f25a6a3462c@nvidia.com>
References: <20261210190441.31702-1-mason@kernel.org>
 <20261210190441.31702-2-mason@kernel.org> <20261211065803.GA27134@lst.de>
 <9603d0b4-ef29-4b14-a2e3-7f25a6a3462c@nvidia.com>
Subject: Re: [PATCH 1/2] xfs: don't retry unaligned dio on every -EAGAIN
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, Dec 11, 2026, at 9:17 PM, John Hubbard wrote:
> Thinking about this, I agree: it seems to me that using -EAGAIN, instead
> of letting the -EINTR flow back organically and naturally, was in fact a
> design mistake. Because it introduces an inconsistent, and I think wrong
> return value for killed tasks.
>
> In other words, something like this seems like the right thing to do:

[ ... ]

Thanks John.  The bots tested returning -EINTR there, and it keeps a
killed writer from spinning in XFS.  XFS still needs its own fix, since
a ublk server can return -EAGAIN too.

There's one side effect.  iomap_dio_complete() ignores -EAGAIN, but it
already reports -EINTR to fanotify as a filesystem error.  So a task
that's killed while waiting for the mmap_lock now raises a false error
event.  This fixes it in should_report_dio_fserror():

 	switch (error) {
 	case 0:
 	case -EAGAIN:
+	case -EINTR:
 	case -ENOTBLK:

-chris
