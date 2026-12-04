Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796376920;
	b=4M5AR912vkD1dRFcOJkZtIK8GYXO5rwb2Rpo74i6IQCUEVBOdzayjxVygTK0UcquW+W9
	 lpGCtVQhTbmiQVcd2oVIlCIq2yreK96vubYazxzQgBHND3R5YoOB4ZfwsBMT7XxlbSOUU
	 PikD5i/gXmqb1varcl1ayzFyUU3FLA4GNdgkwHXHr7OQTCOmT+HHl8ShJzDcHX773ZDxu
	 CU4dRP4mrZpKoBB2c5jODRDss2tKL69vdGbxQ3Tn+ahhGhEjgzSp61uqpt726rPIbBPaa
	 9Uxn/8vGeZkqlNJ3mSVUq5dZI06DUpgDf2KrqsRA8iltV5atUwdBa2LG2iHe3aASEWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796376920;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=6V5f5pIvZgX1vSFRpK+an0gsGa7kExu3cHyXhOtrpR4=;
	b=vWwC4RDXyEBO1X4c5VL4Qgavvd02kf+hMX57i2sPipySnvs2k7w6hYiPEgwqwQa8sxNX
	 3p2FeY1SHtFqPTeowDdRqF6l1YQrcJGz7Y+0XdP/DMJ8O09M7c5srzxuUXre2RZIpyAFn
	 76T1LLTG5Bgzq9PRV0SCy+vIn9fecbRUHd+GXQm7sBmnOSgYNDlLbgMBuq5evszMeFh3X
	 wWF7PT6Il8b6w0iGzAvnRAz8Th81PVeyGZrIzoAxr7OwPVBUuuXmrsoXQx5H9tgReKk/g
	 S7P6ws4Oy22xRu2VRZcf2chGM3Xs/nVPbMqCn0mOmNtoneCc8MGCNiMMi/RiRHc9vOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 239DB606A32C;
	Fri,  4 Dec 2026 09:35:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 239DB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 12D6D68B05; Fri,  4 Dec 2026 10:35:15 +0100 (CET)
Date: Fri, 4 Dec 2026 10:35:14 +0100
From: Christoph Hellwig <hch@lst.de>
To: ernest.borowski.git@proton.me
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>,
	Baolin Liu <liubaolin12138@163.com>,
	Christian Brauner <brauner@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	"Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhan Xusheng <zhanxusheng1024@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH v3 00/11] ntfs: delayed allocation accounting and stale
 data fixes, part 1
Message-ID: <20261204093514.GA22717@lst.de>
References: <20261130-b4-ntfs-delalloc-fixes-v3-0-874d34a6f1fe@proton.me>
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
In-Reply-To: <20261130-b4-ntfs-delalloc-fixes-v3-0-874d34a6f1fe@proton.me>
User-Agent: Mutt/1.5.17 (2007-11-01)

Can you please point tot a git tree for review?  I can't get this
applied against either master or linux-next.

