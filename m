Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796066442;
	b=vEq3uWG2XtwyMM0OqiaqjSGOLB/9YGdc29F9I8dPgz0TmarzvTRdmwlgmOBmI43P9ZM5
	 kmU/Y/TIkp9XgNgfIMsKu7wJgiHjufXIjsKp9MwPat0kJ4MldsShJYnsSzTCB8E7P5wAn
	 4s4J2mfwPY0LkxFNQ6sCsH+X6qBEpxJcceN8bRQSvhwb/AeRvfvW10Zq0KOL/OmfHmnp4
	 DCXHwwwB7ePzoVtdMQIqKFLsjjBq57RizqTwsiAm1RZydPUIF7sUfJyLdWF2dgwTaXCNl
	 LNDBoYfaFERk9Auew4V9qtSH+TqXQIsIy6lPQtjs02u1EX+jyMdk9iE18uSP86LtHuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796066442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=r2ROPAq8lQ5ZHReZHfJQ0kSMPfr9l0LAGtFbY9+6tsw=;
	b=E9sv61OhKYOGap+dq5ivL+jcPghuVhyrfBiTewri1PdFvAcyL4n37BX27fGlDYR/7NSw
	 NiLm4Vrj7VQo+jydnRzDVHXHCRdDBKcVIX2hODzE796ozEzhs1I1aOnhoHmSrnEJzMpqY
	 +oiVpW+NAoXiXblHGMeOws9Qcv8ZOkaqW3i4xR2E+m78+ne1PUH3ZkJ8mfuojDNubiBvV
	 RxF0jMW0lvelpjsuc/k9VZPX+lmmdLSPIt9551e96/XUWCajm+bWJRhXNDkcw611KQoNT
	 AaIpksPxW7RVS/QbZq2w/zbSGQa0+Xz1q+mSIRu1OcHr2MQ+0GQ/uZI35vyBG1pGcTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TFkGarm8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C31B606A320
	for <linux-sctp@vger.kernel.org>; Mon, 30 Nov 2026 19:20:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C31B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TFkGarm8
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8b904d10882so4494177b3a.0
        for <linux-sctp@vger.kernel.org>; Mon, 30 Nov 2026 11:20:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796066440; cv=none;
        d=google.com; s=arc-20260327;
        b=Xjj2JHmupyi9/ZEYxSJ5lxf/wQe2rGvHemc1pA7Rat2tAb75v72Pgimua4Mp+jyl2A
         SyhGAV3d8pv7y2/E6lw9FPnVyd9pWIBINHOc68J1QbN0j1KWEq6uXNa1U8TsgiNB3lM/
         bQfyidmHUzH75eRYb+AFNTFetgFyNGkFPaYc/h4pW7vgN8FfixjoqWVfogWRd8/nDYp/
         sshGaEieTPEfORMuWh2ye0x8+ocpvrp+TDgoEWZ5UpzOopAWqJy5cnJ+qFT+RKFXqn4K
         lyiY/y+zLyK1TxLBt4kqL1qnNuGH40CSzvL6yF4uNCLHAR0NWAZdC5KEEUfV5ECMOQtI
         eZAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=r2ROPAq8lQ5ZHReZHfJQ0kSMPfr9l0LAGtFbY9+6tsw=;
        fh=FZa5EntbAOeQgKdBKih+l+JN4R4zmzhGCJB5HCVlsHM=;
        b=J4UwzqS2MSeK5Sjn0MGYbMvUutjCTUK4+AengOKfYstgROf08H1T6RWdI0JEwaQLtU
         GxDW/GOHvhdXgMt1zCO/vxW2LHI1XBccGCbEApzh5gwuu0SOoVhbgt5yt9FTrIwm3VQ+
         wNgdhrN3fbc6UAiCmFIMzpCilWD9BpPUNvBVP56QAT1pSm8cpBrXp2+/S+WW8wH8B9rg
         GQO+SMW0JHDmJAGb6rsi07q0Pdvs9bwV7DuiF/qd9Pf5IpOv/P/zAA9OdpskAI7IiUuP
         j2UdxlgEe8YX9+4fGr5I9fAKBvJnH3zvRZ2tKIgPX8bRHNmzU8POgh6uf9BXq5+tyOK3
         DBrA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796066440; x=1796671240; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r2ROPAq8lQ5ZHReZHfJQ0kSMPfr9l0LAGtFbY9+6tsw=;
        b=TFkGarm8WIRtjW8cEB3zREc030+QDzdu711Cx6kfDqNp4I+UcH3LJK2xpyWMaWLqxO
         bB2C8uiYwEUH3esMbaGU/JNfHsEjK84DaVM2tgm6+FDOjXNfO4eQzeXAkf045h4NjJ0g
         Q7507OePbW7XYNAgVKLE/1bsqlQdbni9/TAfQkZUG+l1HuV5Q6xMkJeoH7y35T4L20Um
         9kus1ucTWCJO3kCAsh8GVdiUkQolYhruG6TSyTCNr3hj4I6xlmZZT22R3v09Lyy3YG/f
         K+8bPoP/H/Jx5/E0OLk3KlP3McEtuev2eBCCMW7BS3D+BIXImAcdE80Y7T0WDerZNy/Y
         4FGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796066440; x=1796671240;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r2ROPAq8lQ5ZHReZHfJQ0kSMPfr9l0LAGtFbY9+6tsw=;
        b=S+IhzaPq0hazqu1KYKSctvaaZ67u8FmTNRXtxqY8uV8rJnBFHzrvwwqzUcmPeSoEfo
         7cdQMXVWaY2OeBHdbi6G+heDSGmteEoV9hylBr6aFxGF9gedFpkBjgwjOW1bIhYeogj9
         3cpQt70mkUtpam63W2KK92Z4jz/RrGFHdXVchepwpL5ut47du9aCgMGRDz2tpaPjOGPm
         LPL5YCp80pDPhrS/pcxTZ622g+OcDORzA+Hk+p3ciNgUTgo4rJg/hvgBFKn5YSyxw3ZP
         TrwKMr8sgdr5VCqTq8lAe5W6c5psGMgqlHvHJyPAE7cLFo4s9o+7sE2uesjPdiNjzXaO
         8How==
X-Forwarded-Encrypted: i=1; AL+hErEiggXkR2lyocPEPE2dMZsWwoKz2xw1Sq+xIitjylaIhSWvMDvbQ0RY+VsomrrZTr1EojhBnjVrFpXx@vger.kernel.org
X-Gm-Message-State: APuU4Z/mEUsFe+XMg6b6hkcmYUK3F4/JR/hZ/msCa7wm3SLGn/2WLNQ5
	geO1wYbrVlDMawrbceBvHyklwz02r0gfYkvIkOdNg1sCqs5UFYxWPr5zHV8TuqKSZwzxp1fLeX1
	Ev1PFUbECtu4zwLNMXapMolXSokFZtcg=
X-Gm-Gg: AZFdTZde0RrtU7nlJJTOojcPuUN+Bls2P/dLPWLQ08aeNPS7AbgGZd/o6SMRkVo30ec
	2jkGYMtdibZNXQCpm8ER+XWfRnli+mrdkpuNloXW/9qhtvV3Yj6lFHYN8c5mWectM2uhR0wFYOY
	TsveBdNccIczX122mP6pxo8a4cpq8FdYVq7pAE1BhdPqcAZEYyf0tngASdVZZK6Yc3mOVrp8GKo
	JhS32C4G6RdsHJreHj8bUJaSQw6QmAoHhNM2xD0kObgiF9VF94oJN8wrel5oZbyjYfxQck/ee32
	1tkbbz10DPGT6Ettnhb1Gom2isHCuJdEdxg2NJmVVw9vuay+xqBgKoQnttPdds2+yodGjIzTzMR
	BDWV9cbwqr9tNrm3XW3cIzVMNxbCkzkivyd9/3AWFJheox7+lirpw2Knt3r152FApykikoJfRAc
	w85rhuDvo+elL81JjXGjtsodeusZMOfOGtqTc=
X-Received: by 2002:a05:6a00:b87:b0:89d:29fb:b5e7 with SMTP id
 d2e1a72fcca58-8c87c3889c1mr34964870b3a.24.1796066440516; Mon, 30 Nov 2026
 11:20:40 -0800 (PST)
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1795572890.git.kyuwoncho18@gmail.com> <5d2a09ae8d660d10091942d426c0c8f1f82c1705.1795572890.git.kyuwoncho18@gmail.com>
 <CADvbK_f36Xbdv-ybXLH2Dz-_sk=YSk1htLncSP0g2k5NpZCzeQ@mail.gmail.com>
In-Reply-To: <CADvbK_f36Xbdv-ybXLH2Dz-_sk=YSk1htLncSP0g2k5NpZCzeQ@mail.gmail.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Mon, 30 Nov 2026 14:20:29 -0500
X-Gm-Features: Aa3M54oqh9a8kZ6pc6KyJxcikfbi2I6ul1DvOkDpADtZAgufa1s0GeurOSBOF9E
Message-ID: <CADvbK_cBxHOoB9e4RmysOg8nwkByPyP=wVy6ys9sTMrXYSrBew@mail.gmail.com>
Subject: Re: [PATCH net v4 1/1] sctp: fail the association when the INIT-ACK
 cannot be processed
To: Kyuwon Cho <kyuwoncho18@gmail.com>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>, Jun Yang <junvyyang@tencent.com>, 
	linux-sctp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 2:19=E2=80=AFPM Xin Long <lucien.xin@gmail.com> wro=
te:
>
> On Tue, Nov 24, 2026 at 9:36=E2=80=AFPM Kyuwon Cho <kyuwoncho18@gmail.com=
> wrote:
> >
> > sctp_sf_do_5_1C_ack() queues SCTP_CMD_PEER_INIT and SCTP_CMD_ASSOC_SHKE=
Y.
> > If either fails, sctp_cmd_interpreter() stops there, but the associatio=
n
> > stays: with the peer marked AUTH capable and asoc->shkey still NULL, a
> > chunk that the peer wants authenticated, such as the ABORT built by
> > close() with SO_LINGER {1, 0}, takes a reference on the NULL key:
> >
> >   BUG: KASAN: null-ptr-deref in sctp_auth_shkey_hold (net/sctp/auth.c:1=
13)
> >   Write of size 4 at addr 0000000000000018
> >   Call Trace:
> >    sctp_auth_shkey_hold (net/sctp/auth.c:113)
> >    sctp_control_set_owner_w (net/sctp/sm_make_chunk.c:112)
> >    sctp_make_abort_user (net/sctp/sm_make_chunk.c:1016)
> >    sctp_close (net/sctp/socket.c:1564)
> >
> > Process the INIT-ACK and set up the association key directly in
> > sctp_sf_do_5_1C_ack(), and abort the association with
> > sctp_stop_t1_and_abort() if either step fails, as is done when the
> > INIT-ACK fails verification. This also aborts when sctp_process_init()
> > rejects a peer that is ASCONF capable but not AUTH capable, which used
> > to drop the INIT-ACK and leave T1-init to expire. SCTP_CMD_PEER_INIT
> > and SCTP_CMD_ASSOC_SHKEY have no other users, so remove them.
> >
> > Fixes: 1b1e0bc99474 ("sctp: add refcnt support for sh_key")
> > Suggested-by: Xin Long <lucien.xin@gmail.com>
> > Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
> > ---
> >  net/sctp/sm_statefuns.c | 16 ++++++++++------
> >  1 file changed, 10 insertions(+), 6 deletions(-)
> >
> > diff --git a/net/sctp/sm_statefuns.c b/net/sctp/sm_statefuns.c
> > index fd9f94c12d42..206fa0b6cd4b 100644
> > --- a/net/sctp/sm_statefuns.c
> > +++ b/net/sctp/sm_statefuns.c
> > @@ -605,9 +605,11 @@ enum sctp_disposition sctp_sf_do_5_1C_ack(struct n=
et *net,
> >
> >         if (!sctp_process_init((struct sctp_association *)asoc, chunk,
> >                                sctp_source(chunk), initchunk, GFP_ATOMI=
C)) {
> > -               sctp_add_cmd_sf(commands, SCTP_CMD_INIT_FAILED,
> > -                               SCTP_PERR(SCTP_ERROR_NO_RESOURCE));
> > -               return SCTP_DISPOSITION_CONSUME;
> > +               if (err_chunk)
> > +                       sctp_chunk_free(err_chunk);
> > +               return sctp_stop_t1_and_abort(net, commands,
> > +                                             SCTP_ERROR_NO_RESOURCE, E=
NOMEM,
> > +                                             asoc, chunk->transport);
> >         }
> >
> >         /* SCTP-AUTH: generate the association shared keys so that
> > @@ -615,9 +617,11 @@ enum sctp_disposition sctp_sf_do_5_1C_ack(struct n=
et *net,
> >          */
> >         if (sctp_auth_asoc_init_active_key((struct sctp_association *)a=
soc,
> >                                            GFP_ATOMIC)) {
> > -               sctp_add_cmd_sf(commands, SCTP_CMD_INIT_FAILED,
> > -                               SCTP_PERR(SCTP_ERROR_NO_RESOURCE));
> > -               return SCTP_DISPOSITION_CONSUME;
> > +               if (err_chunk)
> > +                       sctp_chunk_free(err_chunk);
> > +               return sctp_stop_t1_and_abort(net, commands,
> > +                                             SCTP_ERROR_NO_RESOURCE, E=
NOMEM,
> > +                                             asoc, chunk->transport);
> >         }
> >
> >         /* Reset init error count upon receipt of INIT-ACK.  */
> > --
> > 2.43.0
> >
>
> Interesting, I don't see this patch show up in the Clashiko review:
>
> https://netdev-ai.bots.linux.dev/sashiko/
>
> Maybe you should review the 0/1 cover and repost?

Sorry, s/review/remove.
