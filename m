Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.195
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796279875;
	b=ZqCXytA08m6XVLFtZxzACRFvOPHh29f3YKGKM76ZdlWc6YT1T2tsykQUVv72v0P7oet4
	 ETNZZYhGBof8a//Yu8/GK2dhcGmQ2OnwX4P1EWqBxv5JHN2AjSxLjf8TeoL7Sgx67qAKD
	 A+l7KQrCcNcGW4rY+IWZb8Zgrx5IhtZALpSYDWCxFcYiEeTsR/9Z1p8AsXORHIo92A8ff
	 Xa0dUvX7AEGyctmXSAxmQaJonaMeQC2gR3z2tmVQeTdkXF5/+QOxGXGGttaaOP11NuffT
	 4c0GiESp4ZdAo18yvYJvPgSxZdGed5kC23Y9SOORWBkOqpMTIDcic7Xx2wXhrAo0W0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LDl/kVBk1CEIgXdt1ZErYPpBDD/P6dpXhgc462v+Ll0=;
	b=CmIQCT6XAu/e6dX30Bmv60BmPN5kmlT/IyCjGW+zTWfKjU6lRwyjsJD7zBZ4KkHNRFuX
	 ycutN/jfFHwiLm6W49KhV87vQZxkCMUNSp80squDYFrpeC18OgUiHUknxU8PGsvwE45Ol
	 MZa3i2At+vthGZ6xbakB8vKRy/sV76OIEXHh1rNM+OA4w/0JLfu8z39wpokDqxAD0f5sM
	 D7+W9eItxZnQoAP+rt2FO4nbPd3UlqZHGNGTlyFpp9ZWN4rF5/tbCUcSguvkNJg7O+QPP
	 njagfR0ktieFRH14+HDol4fvdMZfZi43/kDo9+9umFkxVqvqqqrS116W4c0y2jUV0Cg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nCfIBQD4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.195
Received: from mail-lj1-f195.google.com (mail-lj1-f195.google.com [209.85.208.195])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8C7D606A335
	for <linux-sctp@vger.kernel.org>; Thu,  3 Dec 2026 06:37:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8C7D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nCfIBQD4
Received: by mail-lj1-f195.google.com with SMTP id 38308e7fff4ca-3adff684a52so5468791fa.1
        for <linux-sctp@vger.kernel.org>; Wed, 02 Dec 2026 22:37:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796279873; cv=none;
        d=google.com; s=arc-20260327;
        b=aRyxoX09whflURdIlvMaZOTlnClQlwCAalc2vE1Fc2/viSYKCYwd2Nh+WGhkV6doJH
         Dr1KApnCT/w8SovP0lYbMxe4ZFcgFOorbjpLE2ZnKUy8ddIGefCD6IcH5JDVtxOPWNRJ
         nsVc6sTZoxutm5q1sf7UCfffNLwoQmrObbyLhIM46/1lR8RT0zuQRgtA1Pu6UMLbtE/L
         L55Leqg3quIFLtvYRH5Lk8ou6qsspMTUUjk/HNJ1u0EOlp0Va04GwNUWKGT3Di8+vjHY
         TCTiq+3nBUB/lUF/3hAr4+LSvFUnESbZq8Ydpb2zAKnOpeJrzgrxMG0gRIHirLNdCDel
         n0Tw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LDl/kVBk1CEIgXdt1ZErYPpBDD/P6dpXhgc462v+Ll0=;
        fh=uItilIQciViIGS5zJ5Fv1nc/A/TkOC3ftZqyKoKlcmU=;
        b=bR7bEpuWBOFGNSvsP/AZs2izYuej1mkRrYbkzjpoBFGP8cCi2TM/dBru/tbrNnuPOr
         vJfCmZFtH5bvycg9JRlJIPRnP1TqsO4A+gVkQB5bRMT46U5R2NeVp4j/sy9M3kYZjxZv
         xugpQMBwgwM8seFEJIR8VtKZvDwkeEzUX1ZuhOgRYQq7x8BiFk1v/yeuZmrsMq56cN5S
         xAcELD4afVxXn/uNwMfXDezd2FcrhHncltVEkVDvzwhsef1kYAwP45kB/9KYyha3kjJ2
         FKWbCM89iOfW9bDy5NEnu094wgJpUmFHvMSZvXDYPcF1HsnQQpfXOUxtncMrPyh6z9zc
         pbWA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796279873; x=1796884673; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LDl/kVBk1CEIgXdt1ZErYPpBDD/P6dpXhgc462v+Ll0=;
        b=nCfIBQD4Ab7F0WbYchhqwt66TiURC8MELBpMm8e921naPqdMSRGP+7OM+pFsVsYAxf
         2i6R+l1jcug8PHkRxkoYfpKJMWUp1kpaKWfqBOvVmFzoeG8FfqbG/J3u3Vx4mOoeAyGv
         V35Jb725DrciFzGnYCeWnG7sdGLdkeE8uJDGcap27sw/iGh1zDvfXcpiducbe0cgmZc6
         c+wS4h9qSNTqWJ8b48+YaZJ5HgkW7vhOC2mMewm9SuE+VfWSiIKs5cbwCAFGHLy4QRpq
         ZO0zOB7aTyJHLId/2f6E5XpXB9gpro8Px/3xycdHg4nbYaaspyaSM41Vy8Q9artehjhi
         tjaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796279873; x=1796884673;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LDl/kVBk1CEIgXdt1ZErYPpBDD/P6dpXhgc462v+Ll0=;
        b=kf3Dd/kXmRPosEirTGoUMcTsW6e8uMfUvrNpQeLOBL+AO2kKUIZZw7mgbuigaQVYgc
         WDFcaWzXCpG5OQWGVZcuITwO8s/yHa9qBMWRDvSGwM5/Za3Mu9H0GfY5P+fOiKQKV+qH
         JgWSQjgTHcqIcs7+rJ0G0IAlCUCVjLYFO/jYrNdi50MXFLDz+78vb4Gq05de9D3mqFEE
         kbdeRpb4un8zzO76gjxzuhC1jHK4Na2bqpjaZt4BoLzz0od3MZ1+hp+32OLe3DL2XYPC
         qSJjEv2RfZWpjVXMyPzIcnMLxPqxdod0alluLRmShVJURlXMgRzyIi/qHN9srXjHIQbo
         zhvg==
X-Forwarded-Encrypted: i=1; AL+hErFGEPimR/qI/Y4QntHiuf2yIA/0HGgz4ZpYPHlxfp/G5/b7hnMbr/Ya2ORgNxngAmk4Fsj9++oJroUG@vger.kernel.org
X-Gm-Message-State: APuU4Z/nZ5KbiWmgE4+6MeGr6850uDd7271bXkvCPsm2Xa6mP1N25Le+
	CSYQBPufcvhBo+v3XZSh+fOsJuXSfZhqsPZC0INvT99s9nT7CIZhX0lVSDjn6HfJfTGPIPUCAhr
	eCujoyGZ/2fRcSQzJVMrxmVIdKOmbroE=
X-Gm-Gg: AZFdTZfwYJe92Wjiw1tLYA8cL066Qx7rylteTr874UdAioVBY6m8hFcCUngr1QoU/33
	VRXLRRk584oK5V2xvl+hrcqjWLNCeIL2o1v4NBkZ089mwGLdDz7RwvIwkzBNj6mtBzd45P+ddcB
	nyJzhEfjp9Hney2lqmkshpVdcCLbchAIWMZlCL9Pl8+VlpXJfKNo5v4ZXeXBlGbFhkNCi5hl8iO
	k5ZFu6kjRkXr43pCENon8P/DKmWoeuABVUinBtZB/swjZQmuad3FY25D6kI5Dmvpv2qYVFD7/ag
	BQ5sw6dVTu7A02s/2hJe5ODPlUdv2LnvdQKhroP/U4YLfM3eKGOi7pSpKAeqzdg5cGy69jJ7/FJ
	c2Msf6dAROG0dZn95Ee/66vIXJeeSMUHMAn1m0+U=
X-Received: by 2002:a05:6512:6c5:b0:5bf:a872:e73b with SMTP id
 2adb3069b0e04-5c3799f5f59mr192421e87.28.1796279872609; Wed, 02 Dec 2026
 22:37:52 -0800 (PST)
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127065017.2922776-1-bsdhenrymartin@gmail.com>
 <179585217768.3135.9630756221208198819@kernel.org> <CADvbK_eeeRC7ufjsXE6KaabW71DkomZR6vG_-pkde0B-ptjikA@mail.gmail.com>
In-Reply-To: <CADvbK_eeeRC7ufjsXE6KaabW71DkomZR6vG_-pkde0B-ptjikA@mail.gmail.com>
From: henry martin <bsdhenrymartin@gmail.com>
Date: Thu, 3 Dec 2026 14:37:41 +0800
X-Gm-Features: Aa3M54r7bqVQxuByf84PzGVDKBVEjTHUywL0lR34XHFYI7g81wPWxJ8I7d5oUx0
Message-ID: <CAEnQdOp3VLfAU72vo5f+61e=gR8MP0U17nV8EhbGopV7j6TBcw@mail.gmail.com>
Subject: Re: [PATCH net] sctp: don't count pending-deleted addresses as
 survivors on bindx del
To: Xin Long <lucien.xin@gmail.com>
Cc: netdev-bot+sashiko@kernel.org, marcelo.leitner@gmail.com, 
	vladislav.yasevich@hp.com, davem@davemloft.net, kuba@kernel.org, 
	pabeni@redhat.com, edumazet@kernel.org, horms@kernel.org, 
	linux-sctp@vger.kernel.org, netdev@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Xin Long,

Thanks for the review. v2 is posted:

https://lore.kernel.org/netdev/20261202101355.540636-1-bsdhenrymartin@gmail=
.com/

It covers both points:
- sctp_asconf_param_success() no longer sets an address back to
  SCTP_ADDR_SRC when it is already SCTP_ADDR_DEL, so a queued delete
  keeps its mark.
- sctp_process_asconf_ack() clears src_out_of_asoc_ok only when
  asconf_addr_del_pending is NULL, exactly as you suggested.
- the two comments in sctp_find_unmatch_addr() and
  sctp_send_asconf_del_ip() are updated as well.

Please take another look.

Thanks,
Henry

Xin Long <lucien.xin@gmail.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=882=E6=97=A5=
=E5=91=A8=E4=B8=89 06:28=E5=86=99=E9=81=93=EF=BC=9A
>
> On Sat, Nov 28, 2026 at 2:49=E2=80=AFAM <netdev-bot+sashiko@kernel.org> w=
rote:
> >
> > Thank you for your contribution! Sashiko AI review found 3 potential
> > issue(s) to consider.
> >
> > Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 1 =C2=B7 Low: 1
> >
> > If you believe none of the issues are legitimate, please reply to each
> > issue of Medium severity or higher and explain why the AI is wrong.
> > If any of them are legitimate and you plan to respin, please let patchw=
ork
> > know by including "pw-bot: cr" as a separate line at the end of your re=
ply
> > (one such reply per series is enough).
> >
> > - [High] The patch only partly closes the bug class it claims to fix.
> > - [Medium] The patch sends a second delete into the keep-last branch of
> >   sctp_send_asconf_del_ip() (net/sctp/socket.c:863-896) while the first=
=E2=80=A6
> > - [Low] Two comments no longer match the patched code: - The header
> >   comment of sctp_find_unmatch_addr() (net/sctp/bind_addr.c:429-431)=E2=
=80=A6
> >
> > --
> >
> > sctp: don't count pending-deleted addresses as survivors on bindx del
> >
> > This patch makes sctp_find_unmatch_addr() skip entries that are already
> > marked SCTP_ADDR_DEL. Two bindx deletes in a row, with unacknowledged
> > ASCONFs, should then no longer be able to empty the association's bind
> > address list. When no undeleted survivor is left, the keep-last handlin=
g
> > in sctp_send_asconf_del_ip() is used instead.
> >
> > > diff --git a/net/sctp/bind_addr.c b/net/sctp/bind_addr.c
> > > index 31737f144c7f0..e20006b9f12e4 100644
> > > --- a/net/sctp/bind_addr.c
> > > +++ b/net/sctp/bind_addr.c
> > > @@ -445,6 +445,12 @@ union sctp_addr *sctp_find_unmatch_addr(struct s=
ctp_bind_addr    *bp,
> > >        * can't change.
> > >        */
> > >       list_for_each_entry(laddr, &bp->address_list, list) {
> > > +             /* An address already being deleted cannot serve as the
> > > +              * one remaining address.
> > > +              */
> > > +             if (laddr->state =3D=3D SCTP_ADDR_DEL)
> > > +                     continue;
> >
> > [Severity: High]
> > Can the SCTP_ADDR_DEL mark be overwritten while its delete is still
> > queued?
> >
> > The new check relies only on laddr->state. However,
> > sctp_asconf_param_success() sets the state back to SRC on a successful
> > ADD_IP ack, without checking the current state:
> >
> > net/sctp/sm_make_chunk.c:sctp_asconf_param_success() {
> >     ...
> >         case SCTP_PARAM_ADD_IP:
> >                 ...
> >                 list_for_each_entry(saddr, &bp->address_list, list) {
> >                         if (sctp_cmp_addr_exact(&saddr->a, &addr))
> >                                 saddr->state =3D SCTP_ADDR_SRC;
> >                 }
> >     ...
> > }
> >
> > Take an association whose list is only A(SRC). The endpoint also holds =
a
> > third address D, which is needed to pass the endpoint-level check in
> > sctp_bindx_rem(). The reproducer in the commit message needs the same
> > thing.
> >
> >   bindx ADD B
> >     B is SCTP_ADDR_NEW, ASCONF1 (ADD B) sent
> >   bindx DEL B
> >     sctp_find_unmatch_addr() returns A
> >     ASCONF2 (DEL B) queued behind ASCONF1, B marked SCTP_ADDR_DEL
> >   peer acks ASCONF1
> >     sctp_asconf_param_success() sets B back to SCTP_ADDR_SRC
> >     ASCONF2 sent, peer holds the ack
> >   bindx DEL A
> >     B is SRC, so the new check doesn't skip it; B returned as survivor
> >     keep-last branch skipped, ASCONF3 (DEL A) queued, A marked DEL
> >   peer acks ASCONF2 and ASCONF3
> >     sctp_del_bind_addr() runs for B and A, asoc list is now empty
> >
> > sctp_sf_do_asconf_ack() matches acks by serial number only.
> >
> > The next bindx ADD then reaches sctp_send_asconf_add_ip(). It takes the
> > first entry without checking whether the list is empty:
> >
> > net/sctp/socket.c:sctp_send_asconf_add_ip() {
> >     ...
> >                 bp =3D &asoc->base.bind_addr;
> >                 p =3D bp->address_list.next;
> >                 laddr =3D list_entry(p, struct sctp_sockaddr_entry, lis=
t);
> >                 chunk =3D sctp_make_asconf_update_ip(asoc, &laddr->a, a=
ddrs,
> >     ...
> > }
> >
> > Wouldn't this hit the same NULL af dereference in sctp_make_asconf(), a=
nd
> > the same diag leak, that the commit message describes?
> >
> > Could pending deletes be tracked in a way the ADD-ack path can't reset?
> > For example, sctp_asconf_param_success() could skip entries that are
> > SCTP_ADDR_DEL. Or the survivor check could look at the queued and
> > outstanding DEL params.
> >
>
> This looks a legit one and makes your fix incomplete,
> please confirm and maybe fix it by adding the check:
>
>                 list_for_each_entry(saddr, &bp->address_list, list) {
> -                       if (sctp_cmp_addr_exact(&saddr->a, &addr))
> +                       if (sctp_cmp_addr_exact(&saddr->a, &addr) &&
> +                           saddr->state !=3D SCTP_ADDR_DEL)
>                                 saddr->state =3D SCTP_ADDR_SRC;
>                 }
>
> in sctp_asconf_param_success(), as suggested.
>
> > [Severity: Medium]
> > Is the keep-last branch really the same as the single-address case here=
?
> >
> > With this change, a second delete issued while the first DEL ASCONF is
> > still outstanding goes into the keep-last branch of
> > sctp_send_asconf_del_ip(), which does:
> >
> >                         asoc->src_out_of_asoc_ok =3D 1;
> >                         stored =3D 1;
> >                         goto skip_mkasconf;
> >
> > sctp_process_asconf_ack() clears that flag on any error-free ack, even =
if
> > asconf_addr_del_pending is still set:
> >
> > net/sctp/sm_make_chunk.c:sctp_process_asconf_ack() {
> >     ...
> >         if (no_err && asoc->src_out_of_asoc_ok) {
> >                 asoc->src_out_of_asoc_ok =3D 0;
> >                 sctp_transport_immediate_rtx(asoc->peer.primary_path);
> >         }
> >     ...
> > }
> >
> > Take an association with [A(SRC), B(SRC)]:
> >
> >   bindx DEL A
> >     ASCONF(DEL A) sent, A marked DEL
> >   bindx DEL B
> >     patched sctp_find_unmatch_addr() skips A, returns NULL
> >     keep-last: pending =3D B, src_out_of_asoc_ok =3D 1, B marked DEL
> >   peer acks DEL A, delayed only by normal RTT
> >     A removed, pending B kept (no match), src_out_of_asoc_ok cleared
> >
> > That leaves the association with [B(DEL)] and src_out_of_asoc_ok =3D=3D=
 0.
> >
> > sctp_v4_get_dst() then rejects every candidate source address, and the
> > IPv6 version does the same:
> >
> >                         if (!laddr->valid || (laddr->state =3D=3D SCTP_=
ADDR_DEL) ||
> >                             (laddr->state !=3D SCTP_ADDR_SRC &&
> >                             !asoc->src_out_of_asoc_ok))
> >                                 continue;
> >
> > sctp_packet_transmit() drops packets when tp->dst is NULL.
> >
> > Keep-last relies on a later bindx ADD C to recover, by sending
> > ASCONF(ADD C, DEL B). That ASCONF doesn't look like it can be sent
> > either:
> >
> >   - C is SCTP_ADDR_NEW, so it can't be a source address without
> >     src_out_of_asoc_ok.
> >   - The transport reset block in sctp_send_asconf_add_ip() runs only wh=
en
> >     asoc->src_out_of_asoc_ok is set, so it is skipped.
> >
> > Can the association do anything other than stall until the
> > retransmission limits abort it?
> >
> > The clear-on-any-ack logic is older than this patch. Still, the commit
> > message's "same as it already does for a single-address delete" relies =
on
> > it.
>
> asoc->src_out_of_asoc_ok must not be cleared if there's still a del-pendi=
ng
> address. As there's no available src address, sctp_v4_get_dst() must use
> the new adding addr, clearing asoc->src_out_of_asoc_ok will cause that
> src addr (f) not to be used due to the check:
>
>                         if (!laddr->valid || (laddr->state =3D=3D SCTP_AD=
DR_DEL) ||
>                             (laddr->state !=3D SCTP_ADDR_SRC &&
>                             !asoc->src_out_of_asoc_ok))
>                                 continue;
>
> Please fix it by clearing it only when asoc->asconf_addr_del_pending is N=
ULL
> in sctp_process_asconf_ack(), like:
>
> -       if (no_err && asoc->src_out_of_asoc_ok) {
> +       if (no_err && asoc->src_out_of_asoc_ok &&
> +           !asoc->asconf_addr_del_pending) {
>                 asoc->src_out_of_asoc_ok =3D 0;
>                 sctp_transport_immediate_rtx(asoc->peer.primary_path);
>         }
>
> Thanks.
>
> pw-bot: cr
>
> > [Severity: Low]
> > This isn't a bug, but the header comment of sctp_find_unmatch_addr() st=
ill
> > says:
> >
> > /* Find the first address in the bind address list that is not present =
in
> >  * the addrs packed array.
> >  */
> >
> > With this change the function also skips SCTP_ADDR_DEL entries. It can
> > return NULL even when an unmatched address exists.
> >
> > Should this comment be updated? The same applies to the "Find one addre=
ss
> > in the association's bind address list that is not in the packed array =
of
> > addresses" comment in sctp_send_asconf_del_ip().
> >
> > --
> > Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/pat=
chset/20261127065017.2922776-1-bsdhenrymartin%40gmail.com
