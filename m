Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797800561;
	b=c9HtODWRh87ETk05blu+xYmcEQWqyoe0ICwU+Fge8iB3BeSoliHLMwaeKIwYvtHajfKb
	 Clkc7jE5dhuGO0hFYvr/sxxAWgJtWzwMmBSWKKJsU1AHFGhWU0d7eEFOaTr9/HhhU/py9
	 B6BuYl6m0YJR8TCtAdB/SwF1n6RkWuXgb98jukVqCuKKlA+Mm8u0f6RncI58Ou8fSfner
	 rKpr4nAoyxdy9fg81NNuRT6ZZWj9D4uJumFR/4Wy7lnM7ma+8SzVyfE06knVibS3sCBF4
	 0q6v7DTFtg5/L7xudkJuvlVvFa9AAE+2HIVF5dCpUezybfTYnIS6RedqPtOyiRJ4NVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797800561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1Ur5jG6inSKeetRVg9hXoGlP6Kx7sG0wxLQb8unCL2s=;
	b=1oy0fr9kcg7SzuIQhUYXlenu/xwxTDDkCfux8eRa8sgMIqYnIhqdtoc0NYhv4B6XqAZg
	 DmZEnFjaTDA/KxrEI49ijBy1ka+Wk1zVaOTG4lXafuXVtcqcHiNb5Q6iU3jjZgB7zqUtY
	 iFZTRr2EZzI8zPe7deCDYvAdjVFIvyDfJGx2zPk24ywUmg46pf9qYYbCxaI0AoFooUFHE
	 kyFz+BEUvWAYmT+ZSG/xvohL6g0KsgIPtxroQN2XFmeFV16IrZxC6feUykKk1VpJfb+73
	 mPY7y1K5yYHQMcTsXAkCln9ITpPxY9LnNcOKYrV32wrzfD64gJQNaeo9fs7CDoUhpNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ZhhNIUP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E1E7606A333
	for <linux-sctp@vger.kernel.org>; Sun, 20 Dec 2026 21:02:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E1E7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ZhhNIUP
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so2453856b3a.0
        for <linux-sctp@vger.kernel.org>; Sun, 20 Dec 2026 13:02:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797800561; cv=none;
        d=google.com; s=arc-20260327;
        b=InPdSwyxpqhr7VRNNjwd+ZoX/cmnIQWkSsfAgBhv3uZ78QI3r6Vu6nUeBPIHxR1tOw
         Fdv6sg9O6TUGZj+Zr94h1jt3Q7a7nucsZV4V2geQJEH9gCuJyN3eMuonvjmKpsS8wvx4
         QWbrhUJ5PboXEIzfy5QvxTbHRLp6ZV33yGZ/JF8ktLy6tvJN9pBcUjqQyswrQAQu/ej/
         5VL0iBhi77UbwqhmzLtSVP5FFSdmBLhHWcFdhLVOVZwFwRsMPSwmtc67ewkS7SYSy4RB
         SJAByXyueHI5fsq7vco8X0HovKUvaFwQhqgTEpLsCbecXJlY7YlRZjZtp11MwIBnqJFM
         F2jQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1Ur5jG6inSKeetRVg9hXoGlP6Kx7sG0wxLQb8unCL2s=;
        fh=+DQWZEqjFQ6pbZ/bhQs5+LOGzTe0O/nSe/IJiWMRcps=;
        b=mIeyJa7nzzgVNSQ31SR8I73OS/MEeHDaFbxB7c3URd+PgO3Uncv2MoSdsGQTB049UL
         2ovANW+b/jyIkiMNH5E5ScKWQVn8DEC9tau4locseUHs8xsXP4Ysazu2d+xat+ubU+ZI
         1b1lMY0sSVOm402xs1cCCz7GRP9bDHMg5is94O2yN+NksKfAPheReqz5Efd1L9uj5mY9
         8DWBhGJQ73687q6huWHxqkPrRW0XAtWwjWgVvAo/sTFBzk+zYoEU1uji3uc8MxVDQ2Qu
         HbCaD9DFL/Mquqdf9M2yCeK4t7nwAkFcy5qPEIETjF9ghARzPnT36aETMl39n5aPPGeO
         cspA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797800561; x=1798405361; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1Ur5jG6inSKeetRVg9hXoGlP6Kx7sG0wxLQb8unCL2s=;
        b=0ZhhNIUPc1JLNaBovpUPR4Mtj32Pra4tHp/qPgHQf/AqkIgbTExJ0w1bF73q27wKMl
         1Px2hXrvEa5uT+ZufTVrxxa93FI5sHV+eySV6H9NwJ1zI8HYDxs9DB2W2ZguKw7XzVa1
         CUvQUARCHAVubdpvY6gs4yZHe8gWnuv1VL7O8Pk3btIj/1kfJo23DcZQz9kcdYnzA17f
         J8U4sVMJj+jtj6npmUrb33PGpjrrfjZiUtMAVyPeX8XQudlHGoRJkHvnrv95cXHnISNG
         JCxhHhZPImKB7sL6cz+BcnQWDGiRcMjBM8HsOX3+IVDvb1HYojvU6D8z/YlLHZouKQWe
         MLGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797800561; x=1798405361;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Ur5jG6inSKeetRVg9hXoGlP6Kx7sG0wxLQb8unCL2s=;
        b=2PYIrNKYZLk5diQZSXjpcJ3gYOKyHZdcW4chGxuO9dtwAC+VHw/B2YyrFItDBEHyn/
         x6h70w9YmCZBx50wMA8C98Hj9WuurXKoAPx2+H4BVxycqSfoInDF48uY54Zw/xLhCb1R
         nEpJLwOFKfkK6ZSeqZzwdLaC/7/8bIg4SnvrSSjzPiSfosYn9vYBIKHY7s5RLZq85T1e
         jyvsOcbV8jp0pXiOP7saVCGjh2lDHv6JbpZhE5aRj+ELhYHSyUuPKhIM9rlIdQEQVuQ4
         33Feq54Qny8rnAhxXwcnzB/3p1GcxoG1iRW7Om3PWlIwdkz0JyhshHQrZsty66KUJmP1
         zEBA==
X-Forwarded-Encrypted: i=1; AL+hErHcrlGglfein/IGbmDgW8p/H2O4oJkAwmjdZFU6Gv9k2yZpgzz9uGJaZFBMA8eMHToqoj1jkQlrPR5t@vger.kernel.org
X-Gm-Message-State: AB4q+uGbonKQYLyOTbwmPxwxvjM/mPw9h7A79Ax41kHCqInHBDsNMY9I
	IkpWFCHo08cpLexoP+SftmnvWUPYqYYFOmNHq9Tr+1MyuFRVojqu8SKmE/2vjGsnKICn3HyTKLn
	QV04YYKfISNGJJZwKhFjcZho/1PdBXF0+w4fV
X-Gm-Gg: AZFdTZcm6cTgaXDP3AqwBjBOtMAUXgK9Ep3xCyp5RMhczChl9Amaje0l5hJ+AwY1me9
	qNWleyn089f7e8vP2rJuEY3JmKPhoevSQVcBfakLJURQOeskSGHOzzwJOE0SdVA7erBWrH3ghXF
	6brjAo/VfG+ZGRSdQIO0dfix7LzHwDSugKj7itsyqzzGuYbwXl/m7goEahHeyZ0d1REYd/sn0GQ
	8uljwayq6tbVDw2I2DyuJBxHYCSmNk9ZdA2zhPwHkzDATi3Dzzcl8xUmU559TDxUOuk9Dnvbqsh
	eRp/CoM49jhLmhvciuWTTkHZXIQb8wFpD/X4wxlHczz1hNmyuxAac3SniUvW4pWBk9GEtJHAGHp
	jf17g7sMVXPTSfXmPPqkPwh5mw9ghyoXQeCvOIomyPop4JT4rjEpQnqANX3y0CM0MeiyHOt7OQY
	mG29lBI0NkMcGSgHYAKrJVhIPi5DH6pQfcLO00ZHNZTOSKsX249ydR5UNTXw==
X-Received: by 2002:a05:6a00:22d6:b0:8f2:3b60:ff69 with SMTP id
 d2e1a72fcca58-8f246112f12mr3518646b3a.58.1797800560525; Sun, 20 Dec 2026
 13:02:40 -0800 (PST)
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211171106.2775243-1-irogers@google.com> <179735577218.3136.8749780307737485830@kernel.org>
In-Reply-To: <179735577218.3136.8749780307737485830@kernel.org>
From: Xin Long <lucien.xin@gmail.com>
Date: Sun, 20 Dec 2026 16:02:29 -0500
X-Gm-Features: Aa3M54pLywqvPZ4C3PPIasFX0wfidWiJi482v8RnvipePq0f_QmP4Dq_EbjgDrg
Message-ID: <CADvbK_cXEga9xeAfqeatXwwKChsQpJ6ZZJw2BOKvT3YyKWc24w@mail.gmail.com>
Subject: Re: [PATCH net v4] sctp: Fix uninitialized new_value in custom sysctl handlers
To: netdev-bot+sashiko@kernel.org
Cc: irogers@google.com, marcelo.leitner@gmail.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, daniel@iogearbox.net, linux-sctp@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	elkin@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 12:29=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wr=
ote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] In net/sctp/sysctl.c, proc_sctp_do_auth() still parses
>   net.sctp.auth_enable with plain proc_dointvec() and no bounds, so it=E2=
=80=A6
>
> --
>
> sctp: Fix uninitialized new_value in custom sysctl handlers
>
> This patch fixes five SCTP sysctl handlers that pointed tbl.data at an
> uninitialized stack variable before calling proc_dointvec() on writes.
> rto_min and rto_max now use proc_dointvec_minmax(). The auth_enable,
> udp_port and probe_interval handlers now set new_value from the current
> setting and return early on reads, and the auth_enable and udp_port
> writes are serialized with sctp_sysctl_mutex.
>
> > diff --git a/net/sctp/sysctl.c b/net/sctp/sysctl.c
> > index 2b94c211427de..1d89cb786be90 100644
> > --- a/net/sctp/sysctl.c
> > +++ b/net/sctp/sysctl.c
>
> [ ... ]
>
> > @@ -492,30 +434,30 @@ static int proc_sctp_do_auth(const struct ctl_tab=
le *ctl, int write,
> >       struct ctl_table tbl;
> >       int new_value, ret;
> >
> > +     if (!write)
> > +             return proc_dointvec(ctl, write, buffer, lenp, ppos);
> > +
> >       memset(&tbl, 0, sizeof(struct ctl_table));
> >       tbl.maxlen =3D sizeof(unsigned int);
> > +     tbl.data =3D &new_value;
> >
> > -     if (write)
> > -             tbl.data =3D &new_value;
> > -     else
> > -             tbl.data =3D &net->sctp.auth_enable;
> > -
> > +     mutex_lock(&sctp_sysctl_mutex);
> > +     new_value =3D net->sctp.auth_enable;
> >       ret =3D proc_dointvec(&tbl, write, buffer, lenp, ppos);
> > -     if (write && ret =3D=3D 0) {
> > +     if (ret =3D=3D 0 && new_value !=3D net->sctp.auth_enable) {
> >               struct sock *sk =3D net->sctp.ctl_sock;
> >
> > -             net->sctp.auth_enable =3D new_value;
> > +             WRITE_ONCE(net->sctp.auth_enable, new_value);
> >               /* Update the value in the control socket */
> >               lock_sock(sk);
> >               sctp_sk(sk)->ep->auth_enable =3D new_value;
> >               release_sock(sk);
> >       }
>
> [Severity: Medium]
> Since proc_sctp_do_auth() is being rewritten anyway, should the parsed
> value be limited to 0 or 1 here?
>
> proc_dointvec() accepts any int. The auth_enable entry in sctp_net_table
> has no extra1/extra2, so values such as 2, -1 or INT_MAX are stored
> unchanged in net->sctp.auth_enable. Documentation/networking/ip-sysctl.rs=
t
> describes auth_enable as a BOOLEAN that only takes 0 or 1.
>
This is a pre-existing issue.

We can improve it in a separate patch.

> The endpoint field is a 1-bit bitfield:
>
> include/net/sctp/structs.h:struct sctp_endpoint {
>     ...
>         __u8  ecn_enable:1,
>               auth_enable:1,
>     ...
> }
>
> So after "echo 2 > /proc/sys/net/sctp/auth_enable", the sysctl reads back
> as 2, but the control socket gets ep->auth_enable =3D 0.
>
> sctp_endpoint_init() copies the value into every new endpoint the same
> way, so sctp_auth_init() is skipped:
>
> net/sctp/endpointola.c:sctp_endpoint_init() {
>     ...
>         ep->auth_enable =3D net->sctp.auth_enable;
>         if (ep->auth_enable) {
>                 if (sctp_auth_init(ep, gfp))
>     ...
> }
>
> sctp_auth_chunk_verify() still checks the untruncated value:
>
>         if (!net->sctp.auth_enable || !asoc->peer.auth_capable)
>
> As a result, the netns-level and endpoint-level views of AUTH disagree.
> For comparison, sctp_setsockopt_auth_supported() normalises its input
> with !!params->assoc_value.
>
> The unbounded parse predates this patch. However, the commit message
> says the sysctls:
>
>     reject out-of-range and negative inputs
>
> Is that accurate for auth_enable? A write of -1 appears to succeed and
> read back as -1.
>
> Would parsing with proc_dointvec_minmax() and SYSCTL_ZERO/SYSCTL_ONE
> bounds on the temporary tbl, or storing !!new_value, fix this?
>
> >       mutex_unlock(&sctp_sysctl_mutex);
> >
> >       return ret;
> >  }
>
> [ ... ]
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261211171106.2775243-1-irogers%40google.com
