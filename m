Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797800597;
	b=I7705jOYVP8TCbHKg2ayNk3m34MKlqdM/KyLjfZ4EphRxP63RumGf1xWmoJwztbzdwok
	 kJWbZKt/uvtT9xoh8nUI+9LccH7kUWXZl1HaabV4CGhbSTnIuXLJAkba+IhwAXg5hi0XZ
	 tfuFxM7GJDjadwOtUomkSY5/7C6covupXUgcGkNEiZqYTfZhPb8YPTgTrcnU/B5njyecg
	 rYMdVQcKdvol13E6GUNGxHWFtfu0AodyUNlMTcAL5u24mErDqkajlXnBLznG4lUx2yp5W
	 7M6vKSNQWfJhsBxzKiHznsa7wIdq+A6Z7WmepHdUKnPW2K0Y/KZXv9UtW/hSqZN/Hvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797800597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mW4lAwWJ0s81vVpJ7f0AmwRcArI3tNZfGKF+6t0FFEk=;
	b=s7XcwtDEcBlMQNFJWKZMxPOz+kx3tkjEJikxczuEKrCHYu5K6Ksv8Q6qp+rYsqX4yxhH
	 Xk8GPGUF4ueArKnbmBEb/1YZctWWP1WDDNy3GZc7OZjlRGg4j58P/DrCz4FKOrcJBfYKs
	 8lui5f5X8QFG3ICWtJD5AxVCfz/CYaLQaN7nCW+0AjeMxwaDYIELHrZ07q7mRm7OO9HCD
	 hEX5D/saDdvpqz8n+BGTIKFzarqxs0DUeJF07WFxYONYXrOAncZo5PQ5NTIQ+AbYBi+Nw
	 OZ0y9OFYGaqYyXJ0zDUQy/aD2OM4hTTxr7BXKlLf5TRBGdrGPcqCxPJ4Oj55SmLwJZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0YHIgsT9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 016F8606A333
	for <linux-sctp@vger.kernel.org>; Sun, 20 Dec 2026 21:03:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 016F8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0YHIgsT9
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-89d6bd67045so1109774b3a.0
        for <linux-sctp@vger.kernel.org>; Sun, 20 Dec 2026 13:03:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797800596; cv=none;
        d=google.com; s=arc-20260327;
        b=ReEBHK0aQcy46Y2nuViCtSXrrYyUGMB0ASAEE0y3zZP/lKCtzM0fVJGIEsjDKouroH
         +qj33T8Zl2Wvlde/TQ76SRz2ZWa0728Fxr0TogdhYM2aOEAnp336Ka5HefYStPq/b9uE
         Jv9LB6z+FVb12qS1c+79TeWUSD1TOLcAXBu84/2HW+MKHNZ18QalwMpBA2CwnIfKmFhQ
         HvkzFl0rAL3w0XJ8imqfPzRal3kGAfvmjyfZTDTEorAEVfXs3R8ajmBF9DbH3jkN9XJx
         ptn6VUA2SPNGEnixgW32WjtMFAwMpiwv1qBlVAu69CfWiKA7pjIELKUXQRKb6TzyPe5J
         ql4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mW4lAwWJ0s81vVpJ7f0AmwRcArI3tNZfGKF+6t0FFEk=;
        fh=kIXRUCihRPRfTcl/zbXYXr1MQAP08OWSk3UfZ4a4sm0=;
        b=iw57RHiw7/vPtEq01jxyiyQ0cl3tAYQYyLqGxXQ94wfhgbrmimfaW5vwL5Bg7KeSkC
         xrSz9v8UHRzSbwK27lD7Dggj09FVDWMV8pHp/wG+RbULaiCkRsNNjltO9eZyngpKrjku
         Yjr796aJ3mdsTfS+D/51AaLhGLi+HAdk4BC8nNlSkmgdGY2A94jreASTvDA0gYXdxTlu
         JGya7lJgok3OO9uM/GucKt1EJ6PV6dwEa8zHMQUtAkYGkRT/q/94KEXJ2uoZejlYl4Zn
         D2B9M2xm7+ZFqXY2KqqautJKzaD1VV4f7ie03vCaG/HEg9xli1WGeHuhJIZZE6OqsRav
         aZbg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797800596; x=1798405396; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mW4lAwWJ0s81vVpJ7f0AmwRcArI3tNZfGKF+6t0FFEk=;
        b=0YHIgsT9sb0LpWTviyC7rrwyd24VwuCwgknYgVjbKorU67ZnkJCamX7EAPBhpDGAzM
         D4rAKRTSCLHFel5mPVUcfubeCJNejvwbcHeSNGgTTEEna0FZyXex8JEj+T614JPToXob
         CRyxdN7PGgQQ3BlDKlM1XVNCyOsF8JlP61FDaMOCN2GJJtu1fdZ9t8w28rl80nFqs5F3
         iXrECdZRso0b26ClNeeeeRCcfpbcunCGZa+IHhyi8BhIUxRod3UMz6jz5S7goj4u/msO
         Iks5bUQR8lfwFbhSVAxhYKP+iwk4meddhAUc2N1CmLTMx4y/E8hs8cDurqCSubvzZsNg
         3xzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797800596; x=1798405396;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mW4lAwWJ0s81vVpJ7f0AmwRcArI3tNZfGKF+6t0FFEk=;
        b=iloQa7/VXaGNa4bdizlnhdmbpdyjKa7ErLUZ9VerqyLrgv/UmeJLDu5Q6/7xkMqJfw
         M4WBlcCJdC6quoru/a+foMbX6okN1jkQ291cuOOZ3uiQFAjf73sB1KmTFfG2b4dRzDw4
         rfMQ8kPrvJddAiL8c/0wcG3ZUiPfi5+pyv/gLoKqTpKzV8WCIjrRckHUYrN7dCMLGR6l
         iDTsmsMvgvVQI6LjtIjNYliCui3RwVgFFEruPYytMI6HXTOdOpebgTv3TmBR3Ao5fgt2
         f1xm7JHh+91Oa9MD/dX+qA+WxWnWiHJ8JW4IW4GiFxd85Tv9Xh8wlbPtTvoL7VH94ckD
         GVnA==
X-Forwarded-Encrypted: i=1; AL+hErHObtIs/NV76i5X3WBJpIJFC+O5Nr4B2GWQ1WDlMISuIGKh4uTJUOtNQYc6qxCRY0FXjeHEBIPKhIyA@vger.kernel.org
X-Gm-Message-State: AB4q+uHem0WAoB541rW9Lvz/5d6OCtmsKsRUKiN5fEzfgbZDxzhKH8mI
	X+/6+upRYNTFqM+hgnIcWSF5VfHjRvRsj2UpJJVMwr4/w2Y1yQ2V1uf5NIt4MLd+ApUvPssizuH
	c1bC1ndTTqz4p9cKrVHoT9PHUx1DTXo0=
X-Gm-Gg: AZFdTZdiEwmdeGKw9WIlPJmroZY/kp7FCdiBn9Ut8okc87xbkpRPLQz3Y7cYeJn2Hs9
	MIcf0aFY0dHLwqlHTttqDUHu3Liwid6pen5CyrqnuB4hz9HUKCVBQBKTTeSIkO1+Wr9JkCDSXKN
	WyfppqyWpw32OCKDzqzG/ysEoPZeygg2+yzGOTl4ZQvklxWJKfWLVRIUJIiLn0/DJM7n5nWXMFM
	5ORnidlxFs19LOmgO3UfApwZbOl5mkB8J0C8KF5pEtCkxV2afXnU/IMooo9/beRFhgcFNFYOaxk
	idscVHDXA0u/MUQhJBOXRD/kgzJ/CPuhoFyoIgSaQRI6X+wS/nVF1hAbfZu8TEnSG+P0Hiqr/se
	+Zr5LBHdJ7J/KEOsn7l8TBLOPKHi6ozPxPstyFjJ5m33g1jCBPnCzY0PRHOas2XLHNX5ynC6lPt
	Cs1H+oYACmE3yUfz8EAHgdNZGPZoz5KFWIP59yjHkSK5GIODwipryL5uUwvg==
X-Received: by 2002:a05:6a00:189c:b0:8f2:2d23:345e with SMTP id
 d2e1a72fcca58-8f240bd8b38mr3718307b3a.44.1797800596127; Sun, 20 Dec 2026
 13:03:16 -0800 (PST)
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211171106.2775243-1-irogers@google.com>
In-Reply-To: <20261211171106.2775243-1-irogers@google.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Sun, 20 Dec 2026 16:03:04 -0500
X-Gm-Features: Aa3M54qcJIvVJLzmvuC0KAHRk6gECdW2U9UM2PZhYgn1CSHoCkpL2SajMZSF6ZM
Message-ID: <CADvbK_dnLKzjrNqTk++CDsw__s0YhJ3dBG6zgD+DzVLqf-QiAA@mail.gmail.com>
Subject: Re: [PATCH net v4] sctp: Fix uninitialized new_value in custom sysctl handlers
To: Ian Rogers <irogers@google.com>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, linux-sctp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 12:11=E2=80=AFPM Ian Rogers <irogers@google.com> wr=
ote:
>
> proc_sctp_do_rto_min(), proc_sctp_do_rto_max(), proc_sctp_do_auth(),
> proc_sctp_do_udp_port(), and proc_sctp_do_probe_interval() point
> tbl.data at an uninitialized stack variable new_value before calling
> proc_dointvec() on writes.
>
> proc_dointvec() can return 0 without writing to tbl.data, for example on
> a zero-length write (*lenp =3D=3D 0) or a write at a non-zero file offset
> ignored by proc_first_pos_non_zero_ignore(). What happens next depends
> on stack auto-initialization:
>
> - With the default CONFIG_INIT_STACK_ALL_ZERO=3Dy, new_value is 0, so a
>   zero-length or non-zero-offset write silently resets settings to 0:
>   proc_sctp_do_auth() sets auth_enable to 0 (disabling SCTP-AUTH),
>   proc_sctp_do_udp_port() passes its SYSCTL_ZERO lower bound, sets
>   udp_port to 0, and calls sctp_udp_sock_stop() (tearing down active
>   SCTP-over-UDP tunnel sockets), and proc_sctp_do_probe_interval() sets
>   probe_interval to 0 (disabling PLPMTUD probing). rto_min and rto_max
>   return -EINVAL because 0 is below their lower bound.
> - With CONFIG_INIT_STACK_NONE=3Dy, proc_sctp_do_auth() stores
>   uninitialized stack bytes into net->sctp.auth_enable and
>   sctp_sk(sk)->ep->auth_enable (leaking them on the next read), while
>   the other four handlers return -EINVAL or apply stack garbage if it
>   happens to fall in range.
>
> Address all five handlers without introducing data races or stale
> writebacks on ignored writes:
> - Replace proc_sctp_do_rto_min() and proc_sctp_do_rto_max() with
>   proc_dointvec_minmax(), which validates against extra1/extra2 and
>   leaves the target unchanged on ignored writes.
> - In proc_sctp_do_auth() and proc_sctp_do_udp_port(), return early on
>   reads (!write) and hold sctp_sysctl_mutex across new_value
>   initialization, proc_dointvec(), and the conditional WRITE_ONCE() and
>   control-socket update so concurrent writers cannot desynchronize
>   net->sctp.{auth_enable,udp_port} from net->sctp.ctl_sock.
> - In proc_sctp_do_probe_interval(), return early on reads (!write),
>   initialize old_value and new_value via READ_ONCE(), and only update
>   the sysctl with WRITE_ONCE() when new_value !=3D old_value.
>
> Converting other readers of these net->sctp fields outside sysctl.c to
> READ_ONCE() is left for a separate change.
>
> Discovered via Clang's -Wconditional-uninitialized on an x86_64
> allyesconfig build; Gemini assisted with triaging the warning, drafting
> the fix and commit message, and writing the QEMU test scripts. Without
> this patch on an unmodified kernel booted in QEMU (built with
> CONFIG_INIT_STACK_NONE=3Dy, no kernel modifications or error injection), =
a
> zero-length write:
>
>   fd =3D os.open("/proc/sys/net/sctp/auth_enable", os.O_WRONLY)
>   os.write(fd, b"")
>
> corrupted auth_enable from 0 to -29894, and the same zero-length write
> or os.pwrite(fd, b"1\n", 1) returned -EINVAL on rto_min, rto_max,
> udp_port, and plpmtud_probe_interval.
>
> Build-tested with LLVM=3D1 W=3D1 (-Werror) and -Wconditional-uninitialize=
d.
> Runtime-tested in QEMU with CONFIG_INIT_STACK_NONE=3Dy,
> CONFIG_KCSAN_STRICT=3Dy, and CONFIG_PROVE_LOCKING=3Dy: all five sysctls
> preserve their values across zero-length and non-zero-offset writes,
> reject out-of-range and negative inputs, and pass concurrent
> read/write/ignored-write stress (including multi-writer contention on
> sctp_sysctl_mutex across auth_enable and udp_port) with no KCSAN or
> lockdep reports in SCTP. Also ran tools/testing/selftests/net/sctp_vrf.sh
> (all 24 IPv4 and IPv6 tests passed).
>
> Fixes: 4f3fdf3bc59c ("sctp: add check rto_min and rto_max in sysctl")
> Fixes: b14878ccb7fa ("net: sctp: cache auth_enable per endpoint")
> Fixes: 046c052b475e ("sctp: enable udp tunneling socks")
> Fixes: d1e462a7a5f3 ("sctp: add probe_interval in sysctl and sock/asoc/tr=
ansport")
> Signed-off-by: Ian Rogers <irogers@google.com>

Acked-by: Xin Long <lucien.xin@gmail.com>
