Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797923157;
	b=DJ75WHQIoAu76Wus4hDlPAI+YABqMLjr9638Spj+n4ZRsb+0rWL6TcXMFHMUcDtyPTeu
	 aJ1SlWhbJehnQILj9UYPB1e02+3gWQ/7Dv400+O/HwRfHw2HMBrqCe2jNXae8YgQYxt0p
	 z9Ws8BEEc5Lt+SLC6HtRpgdmw4lW67exuyq+lsH4M0FT1rQFofAlG+UFF4FzhXBifxfJf
	 gJvT3e0f91Kj7P+AqYexUtBEHkhJVp84RUiiT2Ssa6bGhCzhBoYc16VBC+jNpxQ2XjWkT
	 7lNq+LUoeFl9myoDlTrYTKMy45pyALfaNDnTQEW9jxc4tVkqXgVzW92OC0b99EChibA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923157;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=ZXHGgOEUOEyBoNfXCUhLQPml0CVD+lyoX8Jiypmj/yA=;
	b=inL3d7o6dfVcSnyTN1jV2Dmp08WSt4pH6tU2z67MieLY2+is+0wsuGCavRXoD3R7+sye
	 zdhakxYyfywODypLZNNV7AMJUrXLkEH85ykd1NdzZ7w9/IsZcCYXZ/RIArERfyd5WElsr
	 rBzTFD+JRpuart43cqcRYFSu1gd5/NmKntH++fc/YoCycqCIoW3NJPkCjojM6v0bKOjYc
	 G0HkFpWSBdGI3phf5nWiRsDP9CyflzSdhRKX2Y4b7sfhGvEQXML8Oyb225Eo8HBQZLrGv
	 fF59HodEcsFaixDH0QGxbiLn5AyNIbsmQIVqdt4tbsYGh3y7rZE3St4QCZnqmjFLzHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7618D606A333;
	Tue, 22 Dec 2026 07:05:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7618D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 0B54868D1C; Tue, 22 Dec 2026 08:05:54 +0100 (CET)
Date: Tue, 22 Dec 2026 08:05:53 +0100
From: Christoph Hellwig <hch@lst.de>
To: ernest.borowski.git@proton.me
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>,
	Baolin Liu <liubaolin12138@163.com>,
	Christian Brauner <brauner@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	"Darrick J. Wong" <djwong@kernel.org>, ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhan Xusheng <zhanxusheng1024@gmail.com>, stable@vger.kernel.org,
	Baolin Liu <liubaolin@kylinos.cn>
Subject: Re: [PATCH v13 02/22] iomap: add a helper to mark a range of a
 folio dirty
Message-ID: <20261222070553.GC7845@lst.de>
References: <20261222-b4-ntfs-delalloc-fixes-v13-0-6c1c5ef47a43@proton.me> <20261222-b4-ntfs-delalloc-fixes-v13-2-6c1c5ef47a43@proton.me>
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
In-Reply-To: <20261222-b4-ntfs-delalloc-fixes-v13-2-6c1c5ef47a43@proton.me>
User-Agent: Mutt/1.5.17 (2007-11-01)

Sashiko had a comment about PG_reclaim.  This is not my area, but if
you disagree with it, please get that disagreement confirmed by the
MM reclaim folks.

