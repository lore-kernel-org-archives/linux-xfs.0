Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033774;
	b=2LLa1vEZYOXj+ASyJWLPFOUoBoDGVUso9WvRBidKhEQ9ALODXuJmB6jSyFHD7ki0l5qY
	 f6pz4/SoTIYMC2nNOEpcgW+zu3ZtxrmjenJkxeAoTNula+PSwpB5rFlcR+oDMb+WfCJjZ
	 tD/ht6JM0fD/04/zfMHYy2qGvIbg11NhkiDSw/61XaZ3ltEpyxoGvdFvlnYtm0EwUW4to
	 3wIe5Z4DFD+QvlLd3WPoxbyeezADk4hI+53BNNGvT3UIEg6D3cXJK4yCtkOhNKU0hTBhz
	 DAo+yI9v7L1xZg8DJn5nD7S6Sn680EEOs1hB6xNqnplYYQHL2GdfrdjUdaFqSL7i3FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033774;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ikDzW8vQ3IVl/cJBwNLNjqgmvtEYC3zgSHsQc9HJd50=;
	b=nFqPNK4+SRn7a7KNw/wrTQDwMi1x5mdF7VEmZc2Usgfz3Rq940YcqaGibbW/06sJmFCp
	 5x7EXvxihwEQO16aJ0/fsNlSLNz4Fp/7PTzRak0/HWc+zol225fUYgKi7ZTj0qlxP4WEk
	 RLWsfQRAexxPyzvCg0piB8hjyYH2t67lnB1ckruVZv79zT1ACPz45JXLeuPlfZIFbzu9d
	 JMHnnwsqI6GVPppWbfHXGwmStemq9d2XaCovNdYOAHvycTea0TZMJCKTlEBBlvQG9IzVV
	 T4lML84Iq3B/23jjbwZua+vkP+2zkc5DcqCkJpCGrjygwq5gjLkN7bmf4KrXgKmpPkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=DmWiAIIA;
	arc=none smtp.remote-ip=203.205.221.153
Received: from out203-205-221-153.mail.qq.com (out203-205-221-153.mail.qq.com [203.205.221.153])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B27A9606A31A;
	Wed, 23 Dec 2026 13:49:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B27A9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=DmWiAIIA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798033769; bh=ikDzW8vQ3IVl/cJBwNLNjqgmvtEYC3zgSHsQc9HJd50=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DmWiAIIAiyPc7XK3pNbdLFDh5ir5Hm6SctITrsurMhw/YyjdOzXgcsShNWNsfdRn4
	 QtdJrSAhauFk/ZkSUwobcD+vheV+vsQOQsfvgEBtM9/EYNMPa8FXoRtHgHpZegnPhg
	 EqcKx5NTnsCAdjEAfwuYz6nG+Ful89DTBOf+PRfs=
Received: from localhost.localdomain ([14.22.11.180])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id C5A98EB2; Wed, 23 Dec 2026 21:49:26 +0800
X-QQ-mid: xmsmtpt1798033766th1js5won
Message-ID: <tencent_26F32D8709731D16DB61D2E765339BA2AF08@qq.com>
X-QQ-XMAILINFO: MVuDTlnnQDnqJq0jvX7dQni0JxoKQE1d047/1UF9URejLX9iX0IhiLuv6D1A+J
	 d5ibA+mxkKIJlnZDq7oXF13u0WoTg6xppuCQWgJ/Jk7ZjzCXLVPTdDB/XqKromVitwmnT2ymfb47
	 5zD5El5f8cQRPddh2kEAAm9ilHVy7M4/qB/GXk+NAtKEWiEKn1FyttaL/l3FCgr0Z054u9Sia32R
	 l6cZsfhpcrH6/zNC1JDp75J0QtoNsSZpYbbp37MA+5Inhh+VptcP7XKmakodvHCnQGZFba7pLpXX
	 oCzK5OQ/oDPj6Yn5EV3bVW+GcNR4wDSlPL10OWl+I6eT1kcKS/ZhV4jKMzNdt22LF5klOOqc6J2w
	 993R3kB1Jo+vmL2iX14er0fqmKO+2kpgZos/YNo+Bu+BHeiez3Ee9Zy+Lu3HrI1QcIhn7vn21fBq
	 rQMYDDAZtvsVMn1oi7PDEkmgedOihhmmhUjTqUO/YVwPZWfSVAbNgJlAF0XuN+Dv3wuKPTu+2/tb
	 qIsuT9uJWQfeQGPdJHkhKeOgyoahBvz3M4aV3rHCIRU1KSPPUcoOSTl9t8SCrjRbidZ4Ki8kBKUg
	 yIRIwLlh/eSC5BU4jRk0QW4gD3iqJAsjWsxgxx4ypyxn7AJ46ac+0/JJt2+7Jmn26LZjy/9grprs
	 el4JEK+wK4Olt2ornvfl5te6KXPURxzy9U/NwcaIomWmTBNRNg1I9MUjtALjB8i0XuNbjKu1g21G
	 ZIWVxMhrLaLvZv7u7sN8Pr98/oYw8eNDZrQfXH3q74xlTANt+WelaYb2hFOoQ23Z0OeVMBLA/ofA
	 wza+zcsBb78poRuxi+4EKLwd1jK7fLgBSBErgYKQ0BQJYyWRx1eZIbzz3ZNebW5DajRMkHtG20yZ
	 uQdeGkCDptW/xqbDdPoSme7KVZQTHggnJFF3LkmHUpNyTstgxxGUzgwSo2H86VgMMX78URfCEIyS
	 eo442V5ZwNrR6Pcq0zda4b9YtlfE2M23Clpo835TQn3M1hIQ1SPMYTYos4yPugb5ephx5mUChtRc
	 7aE21h0Ff7/8qgEe5fLf8tHwWm94UCGVVu+oLKgg==
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: MingTao Huang <1037827920@qq.com>
To: Brian Foster <bfoster@redhat.com>
Cc: Dave Chinner <dgc@kernel.org>,
	Carlos Maiolino <cem@kernel.org>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Chandan Babu R <chandanbabu@kernel.org>,
	MingTao Huang <mintaohuang@tencent.com>,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	MingTao Huang <1037827920@qq.com>
Subject: Re: [PATCH] xfs: fix skipped flushing items not counted in xfsaild_push()
Date: Wed, 23 Dec 2026 21:49:17 +0800
X-OQ-MSGID: <20261223134917.1789477-1-1037827920@qq.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <ayRA_5e25ACaQtp9@bfoster>
References: <ayRA_5e25ACaQtp9@bfoster>
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, Dec 17, 2026 at 03:07:27PM -0500, Brian Foster wrote:
> What's interesting is that I threw the patch I had posted on top of the
> kernel I was testing to see if it made any difference, and then I was
> able to reproduce the lockup warning. I saw runtimes between 17s-27s
> depending on preempt=voluntary vs. preempt=none, but both actually
> reproduce the warning.

Hi Brian,

Thanks for trying the reproducer. We backported f3f7ae68a4ea ("xfs: skip
flushing log items during push") to avoid calling iop_push() for items
that are already flushing. Your reference patch preserves that shortcut
by returning XFS_ITEM_FLUSHING from xfsaild_push_item() and restores
accounting for those items. The patch also removes the count > 1000
cutoff at an LSN boundary, which can let a single push scan more of the
AIL before submitting buffers. Both changes could contribute to the
longer runs under lockbus. 

Our stacks differ from run to run (part_in_flight, list_sort,
xfs_iflush_fork, crc_pcl, ...) because the split lock slows down the
whole xfsaild_push(). The watchdog just samples wherever it happens to
be, more likely in a hot function.

Could you confirm whether the xfsaild and lockbus vCPU threads ran on
sibling logical CPUs of the same physical core during the long runs?

Thanks,
MingTao

