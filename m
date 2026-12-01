Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796165613;
	b=Mpm7DPzFDYbMFxIQmh6C1zDUW1pu/75n7MoMfIobFosDXWrN1Y+RFacTXXR2W2vcX+6o
	 oZiJhR5Xb8rPjgE6e3ljx3OfJa4XRQsdyoABtgP5LqMzaoKSglmk66TxhTZI8oo4Jf2SU
	 I4/PGxigx73g8tlTM99ibvGxHHuKxzrOZzjRoRDp9vfLgxuDOgV0qTKgm3+1JAvAki81o
	 c/rvEkZF3MZQHYQx9eonrhxTo7q0w+Av7pCxHxcXHK7bkgClfH4JRQAE4K4UB6mg7rXtp
	 HlLx+B5EvfrlHJqdUBz8Yz3kC1ZAN57H73H1y1BrCdsy44M936oeu5NMQbHV6kL87+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796165613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rsHsq2Uw2UijjqKpeZghR32kLvXB0/gLtS66juNDMIc=;
	b=FQ7+yYFICRJU5R3oarWvoFd2eatJzx8Y3rL6OtHLYU3wStFAy1aK5gcWiHagrp5Q847S
	 tG2OvQn5OqINyPmVrF53QV/0suZdy7Nki+Kko46HRLJ5U0PklR8suivQgo/Fj3ioVEOMk
	 7lmrt3sSMxBhJ9UwIJ5fnK864ZgvDn+xwUom1uaw30wARwLjr6aWd/Cbbo0agBZafKmDV
	 cPGkiROh/Bncj10ytgyHnurAWRXfGBCScF3SH0hdKnZtY2+R94GNyC1Tz/bEuDH+i5X7J
	 ufSfvW7Lgr3w46EjQprnzy2G6pcNmmep9cCRluFC1c5dQpmPa1aU1cXezrwFxMNxhwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sGai9Wiv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A646F606A31A
	for <linux-sctp@vger.kernel.org>; Tue,  1 Dec 2026 22:53:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A646F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sGai9Wiv
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8a06e79e152so5995744b3a.0
        for <linux-sctp@vger.kernel.org>; Tue, 01 Dec 2026 14:53:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796165612; cv=none;
        d=google.com; s=arc-20260327;
        b=DqkAvgkxYs5tSYeDf5HNXcjKw1znYeaa5EZsO1lICNbgmCdEoE12BdBSBWYJ6qVp1L
         D7b9oTfb4Qh9IecwbolyhGWhf5zJFrcvbW5kAmCQS6scSJNWt+C7P6IDA3jfJEiND2C6
         CrWul0SRpNfkuqcun9sr/audCrB/6ZMqXTHtcdVK/4DCEp2rDA4RyVddjRf7qynGNsYW
         8lDXVc9gt3xl+et3IuDr+Gkx+qTQsiM/k7DjkZJRR9muYD1knKhBIKwmfvzCoPLadOdl
         8zLO2NlQh3Xzvi1MG5kxF0uDRz7/yLr1MDAVMfMyMpff62dKErqCdmMI8KIq0F2vrnkx
         6GcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rsHsq2Uw2UijjqKpeZghR32kLvXB0/gLtS66juNDMIc=;
        fh=g0fiTyqbaUIm8uvlmjVBxR141TvG4Gz/4XQyxX9BOZI=;
        b=TOVRcpIo1+JZLP9npxWJvp4nslgOymeF39IA/DpXMynirdNE4frlQpa2pN/fBHqcsd
         mCyPVz5F2+ogVbL1+cFVzO6qvRYCStILDSgJOfdMT4XLtusnl1aLvCGTQcoqYh2mMCBk
         pqagAc5CxjaDaswZERXjFU3jtulabs6LHeSysQB0dQK/oFAz7OdyvTHpxnoqfuTZyZju
         kACh4G8+OTUodXZrgWRD1MkSAiHNEtPGJ2baQY/ANYYeOXatwmJcan9/PHsWY3WzvM0w
         tu8NPn7+GWUMOoztVj1BfWNiB4D17vblQGNaWMfsXD3Lj4wTSIFMLbLBnWA+bcLqnx8Q
         VlwQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796165612; x=1796770412; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rsHsq2Uw2UijjqKpeZghR32kLvXB0/gLtS66juNDMIc=;
        b=sGai9WivFa9rTPPANwIJDCRoPj+6eLa1/MQmc7R/ePU69HdQwjhIaU62XiygW8nWcK
         zl6Fle8561C+mVRR4ctvaCLmk/bRpCLytroDT69Hx5xutBaHl831SzI4C9Mk259dt4ht
         yb7JFAe1X1hLUHruLDr7LSetbD3EygrZiwHyGNIdf3BP3I0phVwBHTBkWbJ+CIhFUTiy
         eu7bHP0V1aNsa/Jd9jiXgihnQHl5JUhOtz3bzi2L2yF7YGVgxyYwb1ZuMqu3l6HydNvI
         KeN1sROPUfy0ekJUBxlV0OZEVkXV6j35BM9K2bSTmZ4JbeawettzL6ksu56oab+DtGpA
         VBcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796165612; x=1796770412;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rsHsq2Uw2UijjqKpeZghR32kLvXB0/gLtS66juNDMIc=;
        b=ki1X3MOAek97a6dWSm0w3uDmAwZpJ6i2u6J/hNC6Tb68c1rSbX3KPY+Zh9WuODtFiL
         W/f/zVGF+sfrrNO8y3X56NkhKNU+aUkGVq2PXmgl7nVpT3uwxuLva0GfehFzpwJEi6vE
         alPdhQX1TqjhZXXO3qmbPRQdPC07P4PpcG/KN6ig2Z4KSu/3VlARvXFgfx0OJ41vyw6Z
         WJZtCWEbkXTN3xR2SKBDW06MCf6il2SluTN22yT40nppu7md/rbu2G9C30vgT2jbWsV9
         WTXAE8WoCV7Iy9K8NjDMCug3ru4SR0ows6uJsLRB5EWVJ7ocEA7y6AkY10uhfzEVZEpK
         3tQA==
X-Forwarded-Encrypted: i=1; AL+hErHMilAo2pGPhRMN5tK8JOCxRKyn4h/KghlNSpveDPJNcbc//9D847Sz0MvbLP0Y2PdxWD0HbCZhL0b+@vger.kernel.org
X-Gm-Message-State: APuU4Z/sZRZcHwiV17JqEFS65viSb/QsWcg2lnALnM06px3EgFESSrH2
	5mC4ywfN/qhE29jNlXsZc0TJLLKDR3orM+XWng79rThwxS17lOCTF/OzFnnCdBVfcl1M7Deq+gi
	jKfc1qChanuHWTWoDhi/PtPmymnwHbxc=
X-Gm-Gg: AZFdTZfbF0gpL5v43G0lDQQmH2m4lhiU1O2zEFW3EW3t6fnN4rpLHlqFWQPlRnwV1HE
	hEVVOA7j7NRxfuUS/BdAs+w1ic6o3CuNHM/SaHjYxyNvSWdlYdYIQ017QNLhSlhlP82nby+fEl1
	pZWFXO+dgLoexRG3L3wJXeF9QV/BDSqoy2gG0kQAsv/Z2H5BJ2SfLAjsOW1efyr5FHsgjpBclAu
	QyOTqsUC/RLzb4ac5evBXQYhZKc0+QG3IwSv2ZdgXvD3yn8BQetclBgXo6Og/r9gD05slhlIQBp
	e0uFvkaCppgpMnJDn1OFqXd9lA1H8gic0WlGB9NF/5Cje6au2cZLULXYtvOcEQW4iUsnbTCjdoZ
	Ph7DJ4vuLcjD733ilukBVYzTKK2DGIFwif7Z7JgreTgrpfcP6zq15JFbZqShN0ER3GBCOhfYDTT
	Kyqsoii2Ia/Djj8fXVVZIi3j6u5dJd9DJAYBQ=
X-Received: by 2002:a05:6a20:da12:b0:3fa:db87:fc3f with SMTP id
 adf61e73a8af0-4014e35c579mr35439901637.84.1796165611808; Tue, 01 Dec 2026
 14:53:31 -0800 (PST)
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179606760834.392646.8338794156534192538@gmail.com> <179615438903.3146.1656176944205841909@kernel.org>
In-Reply-To: <179615438903.3146.1656176944205841909@kernel.org>
From: Xin Long <lucien.xin@gmail.com>
Date: Tue, 1 Dec 2026 17:53:20 -0500
X-Gm-Features: Aa3M54rk6OtST7A5B9DKjm2qH6h_L1hot0_ZosK23MNBtSxawLqco8dZ3394k5M
Message-ID: <CADvbK_cQse-H8XYW6kbb2h1cuG4rbJFbuaZLRsPohzPp5bvhrw@mail.gmail.com>
Subject: Re: [PATCH net v5] sctp: fail the association when the INIT-ACK
 cannot be processed
To: netdev-bot+sashiko@kernel.org
Cc: kyuwoncho18@gmail.com, marcelo.leitner@gmail.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	willemb@google.com, junvyyang@tencent.com, linux-sctp@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 2:46=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wrot=
e:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] The fix is incomplete.
> - [Medium] Every sctp_process_init() failure in sctp_sf_do_5_1C_ack()
>   (net/sctp/sm_statefuns.c, around lines 606-613) is now reported as an=
=E2=80=A6
>
> --
>
> sctp: fail the association when the INIT-ACK cannot be processed
>
> This patch calls sctp_process_init() and sctp_auth_asoc_init_active_key()
> directly from sctp_sf_do_5_1C_ack() instead of queueing them as side-effe=
ct
> commands. If either step fails, the association is aborted with
> sctp_stop_t1_and_abort(). The now unused SCTP_CMD_PEER_INIT and
> SCTP_CMD_ASSOC_SHKEY commands are removed.
>
> > diff --git a/net/sctp/sm_statefuns.c b/net/sctp/sm_statefuns.c
> > index 6a4205de0aa69..206fa0b6cd4b8 100644
> > --- a/net/sctp/sm_statefuns.c
> > +++ b/net/sctp/sm_statefuns.c
> > @@ -603,13 +603,26 @@ enum sctp_disposition sctp_sf_do_5_1C_ack(struct =
net *net,
> >
> >       initchunk =3D (struct sctp_init_chunk *)chunk->chunk_hdr;
> >
> > -     sctp_add_cmd_sf(commands, SCTP_CMD_PEER_INIT,
> > -                     SCTP_PEER_INIT(initchunk));
> > +     if (!sctp_process_init((struct sctp_association *)asoc, chunk,
> > +                            sctp_source(chunk), initchunk, GFP_ATOMIC)=
) {
> > +             if (err_chunk)
> > +                     sctp_chunk_free(err_chunk);
> > +             return sctp_stop_t1_and_abort(net, commands,
> > +                                           SCTP_ERROR_NO_RESOURCE, ENO=
MEM,
> > +                                           asoc, chunk->transport);
> > +     }
>
> [Severity: Medium]
> sctp_process_init() returns 0 for allocation failures and also for peer
> or policy rejections. Does this report ENOMEM for failures that have
> nothing to do with memory?
>
Since sctp_verify_init() failure already refused the invalid params,
using ENOMEM for sctp_process_init() failure is acceptable.

> The non-memory cases are the !src_match check, sctp_process_param()
> rejections, and the ASCONF-without-AUTH check. That last check is active
> by default because addip_noauth is 0:
>
> net/sctp/sm_make_chunk.c:sctp_process_init() {
>     ...
>         if (!asoc->base.net->sctp.addip_noauth &&
>             (asoc->peer.asconf_capable && !asoc->peer.auth_capable)) {
>                 ...
>                 goto clean_up;
>         }
>     ...
> }
>
> In those cases sctp_cmd_set_sk_err() sets sk->sk_err =3D ENOMEM on
> non-UDP-style sockets. That value is what SO_ERROR returns after a
> non-blocking connect(), and later sock_error() callers see it too. The
> SCTP_ASSOC_CHANGE / SCTP_CANT_STR_ASSOC notification also carries
> SCTP_ERROR_NO_RESOURCE.
>
> A blocking connect() still returns ECONNREFUSED or ETIMEDOUT from
> sctp_wait_for_connect(), because that path ignores sk_err.
>
> The verification failure path just above reports a similar peer-caused
> rejection as ECONNREFUSED with SCTP_ERROR_INV_PARAM. Before this patch th=
e
> -ENOMEM from the interpreter was dropped, T1-init kept retransmitting, an=
d
> the application eventually saw ETIMEDOUT.
>
> The commit message says the ASCONF-without-AUTH case now aborts at once,
> but it doesn't say that userspace will see ENOMEM / NO_RESOURCE for it.
> Could the non-memory rejections report a different error here?
>
> The comment in sctp_process_init() also still says:
>
>          * also give us an option to silently ignore the packet, which
>          * is what we'll do here.
>
> The INIT-ACK path is the only caller with a non-temporary association,
> and it now tears the association down instead. Should this comment be
> updated?
>
> >
> >       /* SCTP-AUTH: generate the association shared keys so that
> >        * we can potentially sign the COOKIE-ECHO.
> >        */
> > -     sctp_add_cmd_sf(commands, SCTP_CMD_ASSOC_SHKEY, SCTP_NULL());
> > +     if (sctp_auth_asoc_init_active_key((struct sctp_association *)aso=
c,
> > +                                        GFP_ATOMIC)) {
> > +             if (err_chunk)
> > +                     sctp_chunk_free(err_chunk);
> > +             return sctp_stop_t1_and_abort(net, commands,
> > +                                           SCTP_ERROR_NO_RESOURCE, ENO=
MEM,
> > +                                           asoc, chunk->transport);
> > +     }
>
> [Severity: High]
> The commit message describes the bug as:
>
>   with the peer marked AUTH capable and asoc->shkey still NULL, a
>   chunk that the peer wants authenticated ... takes a reference on the
>   NULL key
>
> Can the COOKIE-ECHO restart and collision handlers still reach this state=
?
> sctp_sf_do_dupcook_a() and sctp_sf_do_dupcook_b() both call
> sctp_sf_do_assoc_update()->sctp_assoc_update(). That function commits the
> peer's AUTH state before it installs the key:
>
> net/sctp/associola.c:sctp_assoc_update() {
>     ...
>         asoc->peer.auth_capable =3D new->peer.auth_capable;
>     ...
>         kfree(asoc->peer.peer_chunks);
>         asoc->peer.peer_chunks =3D new->peer.peer_chunks;
>         new->peer.peer_chunks =3D NULL;
>     ...
>         return sctp_auth_asoc_init_active_key(asoc, GFP_ATOMIC);
> }
>
> sctp_auth_asoc_init_active_key() can fail with -ENOMEM when
> sctp_auth_asoc_create_secret() fails, and then asoc->shkey is never set.
> Suppose the existing association had a non-AUTH peer, or was still in
> COOKIE_WAIT (the dupcook_b collision case). Then shkey stays NULL while
> auth_capable is now 1 and peer_chunks can list ABORT.
>
> sctp_sf_do_assoc_update() then builds an ABORT on that association right
> away:
>
> net/sctp/sm_statefuns.c:sctp_sf_do_assoc_update() {
>         if (!sctp_assoc_update(asoc, new))
>                 return 0;
>
>         abort =3D sctp_make_abort(asoc, NULL, sizeof(struct sctp_errhdr))=
;
>     ...
> }
>
> This looks like it ends at the same crash site as the KASAN report:
>
> sctp_make_abort()
>   sctp_make_control()
>     _sctp_make_chunk()
>       sctp_auth_send_cid(SCTP_CID_ABORT, asoc) -> retval->auth =3D 1
>     sctp_control_set_owner_w()
>       chunk->shkey =3D asoc->shkey;  /* NULL */
>       sctp_auth_shkey_hold(chunk->shkey);
>
> A remote peer can trigger this if ep->auth_enable is set locally and the
> same GFP_ATOMIC failure that the reproducer relies on happens. The peer
> restarts or collides with an INIT that advertises AUTH (RANDOM, HMAC-ALGO=
,
> and CHUNKS including ABORT), then echoes the cookie.
>
> Should sctp_assoc_update() commit auth_capable and peer_chunks only after
> the key is installed? Alternatively, should the ABORT built in
> sctp_sf_do_assoc_update() not be authenticated?
>
As commented in v3, this is an pre-existing issue and should be addressed
in a separate patch.

Thanks.

> >
> >       /* Reset init error count upon receipt of INIT-ACK.  */
> >       sctp_add_cmd_sf(commands, SCTP_CMD_INIT_COUNTER_RESET, SCTP_NULL(=
));
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/179606760834.392646.8338794156534192538%40gmail.com
