Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.94.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857515;
	b=i6yuOeBHvglVAH0FFUPXEDWY3v8tNtVPNPttAaltUBaFbrPlIEjM0ONjqYEl1vMbN7Tg
	 sRWn+z9YyWjBnoTo0rl5CWJlo7o0KTZUHjtHGH9uWIXoXVrvjOE5SO3JJGj01s4XkaN8H
	 CfXx8OOeXgmwDR7/dr+wzk78p4/Pq15xkV1RRwZSR8y3Vxa827Nv3Sh2ltGVmkJWIRbRl
	 CDZwDFRU16lJzqvQLcZGhBTBS4OhT5mnTSAl+64yI75IVPT/X4HpDyTL8OeqxOZemqSqv
	 UUCMHiN3BYnD4Q+0PRoUJkCZ7W1cL2PAQp6l9LZNEIXyw6SSjcjMI0wjF/XZ9t893OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857515;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=EGGU3tKCR+qiKVcnzfXtDmrnUf0JWkhjBisrvFnDeO8=;
	b=MStM70LIfTiY6QhofX96FeWvPTkLNYd9KgTn5cm8PFEUdIc+x5Hlg3ORzJ7rPgkL/B1v
	 BYlGlBcLJsGEY+nPD5CkqIgHROYQcR3cgr1ybJjsbrzPxsFtkP3g9/j9d3MGy04mXGO49
	 PKmEbO6vHWnS3QRAUpl2MQmI4ug+IdhNoNiWUmD8Wqi2/nwe54Bw7SiJqvTRsc6TfApho
	 rIZIFVhZCLRh2BHeIwBELyTkW38NDxiasJoyESjjGkP/Y4yqRzjxzuiR/y0hJEP6hSTOT
	 p59HvzoV6D1N5UTqfIlxMh7a8l5w4vRexyQ+ODKkcYvr++B2hafaXCbnXx2RrE7b6UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.94.104
Received: from dggmsgout13.his.huawei.com (dggmsgout13.his.huawei.com [124.71.94.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A290606A31A;
	Mon, 21 Dec 2026 12:51:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A290606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.170])
	by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jtJ5n0S2mz1rqc1;
	Mon, 21 Dec 2026 20:50:53 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 4CA5C4056B;
	Mon, 21 Dec 2026 20:51:43 +0800 (CST)
Received: from [10.174.179.19] (unknown [10.174.179.19])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgC3npXdIClrTDPPBw--.35109S3;
	Mon, 21 Dec 2026 20:51:43 +0800 (CST)
Message-ID: <f1dc9688-c01a-415f-99c1-60b2c2429d44@huaweicloud.com>
Date: Mon, 21 Dec 2026 20:51:41 +0800
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] ext4: use AS_RELEASE_ALWAYS for the iomap buffered
 path
To: Andreas Gruenbacher <agruenba@redhat.com>,
 Christoph Hellwig <hch@infradead.org>
Cc: linux-ext4@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org, tytso@mit.edu,
 adilger.kernel@dilger.ca, libaokun@linux.alibaba.com, jack@suse.cz,
 ojaswin@linux.ibm.com, ritesh.list@gmail.com, brauner@kernel.org,
 yi.zhang@huawei.com, yizhang089@gmail.com, chengzhihao1@huawei.com,
 yangerkun@huawei.com, yukuai@fnnas.com
References: <20261216103911.3301249-1-yi.zhang@huaweicloud.com>
 <20261216103911.3301249-3-yi.zhang@huaweicloud.com>
 <ayjMBh8kQxruweoW@infradead.org>
 <CAHc6FU5tRze4srinrTqqqQM1426ae7Dk5n91g7G6LB-mdt=5UA@mail.gmail.com>
Content-Language: en-US
From: Zhang Yi <yi.zhang@huaweicloud.com>
In-Reply-To: <CAHc6FU5tRze4srinrTqqqQM1426ae7Dk5n91g7G6LB-mdt=5UA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:cCh0CgC3npXdIClrTDPPBw--.35109S3
X-Coremail-Antispam: 1UD129KBjvJXoWxCF4kJrykArykWw1UJw4Utwb_yoW5AF47pF
	WUK3yYgrWkJa1a9rn7Aw4xX3WFkr1jqF45Aasag3yfAFn8Gry2gF18K3ZIkFZxJr1kJw40
	va10gFy3Wa4YvFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvjb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I
	0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40E
	x7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x
	0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AF
	wI0_GFv_Wryl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4
	xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r4a6rW5
	MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I
	0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWU
	JVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUIa
	0PDUUUU
X-CM-SenderInfo: d1lo6xhdqjqx5xdzvxpfor3voofrz/

On 12/21/2026 4:00 PM, Andreas Gruenbacher wrote:
> On Mon, 21 Dec 2026 at 07:49, Christoph Hellwig <hch@infradead.org> wrote:
>> On Wed, Dec 16, 2026 at 06:39:10PM +0800, Zhang Yi wrote:
>>> From: Zhang Yi <yi.zhang@huawei.com>
>>>
>>> iomap can now materialize the ifs when partially invalidating a dirty
>>> folio, but a folio without private data is skipped by
>>> truncate_inode_partial_folio() before ->invalidate_folio() is called.
>>>
>>> Set AS_RELEASE_ALWAYS on mappings that use the iomap buffered I/O path
>>> so that iomap_invalidate_folio() is invoked and can clear the invalidated
>>> range. Clear the flag in ext4_disable_buffered_iomap() when the inode
>>> leaves the iomap path.
> 
> gfs2 will need pretty much the same change.
> 
>> Should we do this for all iomap users and have a clearly documented
>> helper for that?
> 
> I guess xfs doesn't really need this, so it may not want to pay the
> extra overhead.
> 
> A helper would be nice; it would allow us to document this corner case
> in one place.

Yeah, providing a helper from iomap to set and clear AS_RELEASE_ALWAYS
would be more appropriate. But I'm just having a bit of trouble naming
the helper. What about just adding an interface like the following?

/*
 * Filesystems using the iomap buffered I/O path with multi-block
 * folios and that should support partial folio invalidates should
 * call this, so that a dirty folio without an attached
 * iomap_folio_state (folio->private) still gets
 * iomap_invalidate_folio() called during partial invalidation.
 * It will allocate iomap_folio_state and clear the dirty bits in
 * the invalidating range.
 */
void iomap_mapping_set_release_always(struct inode *inode)
{
	mapping_set_release_always(inode->i_mapping);
}
EXPORT_SYMBOL_GPL(iomap_mapping_set_release_always);

void iomap_mapping_clear_release_always(struct inode *inode)
{
	mapping_clear_release_always(inode->i_mapping);
}
EXPORT_SYMBOL_GPL(iomap_mapping_clear_release_always);

> 
>> (or even better do it implicitly, but I can't think of a good place for that)
> 
> I don't see how, and without implicit clearing, we would be left with
> some awkward code.
> 
>>> dirty and calls ifs_free() otherwise. One side effect is that a dirty
>>> folio without an ifs can therefore no longer be split, though this is
>>> also consistent with the traditional buffer_head path, so it should not
>>> be much of a problem.
>>
>> This is a bit annoying.  Where in the MM is this encoded?  Can we come
>> up with a way to not prevent this?
> 
The main reason is that MM does not know how to split a folio with
private data, so it can only call a_ops->release_folio() before
splitting to release the private data. But for a dirty folio, ifs cannot
be released directly, so it can only give up splitting with EBUSY.
AFAIU, supporting splitting may require iomap and mm to work together to
add some interfaces that support splitting folio->private (ifs).

Thanks,
Yi.


