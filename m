Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611641;
	b=aKaxNKp6uSRXlOr/ZAmp5HNtePYcaAnEIdvzGPjdDLP66yhQyO0dSqKBXywlntTyKtZM
	 3sa+s1/vnjJL1vbIDB0ltx6A5r04jwoW4Tcf7sglf8Ls01jNRIIXf1zuKpD0CCDTB2pLV
	 1yXJ5qUh5l3Ec4uOYXAxkICgzMfiEcnYQHY87iNLqJ5DgeklA5nuLrZjEmfye4Kl471Qf
	 Sbw2cXJi4dC80y6f8nJo+w+F7DCo3+YLEKAnyrBsPt3abHRLjCMyeAADAG5WWvWWlps37
	 UcegZob6Dxi0HgiFjfv75xfkRtz1/1+3TMXQSRf0WfntcC8G0TJnin/VTyXtpKocE7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611641;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=d685wa6sxLFAXR03K9KLSKJ2gvA8dboa0uc1h4L1rM8=;
	b=3Vx+SV2zbxCjFSFoHu4TZJek8hmsoNJIYAVkclJiNcZ/8blw6tQZlWHb8wG2ppCCCxxY
	 OwvfPBbPvGTbxQfKzZ4ci5cDAN8+6JCAO3/QcWI/q1B2BqqwNke2NOnvHz/IA+GW69eu5
	 bApu/XPprm3QVO/NpTMHdjmHmWIT2H1bwltS0YCuxNcyQXG79b+mko5gLOLOVsqshehu2
	 ubgHx9tuKF3s4rOdpHcnOXaya1Wma5HTq2XcUJ4eRqAMMWzFo6fOC5KX0EOsdieLvneGn
	 JTMRAaxx7kNpmR0lhUcYRrYOlAhSnn4/T3QWrjFKnADAcYXnN+3Bc8yNbkgYbTchqvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=o2VPoXR1;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Y8elIKZf;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=o2VPoXR1;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Y8elIKZf;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87064606A32D;
	Fri, 18 Dec 2026 16:34:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87064606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=o2VPoXR1;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Y8elIKZf;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=o2VPoXR1;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Y8elIKZf
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id ADF58222A1;
	Fri, 18 Dec 2026 16:33:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797611637; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=d685wa6sxLFAXR03K9KLSKJ2gvA8dboa0uc1h4L1rM8=;
	b=o2VPoXR1Gy491/DKSB4ukxji5BlTNlm3gJSOdk4XUTAkxu+3MC9b8a8mFnICIUQlJ+zAfx
	K/p4KK6qBm4vzQSvK+cfYZoxiJbVOZXjGS6QCZaYQzPRf2QfriLaXl3TO7ATIxibTmN/rP
	XyJL95tE28FV5OEoR8O5ZaS+AS/dy5g=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797611637;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=d685wa6sxLFAXR03K9KLSKJ2gvA8dboa0uc1h4L1rM8=;
	b=Y8elIKZf4orbuajk4l3k3LHD28MnUCn+opUGfyTsm6O9VCgUrpWCuTG3kAyxNQccrZqlf+
	7Qa/EIC0vbzpAKBg==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=o2VPoXR1;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=Y8elIKZf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797611637; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=d685wa6sxLFAXR03K9KLSKJ2gvA8dboa0uc1h4L1rM8=;
	b=o2VPoXR1Gy491/DKSB4ukxji5BlTNlm3gJSOdk4XUTAkxu+3MC9b8a8mFnICIUQlJ+zAfx
	K/p4KK6qBm4vzQSvK+cfYZoxiJbVOZXjGS6QCZaYQzPRf2QfriLaXl3TO7ATIxibTmN/rP
	XyJL95tE28FV5OEoR8O5ZaS+AS/dy5g=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797611637;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=d685wa6sxLFAXR03K9KLSKJ2gvA8dboa0uc1h4L1rM8=;
	b=Y8elIKZf4orbuajk4l3k3LHD28MnUCn+opUGfyTsm6O9VCgUrpWCuTG3kAyxNQccrZqlf+
	7Qa/EIC0vbzpAKBg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 35450134F4;
	Fri, 18 Dec 2026 16:33:57 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 0hjMCHVgJWvWewAAD6G6ig
	(envelope-from <jack@suse.cz>); Fri, 18 Dec 2026 16:33:57 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id BCD39192419; Fri, 18 Dec 2026 17:33:48 +0100 (CET)
Date: Fri, 18 Dec 2026 17:33:48 +0100
From: Jan Kara <jack@suse.cz>
To: Julian Sun <sunjunchao@bytedance.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu, adilger.kernel@dilger.ca, 
	jack@suse.cz, yi.zhang@huawei.com, brauner@kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-xfs@vger.kernel.org
Subject: Re: [PATCH 1/3] iomap: check ret < 0 before comparing with rlen in
 iomap_writeback_range()
Message-ID: <wgkhm3rw5r27eotgpyjmeofuhbx3r2bkr7stqlj6c3co4nljhq@rcw4e5qhxz3u>
References: <20261218102353.2641547-1-sunjunchao@bytedance.com>
 <20261218102353.2641547-2-sunjunchao@bytedance.com>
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
In-Reply-To: <20261218102353.2641547-2-sunjunchao@bytedance.com>
X-Spamd-Result: default: False [-9.21 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	SEM_URIBL(3.50)[bytedance.com:email];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	BAD_REP_POLICIES(0.10)[];
	MX_GOOD(-0.01)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	R_DKIM_ALLOW(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DWL_DNSWL_BLOCKED(0.00)[suse.cz:dkim];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from,2a07:de40:b281:106:10:150:64:167:received];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[9];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	MISSING_XM_UA(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[bytedance.com:email,suse.com:email,suse.cz:dkim,suse.cz:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -9.21
X-Spam-Level: 
X-Rspamd-Queue-Id: ADF58222A1
X-Spam-Flag: NO

On Fri 18-12-26 18:23:51, Julian Sun wrote:
> In iomap_writeback_range(), ret has type ssize_t while rlen has type u32.
> Currently, WARN_ON_ONCE(ret == 0 || ret > rlen) is evaluated before
> checking ret < 0.
> 
> On 32-bit architectures where ssize_t is 32-bit signed, a negative error
> returned by ->writeback_range() (such as -EIO on filesystem shutdown or
> -ENOMEM) is promoted to u32 in ret > rlen, making the comparison true.
> This spuriously triggers WARN_ON_ONCE(), renders the subsequent
> "if (ret < 0) return ret;" unreachable, and overwrites errors such as
> -ENOMEM with -EIO.
> 
> Check ret < 0 before validating the positive return length against rlen.
> 
> Fixes: fb7399cf2d0b ("iomap: refactor the writeback interface")
> Cc: stable@vger.kernel.org
> Signed-off-by: Julian Sun <sunjunchao@bytedance.com>

Looks good. Feel free to add:

Reviewed-by: Jan Kara <jack@suse.cz>

								Honza

> ---
>  fs/iomap/buffered-io.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
> index 5d789655b860..9e72ab9d56a1 100644
> --- a/fs/iomap/buffered-io.c
> +++ b/fs/iomap/buffered-io.c
> @@ -1926,10 +1926,10 @@ static int iomap_writeback_range(struct iomap_writepage_ctx *wpc,
>  		ssize_t ret;
>  
>  		ret = wpc->ops->writeback_range(wpc, folio, pos, rlen, end_pos);
> -		if (WARN_ON_ONCE(ret == 0 || ret > rlen))
> -			return -EIO;
>  		if (ret < 0)
>  			return ret;
> +		if (WARN_ON_ONCE(ret == 0 || ret > rlen))
> +			return -EIO;
>  		rlen -= ret;
>  		pos += ret;
>  
> -- 
> 2.39.5
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
