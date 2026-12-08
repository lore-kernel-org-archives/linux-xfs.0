Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715918;
	b=0GYw29ZHsvgBFbKc7Nr1oj+iOXBZH8x6BU3PCu2hQQRB73TBz+lLQADBLHdZIqPR/wUv
	 ImXYMTtPHunne8clGdFLvnaWJCqEJJd4ivvg0ys7w6EBHsV4AHm6Wr29GcM0F+uawquuW
	 Wa8Fx0Aw8wf3TSvfiH0gpq0H19z+QZ37+txkFxPkMM+I7qeI5Dvgymrh3XKjDOo133Znw
	 KiFzGHg+Ap6dTRapuu0XaT9mK+qYjNM9MqIQ7QY4FBIsfAKcYF5H7n5ltX+CkXFdm44GV
	 HtvBxySEts8kj0lQgR9C7oZ2h0QbdZH3l79Y7jR5iXArgyJcJK+3gO8AJwR3ynYkjpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715918;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=uoh2LMO02ay3wH5GBbfiTROM38VBmZ2K1Qpsf1/CWfWSctFDbPWrBx76IVkufB63sjEc
	 aZv65AYTzO/mWArSY4STQknYYKAic/Xp8frOBxC10nPDA61cBggkbdVaqMFYCt2C8OJ3p
	 iA3gvQXnwm5j4Z5s+AL1+Akpi8HoGZ0xqlStmWS+KjFhE0hKUfGWI/Lqmkx26lhunaFs2
	 c9s863Wp2X0EvPou6f0rb9DXR3m2uLPMji8xUIMNcMrQtXuDieNQ5xdkthMm/t/bqDecr
	 WuriSav3kmVj8SqvoRFSprRRG9VGahQxt1YNLuYESv0mRpEHFqRE0XnkdtVWLL2BNvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFDA9606A31D;
	Tue,  8 Dec 2026 07:45:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFDA9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 9A1FC68CFE; Tue,  8 Dec 2026 08:45:14 +0100 (CET)
Date: Tue, 8 Dec 2026 08:45:13 +0100
From: Christoph Hellwig <hch@lst.de>
To: Andrey Albershteyn <aalbersh@kernel.org>
Cc: fsdevel <linux-fsdevel@vger.kernel.org>,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	linux-btrfs <linux-btrfs@vger.kernel.org>,
	linux-f2fs <linux-f2fs-devel@lists.sourceforge.net>,
	Eric Biggers <ebiggers@kernel.org>, Christoph Hellwig <hch@lst.de>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>,
	linux-xfs <linux-xfs@vger.kernel.org>,
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com
Subject: Re: [PATCH v21 17/23] xfs: reject reflinks that would modify
 fsverity inodes
Message-ID: <20261208074513.GF29399@lst.de>
References: <20261207171031.147822-1-aalbersh@kernel.org> <20261207171031.147822-18-aalbersh@kernel.org>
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
In-Reply-To: <20261207171031.147822-18-aalbersh@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

