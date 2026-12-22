Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956741;
	b=zaERwIAj4dFLT16wcQZM6iq/Ym9IXOhEEzF0wy52WOzyB7asffPfdlTfjdt8l0KyimZP
	 NieA0uW3uiAXqau1+04svO0grVmLgggo7YMNw5jEewgaNKmQszzfqyyFjZ8hqkpyC2DKG
	 GsYfqUMNLPHKsT7rcBdsxKAp5QBUI4YGcUgZreVvATlhisMziC7Z9Zf+6G8PEB5W9n2TG
	 4XOVgTDyQInRkJsu/ds/MOPKpYmHNY6/hoCXFggpraW28qwt9gR60sACGTCoQOtGHqxZl
	 DbRglIhryj46esR3Uzw5h/pNLFgDM9WMj9vCLBeI8WP7KIWq+bBfOm6g9p4BYWCHBoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956741;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=MSESTI6IOdPzKoNyc2vFCwVDdKwChJkb5KXun923PSg=;
	b=kkwy7o0e7swM31GbcUp+1sMCLvXgD+I7K0/3PrM3e+JiO2eMeZod0LuhUDhldszDgzT9
	 HxjwY+SH033tIWlXWyVtpFO0l/MW2QbxcqGGduXnobDk7TJPh498JXKknFb2BQTZaNTAO
	 esXiaL/G9waWrWZT0mvQqyKdq5h/6yNR1pGZ68t5Pu8BdLz3CCdiVIcebWmodaJ4tGI4p
	 ldOuaE8bzO6Gw5KC66LXQ9SLhqr4XjuA+WQ8lW/OSNsNaePksf7KLTxrHAIm3W1s/5+gw
	 4Hu6TH2EaE28HA81dDvSHI/Zd7hDXKFpCeQHxatJmxJL2BmwXNk5WcsGWlLdfyoX7Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X+1ZXl1T;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D970B606A689;
	Tue, 22 Dec 2026 16:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D970B606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X+1ZXl1T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797956739; x=1829492739;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=MSESTI6IOdPzKoNyc2vFCwVDdKwChJkb5KXun923PSg=;
  b=X+1ZXl1TClNpPW1HIkkpADbRQHa2+UjEhArZM3BKKymduxRAUjRvFghS
   JQbSORM28BgHFy4ZyufYbzqBbQ0OZCjvLWL4lCJNydeUhioN3GoPdELJV
   p1lXsLdmDOVQbcLcTfgU8PeMDn9vTKVdofxU65o0jwrY5nBNGcTwIs0Q7
   dRVELk1Z+0gcp/Q/Iq95HYG0gX9OPWSUaoCRqN5c6FagEzVb3BvI8cCt7
   jevA3g75E9mB5dl+KbA7JtQ/VXanPCYnnFrHkK2wYj88yoQcFnW4kqoLZ
   VRF25UiXLXvu80SGU1IGDvKdQJa6AYmhUcAre/AYLyMXrsRi5uTop7Jn3
   g==;
X-CSE-ConnectionGUID: YRHijVfJSCySD/YXCIeLvg==
X-CSE-MsgGUID: aHwnDX7PTUu56jPIJTW/kw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6955202"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6955202"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 08:25:38 -0800
X-CSE-ConnectionGUID: SAHuQTTUTjWknR/5JZurtQ==
X-CSE-MsgGUID: uFGMGprlRM+IStZw1tTrOQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="20804472"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 22 Dec 2026 08:25:36 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xg2g9-000000000wV-2vBB;
	Tue, 22 Dec 2026 16:25:33 +0000
Date: Tue, 22 Dec 2026 17:25:01 +0100
From: kernel test robot <lkp@intel.com>
To: Xue He <xue01.he@samsung.com>, bhelgaas@google.com, logang@deltatee.com,
	brauner@kernel.org, linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	Xue He <xue01.he@samsung.com>
Subject: Re: [PATCH] PCI/P2PDMA: Add interface for GPU DIO of sparse file
Message-ID: <20261222172334.NkNXyuYG-lkp@intel.com>
References: <20261221112449.1079529-1-xue01.he@samsung.com>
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
In-Reply-To: <20261221112449.1079529-1-xue01.he@samsung.com>

Hi Xue,

kernel test robot noticed the following build errors:

[auto build test ERROR on pci/for-linus]
[also build test ERROR on brauner-vfs/vfs.all linus/master v7.4 next-20261221]
[cannot apply to pci/next]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Xue-He/PCI-P2PDMA-Add-interface-for-GPU-DIO-of-sparse-file/20261221-192449
base:   https://git.kernel.org/pub/scm/linux/kernel/git/pci/pci.git for-linus
patch link:    https://lore.kernel.org/r/20261221112449.1079529-1-xue01.he%40samsung.com
patch subject: [PATCH] PCI/P2PDMA: Add interface for GPU DIO of sparse file
config: x86_64-rhel-9.4-rust (https://download.01.org/0day-ci/archive/20261222/20261222172334.NkNXyuYG-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261222/20261222172334.NkNXyuYG-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261222172334.NkNXyuYG-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/pci/p2pdma.c:105:18: error: call to undeclared function 'iov_iter_extract_will_pin'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     105 |         bool will_pin = iov_iter_extract_will_pin(iter);
         |                         ^
>> drivers/pci/p2pdma.c:115:17: error: call to undeclared function 'iov_iter_extract_pages'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     115 |                 extract_ret = iov_iter_extract_pages(iter, &pages, remaining,
         |                               ^
>> drivers/pci/p2pdma.c:116:6: error: use of undeclared identifier 'UIO_MAXIOV'
     116 |                                         UIO_MAXIOV, ITER_ALLOW_P2PDMA, &offset0);
         |                                         ^~~~~~~~~~
>> drivers/pci/p2pdma.c:116:18: error: use of undeclared identifier 'ITER_ALLOW_P2PDMA'
     116 |                                         UIO_MAXIOV, ITER_ALLOW_P2PDMA, &offset0);
         |                                                     ^~~~~~~~~~~~~~~~~
>> drivers/pci/p2pdma.c:129:4: error: call to undeclared function 'iov_iter_revert'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     129 |                         iov_iter_revert(iter, extract_ret);
         |                         ^
   drivers/pci/p2pdma.c:146:5: error: call to undeclared function 'iov_iter_revert'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     146 |                                 iov_iter_revert(iter, extract_ret);
         |                                 ^
   6 errors generated.


vim +/iov_iter_extract_will_pin +105 drivers/pci/p2pdma.c

   102	
   103	loff_t do_p2pdma_hole_iter(struct iov_iter *iter, loff_t length)
   104	{
 > 105		bool will_pin = iov_iter_extract_will_pin(iter);
   106		size_t offset0, remaining = length;
   107		ssize_t extract_ret;
   108		loff_t total = 0;
   109		int i;
   110	
   111		while (remaining > 0) {
   112			struct page **pages = NULL;
   113			size_t cumulative = 0;
   114	
 > 115			extract_ret = iov_iter_extract_pages(iter, &pages, remaining,
 > 116						UIO_MAXIOV, ITER_ALLOW_P2PDMA, &offset0);
   117	
   118			if (extract_ret <= 0) {
   119				kfree(pages);
   120				break;
   121			}
   122	
   123			/* Calculate page count for this batch */
   124			int nr_pages = DIV_ROUND_UP(extract_ret + offset0, PAGE_SIZE);
   125	
   126			if (!device_could_do_p2pdma(pages[0])) {
   127				if (will_pin)
   128					unpin_user_pages(pages, nr_pages);
 > 129				iov_iter_revert(iter, extract_ret);
   130				kfree(pages);
   131				break;
   132			}
   133	
   134			/* Call device fill for each page in the batch */
   135			for (i = 0; i < nr_pages; i++) {
   136				size_t full_len = (i == 0 && offset0 != 0) ? PAGE_SIZE - offset0 : PAGE_SIZE;
   137				size_t this_len = min(full_len, (size_t)extract_ret - cumulative);
   138				unsigned long page_off = (i == 0) ? offset0 : 0;
   139	
   140				/* Call P2PDMA device fill API */
   141				int rc = p2pdma_fill_memory(pages[i], page_off, this_len, 0);
   142	
   143				if (rc < 0) {
   144					if (will_pin)
   145						unpin_user_pages(pages, nr_pages);
   146					iov_iter_revert(iter, extract_ret);
   147					kfree(pages);
   148					return total;
   149				}
   150				cumulative += this_len;
   151				remaining -= this_len;
   152				total += this_len;
   153			}
   154			if (will_pin)
   155				unpin_user_pages(pages, nr_pages);
   156			kfree(pages);
   157		}
   158	
   159		return total;
   160	}
   161	EXPORT_SYMBOL_GPL(do_p2pdma_hole_iter);
   162	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
