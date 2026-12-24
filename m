Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798082334;
	b=Yf8UQVeLpMQCfAB9276ahokImJVmb40vMr9Fm6Dn6LODxA5yRqwMNdfuYbG4sKhFY8Kh
	 CdLUFtwU0hlmjDCZHqAqknwwbVKS+3VtYQqti/5ZMYAKUVvdRahLYOnoMCuAWYbJb+zt4
	 cRvCoMbRMTNLKoA5FQEvUaXJgYc6WxRLyaYsHPNnP4BjcvQUKc6dcS8K4GLkKcYIuEcqs
	 B/mB0uqOeyxlDImbRHf2g6KqKt4uhs54gG3zy5aeNaBRKWwYLMK4tVPc3rt9+/dGbhbf6
	 kr+1Uz/q4BiIce/slOGU4I4XPh3V4wPx0dxKXkA0hEtsSgc53+Pi+yZe5KRFb6SU4FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082334;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=cXiFQoc5ULYDYBtWBo9mqCxrYcFFpjx7T8wGB3dL4JI=;
	b=x5NnSKpnZr08zDyUhKSNomlTZGfbCmxWWYw88skhB/5SqDec8CzG1E6wWOawAMHE5lc5
	 9IVuZkopHLtjR09Im9H2Vdu5YVmhzPUbnnPh3YyjALzWyq+2W8tuv/p8dCLz/CoR07K77
	 pV9Sxy+cZeHOl6Ry5l0BF7h09x3rWBiEbLccMt2pl8Uv8IkRpu8JTZh/fi0aldrbil91A
	 OqAJI6Xs0qvdVNhWI1II2drBY5qUbkyWTfQkqyfR5FbdUUtTFFagkQnkqrhKlfU4O5f3G
	 lhGHWas1oRMDz1dMPAQ/7IHJk8tW2FsmxQHLBYbtJYqkNA56kKUGeCBK3pWwYOkyGYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DCWkHZ9J;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A30DB606A31F;
	Thu, 24 Dec 2026 03:18:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A30DB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DCWkHZ9J
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798082334; x=1829618334;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=uGCi2QqTOGmP1tDLXKQMBtvdSvuHQ/wGEXv7MoGTy10=;
  b=DCWkHZ9JQgOBhS3hni7fQQpxhbCszOZnGAjCChyCI26EeAJ2TJeJvOIc
   Ihlfm0Kiqid9KwPF5syrll9Tk+vha0+UusZVoodFsCDdfeKVmkDpuFi7Q
   IKu38VijrFRALpNBfqOnQpM0/cW7AaasRcizBRSHQHdcLkHuV/IXDNBJf
   on0BF4IasWe23ZSOTFE3D6gD/x1HDSWR/zu8QINtb5wDztFpFfbUYXrjV
   TACc9jRHER5RFyY74+zLzaUjEsZl1WnC3qJvcyaQqIz076D7CqPwBZKkW
   sC1lOEtK64RwtgKzZ4D+8/tMpfEIf1AhQvjaoon3V3HQbWZBNY89pTDQu
   g==;
X-CSE-ConnectionGUID: UyunxbbhSg2CLOIM9tCteQ==
X-CSE-MsgGUID: ua/agxwjQEuXR9g/gtlbJA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="1097916"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="1097916"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 19:18:53 -0800
X-CSE-ConnectionGUID: DbuMLYvxTtiAdOouZPCp2g==
X-CSE-MsgGUID: YfNYdB4FS5GuKVBYW43eRg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="19588211"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 23 Dec 2026 19:18:52 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgZLt-000000001f1-0H4N;
	Thu, 24 Dec 2026 03:18:49 +0000
Date: Thu, 24 Dec 2026 04:18:43 +0100
From: kernel test robot <lkp@intel.com>
To: Ruofan Zhu <zhuzhuzhuzai@gmail.com>, Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] xfs: dispatch zoned write completions from the ioend
Message-ID: <20261224041201.Sgwnh38K-lkp@intel.com>
References: <20261223170207.76274-1-zhuruofan.zrf@alibaba-inc.com>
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
In-Reply-To: <20261223170207.76274-1-zhuruofan.zrf@alibaba-inc.com>

Hi Ruofan,

kernel test robot noticed the following build errors:

[auto build test ERROR on xfs-linux/for-next]
[also build test ERROR on linus/master v7.4 next-20261221]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Ruofan-Zhu/xfs-dispatch-zoned-write-completions-from-the-ioend/20261224-010207
base:   https://git.kernel.org/pub/scm/fs/xfs/xfs-linux.git for-next
patch link:    https://lore.kernel.org/r/20261223170207.76274-1-zhuruofan.zrf%40alibaba-inc.com
patch subject: [PATCH] xfs: dispatch zoned write completions from the ioend
config: mips-maltaup_defconfig (https://download.01.org/0day-ci/archive/20261224/20261224041201.Sgwnh38K-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 68037a5bb333d0ecb0f62b846df2a4e34bf10160)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224041201.Sgwnh38K-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224041201.Sgwnh38K-lkp@intel.com/

All errors (new ones prefixed by >>):

>> ld.lld: error: undefined symbol: xfs_zoned_end_io
   >>> referenced by xfs_ioend.c
   >>>               fs/xfs/xfs_ioend.o:(xfs_end_io) in archive vmlinux.a
--
>> ld.lld: error: undefined symbol: xfs_open_zone_put
   >>> referenced by xfs_ioend.c
   >>>               fs/xfs/xfs_ioend.o:(xfs_end_io) in archive vmlinux.a
   >>> referenced by xfs_ioend.c
   >>>               fs/xfs/xfs_ioend.o:(xfs_end_io) in archive vmlinux.a

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
