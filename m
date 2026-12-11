Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796956853;
	b=eHlCtHZjJa9nHLgvBDaA0tYfSfTnGCrqNu6tZ/tkQHP+D8RKvzMRv4y7w/Z46z358Sy2
	 BT+vjqjyEvpFHLhgfozP69CNaRbaU/0inZ8Q6ZQMrOfhCUws6jusxaROnPYaHGT67Oe2b
	 0WwIcB11B3F/vCEI5caLIIC9dPpuUgdTs2fmUiVjRk5Gyxm/QWqtMFPid1rICTWMtrdh+
	 4Sw8YLX8SsnD21IRo/TKS5BU6palxJVmQZwr2kaXzzkeg0XYWJA0qI3joTPpCrjHO8RhM
	 Cnx7n+B9F2nmFek2xjpJ1TF0KZP54ZrV5ht8pi0qGSN/J8C7qaCMy7xv20WjuLqQ5ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796956853;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:X-OQ-MSGID:References:
	 To:X-Mailer;
	bh=x1nihZA9UUvmbjx8f4TQNRsrCCjLah2F/vybdvF+uXg=;
	b=1EIQQe1P5BrCfPv9Atfwot9l6L/9h0VJ2/0kB0xQBD0foUHMiUS4/wJLxRRHKXu8HxBz
	 TaLwqhObGVLd4Nl3mLxlDvp18+J2twO6Wm/qzG94XFo3M5fOWNSVoRnVpUTJQMjtmmg6f
	 rBHkVE4MgRGksvwN6zLi3ZsYclBsULHrNDLsKJtwSRW/T+3dBAwpvYvVSH8IZY7vuolqg
	 uSs3ibLY1vneN6+0cN+EmwYiwSYzEhAsljF+4wc0x5Q61frzcC04hbvlIFvfzbjIqh3IE
	 sJTRENg5c397mZAsw+DtFMxrzjjVzazVEpPjwgyLUU4q/hBtMiGlzn6f7x1EtsWKL+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=zzYvWByo;
	arc=none smtp.remote-ip=43.163.128.49
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.49])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BF27606A31A;
	Fri, 11 Dec 2026 02:40:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BF27606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=zzYvWByo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796956842; bh=x1nihZA9UUvmbjx8f4TQNRsrCCjLah2F/vybdvF+uXg=;
	h=Subject:From:In-Reply-To:Date:Cc:References:To;
	b=zzYvWByojQt63y6PlRZttSdEyt3U2nDayRhe8C6LKKZlUQJ4TsfAKZvYrsLTYDjB9
	 6phqa2aXiMk01UOwWPV93mJ7OzhkeNoiRUQUFwlGm7hH38HLrowZlmUVs9HGXTf3QT
	 8abdczvS6XjTh1m5wwt1S7G0SwMwTojlSmPdzu64=
Received: from smtpclient.apple ([117.129.45.33])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id A27ACA9F; Fri, 11 Dec 2026 10:40:39 +0800
X-QQ-mid: xmsmtpt1796956839t5rxdlw8d
Message-ID: <tencent_5EF87CA884AF2BB725DACAE63652B70EDE09@qq.com>
X-QQ-XMAILINFO: OYTBn1rNHH7t4V6O3lH5hl3PVmy0CAn0vHSNTZuxpakL72qgXySGeAL0y+ZyoT
	 nvvMYAhPTBHYmILj7JjQlHBWFcXRw5aGgTFZu58/iTxns/Vnqo9jUrPVyNPwuD350VuxwjVG3S5I
	 diTU4nu5eili0Uq0jFkpeKdvDtzRhvOWOfQxo11IoxxVJVV9B/36FkfPs14yZZVbkUsgCO6A1zZT
	 w4+Gl28noMQidwHjoOUkF0jBHtH4QyD1Leq3sRKo5TcqO/KDxNQV9yOghnrMibKwhE1LpjzGhwXv
	 kNCSUicyp6/+J1YRfiq3B+zra6+lqOTEoXj2amaeXropH47xbwJMeG89P7OhsommDIfXFVdjgk2d
	 s5/WTyAD8e3Q4j8qhVE376krJLBnqOgG+G6IQfbmhWx1tptquECwSC8bMEYA9TQerXat5EJeHMBD
	 DcDIn8vcP/xiBX6lzDZJfdcOlaHPXX3pS4zvPwQl+ZU9DmchCs176eslsZ04JJv0qc1U5sNF6M8T
	 gowJFXM5a+118txjXVoGJRSyQl1zhYLmWT0hhrqVBfLDuRumQnHVspMyzBBxHRz1MRyDDsvZQ4lC
	 OCv5t4RSe/VYeo59mfxwJQkD9TZUXIMGUnH1IiM89aEk0jetyc4SGstADE1wzipVBlfBAqklxWus
	 UJe95tPPSRx2CNbHxpdFuOgMkBhKxJ7GGleGGel0GZiPwGfBjZO4ckqXquyA/t/4D8A4dQ25ZEMZ
	 sfgN+8FtNwrIp1iTYlHUoQsdAOYSESSHLKORhYXMYa2zUZ41d3WqeC/cbSAQRnOH+6kQetAp1NKN
	 HpoB5LUNwOyit4QgOyKvmNWj+IBYM3l2NkbkxYnEKd04n6YwY153GAgY4x4VcP2aqAdcVBBwumm7
	 MQozD1eUbvlFuiyCYc62PxTsBtY2K9282ksEHjZv8C+n2eAYc6cymTsGIaMEMXYd/qHoFOQqRrpk
	 xW4gkKwaNDcf8f2BI7vhDPPEXspA2edQtTLfPhM2LeAzhsuwYDDAPLg6cqRj3s/7pYCCaB+eYheo
	 aXw7JLIaNywIMYKvuelocy+h2dU3qQcBz3H1KvN9dF20PSNQobPtjZLGZw+j7N5f5oxQ1DIdedGu
	 TeaTmbVN8yjImqMJB26SZlePUEpw==
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: linux-xfs@vger.kernel.org
List-Id: <linux-xfs.vger.kernel.org>
List-Post: <mailto:linux-xfs@vger.kernel.org>
List-Help: <mailto:linux-xfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-xfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-xfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-xfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3731.700.6.1.21\))
Subject: Re: [PATCH 6/6] doc: document the test hooks
From: Murphy Zhou <jencce2002@qq.com>
In-Reply-To: <20261125212823.3389430-7-zlang@kernel.org>
Date: Fri, 11 Dec 2026 10:40:19 +0800
Cc: fstests@vger.kernel.org,
 Andrey Albershteyn <aalbersh@redhat.com>,
 cem@kernel.org,
 Dave Chinner <david@fromorbit.com>,
 linux-xfs@vger.kernel.org,
 linux-btrfs@vger.kernel.org,
 linux-ext4@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
X-OQ-MSGID: <DE54171F-C15A-4991-9FD1-76A8204557B1@qq.com>
References: <20261125212823.3389430-1-zlang@kernel.org>
 <20261125212823.3389430-7-zlang@kernel.org>
To: Zorro Lang <zlang@kernel.org>
X-Mailer: Apple Mail (2.3731.700.6.1.21)



> On Nov 26, 2026, at 05:28, Zorro Lang <zlang@kernel.org> wrote:
>=20
> Add README.hooks describing the hook events, modes, the context hooks
> receive and the limitations, with examples for both modes.
>=20
> Signed-off-by: Zorro Lang <zlang@kernel.org>
> ---
> README.hooks | 156 +++++++++++++++++++++++++++++++++++++++++++++++++++
> 1 file changed, 156 insertions(+)
> create mode 100644 README.hooks
>=20
> diff --git a/README.hooks b/README.hooks
> new file mode 100644
> index 00000000..66cd4ddd
> --- /dev/null
> +++ b/README.hooks
> @@ -0,0 +1,156 @@
> +Hooks
> +=3D=3D=3D=3D=3D
> +
> +Test hooks let you customize a test run without modifying fstests.  =
Each
> +hook is a script or executable that 'check' runs at specific points =
during
> +a test.  Register hooks with the --hook-pre-test, --hook-post-test, =
and
> +--hook-post-result options:
> +
> +        --hook-pre-test =
path=3D/path/to/script[,mode=3Din|out][,match=3D<glob>]...
> +
> +Each option can be repeated; hooks run in the order given.  Without a
> +match pattern, a hook runs for every test; otherwise, it runs only =
when
> +the test name (e.g. generic/482) matches at least one of the glob =
patterns.
> +Match patterns cannot contain whitespace or commas.
> +
> +Note: Relative paths are resolved from the fstests root directory =
($here).
> +      Tilde (~) expansion is not supported; use $HOME or an absolute =
path.
> +
> +
> +Events
> +------
> +
> +pre-test
> +        Runs right before each test starts (once per iteration when =
using
> +        -i or -L).
> +
> +post-test
> +        Runs right after each test finishes, before golden output
> +        comparison, passing the test's exit code.
> +
> +post-result
> +        Runs once each test's final result (pass/fail/notrun/expunge) =
is
> +        determined, passing the result and runtime.  It runs even =
when no
> +        report format (-R) is requested.
> +
> +
> +Modes
> +-----
> +
> +mode=3Din (default)
> +        The script is sourced in a subshell and has full access to =
the
> +        test environment (devices, mount points, options, and fstests
> +        helpers).  It should define hook_execute(); scripts without =
it
> +        are silently skipped.
> +
> +mode=3Dout
> +        The hook runs as a standalone executable (written in any
> +        language).  It has no access to the test shell environment or
> +        fstests helpers; instead, 'check' passes the hook context via
> +        arguments and environment variables.  Requires env(1), and =
the
> +        hook file must be executable.
> +
> +
> +Hook context
> +------------
> +
> +Both modes run hooks with the same basic context:
> +
> +        $1              test name (e.g. generic/482)
> +        $2              status: test exit code (post-test), final =
result
> +                        such as pass/fail/notrun/expunge =
(post-result),
> +                        or invalid (pre-test)
> +        HOOK_EVENT      the event name (pre-test, post-test, =
post-result)
> +        runtime         test runtime in seconds (post-result only; =
invalid
> +                        for pre-test and post-test)
> +        cwd             $here (the fstests root directory)
> +        stdin           /dev/null
> +        stdout/stderr   appended to $seqres.hooks
> +
> +In addition, mode=3Dout hooks receive the following 'check' variables =
in
> +their environment (mode=3Din hooks already inherit them).  =
Unconfigured
> +variables may be empty:
> +
> +        FSTYP section iters
> +        TEST_DEV TEST_DIR SCRATCH_DEV SCRATCH_MNT
> +        MKFS_OPTIONS MOUNT_OPTIONS
> +        RESULT_BASE REPORT_DIR seqres seqnum
> +
> +Hook failures are logged to $seqres.hooks and never affect the test =
result.
> +
> +
> +Examples
> +--------
> +
> +Trace a single test across multiple iterations with trace-cmd =
(mode=3Din):
> +
> +        $ mkdir -p $HOME/wrapper
> +        $ cat > $HOME/wrapper/trace-start <<'EOF'
> +        hook_execute()
> +        {
> +                trace-cmd start -b 8192 -e xfs\* -e xlog\*
> +        }
> +        EOF
> +
> +        $ cd /path/to/xfstests/
> +        $ mkdir -p hooks
> +        $ cat > hooks/trace-stop <<'EOF'
> +        hook_execute()
> +        {
> +                trace-cmd extract -o $seqres.trace.dat
> +                trace-cmd reset
> +                trace-cmd report -i $seqres.trace.dat > $seqres.trace
> +        }
> +        EOF
> +
> +        $ ./check --hook-pre-test =
path=3D$HOME/wrapper/trace-start,match=3Dgeneric/482 \
> +                  --hook-post-test =
path=3Dhooks/trace-stop,match=3Dgeneric/482 \
> +                  -i 100 generic/482
> +
> +Report each test result to an external framework (mode=3Dout):
> +
> +        $ mkdir -p /opt/fstests-hooks
> +        $ cat > /opt/fstests-hooks/report.sh <<'EOF'
> +        #!/bin/bash
> +        case "$2" in
> +        pass)    outcome=3Dpass ;;
> +        fail)    outcome=3Dfail ;;
> +        notrun)  outcome=3Dskip ;;
> +        *)       outcome=3Derror ;;
> +        esac
> +        my-reporter --name "/$section/$1" --result "$outcome" =
--runtime "$runtime"
> +        EOF
> +        $ chmod +x /opt/fstests-hooks/report.sh
> +        $ ./check --hook-post-result =
path=3D/opt/fstests-hooks/report.sh,mode=3Dout \
> +                  -g quick
> +
> +Keep a hook inside the fstests tree and use a relative path (resolved
> +from the fstests root directory):
> +
> +        $ cd /path/to/xfstests/
> +        $ mkdir -p hooks
> +        $ cat > myhooks/pre-greet.sh <<'EOF'
> +        hook_execute()
> +        {
> +                echo "running $1"
> +        }
> +        EOF
> +        $ chmod +x hooks/pre-greet.sh
> +        $ ./check --hook-pre-test path=3Dhooks/pre-greet.sh =
generic/001
> +
> +Run a pair of out-of-process hooks on every xfs test with a glob =
match,
> +repeating the same option (hooks run in the order given):
> +
> +        $ cd /path/to/xfstests/
> +        $ cat > hooks1/notify.sh <<'EOF'
> +        #!/bin/bash
> +        echo "$1 finished with status $2" | logger -t fstests
> +        EOF
> +        $ cat > hooks2/save-log.sh <<'EOF'
> +        #!/bin/bash
> +        cp "$seqres.full" /var/log/fstests/"$seqnum=E2=80=9D.full
Since mode=3Dout, can this script access $seqres etc?

Thanks for the examples!
> +        EOF
> +        $ chmod +x hooks1/notify.sh hooks2/save-log.sh
> +        $ ./check --hook-post-test =
path=3Dhooks1/notify.sh,mode=3Dout,match=3Dxfs/0* \
> +                  --hook-post-test path=3Dhooks2/save-log.sh,mode=3Dout=
 \
> +                  -g auto
> --=20
> 2.56.0
>=20
>=20

