Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.210.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796164120;
	b=Cv72evUs2r97qAa0j8AldVToG15aY6+VQbHyABhmpVdMOsS+hvdURYQ/zNn7FHCY1FPX
	 sEqs/oThCdHvkuDqzb+v5XNDAV1y3KmpkC41J447gLsMN0CBPp2GNXlBZAYpVVimmPtBT
	 mXfgoXCtdFzXyX+FwkNL2gV24AUKmw1z6NRkADe8I6c6IObAjbRu2DaeTEpcM6UCzpSOX
	 EwDfsx9Z6b5f/z0/POb5GRHEAtiUdsZjHYVc//9AoyQtTzcAuHrcs/HLzNE9F4+YlO9SS
	 evI4WaUFf775j7wHr0mXEKj1GxaVE+DZ9YkLD00s8i3yEOiobPNuqR2PWGA0DQRbiTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=W8YxsV6c9ZqqlECMexsqg/JoqMOkgfs92DDy3F2xywc=;
	b=PFg+JqveYr+xHPng/waXzDoJVUPlf9I7fPoCWWFOR7JsX/j/u55GmT9vX4DdBSDtv8cC
	 UyLFqPk2M1qbjlZZQ19Ry37tEsfI7KnBz6F0DYh1pRo1xrT+9fu88ZjWvMTsSiQoJG3qS
	 BqSAmjb1+SG7SIAlOtJg5tzaS1YPf3Hszs4h1uZZp73xSWbPsaQQduKZpu2rSYsxfDdaV
	 C0KrDu/MAB40iUgjzSoY4h51FGrNxVEypqQHbsCZUsQ6dqGR9pQzun4gErDBxQVNIPEOJ
	 ufq2WZWYzBcfRAdPX+5vx/khCPon9IUjSM1JegsWiJ12d3mnWGjer5dl8drsxdNvC+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WFklkOmF;
	arc=fail smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EB8B606A322
	for <linux-sctp@vger.kernel.org>; Tue,  1 Dec 2026 22:28:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EB8B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WFklkOmF
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b9c51097e2so5040615b3a.1
        for <linux-sctp@vger.kernel.org>; Tue, 01 Dec 2026 14:28:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796164119; cv=none;
        d=google.com; s=arc-20260327;
        b=IPIkU3VyDqnPGkbuZYzca1LPJ0F3rN6HoZe5P2j4CFHER8TKN/PQZrdLTU7lFY/ynd
         EiPO+gzRBZ9hQUykPgtMNsDuZf4fgkQo1N8NkCf71Nsx/6HMzd7kEZZo1bRfudaqOCSi
         kwOJQCKoF9yG5fVnimTUlmZS/MA62yaJA/hX2I9pmGWV7FWqTThfy4NtBzlYCezF4q69
         3lfrOsrzhwIBwlp30hFM9pjanuZmH2lz0P4xPhz9ZDk9cHTQf0P3ovrhrVrEhQz2IaAZ
         tpVEjVEYeG5QuomNdd7iondic8eBPv3/nXUY6oezQUvDd4XaAF98krvYVnbSy0V2muoj
         Dr8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=W8YxsV6c9ZqqlECMexsqg/JoqMOkgfs92DDy3F2xywc=;
        fh=EUdD8oTeUCHh2gq8SHiCWg7ZSt7+8D+tCocAXB5uwa4=;
        b=k+QB7xr3VKrvOHczp2k/869YpaKnjZg8jsBkO5Tg0NGlhp+xF5ro3ey/Bqh4ynAcr7
         mjUR3z+HrZVakCAUFuwy1vCuh7o8anZdlfmUPc+s1cEEFn7+TEaUlKBb96Uao7EMPDC6
         NCicqIQj9rErsHA8Mhmr93p9tECzxcH9ll6BBjVlCQl3lQSYTpeW5B17nI9A1iGdyFwa
         H9eTYSLhdwVc+S+M3OapE4y5ANMiz/jbiXMuBmPQT7JrxhesAybaYPhDYBmFCjJ0t5SW
         v8OQ8WqzW91Oi9y5eVFnLlU8K9yWlfVlLzc+iuTHwoVUTOi6gqNBxeWdC+pPV4st2ZWh
         xQsg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796164119; x=1796768919; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W8YxsV6c9ZqqlECMexsqg/JoqMOkgfs92DDy3F2xywc=;
        b=WFklkOmFEUfdF7t6e6bLZ0G41Wq1b+qzWpvjr8/i2HTUbhiSWlv+QINbeIqIuSV3/3
         DVfn9eYGOCOLOwxG40T7I2EdlrvYDapUH2um2gMl+Hp9y9sefsnwAyZDZdjLCplXI85x
         FtUbg9iekYXp5xQI1f2jnS+imMyz5PYnJSwe7YSsUnllFGVIM2lJ1oJ6DryGe28DjRd6
         Av1N0tJYWToXxoMFwBuy1XwjKma9/8+PLNws+GKe6W+BVos4TK/QdBZcSRhFDu/yYCPK
         CLK1yLRWx4pHiol0QmWYKOA2cpPP8DJMLftQJOS3vwUGijgDuVnmvvC4qnMkBO1ieRiA
         6l5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796164119; x=1796768919;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W8YxsV6c9ZqqlECMexsqg/JoqMOkgfs92DDy3F2xywc=;
        b=hY+xPKsVHtLn+3gvICFn0CX3n+0bj0D1wsyncygH/S/TYVvfaHHsZc8SR8AHqiojfM
         qAg+UUyw14rkynk99rnSqU67THNqFVEY+lNAFS6L3lxAY9/bM7DnYJNV/0gMzrS4QKmD
         76n4Mg33LVOOc+Qiq/1TTD2G4xhFPZXGgdJ/D5iNrht+Vyq9GqMrqlCoPze90+XXAfHX
         7oxJ4Mm5aA3yuoOn9P6YDjwKbbrOTVPWpQ66ODtTiprjzdHf/s6XAmu1O38fpA7wtkQJ
         ZNSZslkJTH1vyYUAmPTr8V7egeGTWGRbidMtzhKycfvfXsInJdWkbNYIZnVRVjtuQomr
         cdQg==
X-Forwarded-Encrypted: i=1; AL+hErFOJvUzq+UYnqMqoBFWT/WF7jWdPr3RFXk0Szaa9wl8iUK77diW5Puzrlq4NVSPjkbtDPcqUCkbqq1t@vger.kernel.org
X-Gm-Message-State: APuU4Z8VraCdrT7cvVP014jDu9abBwuD5pj72Dt8042UXnA/jGRURpwi
	/kTbZ4QDIarLcmk1fZPAIU9Wzo9dqDFsY4wqh5zGEPHY9V79sWMqY+/mPeKgG65hsfvrveCspAn
	TCmpKEls4V5jDS4Ye2o47ehRtiTvTOws=
X-Gm-Gg: AZFdTZctiW2H7healf0/+uwxlbEvyZliaiM732amrqY1p/gBSz1rfh34zBgdEzc21Cd
	F1F7s2WNZwjvx7vpHT65y0col8+oMDlR/MX0IFUfElwCXjQFKcCsjGeGMQ+QRqojfWe3Ftl5F71
	gGfLIEbG569Itq542K/5VcsVFiD8NG8Yrf2LiyjIjm5ID1Os0ilSlpnjL+LF5KYDRhH8w+nsGAv
	DxMisgIMYgbiyFbxBWfw6XcqxZC8oRGToJB066xyEowM2WnGWVkfYs4PLaNquNzUgbauWD6vxgD
	FYG3sbqY7plUNo90eyB/H6AAK/0UPZixLajtB7pNz8LPasZFCbtzhVc8y3GMVSpGo2NJTw5PPS/
	RnPum2S9o97b63PS+8/+Zbtj7hj2uiX+uClRYK1ivsQY7iVAOS4Cqf+Oq4Yj/5NcOEppkXWxfIl
	5KYmIqQtH6/uPfSK+wQZjSZPQ/GNl1pSzogqU=
X-Received: by 2002:a05:6a20:b208:b0:408:3c1f:586b with SMTP id
 adf61e73a8af0-4083c1f5a97mr19157977637.68.1796164119401; Tue, 01 Dec 2026
 14:28:39 -0800 (PST)
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127065017.2922776-1-bsdhenrymartin@gmail.com> <179585217768.3135.9630756221208198819@kernel.org>
In-Reply-To: <179585217768.3135.9630756221208198819@kernel.org>
From: Xin Long <lucien.xin@gmail.com>
Date: Tue, 1 Dec 2026 17:28:27 -0500
X-Gm-Features: Aa3M54qSawIB8XiaoSPQsufam4tGk2BonyPYaq5orWz05I5P0R1tZVZWcSM0eRY
Message-ID: <CADvbK_eeeRC7ufjsXE6KaabW71DkomZR6vG_-pkde0B-ptjikA@mail.gmail.com>
Subject: Re: [PATCH net] sctp: don't count pending-deleted addresses as
 survivors on bindx del
To: netdev-bot+sashiko@kernel.org
Cc: bsdhenrymartin@gmail.com, marcelo.leitner@gmail.com, 
	vladislav.yasevich@hp.com, davem@davemloft.net, kuba@kernel.org, 
	pabeni@redhat.com, edumazet@kernel.org, horms@kernel.org, 
	linux-sctp@vger.kernel.org, netdev@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 28, 2026 at 2:49=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 1 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] The patch only partly closes the bug class it claims to fix.
> - [Medium] The patch sends a second delete into the keep-last branch of
>   sctp_send_asconf_del_ip() (net/sctp/socket.c:863-896) while the first=
=E2=80=A6
> - [Low] Two comments no longer match the patched code: - The header
>   comment of sctp_find_unmatch_addr() (net/sctp/bind_addr.c:429-431)=E2=
=80=A6
>
> --
>
> sctp: don't count pending-deleted addresses as survivors on bindx del
>
> This patch makes sctp_find_unmatch_addr() skip entries that are already
> marked SCTP_ADDR_DEL. Two bindx deletes in a row, with unacknowledged
> ASCONFs, should then no longer be able to empty the association's bind
> address list. When no undeleted survivor is left, the keep-last handling
> in sctp_send_asconf_del_ip() is used instead.
>
> > diff --git a/net/sctp/bind_addr.c b/net/sctp/bind_addr.c
> > index 31737f144c7f0..e20006b9f12e4 100644
> > --- a/net/sctp/bind_addr.c
> > +++ b/net/sctp/bind_addr.c
> > @@ -445,6 +445,12 @@ union sctp_addr *sctp_find_unmatch_addr(struct sct=
p_bind_addr    *bp,
> >        * can't change.
> >        */
> >       list_for_each_entry(laddr, &bp->address_list, list) {
> > +             /* An address already being deleted cannot serve as the
> > +              * one remaining address.
> > +              */
> > +             if (laddr->state =3D=3D SCTP_ADDR_DEL)
> > +                     continue;
>
> [Severity: High]
> Can the SCTP_ADDR_DEL mark be overwritten while its delete is still
> queued?
>
> The new check relies only on laddr->state. However,
> sctp_asconf_param_success() sets the state back to SRC on a successful
> ADD_IP ack, without checking the current state:
>
> net/sctp/sm_make_chunk.c:sctp_asconf_param_success() {
>     ...
>         case SCTP_PARAM_ADD_IP:
>                 ...
>                 list_for_each_entry(saddr, &bp->address_list, list) {
>                         if (sctp_cmp_addr_exact(&saddr->a, &addr))
>                                 saddr->state =3D SCTP_ADDR_SRC;
>                 }
>     ...
> }
>
> Take an association whose list is only A(SRC). The endpoint also holds a
> third address D, which is needed to pass the endpoint-level check in
> sctp_bindx_rem(). The reproducer in the commit message needs the same
> thing.
>
>   bindx ADD B
>     B is SCTP_ADDR_NEW, ASCONF1 (ADD B) sent
>   bindx DEL B
>     sctp_find_unmatch_addr() returns A
>     ASCONF2 (DEL B) queued behind ASCONF1, B marked SCTP_ADDR_DEL
>   peer acks ASCONF1
>     sctp_asconf_param_success() sets B back to SCTP_ADDR_SRC
>     ASCONF2 sent, peer holds the ack
>   bindx DEL A
>     B is SRC, so the new check doesn't skip it; B returned as survivor
>     keep-last branch skipped, ASCONF3 (DEL A) queued, A marked DEL
>   peer acks ASCONF2 and ASCONF3
>     sctp_del_bind_addr() runs for B and A, asoc list is now empty
>
> sctp_sf_do_asconf_ack() matches acks by serial number only.
>
> The next bindx ADD then reaches sctp_send_asconf_add_ip(). It takes the
> first entry without checking whether the list is empty:
>
> net/sctp/socket.c:sctp_send_asconf_add_ip() {
>     ...
>                 bp =3D &asoc->base.bind_addr;
>                 p =3D bp->address_list.next;
>                 laddr =3D list_entry(p, struct sctp_sockaddr_entry, list)=
;
>                 chunk =3D sctp_make_asconf_update_ip(asoc, &laddr->a, add=
rs,
>     ...
> }
>
> Wouldn't this hit the same NULL af dereference in sctp_make_asconf(), and
> the same diag leak, that the commit message describes?
>
> Could pending deletes be tracked in a way the ADD-ack path can't reset?
> For example, sctp_asconf_param_success() could skip entries that are
> SCTP_ADDR_DEL. Or the survivor check could look at the queued and
> outstanding DEL params.
>

This looks a legit one and makes your fix incomplete,
please confirm and maybe fix it by adding the check:

                list_for_each_entry(saddr, &bp->address_list, list) {
-                       if (sctp_cmp_addr_exact(&saddr->a, &addr))
+                       if (sctp_cmp_addr_exact(&saddr->a, &addr) &&
+                           saddr->state !=3D SCTP_ADDR_DEL)
                                saddr->state =3D SCTP_ADDR_SRC;
                }

in sctp_asconf_param_success(), as suggested.

> [Severity: Medium]
> Is the keep-last branch really the same as the single-address case here?
>
> With this change, a second delete issued while the first DEL ASCONF is
> still outstanding goes into the keep-last branch of
> sctp_send_asconf_del_ip(), which does:
>
>                         asoc->src_out_of_asoc_ok =3D 1;
>                         stored =3D 1;
>                         goto skip_mkasconf;
>
> sctp_process_asconf_ack() clears that flag on any error-free ack, even if
> asconf_addr_del_pending is still set:
>
> net/sctp/sm_make_chunk.c:sctp_process_asconf_ack() {
>     ...
>         if (no_err && asoc->src_out_of_asoc_ok) {
>                 asoc->src_out_of_asoc_ok =3D 0;
>                 sctp_transport_immediate_rtx(asoc->peer.primary_path);
>         }
>     ...
> }
>
> Take an association with [A(SRC), B(SRC)]:
>
>   bindx DEL A
>     ASCONF(DEL A) sent, A marked DEL
>   bindx DEL B
>     patched sctp_find_unmatch_addr() skips A, returns NULL
>     keep-last: pending =3D B, src_out_of_asoc_ok =3D 1, B marked DEL
>   peer acks DEL A, delayed only by normal RTT
>     A removed, pending B kept (no match), src_out_of_asoc_ok cleared
>
> That leaves the association with [B(DEL)] and src_out_of_asoc_ok =3D=3D 0=
.
>
> sctp_v4_get_dst() then rejects every candidate source address, and the
> IPv6 version does the same:
>
>                         if (!laddr->valid || (laddr->state =3D=3D SCTP_AD=
DR_DEL) ||
>                             (laddr->state !=3D SCTP_ADDR_SRC &&
>                             !asoc->src_out_of_asoc_ok))
>                                 continue;
>
> sctp_packet_transmit() drops packets when tp->dst is NULL.
>
> Keep-last relies on a later bindx ADD C to recover, by sending
> ASCONF(ADD C, DEL B). That ASCONF doesn't look like it can be sent
> either:
>
>   - C is SCTP_ADDR_NEW, so it can't be a source address without
>     src_out_of_asoc_ok.
>   - The transport reset block in sctp_send_asconf_add_ip() runs only when
>     asoc->src_out_of_asoc_ok is set, so it is skipped.
>
> Can the association do anything other than stall until the
> retransmission limits abort it?
>
> The clear-on-any-ack logic is older than this patch. Still, the commit
> message's "same as it already does for a single-address delete" relies on
> it.

asoc->src_out_of_asoc_ok must not be cleared if there's still a del-pending
address. As there's no available src address, sctp_v4_get_dst() must use
the new adding addr, clearing asoc->src_out_of_asoc_ok will cause that
src addr (f) not to be used due to the check:

                        if (!laddr->valid || (laddr->state =3D=3D SCTP_ADDR=
_DEL) ||
                            (laddr->state !=3D SCTP_ADDR_SRC &&
                            !asoc->src_out_of_asoc_ok))
                                continue;

Please fix it by clearing it only when asoc->asconf_addr_del_pending is NUL=
L
in sctp_process_asconf_ack(), like:

-       if (no_err && asoc->src_out_of_asoc_ok) {
+       if (no_err && asoc->src_out_of_asoc_ok &&
+           !asoc->asconf_addr_del_pending) {
                asoc->src_out_of_asoc_ok =3D 0;
                sctp_transport_immediate_rtx(asoc->peer.primary_path);
        }

Thanks.

pw-bot: cr

> [Severity: Low]
> This isn't a bug, but the header comment of sctp_find_unmatch_addr() stil=
l
> says:
>
> /* Find the first address in the bind address list that is not present in
>  * the addrs packed array.
>  */
>
> With this change the function also skips SCTP_ADDR_DEL entries. It can
> return NULL even when an unmatched address exists.
>
> Should this comment be updated? The same applies to the "Find one address
> in the association's bind address list that is not in the packed array of
> addresses" comment in sctp_send_asconf_del_ip().
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261127065017.2922776-1-bsdhenrymartin%40gmail.com
