Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798652641;
	b=1J5ucuavwos+54RL0d/fjaHu5gnlhQYZnuvxz6D6lkhbGAAHL2aMT6KiaVKVwcV42YmQ
	 5ACqbprQBFnXStnwQoLZhnai0vnTfQk6aCPA5IjLApxwxRfqwq/CwoUeiaV1mQWmLaikc
	 x2dFy4aZEuyyyGJG+mID2e9JlA5U/fCqGloDB0OlAzxKgscUschoBdWjg3DTbxOTsEqpq
	 BmAn7NC7iz0GUgKmxFCETLGFdr4VwuA6mdPkSkAyqRk87QCn/1qyWnyoySX0FFbVaseKk
	 ByJqePpGv1aW9w4ap8jG/EJdg0FjpOCzlgowg65riK959lPOmFJn0ArTQKr/bmLScjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PoiFCKCi6xytRe9oBXKwspWsNhe2aDkuRE0mN3aZ5vw=;
	b=X1njqmHYUx+59vYN3xVHvN6qaz9xjGHUlqF6akBC9lHmus/IwZ/eJqhHEmdSX1AcKu+W
	 bDAXrfVUXRE2AKJzml1FCGa7GulTprDAg1h2IC1A41n+2EO/XzR9W6g3POEbJpBO8ABgR
	 37xxY7jJZPwuESDcXZ7f7JBZSD26zcpHHB5vS7dKscCkQLHthfLUizKRCHBhNWmyPJ/KN
	 G+XKblCqUXecerB+wFbO2Ux4wD4+MuYVXZJiiCqkv4rezIN8jGO+i88MuO6R2xAhIhAe2
	 VKMmJe7G7bTu8YaTauplCJuS4/xPxUR20528xrazXFjx7eNyUa8Dw0MpiHE+3zcGAAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nBhw3wgn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3058606A683
	for <linux-sctp@vger.kernel.org>; Wed, 30 Dec 2026 17:44:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3058606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nBhw3wgn
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8f24950ad78so2981547b3a.0
        for <linux-sctp@vger.kernel.org>; Wed, 30 Dec 2026 09:44:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798652640; cv=none;
        d=google.com; s=arc-20260327;
        b=HGML8TSImzkuqR+gvedVCan4xxiaJjRAMGMSKRJOF+zgQIu4sLz1kBzIXJw+2kNzI1
         /XUD5ET2wZtUQusajqguzO1PGcWUK3tafdVh80Hvg/mVhvXPsnfNAf99cs/KfFWJYlKE
         SGhRQbkwFG89M5sgGGMj3GQode5buKN6Ldh0mhUPN3HJvKWG2gc8doYrFlXkN0PNE8zX
         ZDO7cbjV0vPlxJttruZpB3KaiWtssTx/rcxvSzs4zf6rdLKfJkekvTe5w+2S66jrKkAy
         hjtyXkNr2tHd16KbCBoZHIYYfiR+A4pYjV2tlbKDMqrkrSGaWgOx1GYvAWaUMp2eiDWc
         h/Bw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PoiFCKCi6xytRe9oBXKwspWsNhe2aDkuRE0mN3aZ5vw=;
        fh=EiGLXg1zE4ja3hat0C7rjQOqimjF6JKevrYi9daCWY0=;
        b=jkbkJZihQySRYekxA7XGcs9TW5LtJM72Z1nWfGOHb73lZzVE06MSHE1IUo2/ONAHMq
         Et000Ag6vcYsMD7n3mbtVboYYywMctDclEEBQk4FjrixAi9FVCvrR8JUUqQUJ2KcuUtM
         WtBQGtRd7OoCrMdd0Yr+B9WC8T9Ley5x7ecp3CulyTB3cxTxIjKILn/VHkHrTvJ7pqEe
         i8ngjdHwx1UXlyhKgD/mP2/2e4kENFlnLBMoSBNwTJW/dj3uQ1csjI9/YtCswGQPtpG4
         hpUp2iHcgkLVPlbwh3vg9AZPwdzwmpcQGjcH9AUgtJx0TdFHWg6JNw9SP+dt6HKU/cD6
         a+Bw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798652640; x=1799257440; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PoiFCKCi6xytRe9oBXKwspWsNhe2aDkuRE0mN3aZ5vw=;
        b=nBhw3wgnO4Te0SaC02TaHFuN8OvJCM7rh7YK9Inwd5Xzu32E06ML4ooT5zVrtrV5Tq
         wrWnBC6CDGoZzk9caM++lUdR1I6MxKVcyORRyHHek66wuwE7226eHtTyXB95oKkGHEkn
         jkjrpEmono/l10akZdwVtpu3JfUOjcMNDRll8AHBWPmtYfTBnXgYlmsIFdxBCEsGawbu
         xH8sv3BNLnU9qbBooydn1JoLgY+Thq9N0MuNZW9WSuyHmQDdaJ9vme0Be22+Q/8IuzqS
         Nqrc0Uk3ZX2RT0/LHEskAUONh12wk9hh4fr8kemBDBflZn/4OCKAZ3HU9h8vE9nwZ2Rv
         Bsig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798652640; x=1799257440;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PoiFCKCi6xytRe9oBXKwspWsNhe2aDkuRE0mN3aZ5vw=;
        b=FnG/9u4pKbJiOnMAxoUE0Mql8vOOquuasgLe1qMZwb+w55u6ecsaONF5dil4OWOA7B
         tMZux2xSEiiZ3uTITLX5UJmd6SfHw8NoowjdAoZDnYSomdGApPMlTg9cojYnZUDlNSz/
         FIY+dhHJTkDX9ZnwM8BrU6JWfRx0GNX77tZs4l+oLf05lSdGOsSQlkyxBPyecV2FbtfO
         KTp5OG5J9Y1SaoWUoF6Qx6nY0rz1Rfk/pn0zGzLGv0xfwO8imrbyYQpRovC2EV8gLcSF
         4Rwgs50ktSOLxDmE0AWgrNnlqjSsx0j+3QSlWCflSoJv9rRgJd7LdiFTNX5opr4i4ien
         zHyg==
X-Forwarded-Encrypted: i=1; AL+hErG+DoDOrUK1l3hWaYzBaLbvirCXxXgxwJvJ++eIFV2s2HRacy61eEEq1blL+FbMi+PZUOk1DzeGfK/q@vger.kernel.org
X-Gm-Message-State: AB4q+uHvB9Z1ExX/R1M7VaB6mr03nuVSnQc5PWWjh23BWwn4jYoET7lq
	eTky6WtAKilLPJ8M5u85Mxrvy3+hBdvIMQG78sYh5z3JOFKeaXwNJRFCxr1CBaKUy89gsYWT0Sp
	ozPlTqqtqx78EHxqRTGN9h4iHEHttzck=
X-Gm-Gg: AZFdTZdYIBZl6vxzOLfPhyeWXEKfx29dLaUWoyTTtQAfv27Kf7lLi4A/By0/uryHLzm
	hUQTzcg18TB30eECCHv/Tv1LhZ3Hpy0uhnP0/XkV1i9QipNYPvgg9i5HRYulgZKIWC28cFSY6/1
	82LYQ8WqHHKt0hNWCig92TkAZXgEGa60gt73+D7AcvPPt2ou5EUg7KDo9il8RCujiowGcusuUlN
	/51tIiBEoAckHXYa9ssWgwzdjFhSv780J+9j3qMyc4O14yx5/EWd5ldIInl77aFvJoQBQiYjlMt
	vrzxmWSKY0Xn09aCqYWX4WyNF0gdC5Z65khbxf/KUkfw7EYq3KyZSxwaMSQexpMqByK2g8SYnmZ
	7fvp3Lz8W3oIHDyMu1W2teZ7++oqg7QnoKwNfANMdyMpfSsG6i2ALqErcHBdwKirG0UWL7nERSo
	p6ssKb6m4ZDzWoWU6MUgvhrNo2ePM/73XpLL7WVuxHjam/Z2zHb9iMP2Vsjg==
X-Received: by 2002:a05:6a00:3d55:b0:8f2:288b:5e31 with SMTP id
 d2e1a72fcca58-8f274dc257cmr20975492b3a.35.1798652640095; Wed, 30 Dec 2026
 09:44:00 -0800 (PST)
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221180749.3849350-1-zhenwenliang@google.com> <179809258977.179043.971141033190390586@kernel.org>
In-Reply-To: <179809258977.179043.971141033190390586@kernel.org>
From: Xin Long <lucien.xin@gmail.com>
Date: Wed, 30 Dec 2026 12:43:48 -0500
X-Gm-Features: Aa3M54oKbTcomkHwnUCmRLchTQmUJOqfL6e4RgpKaMViqZMzBbmfZ0-K3A8b9ds
Message-ID: <CADvbK_fpvrE=-C2s4EQmaxzpbrFx4Fy-+dJQbLZFwZtDK9OiJA@mail.gmail.com>
Subject: Re: [PATCH net] sctp: set peer.auth_capable only with a valid key in sctp_assoc_update()
To: netdev-bot+sashiko@kernel.org
Cc: zhenwenliang@google.com, linux-sctp@vger.kernel.org, 
	netdev@vger.kernel.org, marcelo.leitner@gmail.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, wbriggs@cellusys.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 1:09=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 2 =C2=B7 Medium: 0 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] The patch fixes only one place where 'peer.auth_capable set but
>   asoc->shkey NULL' can happen, inside sctp_assoc_update().
> - [High] In sctp_assoc_update(), the patch moves the
>   'asoc->peer.auth_capable =3D new->peer.auth_capable' assignment from th=
e=E2=80=A6
>
> --
>
> sctp: set peer.auth_capable only with a valid key in sctp_assoc_update()
>
> This patch moves the copy of peer.auth_capable in sctp_assoc_update() so =
it
> sits next to sctp_auth_asoc_init_active_key(). It also clears auth_capabl=
e
> when that call fails. The aim is to keep the ABORT that
> sctp_sf_do_assoc_update() sends on failure from calling
> sctp_auth_shkey_hold(NULL).
>
> > diff --git a/net/sctp/associola.c b/net/sctp/associola.c
> > index c5d520c8d799a..76ff4ef24987b 100644
> > --- a/net/sctp/associola.c
> > +++ b/net/sctp/associola.c
> > @@ -1101,12 +1101,12 @@ int sctp_assoc_update(struct sctp_association *=
asoc,
> >  {
> >       struct sctp_transport *trans;
> >       struct list_head *pos, *temp;
> > +     int err;
> >
> >       /* Copy in new parameters of peer. */
> >       asoc->c =3D new->c;
> >       asoc->peer.rwnd =3D new->peer.rwnd;
> >       asoc->peer.sack_needed =3D new->peer.sack_needed;
> > -     asoc->peer.auth_capable =3D new->peer.auth_capable;
> >       asoc->peer.i =3D new->peer.i;
> >
> >       if (!sctp_tsnmap_init(&asoc->peer.tsn_map, SCTP_TSN_MAP_INITIAL,
>
> [Severity: High]
> With the assignment moved down, what value does auth_capable have when
> sctp_assoc_update() takes one of its earlier -ENOMEM returns?
>
> sctp_tsnmap_init(), sctp_assoc_add_peer(GFP_ATOMIC) in the else branch, a=
nd
> sctp_assoc_set_id(GFP_ATOMIC) all return before the new assignment. The
> association therefore keeps its old auth_capable and old peer_chunks.
>
> That old value can be 1 while asoc->shkey is NULL, if an earlier
> SCTP_CMD_PEER_INIT or SCTP_CMD_ASSOC_SHKEY failed during INIT-ACK process=
ing
> in COOKIE_WAIT (see the comment on the second hunk).
>
Not possible, see the comment for the 2nd findings below.

> An INIT collision from the peer could then reach the same crash site the
> commit message describes:
>
> sctp_sf_do_5_2_4_dupcook()      /* tietags case 'B' */
>   sctp_sf_do_dupcook_b()
>     sctp_sf_do_assoc_update()
>       sctp_assoc_update()
>         sctp_assoc_add_peer(..., GFP_ATOMIC, ...) fails
>         return -ENOMEM;         /* stale auth_capable =3D 1 */
>       sctp_make_abort(asoc, NULL, sizeof(struct sctp_errhdr));
>         _sctp_make_chunk()      /* chunk->auth =3D 1 if ABORT in peer_chu=
nks */
>         sctp_control_set_owner_w()
>           chunk->shkey =3D asoc->shkey;   /* NULL */
>           sctp_auth_shkey_hold(chunk->shkey);
>
> There is also a narrower case that this patch changes. Before the patch,
> auth_capable was overwritten with new->peer.auth_capable at the top of th=
e
> function. If the colliding INIT carried no AUTH, the ABORT was not marked
> for auth.
>
False.

The stale 1 is kept, but it can't reach shkey_hold(NULL). Old auth_capable
=3D=3D 1 implies a valid old shkey: shkey is set only by init_active_key() =
on
success, together with auth_capable, and is never nulled. So on the early
return chunk->shkey =3D asoc->shkey is a real key and the hold is fine.

> After the patch, is the stale 1 kept on these early returns, so that the
> ABORT now goes through sctp_auth_shkey_hold(NULL) where it did not before=
?
>
> > @@ -1186,7 +1186,16 @@ int sctp_assoc_update(struct sctp_association *a=
soc,
> >       asoc->peer.peer_hmacs =3D new->peer.peer_hmacs;
> >       new->peer.peer_hmacs =3D NULL;
> >
> > -     return sctp_auth_asoc_init_active_key(asoc, GFP_ATOMIC);
> > +     /* peer.auth_capable makes chunks listed in peer_chunks use
> > +      * asoc->shkey. Set it only together with a valid key, so the
> > +      * ABORT sent by the caller on failure does not need one.
> > +      */
> > +     asoc->peer.auth_capable =3D new->peer.auth_capable;
> > +     err =3D sctp_auth_asoc_init_active_key(asoc, GFP_ATOMIC);
> > +     if (err)
> > +             asoc->peer.auth_capable =3D 0;
> > +
> > +     return err;
> >  }
>
> [Severity: High]
> The comment states an invariant: auth_capable is set only together with a
> valid key. Only this call site enforces it, though. Can the same
> init_active_key failure still happen on the INIT-ACK path?
>
> In COOKIE_WAIT, sctp_sf_do_5_1C_ack() queues these two commands:
>
>         sctp_add_cmd_sf(commands, SCTP_CMD_PEER_INIT,
>                         SCTP_PEER_INIT(initchunk));
>         ...
>         sctp_add_cmd_sf(commands, SCTP_CMD_ASSOC_SHKEY, SCTP_NULL());
>
> During PEER_INIT, sctp_process_ext_param() sets the flag when the peer li=
sts
> AUTH in SUPPORTED_EXT:
>
>         if (asoc->ep->auth_enable)
>                 asoc->peer.auth_capable =3D 1;
>
> Neither the clean_up nor the nomem exit of sctp_process_init() resets it.
> Several GFP_ATOMIC allocations can fail on the way to those exits.
>
> If PEER_INIT succeeds, SCTP_CMD_ASSOC_SHKEY in sctp_cmd_interpreter() cal=
ls:
>
>         error =3D sctp_auth_asoc_init_active_key(asoc,
>                                 GFP_ATOMIC);
>
> sctp_auth_asoc_create_secret() can fail at that point, and the function
> returns -ENOMEM before asoc->shkey is assigned. On a fresh connect()
> association, shkey is still NULL.
>
> In either case sctp_cmd_interpreter() drops the remaining commands, so th=
e
> T1 stop and the NEW_STATE to COOKIE_ECHOED never run. The association sta=
ys
> alive in COOKIE_WAIT with auth_capable =3D 1, peer-supplied peer_chunks a=
nd
> shkey =3D=3D NULL.
>
> >From there, would any control chunk whose type is in peer_chunks hit the
> same NULL hold in sctp_control_set_owner_w()?
>
>         if (chunk->auth) {
>                 if (!chunk->shkey)
>                         chunk->shkey =3D asoc->shkey;
>                 sctp_auth_shkey_hold(chunk->shkey);
>         }
>
> Two triggers appear reachable:
>
> A local close() with SO_LINGER {1,0} or with unread data goes through
> sctp_make_abort_user(asoc, NULL, 0). sendmsg(SCTP_ABORT) takes the same
> route.
>
> A remote trigger runs in softirq. T1-init retransmits the INIT, and the
> peer answers with another INIT-ACK carrying an unrecognized "skip and
> report" parameter. sctp_verify_init() then builds an ERROR chunk through
> sctp_make_op_error_limited().
>
> Would it be more complete to clear auth_capable on failure inside
> sctp_auth_asoc_init_active_key() itself, so every caller is covered? Anot=
her
> option is to skip marking a control chunk for auth when asoc->shkey is NU=
LL.
>
False.

SCTP_CMD_PEER_INIT and SCTP_CMD_ASSOC_SHKEY were removed.
sctp_sf_do_5_1C_ack() now calls sctp_process_init() and init_active_key()
inline, and a failure of either returns sctp_stop_t1_and_abort() ->
CMD_INIT_FAILED -> DELETE_TCB. So no asoc survives in COOKIE_WAIT with
auth_capable =3D=3D 1 && shkey =3D=3D NULL.

Thanks.
