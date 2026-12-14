Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797217621;
	b=l9E4l4PWPgMZ1iEoq5xK/sDXymv7hiC1PhL+iJNP68QNzgRMQPUbBd9cZC4UhTFwuPnP
	 pCACvfFFc9ROYW4gEl6VofvwtEijZYTjbQ/i2hQO5TpR9ONRB4QoJRTXLXcmvGf1N/A8/
	 f26Xk9Fj1kPrZMn70kbZ03i74wYP9QaOHVF0Ji+uDiGpiTS8RlMAfGvmexH18XI53h/KU
	 Iwws5OxoxU5l1NvtCHN2yzPTVjEvf2qDtrmBpWakbIqAiCqRWfEUz86CnoeIA8+hlo8eG
	 1N+bgsgFwUuwWEAMr+8QRou0i2jzqQzRjR5xwSIzH7jmyEGN1EDddzqxKzhdwM4GCOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=k5xc1yALJREvqprzviOgigTfm3BNqCm9xqw1mRtRylQ=;
	b=cikMb+WFFF+6tGsRcOml1t8jJVn8XqUxxnW0Fm2PYjlEtSQv2TIvVucOHTnYqZNhjExx
	 X0Wv1kUMPGQJOgRH6N6ESDAkwrTAddEUdYugWburrtE6QDceXTmrhJhKWTqRv1OBOxlb4
	 QjHIVMAjXSEI+kDW1iq2oqjDPofY0+EPBSoO8bQtJREHtlH9lTA7vrvWJTFdAcgR+TOwO
	 o7+9bmX6Bjk2hZlB4gCkz4hJp3ng3x4kOZKaJTsspKe/gU+igpiJlNcG6QdVE7swqJ6ol
	 oCj5o+IWG7OWSPx82ncnJgNInL2HZydFwylkm3+YchJJHEv6UO0jeto5kPTxuilSkUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J+IcUr7i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77648606A327
	for <linux-sctp@vger.kernel.org>; Mon, 14 Dec 2026 03:07:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77648606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J+IcUr7i
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e292a53ff5so1302393b3a.0
        for <linux-sctp@vger.kernel.org>; Sun, 13 Dec 2026 19:07:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797217621; cv=none;
        d=google.com; s=arc-20260327;
        b=hxLoHqmRhg7hvFP5tP87tLwi2Odq8vAe0Kq+PaCx+m5LenWIX4/tgqGF8nHOqSjtaz
         Oa065F5RNyOA6VMxwIS0qtInwUiVFZRHPPJovhCzdrK0uKxNhHyyZRhZbzQnr91ktw3l
         +WqYAgfh/TzwyVBJ88BGUFjrnUAuzmE4O1r0HvEq9GO/pw7waFCN345QBiTFV9tp+mxJ
         1fOG8FwtZeor+Xhyjw6NmUYZIvD/sq/FmsBch/8nCiwJZQ7A1EFMj3PsOmBvlSLrSH2K
         Lm/apLLAvy+wxntcI86lxZfmn40OckoXB5Y2/G2uCGUjOMavCqkJ1pwTPeZSK5rusA0P
         N0XA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=k5xc1yALJREvqprzviOgigTfm3BNqCm9xqw1mRtRylQ=;
        fh=KcctLqN/sFUtN6xWgpb82Fa2L6hhmR49gzwCj2o7xog=;
        b=M+96GU1T302mKNxBNgQ+VPF1V/VY560t5CTPcF3PTk29zxA923ZRcjW0siSRme/uPq
         BBya+Q4U8V6LtSpNnFYosWaOltK/7chzshKBg2YWcvDQpV2HndI6TGHjYgxYAiHvxbOp
         JgdadEmeWZ8zZvq6LHR6TQKWX+Q7as+OVIUqLxIcB7TLHcGlcCcpZL52GZ5ihyP0yyU2
         AaukffHXrOQLbaDs2KGG1X9NpNYUbNWVJyA6N9Y76iV5hyx5kL1KShfiXC/EehkBAprQ
         RYJSEhWil05ug3Jcj/RYVXyIQedYFzHMIRe/Q1cT9NXda/Gs4wpHc/dASPOHuMIQL7a/
         MP7Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797217621; x=1797822421; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k5xc1yALJREvqprzviOgigTfm3BNqCm9xqw1mRtRylQ=;
        b=J+IcUr7i9ybIZ9f/JmAkyfgfD5aS3xBIZPe2MkPkHcj08R5fsluCFZ81lzfZB6WD5X
         KCOIP0uxyUINGAUYxbpMhL7yHY5DM6RcBWd5HrztWhWjn4tKGjAhKNVp6hBmCptUA7XQ
         EAc0oxwCLaXaWFxvJIgKHGFEShmliyJss6imELmMphtmIMNVYP8Ofqa89u79Cdz210JL
         kKnh/VqZwLuYOnld28o17qaiHVqRTfZ5HAL3gnV3ZLFOzV61ubX5B/xfc4WNcYKEOlsT
         HiDF09Xs7I8tN7bgn9lJ0YEcXJdSiOsfov6pZQ3gMK59KaLNUFKXH33OTpRPkoJlmUH9
         +dig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797217621; x=1797822421;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k5xc1yALJREvqprzviOgigTfm3BNqCm9xqw1mRtRylQ=;
        b=hQviw+4U7bHTJ7IO8FDU/iu4bG7fJInGEfDEB5+sQZqAmZBQFs3z8F4YDDi+c5aVvi
         CD9h+cHDn642BQ8n5dA+eFOjU0hz/uS4keEsONU9R7RuOBwkiazYg0DlM9rZa5d04iRL
         Z292yJEQY3Lqr99/1041Fl+NN1dgz+cIcob/OqnZaN5moX0Os4WQCTuiszcbB/RorHj4
         /7PV83Fcd9jAPfoFBz3VQa01lTjvX8RHM0Hnxdr1xlP2oAByYMfkJ1445oAZSST72qIh
         8fhBTK3CFgjFVpnBJYZv1J5aHViL6myB/U3bw1mVmDf1q0SnDKbm+Y6rye6puV723rVW
         NHpQ==
X-Forwarded-Encrypted: i=1; AL+hErGjjEebvYS94Y8IwEiMh5Z3tX5N26ZyXBtUS+ZnRBoAKCphSZYpjjd5vEAhXtImubj/93N+X+M3fOBD@vger.kernel.org
X-Gm-Message-State: AB4q+uFxmxNa1owWcvsExFcpqmpzo7uYZGHaxpAScaDnK2OINUikYLCz
	Z5uiVptHkf2RGyHCZ7NQwe//TYDviD0uzSS4XCLNOfnS16m00KjqXDiVndy4apwcYo4NOUGS8Bw
	EPunIHm5FC17o7flTjgES9mQlMev/Up0=
X-Gm-Gg: AZFdTZeGo4cJXOnTdenQ4pi0LGhpReMLWftHK/mz8Y4oicGq6b1D7+Ij4OA1fTa8SJq
	KaQr3xnNwk99EZJfJSjMsUYjn/ucDgi2ZB7nWUXe9HDzodLTacn31qCMPSbR3/PrMSgtVmTENw6
	eRPKhMrBYp5VKMAFR4bOntWefCuS276l14b/iqlK/8m3sg26ST1WVVmD7rr0P+RHlt8rqRsAm0b
	qGvY0m2ODHuNlW3s00BkFOLu675l0ofTXkO1gFMrDn2mGPbQV/9MeU8VyoZUJt9zAltq81iTXx8
	Knz6GciMB+VBOGSmm2d2W62RsrNd1pYGKEGZR0SBPHNBtSZPNMrwx3W8ZPZxWfJ/baRiEssievo
	aSq86AyACrYm7ocbMTSZNBjsZTySTxJ3fraAitN3/AfZYk+sr3cQCVJ54cmBPdfNemc1p86hK6o
	5LDBb3RdMiwniDm6wf9Hs3m0fLfYTFlshRox4rnburQ5kXCIQOMqDV4vA=
X-Received: by 2002:a05:6a00:3013:b0:8dc:85d4:56b with SMTP id
 d2e1a72fcca58-8e9eacb160emr3195347b3a.38.1797217620666; Sun, 13 Dec 2026
 19:07:00 -0800 (PST)
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205144434.28458-2-kq5y@proton.me> <179683125243.3148.15522037471336125915@kernel.org>
In-Reply-To: <179683125243.3148.15522037471336125915@kernel.org>
From: Xin Long <lucien.xin@gmail.com>
Date: Sun, 13 Dec 2026 22:06:48 -0500
X-Gm-Features: Aa3M54pyEOQHBwhJ6A0rs6WSw-uVeg_zW6rNsS-Nes-KXk0wpH6I7i6Lxjpuats
Message-ID: <CADvbK_e4AwpT3hta2G97XXva9SyLV5rBJRo9ts2Ew_yc_2_Bxw@mail.gmail.com>
Subject: Re: [PATCH net 2/2] sctp: admit remote error notifications like
 received data
To: netdev-bot+sashiko@kernel.org
Cc: kq5y@proton.me, marcelo.leitner@gmail.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	linux-sctp@vger.kernel.org, netdev@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 10:47=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 (1) =C2=B7 Medium: 2 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] sctp: sctp_ulpevent_make_remote_error() thrashes memory on
>   unsubscribed sockets
> - [Medium] sctp: per-cause skb alloc and memcg reclaim loop under memory
>   pressure
>
> Pre-existing issues:
> - [High] The patch adds receive-buffer admission (the sk_rcvbuf check
>   plus sk_rmem_schedule()) to only one place:=E2=80=A6
>
> --
>
> sctp: admit remote error notifications like received data
>
> This commit adds a receive buffer check and sk_rmem_schedule() to
> sctp_ulpevent_make_remote_error(), matching how DATA is admitted, so that
> SCTP_REMOTE_ERROR notifications no longer go past sk_rcvbuf. It also make=
s
> sctp_cmd_process_operr() keep walking the error causes when a notificatio=
n
> can't be built, so causes such as an unrecognized ASCONF still get handle=
d.
>
> > diff --git a/net/sctp/ulpevent.c b/net/sctp/ulpevent.c
> > index da899e8168d91..394f776c71d13 100644
> > --- a/net/sctp/ulpevent.c
> > +++ b/net/sctp/ulpevent.c
>
> [ ... ]
>
> > @@ -389,16 +391,29 @@ sctp_ulpevent_make_remote_error(const struct sctp=
_association *asoc,
> >       /* Pull off the ERROR header.  */
> >       skb_pull(chunk->skb, sizeof(*ch));
> >
> > +     /* One notification is queued per cause.  Admit it to the receive
> > +      * queue as sctp_ulpevent_make_rcvmsg() admits DATA.
> > +      */
> > +     if (asoc->ep->rcvbuf_policy)
> > +             rx_count =3D atomic_read(&asoc->rmem_alloc);
> > +     else
> > +             rx_count =3D atomic_read(&sk->sk_rmem_alloc);
> > +     if (rx_count >=3D READ_ONCE(sk->sk_rcvbuf))
> > +             goto drop;
> > +
Please change the check to:

        if (rx_count >=3D READ_ONCE(sk->sk_rcvbuf) ||
            !sk_rmem_schedule(sk, chunk->skb, sizeof(*sre) + elen))
                return NULL;

keeping consistent with the one in sctp_ulpevent_make_rcvmsg().

instead of if (!sk_rmem_schedule(sk, skb, skb->truesize)) below.

> >       /* Copy only this cause into the notification, not the rest of th=
e
> >        * chunk.
> >        */
> >       event =3D sctp_ulpevent_new(sizeof(*sre) + elen, MSG_NOTIFICATION=
, gfp);
> > -     if (!event) {
> > -             skb_pull(chunk->skb, elen);
> > -             goto fail;
> > -     }
> > +     if (!event)
> > +             goto drop;
> >
> >       skb =3D sctp_event2skb(event);
> > +     if (!sk_rmem_schedule(sk, skb, skb->truesize)) {
> > +             kfree_skb(skb);
> > +             goto drop;
> > +     }
> > +
>
> [Severity: Medium]
> What happens here when the socket is still under sk_rcvbuf, but the
> global SCTP memory limit or the socket's memcg is exhausted?
>
> The rx_count check passes and sctp_ulpevent_new() allocates the skb
> with GFP_ATOMIC. sk_rmem_schedule() then fails, firing
> trace_sock_exceed_buf_limit(), and the skb is freed again.
>
> sctp_cmd_process_operr() no longer returns on a NULL event, so the
> loop does the same for the next cause, and the next. A maximum size
> ERROR chunk can hold roughly 16k 4-byte causes. One chunk from the
> peer becomes up to 16k alloc_skb() / __sk_mem_schedule() /
> kfree_skb() cycles with the socket lock held. Nearly all of those
> notifications will be rejected too, since the memory situation is
> unlikely to change between two causes.
>
> In the backlog path (__release_sock() -> sctp_backlog_rcv())
> softirqs are enabled, so gfp_memcg_charge() returns GFP_KERNEL. Each
> failed mem_cgroup_sk_charge() can then go into try_charge_memcg()
> direct reclaim. The process that owns the socket would stall for the
> whole chunk.
>
> Before this patch the first failure ended the walk, so this
> amplification could not happen. The cost was that the ASCONF
> handling got skipped, which you rightly want to keep.
>
> sctp_ulpevent_make_rcvmsg() checks sk_rmem_schedule() before it
> clones anything, while here the check comes after the allocation.
> Could the admission be done before sctp_ulpevent_new()?
> Alternatively, sctp_cmd_process_operr() could stop building
> notifications for the rest of the chunk once one is rejected, and
> still walk the causes for the SCTP_ERROR_UNKNOWN_CHUNK handling.
>
> [Severity: Medium]
> Does this need to check whether the association actually wants
> SCTP_REMOTE_ERROR before doing any of this work?
>
> sp->subscribe starts out as 0 in sctp_init_sock(). On a default
> socket, every cause in an ERROR chunk still builds a notification
> here. enqueue_event() then throws it away in sctp_ulpq_tail_event()
> or sctp_enqueue_event() when sctp_ulpevent_is_enabled() fails.
>
> Before this patch that cost an alloc, an sk_mem_charge() and a free.
> sk_forward_alloc dipped to -truesize and came back to 0.
>
> Now sk_rmem_schedule() runs first. With sk_forward_alloc at 0 it
> goes through __sk_mem_schedule() and __sk_mem_raise_allocated().
> That bumps the global sctp_memory_allocated, calls
> mem_cgroup_sk_charge(), and may call sk_enter_memory_pressure().
>
> When the event is freed right after, the path is sctp_sock_rfree()
> -> sk_mem_uncharge() -> sk_mem_reclaim(). It sees a full page of
> forward alloc and calls __sk_mem_reclaim(). sk_forward_alloc is
> back to 0 for the next cause, and the whole cycle repeats.
>
> A peer can pack roughly 16k minimal 4-byte causes into one 64KB
> ERROR chunk. That is up to 16k charge/uncharge round trips per chunk
> against the global counter and the memcg, for notifications nobody
> asked for.
>
> The chunk may be processed from the backlog via __release_sock() ->
> sctp_backlog_rcv(). There softirqs are enabled, so
> gfp_memcg_charge() hands GFP_KERNEL to mem_cgroup_sk_charge(). Each
> round trip can then enter memcg direct reclaim while the socket is
> owned.
>
> One possible fix is to check
> sctp_ulpevent_type_enabled(asoc->subscribe, SCTP_REMOTE_ERROR) right
> after pulling the error header, and go to drop when it is not set.
> That would skip the allocation, the copy and the accounting on
> unsubscribed associations. Would that work, or is there a reason the
> notification has to be built anyway?
>
You may add a bool notify, and initialize it to

notify =3D sctp_ulpevent_type_enabled(asoc->subscribe, SCTP_REMOTE_ERROR);

and then only create the event when it's true, set it to false if it
fails once, like:

                if (notify) {
                        ev =3D sctp_ulpevent_make_remote_error(asoc, chunk,=
 0,
                                                             GFP_ATOMIC);
                        if (ev)
                                asoc->stream.si->enqueue_event(&asoc->ulpq,=
 ev);
                        else
                                notify =3D false;
                }

NOTE: you may need to move skb_pull() out of sctp_ulpevent_make_remote_erro=
r().

This way you will address both concerns above.

Thanks.

pw-bot: cr

> [Severity: High]
> This isn't a bug introduced by this patch, but the same problem exists in
> other notification builders that a peer can trigger. The admission check
> only lives in this one builder. Should the other peer-triggered builders,
> or the shared notification path, get the same treatment?
>
> In sctp_sf_eat_auth() in net/sctp/sm_statefuns.c, every authenticated AUT=
H
> chunk whose key id is not the active one builds a notification:
>
>         if (asoc->active_key_id !=3D ntohs(auth_hdr->shkey_id)) {
>                 struct sctp_ulpevent *ev;
>
>                 ev =3D sctp_ulpevent_make_authkey(asoc, ntohs(auth_hdr->s=
hkey_id),
>                                     SCTP_AUTH_NEW_KEY, GFP_ATOMIC);
>
> Nothing updates active_key_id here. A peer using a valid non-active key c=
an
> therefore queue one SCTP_AUTH_NEW_KEY event per packet.
> sctp_ulpevent_make_authkey() calls only sctp_ulpevent_new() and
> sctp_ulpevent_set_owner(), with no sk_rcvbuf or sk_rmem_schedule() check.
>
> sctp_process_strreset_outreq() in net/sctp/stream.c has the same issue. I=
t
> builds a stream reset event for each RECONF out-request whose request_seq
> matches strreset_inseq, and strreset_inseq is then incremented:
>
>         asoc->strreset_inseq++;
>         ...
>         *evp =3D sctp_ulpevent_make_stream_reset_event(asoc,
>                 SCTP_STREAM_RESET_INCOMING_SSN, nums, str_p, GFP_ATOMIC);
>
> The peer controls request_seq, so it can step it forward without limit. T=
he
> other sctp_ulpevent_make_stream_reset_event(), assoc reset and stream cha=
nge
> call sites in stream.c look similar.
>
> sctp_ulpq_tail_event() only checks the subscription and RCV_SHUTDOWN befo=
re
> it splices the event into sk_receive_queue.
>
> sctp_skb_set_owner_r() only calls sk_mem_charge(). It never raises
> sk_memory_allocated or charges memcg.
>
> So a subscriber to SCTP_AUTHENTICATION_EVENT or SCTP_STREAM_RESET_EVENT t=
hat
> doesn't read its socket would still keep notifications beyond its receive
> buffer and outside the SCTP memory limits. That is the failure the commit
> message describes for SCTP_REMOTE_ERROR.
>
> >       sre =3D skb_put_zero(skb, sizeof(*sre));
> >       skb_put_data(skb, chunk->skb->data, elen);
> >
>
> [ ... ]
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261205144434.28458-1-kq5y%40proton.me
