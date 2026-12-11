Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990395;
	b=PChbpuuBFIBvXjfQeEm6aWkPGjaM2jbcZOXeWo1QOe2RF5YifPDp0AbWDJied34BplUs
	 B3XXBqJLTH9f7cPPjFsDrxePaazsU0KrW7K2PL0ujKMAU3bcdBqBwCIAzsIdzDpZUrjwK
	 MPk9+fnPaFAEbzugz7pl+GDIVg3GuyQhZQwWLDNiKFy/wHiSer4Y/Y8drjAas/NbjnGnI
	 S9Bd4r3AMUyz4+8oeL3LrBe+Amo4sb+VfIdNKi048qurswgVCMNIyWv38s8UFZmE8TAWf
	 mF0bsPZGc/7uGFusFz5My2BMglZm4lAmSud/43EkunrgmImGyAQ1RuKAitjJSBNcZ7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990395;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=JxgCxq52XgaHpgIOODZxqJJoj+SuBG7eQIIG15nabGY=;
	b=08c61oOkWDCmsnhms9EUvxC7O0wD9TZ63cXIN0dT2eWDYkcS8VNpfAVGeUcweNi2NBJv
	 ZeHDywSZIctc9KSXSuBDUs8Mwe/sp268lUrMnHIrLR0xZi5E48/4EOZaipIEpw3UlUey1
	 aqqwAvmDwb/AgwGFaCVmMK5WUFy1F7QAaoAGxGwcAW4jlMh9x7BIK01cEUEcTenJH3Mtk
	 4Y2S6a8jZ4fisRKhXq2syAKhVmCD+zUO5eYF8sHDUK14nO3z0XhlaF1PqH+0awwiFQ7+4
	 MddNOF2p79PWQqmho7ob7IfqUIErlIBjEwl3sSj8jsL+BlmCJyF35nPIkxSpnmJspmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j0pvc3bK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3FCF606A31A;
	Fri, 11 Dec 2026 11:59:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j0pvc3bK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EF8E1F0092B;
	Fri, 11 Dec 2026 11:59:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796990394;
	bh=JxgCxq52XgaHpgIOODZxqJJoj+SuBG7eQIIG15nabGY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=j0pvc3bKXj6icRL+DJcpUQRXXdTugnqNPrP8W2cp80cKE3/WkqVzkfNJUgqfSGVyk
	 0Fy1YYZeSJcE3NaOHm6DMFjlQ8Ht8kpIVA+G/M1wJ38NVqKoqJNYpYOcbbnjsvvP0/
	 OB4+Gy7DX/LkpTCWWyyTljmeI1el4YJ0/kuWot8vbSDcptZK015cE1576jOFgMok43
	 YvZ0ujnW/rj32yapxQVLsgxpPBP9mIqh412yTvODkY32tgKNMnBLP4itObCRpGJ5Y/
	 BVqf8oZSAItRmkvG8EBcFxR6tHw8WJsaT06zcLdqBsEk1uzhz/HVpSEBEyxdKWkHDI
	 pdnjX6sY+f+cQ==
Date: Fri, 11 Dec 2026 19:59:42 +0800
From: Zorro Lang <zlang@kernel.org>
To: Murphy Zhou <jencce2002@qq.com>
Cc: fstests@vger.kernel.org, Andrey Albershteyn <aalbersh@redhat.com>, 
	cem@kernel.org, Dave Chinner <david@fromorbit.com>, linux-xfs@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org
Subject: Re: [PATCH 6/6] doc: document the test hooks
Message-ID: <axvjgZaYuPONkYiD@zlang-mailbox>
Mail-Followup-To: Murphy Zhou <jencce2002@qq.com>, fstests@vger.kernel.org, 
	Andrey Albershteyn <aalbersh@redhat.com>, cem@kernel.org, Dave Chinner <david@fromorbit.com>, 
	linux-xfs@vger.kernel.org, linux-btrfs@vger.kernel.org, linux-ext4@vger.kernel.org
References: <20261125212823.3389430-1-zlang@kernel.org>
 <20261125212823.3389430-7-zlang@kernel.org>
 <tencent_5EF87CA884AF2BB725DACAE63652B70EDE09@qq.com>
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <tencent_5EF87CA884AF2BB725DACAE63652B70EDE09@qq.com>

On Fri, Dec 11, 2026 at 10:40:19AM +0800, Murphy Zhou wrote:
> 
> 
> > On Nov 26, 2026, at 05:28, Zorro Lang <zlang@kernel.org> wrote:
> > 
> > Add README.hooks describing the hook events, modes, the context hooks
> > receive and the limitations, with examples for both modes.
> > 
> > Signed-off-by: Zorro Lang <zlang@kernel.org>
> > ---
> > README.hooks | 156 +++++++++++++++++++++++++++++++++++++++++++++++++++
> > 1 file changed, 156 insertions(+)
> > create mode 100644 README.hooks
> > 
> > diff --git a/README.hooks b/README.hooks
> > new file mode 100644
> > index 00000000..66cd4ddd
> > --- /dev/null
> > +++ b/README.hooks
> > @@ -0,0 +1,156 @@
> > +Hooks
> > +=====
> > +
> > +Test hooks let you customize a test run without modifying fstests.  Each
> > +hook is a script or executable that 'check' runs at specific points during
> > +a test.  Register hooks with the --hook-pre-test, --hook-post-test, and
> > +--hook-post-result options:
> > +
> > +        --hook-pre-test path=/path/to/script[,mode=in|out][,match=<glob>]...
> > +
> > +Each option can be repeated; hooks run in the order given.  Without a
> > +match pattern, a hook runs for every test; otherwise, it runs only when
> > +the test name (e.g. generic/482) matches at least one of the glob patterns.
> > +Match patterns cannot contain whitespace or commas.
> > +
> > +Note: Relative paths are resolved from the fstests root directory ($here).
> > +      Tilde (~) expansion is not supported; use $HOME or an absolute path.
> > +
> > +
> > +Events
> > +------
> > +
> > +pre-test
> > +        Runs right before each test starts (once per iteration when using
> > +        -i or -L).
> > +
> > +post-test
> > +        Runs right after each test finishes, before golden output
> > +        comparison, passing the test's exit code.
> > +
> > +post-result
> > +        Runs once each test's final result (pass/fail/notrun/expunge) is
> > +        determined, passing the result and runtime.  It runs even when no
> > +        report format (-R) is requested.
> > +
> > +
> > +Modes
> > +-----
> > +
> > +mode=in (default)
> > +        The script is sourced in a subshell and has full access to the
> > +        test environment (devices, mount points, options, and fstests
> > +        helpers).  It should define hook_execute(); scripts without it
> > +        are silently skipped.
> > +
> > +mode=out
> > +        The hook runs as a standalone executable (written in any
> > +        language).  It has no access to the test shell environment or
> > +        fstests helpers; instead, 'check' passes the hook context via
> > +        arguments and environment variables.  Requires env(1), and the
> > +        hook file must be executable.
> > +
> > +
> > +Hook context
> > +------------
> > +
> > +Both modes run hooks with the same basic context:
> > +
> > +        $1              test name (e.g. generic/482)
> > +        $2              status: test exit code (post-test), final result
> > +                        such as pass/fail/notrun/expunge (post-result),
> > +                        or invalid (pre-test)
> > +        HOOK_EVENT      the event name (pre-test, post-test, post-result)
> > +        runtime         test runtime in seconds (post-result only; invalid
> > +                        for pre-test and post-test)
> > +        cwd             $here (the fstests root directory)
> > +        stdin           /dev/null
> > +        stdout/stderr   appended to $seqres.hooks
> > +
> > +In addition, mode=out hooks receive the following 'check' variables in
> > +their environment (mode=in hooks already inherit them).  Unconfigured
> > +variables may be empty:
> > +
> > +        FSTYP section iters
> > +        TEST_DEV TEST_DIR SCRATCH_DEV SCRATCH_MNT
> > +        MKFS_OPTIONS MOUNT_OPTIONS
> > +        RESULT_BASE REPORT_DIR seqres seqnum
> > +
> > +Hook failures are logged to $seqres.hooks and never affect the test result.
> > +
> > +
> > +Examples
> > +--------
> > +
> > +Trace a single test across multiple iterations with trace-cmd (mode=in):
> > +
> > +        $ mkdir -p $HOME/wrapper
> > +        $ cat > $HOME/wrapper/trace-start <<'EOF'
> > +        hook_execute()
> > +        {
> > +                trace-cmd start -b 8192 -e xfs\* -e xlog\*
> > +        }
> > +        EOF
> > +
> > +        $ cd /path/to/xfstests/
> > +        $ mkdir -p hooks
> > +        $ cat > hooks/trace-stop <<'EOF'
> > +        hook_execute()
> > +        {
> > +                trace-cmd extract -o $seqres.trace.dat
> > +                trace-cmd reset
> > +                trace-cmd report -i $seqres.trace.dat > $seqres.trace
> > +        }
> > +        EOF
> > +
> > +        $ ./check --hook-pre-test path=$HOME/wrapper/trace-start,match=generic/482 \
> > +                  --hook-post-test path=hooks/trace-stop,match=generic/482 \
> > +                  -i 100 generic/482
> > +
> > +Report each test result to an external framework (mode=out):
> > +
> > +        $ mkdir -p /opt/fstests-hooks
> > +        $ cat > /opt/fstests-hooks/report.sh <<'EOF'
> > +        #!/bin/bash
> > +        case "$2" in
> > +        pass)    outcome=pass ;;
> > +        fail)    outcome=fail ;;
> > +        notrun)  outcome=skip ;;
> > +        *)       outcome=error ;;
> > +        esac
> > +        my-reporter --name "/$section/$1" --result "$outcome" --runtime "$runtime"
> > +        EOF
> > +        $ chmod +x /opt/fstests-hooks/report.sh
> > +        $ ./check --hook-post-result path=/opt/fstests-hooks/report.sh,mode=out \
> > +                  -g quick
> > +
> > +Keep a hook inside the fstests tree and use a relative path (resolved
> > +from the fstests root directory):
> > +
> > +        $ cd /path/to/xfstests/
> > +        $ mkdir -p hooks
> > +        $ cat > myhooks/pre-greet.sh <<'EOF'
> > +        hook_execute()
> > +        {
> > +                echo "running $1"
> > +        }
> > +        EOF
> > +        $ chmod +x hooks/pre-greet.sh
> > +        $ ./check --hook-pre-test path=hooks/pre-greet.sh generic/001
> > +
> > +Run a pair of out-of-process hooks on every xfs test with a glob match,
> > +repeating the same option (hooks run in the order given):
> > +
> > +        $ cd /path/to/xfstests/
> > +        $ cat > hooks1/notify.sh <<'EOF'
> > +        #!/bin/bash
> > +        echo "$1 finished with status $2" | logger -t fstests
> > +        EOF
> > +        $ cat > hooks2/save-log.sh <<'EOF'
> > +        #!/bin/bash
> > +        cp "$seqres.full" /var/log/fstests/"$seqnum”.full
> Since mode=out, can this script access $seqres etc?

Sure, please refer to [PATCH 2/6], where I exported several necessary
variables for 'mode=out' hooks (which can be further extended if needed).

One more thing, I don't think mapping each hook point to a dedicated option
(e.g., --hook-post-result) scales well. I've recently run into some
requirements that will likely need more hook extensions in the future, so
I'm planning to consolidate them into a single option (--hook) that takes
the hook point name as an argument. That should make it much easier to extend.

Thanks,
Zorro

> 
> Thanks for the examples!
> > +        EOF
> > +        $ chmod +x hooks1/notify.sh hooks2/save-log.sh
> > +        $ ./check --hook-post-test path=hooks1/notify.sh,mode=out,match=xfs/0* \
> > +                  --hook-post-test path=hooks2/save-log.sh,mode=out \
> > +                  -g auto
> > -- 
> > 2.56.0
> > 
> > 
> 
