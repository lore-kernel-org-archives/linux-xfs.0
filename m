Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796024942;
	b=X4MZ8tmMunPLYQNLDYNQVadoNCa+ZHzPCLGHtiQJilOfHdWFV9oBCHLWo7WLfzzieObE
	 F8DnKYMBQ4Rv1mH0+Rqv2T/4EahuHMAHJ4HHsBe46plDGxEOR734Q9y3rRPPQSBA1Q2/B
	 piuHmg4oY4qZTSrCwz29TouAjT/ZEak+GKSkizz5Ck+JYSyJRwvf/GZhvkTu2eGMT3CTV
	 Lc9qOHdRMaQHBPW8TYD6ofcJ8b8tJELWb+kn1BHFDEd3JPgtUvUd6OIajJcayE+9JtZpN
	 ztJRuSD0HWwBbQ2KhBDDlyatzQEv7fJQ66ubzHZXJPI6OrBox5mbBJqeGILow5JPo/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=xV17Ufs/m+kr+OUQjB0FhMS6QdbnXQoxcCpsFsk5BCI=;
	b=3JC6f5oR7YMPEpCGPpmBiAAzqYDyYYviUXE7x3XmL03SDeTD7j8rHKdP7MIqvng72gbK
	 4FoCvu1CFOcolXVoNvCl1UZBR49SP3h9zN1b0lnlTRnDFLtiuA4ti4pUf0PrFaoQzRvdu
	 ysFEA4pz8r3rw3N0mOkbluBtViOuC+YUtG6JjZ1e+WgPuOcal0G+YGi1elyby4TlpdKaa
	 eB8tJYRsqe3jvBYwAnIV9j2Nxr57pKHpsotxXEp4Jh6DRe/u04E+9v7OHAs+h3bdNlKPW
	 38FPPyActRza9QmqvUfZkXgxwrm+dhnmTMjzH8Sc9fR9mlkWNX9QwS0nuAV+gLWBHYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=NLzjA6Sg;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FE6F606A339
	for <linux-xfs@vger.kernel.org>; Mon, 30 Nov 2026 07:49:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FE6F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=NLzjA6Sg
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so42704745e9.2
        for <linux-xfs@vger.kernel.org>; Sun, 29 Nov 2026 23:49:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796024939; x=1796629739; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xV17Ufs/m+kr+OUQjB0FhMS6QdbnXQoxcCpsFsk5BCI=;
        b=NLzjA6SgNBx0MX05SAqdpxX7mQbPLb+ykq4kjM170tt8NQKPApuH+qxizxWdFNPzTZ
         vvVP1VmkDalsU3i+tXbYNociu3AhrHrL4XJSjh9iPllS1pHe32pBHz0EywQxAtFpibfZ
         YEzW+r14eV4UfMYFkwCp/cJbUyf7RP25pLUSrnl3lwkTDvmPcwySAjUDNHGGrlZ3gytl
         OHAll2pi8v4YpQsgAnpBBUL15i7thalfWGEBeYpTM87+uoxNd3HeFZwe0ISQlaTafUCD
         abXr44U63L5NMY1k9/xTpabpkQ1KiFK7vSS5UYoVex2twaWmns3BPXflnDPI3JDxseTB
         lC5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796024939; x=1796629739;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xV17Ufs/m+kr+OUQjB0FhMS6QdbnXQoxcCpsFsk5BCI=;
        b=IVH4EQNBAHAzXdh5Y0ovC8Wel6eFi+957m946gmk2PQQ8PCt0CD8JPUP7/i5uWX5vy
         5TrSNda1Io2buhks7vBEuIOsxEiMxmaFZbqpBf3aUjNTjtLfeg2Tw/WPUjrdJgTU/fan
         u5tPtA5nEvr0jEvVB+8+HgtI2LXdZvU49EFYe6MXeKbdmzb8r/Momuah6r7ohFSxOHrv
         FAXs8qB9McvfU+9+wnW5UxfqRqnhlk4V5ckabakKgY9JWCBHhE0A97EySQYZfas9Fkng
         mh1NVWlOE6QlFhXZQbPoLtAaxwKy+Ey28bQ+AhYOkHDo24S7LcXwidJssLbEWNxzSDWw
         dNdg==
X-Forwarded-Encrypted: i=1; AL+hErHHDpFU6yX0YEBFnrUtpu2cH6V759TRF4U9nGB0zcsO9RhlHX7RNbFAKLqIXD0qRgFuTMeVMxxmMZw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/mdDMv6wJmSKl7rwLxJ7umwUoYcpIgkvGnr3INFNw/2oQYoFhm
	s3M8XZIfY9BTElL+/i3luNFgd/qN2sBaFPBMIDlP0b1CkUQGJM0wbfJBxfvLvWzRKLhIn0WB9Bm
	D4lkqbw==
X-Gm-Gg: AZFdTZe+g75/fq8XbG/Qakt7d6OFJi0jAJ1oLg/Un7Vr4YNKd82CGoNtUPwhgAv9rbV
	7uRj6EPyTB9vlZCR++2O4bzGnp1+rpGer4HuKleAFRJ2NWEXw0icN/haxNawrEoeusQNj38K+p6
	n35acT+Ept7GOL0lmOS4zNo6SsFMGX1SyHZLRnAgUIxtyawkw0bwBhWl5kaiAVFsIwXs29qKUQ1
	XT5V+L4mpDg01zPnNINfQYNOpaQh+qjKQhQUitehIJnOeqgJWTdKgCxmidxQCc1IjnvgyGyg3d8
	nPI+S/I7vaoCfn9bFOAkLnKGZQx6DkphYaooi5h/kPbqG9XvO55VmavazhzhhVfnSodUaigs+lD
	9CcFTWsj7PhrOVqcv45W7aq5DPKYI1T44F/xJe7+OLC0Mt5qdYmvWIAxnQd426iImctiWQvQB5Y
	Bjr2W3r1rYuzBc2SFM09iIIsdsSAeOKLhLcAjEz7jeZzZI+B7/lwRG6RWs1CzR+SJDrrQYL18/E
	AmA6OGkY6TRyxKc7eRpTGZvvteGZfCqUTeFTPqqrp/79MmPr30kZhM0d4w28r0QAt7afVJbyXtc
	9h1KxNey+U8LqNriCN/a6bIdNiG3NpCBzmkaeWURJsbKIt8EwFLiLJOaOVwlin9UqBG7+HF22+N
	507u1U4kt1QNPSc25S/nQTAKf/TK5m2QUIkf419UoDd0IYqYKxt/D/gQrgaJavB9z
X-Received: by 2002:a05:600c:1d09:b0:4bb:6b59:aac3 with SMTP id 5b1f17b1804b1-4bb88816050mr682569945e9.29.1796024938823;
        Sun, 29 Nov 2026 23:48:58 -0800 (PST)
Received: from autotest-wegao.qe.prg2.suse.org ([2a07:de40:b240:0:2ad6:ed42:2ad6:ed42])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865b1sm927393095e9.5.2026.11.29.23.48.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:48:58 -0800 (PST)
Date: Mon, 30 Nov 2026 07:48:56 +0000
From: Wei Gao <wegao@suse.com>
To: Dave Chinner <dgc@kernel.org>
Cc: Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org,
	"Darrick J . Wong" <djwong@kernel.org>,
	Chandan Babu R <chandanbabu@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] xfs: clear XFS_EOFBLOCKS_RELEASED on truncate down
Message-ID: <aw0qaCkgR5mcUmoF@autotest-wegao.qe.prg2.suse.org>
References: <20261127100929.32124-1-wegao@suse.com>
 <awtR1hscpbpeydnU@dread>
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
In-Reply-To: <awtR1hscpbpeydnU@dread>

On Sun, Nov 29, 2026 at 09:12:38AM +1100, Dave Chinner wrote:
> On Fri, Nov 27, 2026 at 10:09:29AM +0000, Wei Gao wrote:
> > Commit f1204d96450f ("xfs: only free posteof blocks on first close")
> > introduced XFS_EOFBLOCKS_RELEASED to avoid freeing speculative
> > post-EOF preallocations across repeated open/write/close cycles.
> > To reset this flag when a file is truncated down, xfs_file_release()
> > relies on the XFS_ITRUNCATED flag:
> > 
> >     if (xfs_iflags_test_and_clear(ip, XFS_ITRUNCATED)) {
> >             xfs_iflags_clear(ip, XFS_EOFBLOCKS_RELEASED);
> >             ...
> >     }
> > 
> > However, XFS_ITRUNCATED is an ephemeral flush-on-close flag that is
> > cleared as soon as dirty pages are written back to disk by background
> > writeback (xfs_vm_writepages()) or explicit fsync (xfs_file_fsync()).
> 
> Yes, ITRUNCATED is a flush-on-close mitigation for an unsafe
> application overwrite anti-pattern, and fsync() before close negates
> the need for mitigation (i.e. application is attempting to write
> safely) and so removes ITRUNCATED as flush-on-close is no longer
> needed to mitigate broken application file overwrite behaviour.
> 
> If we trigger flush on close, the implication is that the
> application is not going to come back to this file and write it
> again. Hence in that case, it is better to also trigger post-eof
> block removal whilst this inode is hot in the CPU cache, rather than
> having to do it at inode reclaim time or via background GC on a cold
> CPU cache.
> 
> > If writeback occurs while the file is being written, or if fsync()
> > is called before close(), XFS_ITRUNCATED is cleared. Consequently,
> > when close() is subsequently called, xfs_iflags_test_and_clear()
> > evaluates to false, XFS_EOFBLOCKS_RELEASED is never cleared, and
> > xfs_free_eofblocks() is skipped.
> 
> Which is perfectly fine, and behaviour as intended. There has been
> an open/write/close behaviour observed, fsync has negated the need
> for flush-on-close but it implies nothing about the already observed
> open-write-close IO pattern that has triggered the
> XFS_EOFBLOCKS_RELEASED file fragmentation mitigation.
> 
> > If an open reference (such as a loop device) pins the inode in
> > memory, the post-EOF blocks remain allocated permanently, causing
> > tools and tests (such as LTP swapon04) to observe leaked blocks
> > beyond EOF.
> 
> This behaviour does not 'leak blocks beyond EOF'. XFS will reclaim
> then periodically if the inode goes idle (background block GC runs
> every 5 minutes), low free space triggers block GC, or when the
> inode is evicted from the cache.
> 
> There is no specification that requires 'st_blocks must exactly
> match the amount of data the application wrote'. XFS has had this
> "post eof block allocation observable by stat" behaviour for a long
> time (i.e.  25+ years).
> 
> Further, think about what reflink copies and deduplication imply for
> st_blocks. Do you account shared blocks as allocated to that file or
> not? That's not defined in any specification, either...
> 
> Hence any test that assumes all filesystems will have the exact same
> block count reported for a specific amount of data written by an
> application is simply a broken test.
> 
> > The issue can be easily and deterministically reproduced on XFS using
> > fsync():
> >  1. Create a file, write data, and close it (sets in-core
> >     XFS_EOFBLOCKS_RELEASED = 1).
> 
> Yup, it removed post-eof blocks on close().
> 
> >  2. Re-open with O_TRUNC (sets XFS_ITRUNCATED = 1) and write 16 MiB
> >     sequentially (allocates 32 MiB / 65408 blocks due to speculative
> >     preallocation).
> 
> Yup, we now have an repeated open/write/close pattern, and we have a
> need for flush-on-close because this is an unsafe overwrite pattern
> (i.e. ITRUNCATED is set)
> 
> >  3. Call fsync(fd) before close(): xfs_file_fsync() clears
> >     XFS_ITRUNCATED.
> 
> Yup, no need for flush-on-close any more because we don't have to
> mitigate an unsafe application write pattern.
> 
> >  4. Call close(fd): xfs_file_release() sees XFS_ITRUNCATED is 0,
> >     leaves XFS_EOFBLOCKS_RELEASED set, and skips xfs_free_eofblocks().
> 
> Yup, as intended - there has been an repeated open/write/close
> pattern observed.
> 
> >  5. stat() reports st_blocks = 65408 (32 MiB) instead of 32768 (16 MiB).
> >     Any subsequent swapon discard punches only the 16 MiB swap area,
> >     leaving 32648 blocks and failing discard assertions.
> 
> Yup, st_blocks is is correct, we've got 32MB of blocks allocated at
> this point for the file, and when the inode is reclaimed or blockgc
> runs, it will be cleaned up back to match EOF.
> 
> Everything seems to be working as intended...
Hi Dave,

Thanks a lot for the thorough explanation!

I have submitted a fix to LTP swapon04 instead to verify the delta of discarded 
blocks rather than asserting an exact remaining block count:
https://patchwork.kernel.org/project/ltp/patch/20261130073943.1827-1-wegao@suse.com/

Thanks again for your time.

Best regards,
Wei
> 
> Cheers,
> 
> Dave.
> -- 
> Dave Chinner
> dgc@kernel.org
