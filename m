Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373383;
	b=bhWOwv0eRRTpv2hMqeKBj1B6t6OPUqFAFcKdU9LWRSCQsR7lKxpVVzwQ3wRKvWffahJa
	 ap0gMEc/wT70Zf5Te6IkRDn40/AQt1AaynUIZb1HL3gDipG8obojXM0Ab0/FLw5d4S4qL
	 WG/OtopZkd6ioCVw41XoKNSjte6VR7F7h+cu3Qv3+353GEWU9O8faHW1wxkg4TEBknztS
	 QMD/UsWXVULpotwznm4xCaClH+RmEznh3pNKDM4ntXEx1J47YRCRHEi+aEtr/VwGsIdQP
	 jCmMcQZnGat2I7s51BLVASaMbVaPoSNwg4uDSSqTeXu/5wPLUMp/DtwHG9DCebpxfpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373383;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=gvcoHyUP0Cyl8Mmr27SjPpEKZbxHAaczu40DFOPAiT7XCmx8KAfeCoh4GRZ8KHULLNAo
	 eZ1XuUOAwHX1dG7YT5RlzcOgQPS4wqZ0TqEbj3V/Izzg8Du70dDMUziLMkMopKz2I/t89
	 2XwqKmFfcV1gSH+KtIeYVPVbuZ29iukpg8pQi7XpI8L2mkSsrV7jwOtc54qRsWzBm+xqR
	 Drh8IQidDoISx1I0arGmScS7FQiqm/a1mhjQXCgQgbuj3v5kukPb+OtJLl03JT6iWnfXQ
	 wzdP5KmKwbvkBmjWqDg63uLCDz/NIohZEF/5H1ZoJdJhIJFNf1GnPtfEoxyoJ4V+KFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEBBD60A3816;
	Fri,  4 Dec 2026 08:36:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEBBD60A3816
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 79F1168B05; Fri,  4 Dec 2026 09:36:17 +0100 (CET)
Date: Fri, 4 Dec 2026 09:36:17 +0100
From: Christoph Hellwig <hch@lst.de>
To: Andrey Albershteyn <aalbersh@kernel.org>
Cc: fsdevel <linux-fsdevel@vger.kernel.org>,
	linux-ext4 <linux-ext4@vger.kernel.org>,
	linux-btrfs <linux-btrfs@vger.kernel.org>,
	linux-f2fs <linux-f2fs-devel@lists.sourceforge.net>,
	Eric Biggers <ebiggers@kernel.org>,
	Carlos Maiolino <cem@kernel.org>,
	fsverity <fsverity@lists.linux.dev>,
	linux-xfs <linux-xfs@vger.kernel.org>,
	Christian Brauner <brauner@kernel.org>, david@fromorbit.com
Subject: Re: [PATCH v20 16/23] xfs: don't remove written extents past EOF
 on fsverity inodes
Message-ID: <20261204083617.GF18079@lst.de>
References: <20261202165653.767961-1-aalbersh@kernel.org> <20261202165653.767961-17-aalbersh@kernel.org>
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
In-Reply-To: <20261202165653.767961-17-aalbersh@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>

