Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796771369;
	b=26zbRFfIGghyAePobwUU1wCAMQymCKxsYCz4x6pwQDrW2Y7TFo4bYP20kR3J30EYaPou
	 0ktgP4T7rur18EpdaWk1Vy00pQJ8CPnEThTTr0ScmhMVsIv2BCd0usADTKHJoWk1ehdr1
	 5egaX/lzztK1jHG3U7qeGn2L2lXxRdYw+vvQ3sKYAUe/B2VffmO2thewgPZOfh0g/xtC0
	 s0utvBp5TP2eqxrcg4DzH17BeLSPaz/1EGyRaTtJmnxk1QDfUjvpeEILLrYWRrk3UFQif
	 d6guZa/f7tzpwytsxU5aqi2pz7a2W0jDaLDIgAJpu5A5Rb8fbxyfVqmQH84ChKWHIng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HwcMl9L87SdHIPXLvq/ee9UhrVr968/ywChst4rE6Ak=;
	b=nxTcZeN7N6LJFg8cmJQOm82yFM6Xk6Da0g8fglz7PirsmlEzLP0Eh7igG/1CUTRXq+55
	 yFhLesNP9j1yO26nKStzNCHMwp4aWDv/7nLZL4iCe6xxIHd6pZVqYfRR0w1EGdqlVynH/
	 W3R69rTKAUiddQqhFBPoP2MG6M6eC2FUrm+yg5MmR7Own3O2z5lRRmvZzBUfLltJ1voT3
	 0A3Z3P9ZSNdD814+j/ZzzrPNxf+Nebzjc6A8gdYX9mevA9pGpTbmZyEQiWPKgCJbO1Qtn
	 r5Jt1Nbo8WKuj6gfaLQU0bWAbF8uArCj8ce9+biL4C7IZvm2F7hyPWt8gMjPCAEf3gw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=lVvxWRsD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C170B606A32D
	for <linux-sctp@vger.kernel.org>; Tue,  8 Dec 2026 23:09:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C170B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=lVvxWRsD
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-4ad89c49e0dso120568fac.2
        for <linux-sctp@vger.kernel.org>; Tue, 08 Dec 2026 15:09:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796771367; cv=none;
        d=google.com; s=arc-20260327;
        b=iGfUmkY8DtpW/rXDtpxLTNuxQJmk27/6AA4xT2gGv3mOiSltuc8OPu0v+/AFRawi43
         baBDghWrQGKBwp1uQR4q72EYF+pv/1vOIoaJW8YohnZAsoEp45QEQ1esxN5N9wO5vHO2
         p34E/ZK9DeNkz3ri+jdF9o/T61Ks6aXTibWtnIjlWYKBA6RGbNcpQ7tj1GNqExDNIAfE
         SJQsbtnFL5QV4GJRRULL49D6YhEJA9NRfY1rSdmHQQSfzeUUYhcTsrwO8lCRdUXP7WOi
         xL0IgbBBx3lbyTKm0dEIOEOmvsEyZqXt7nX5gNYkHUBjQGuLNYQbML/6MMRsaR7+PWWf
         hZTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=HwcMl9L87SdHIPXLvq/ee9UhrVr968/ywChst4rE6Ak=;
        fh=EZ4KWk7UQI+G2l8DGE9c2RdhjMoiSwGF+dVSdY0N9Jo=;
        b=ldmaTwPJ5vwSYTWXyS9PhCi/qumxCgoEJ74GiKbtWB+VDzE38lrSyIRYQvgJMCl+ll
         wT1ODsytMWuo3jTLK9+nno73kjDogmYv+BaexVsrTz4vQebdLL9tI+5CC7bBq0zdc98x
         oH8SpzHFDTmd8q/3CfqTQzK81uO5GvCsv0pQN8KfINl0A/gaZOuWLer4GTzrAc834u9/
         q/IOWMg2dQ81SPXgvgWXKTvQarkYvotAO2usAgbEItp/72Mz0mdl8wDpZVKGsWhhIZCn
         LvhpIdT2RFpyzXC1SUXCyTLWz2SNuMBbM4n0gO9dpoQfjC3QIhdqcK9cKNu+sI00dqhi
         7z1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1796771367; x=1797376167; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HwcMl9L87SdHIPXLvq/ee9UhrVr968/ywChst4rE6Ak=;
        b=lVvxWRsDJuVBRyYuB8oeRrwDGZPk9Of2iwhUTRZlJ8XpYW3eccPFEPGs2AJfJdhW4/
         y6e5vSLmEVz2lXD93UhHM1MqSimeTdMxqoKwkTF+cWKv2mbXpCSmaOJeFa9SLWE2DEmU
         8AofnupzEAasPy117Lk/XFvR734Zicv6kU9BvUfD5FphBbrPSaFGyfAPrNJi5NLQOvaL
         nsHfnbCfxEBXqAoJgMoA1OXsNn8S+RIuTYnQRDgr++9bOFZvNxc0e01kKAKcUYwOc2yM
         EAYgVlTNN+R2FAFtH8xL6JVfHeGpDuXa1p19zZTgE5APEVy+TZoPQ1S4dt+rUXztdW/6
         ZpsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771367; x=1797376167;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HwcMl9L87SdHIPXLvq/ee9UhrVr968/ywChst4rE6Ak=;
        b=PlzpT0JXzo18EWCFzyef+IPY8lvROpLiCU+R6BUHRtx0jb2jmp4WzqdHYpJuXs62px
         0EdfVkqV+nzQZnRlkObiwEArMr196o0xU3AwDQXrq8UoQJp6dxhKPpKMVql2CpnU7BQT
         QAdEYjTTYVVJVIPLRc3Vblu+TnPjdskEjDlzFg/BkJQXBjV0ay7YHPfJQ3uD6zee79c5
         4XppA7zbb8X/BxBHbCwjVoVI2orgQ9sHl25jSTfhGxAVgBBE3+Dk8UkN/0Vw9ZECrfFQ
         MrcI6HA4Aqty6f71iUCEemTBmzQwDRUNAaSsgdfV5C1F3WywqwKAyMH91bjka2zJVsyI
         SZ8A==
X-Forwarded-Encrypted: i=1; AL+hErGU6Ze6bkWPWC2+EtZ/yzsnU4pTFw//45yJ4nDVAxrPKJ6QnfEEtPkTUEyJRZzZY7e2E+i//+QE68yZ@vger.kernel.org
X-Gm-Message-State: APuU4Z/u+l2V3hMsdHUT6eLcjDdq/Yq9oaxMSAa3maFOgs28k1jq4z64
	57HNXJ9x5S0dqMHzNywQxHmyFRMfJ3PObGc+81HdOKh5O1xDYyVuRtrdkK/EGKaNG1rjGvkdl/h
	82QoFZJe1FUoQQ3D9UBM/RE/JN3FrDe2luTKeNiPsmno=
X-Gm-Gg: AZFdTZeWZ4nYn6ZVVn2Uoc4ptDvjQeYbRVPm70nfFfDENmmxEl6MSdNDbIcJiv2T6NY
	fX9oTFLxpyznWTM4HTMbe81u35b00IxSlfLtY2ssGNY0J5+awYONwfzVMV2ubRpdVzd+szFKUEw
	+M0+hzyKP63xY6jKXsViAfPGDXOJJP088omclaHfN7DcROx2hDbssHbUgFNUg9dHhLKlnp1wR7A
	aNtNx8lfzbnKU/B3Eil6O8XSIjrIUZ0nWyV8zrcpxx2B9r5j454pZL2KbNCXr3hvezR0lZz7lTG
	LUh8cGNfxciExg99bMHcpfRJmV17oDcha1MQHuYGZ7ineeVeJJMxw8LjgBbUn2ye6NNaVe4kjYl
	EHgPNesqW3H7VsfVvucjFKNtyqP5Uc9aKkkRoehb7C2gx8rmcVTIN/yzJls2UMjfq8Dmiqqfs10
	Lg2GbuZ/E+r9GOUVadqhCF9uEfkeSfjL+kGAhxxSbwLBKouxbpxolwC9gwnYGy4nLO1HiCqvLaW
	sKW7oW3xiO+
X-Received: by 2002:a05:6808:4fde:b0:568:2816:33bc with SMTP id
 5614622812f47-57f93eacf38mr755203b6e.66.1796771367615; Tue, 08 Dec 2026
 15:09:27 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 15:09:27 -0800
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: ryosuke@ikotaslabs.com
In-Reply-To: <CADvbK_c68GhNw8Ek2TcXmVDugVDFn-+dx_mq2WpbXXjcWL-2Bg@mail.gmail.com>
References: <20261207195516.1108605-1-ryosuke@ikotaslabs.com> <CADvbK_c68GhNw8Ek2TcXmVDugVDFn-+dx_mq2WpbXXjcWL-2Bg@mail.gmail.com>
Date: Tue, 8 Dec 2026 15:09:27 -0800
X-Gm-Features: Aa3M54qJWyE7cLMHuXczX0qDr8eEdKA9yr44Xp8IRSUxVnQ6bK2FEt5QHLREKM4
Message-ID: <CAN2NGG4+_VQ-jUQ2rqjNZH659+drSzD_RKiTAm4Hrg9NGDt6eQ@mail.gmail.com>
Subject: Re: [PATCH net] sctp: only roll back unused implicit associations on
 send errors
To: Xin Long <lucien.xin@gmail.com>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, linux-sctp@vger.kernel.org, 
	netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Yudai Fujiwara <yudai@ikotaslabs.com>, Satoki Tsuji <satoki@ikotaslabs.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Xin,

Thanks for the suggestion. I tested it on 13781efe819f (x86-64, KASAN
and lockdep) in three builds with the same .config: the unmodified
base, the base with everything from your mail (the CLOSED check and
both ESRCH cleanups), and the posted patch.

Your version fixes the reported case. With two senders to the same
destination, where the second queues a record and the association is
established before the first send times out, the association survived
the timeout in 3/3 runs (base 0/3, posted patch 3/3).

The interleaving cleanup also looks fine. With intl_enable=3D1, an
interrupted handshake wait returns EINTR instead of ESRCH. The
association stays usable if the peer completes the handshake, and is
reclaimed by the T1 timer if the peer does not respond. I tried both
orders of the two senders.

No KASAN or lockdep reports appeared on any build.

Two cases behave differently from the posted patch. Both are IPv4
loopback as UID 65534 with intl_enable=3D0 and sndbuf_policy=3D0, and each
result was the same in 3/3 runs per build.

1) First send fails after ASSOCIATE

sctp_sendmsg_to_asoc() calls sctp_primitive_ASSOCIATE() before
sctp_datamsg_from_user(), so the association has already left CLOSED
when the copy fails. On a new SOCK_SEQPACKET socket with no
association, a single one-byte sendto() from an unreadable buffer
returns EFAULT on all builds. With your version the listener still
accepted the association and sent a 41-byte record back, which
recvfrom() on the original socket returned intact with the right
address and port. On the base and with the posted patch the
association is removed: the peer address lookup returned EINVAL and
the listener did not become readable within two seconds.

2) Another send waiting on the same CLOSED association

Two sends wait for send-buffer space on the same new association,
still CLOSED. A signal interrupts the creator, which returns EINTR
while the other send is still waiting. On the base and with your
version the destination lookup returns EINVAL right away. With the
posted patch the association is still there (ID still 0). I then made
room in the buffer and sent another one-byte record to the same
destination to wake writers. That record arrived on every build. The
waiting send returned ESRCH on the base, timed out with EAGAIN with
your version, and succeeded with the posted patch, with its own record
delivered too.

The second case already fails on mainline, and your version changes
its errno from ESRCH to EAGAIN. The first is a change from mainline: a
failed sendto() now leaves an established association behind. The
initiating_sends counter in the posted patch is there for these two
cases.

If both are acceptable to you, your version is the much smaller fix.
Which would you prefer for net?

Thanks,
Ryosuke


On Tue, 08 Dec 2026 11:38:58 -0500, Xin Long <lucien.xin@gmail.com> wrote:
> On Mon, Dec 7, 2026 at 2:55=E2=80=AFPM Ryosuke Iwahashi <ryosuke@ikotasla=
bs.com> wrote:
> >
> > An addressed send can create an association and wait for send buffer
> > space with the socket lock dropped. Its peer transport is already
> > visible to other senders. If another sender queues a record before
> > the creating send fails, rollback tears down an association that can
> > still have receive events on the socket. With message interleaving, a
> > peer can also deliver data before the initiating send copies its record=
.
> >
>
> Hi, Ryosuke,
>
> Can you try fixing by rolling back only a still-unused implicit
> association in sctp_sendmsg()? like changing the check under the
> 'if (new)' branch to:
>
>                 if (err < 0 && asoc->base.sk =3D=3D sk && !asoc->base.dea=
d &&
>                     sctp_state(asoc, CLOSED))
>                         sctp_association_free(asoc);
>
>
> Also, as it's checking !asoc->base.dead with the fix, as a improvement yo=
u can
> delete these ESRCH returns for already dead asoc in sctp_sendmsg_to_asoc(=
):
>
> @@ -1886,15 +1886,11 @@ static int sctp_sendmsg_to_asoc(struct
> sctp_association *asoc,
>                 if (asoc->ep->intl_enable) {
>                         timeo =3D sock_sndtimeo(sk, 0);
>                         err =3D sctp_wait_for_connect(asoc, transport, &t=
imeo);
> -                       if (err || sk->sk_shutdown & RCV_SHUTDOWN) {
> -                               err =3D -ESRCH;
> +                       if (err || asoc->base.dead)
>                                 goto err;
> -                       }
>                         err =3D sctp_sendmsg_check_stream(asoc, sinfo);
> -                       if (err) {
> -                               err =3D -ESRCH;
> +                       if (err)
>                                 goto err;
> -                       }
>                 } else {
>                         wait_connect =3D true;
>                 }
>
> and in sctp_wait_for_sndbuf():
> @@ -9340,11 +9341,10 @@ static int sctp_wait_for_sndbuf(struct
> sctp_association *asoc,
>         for (;;) {
>                 prepare_to_wait_exclusive(&asoc->wait, &wait,
>                                           TASK_INTERRUPTIBLE);
> -               if (asoc->base.dead)
> -                       goto do_dead;
>                 if ((!*timeo_p) || (transport && transport->dead))
>                         goto do_nonblock;
> -               if (sk->sk_err || asoc->state >=3D SCTP_STATE_SHUTDOWN_PE=
NDING)
> +               if (sk->sk_err || asoc->state >=3D SCTP_STATE_SHUTDOWN_PE=
NDING ||
> +                   asoc->base.dead)
>                         goto do_error;
>                 if (signal_pending(current))
>                         goto do_interrupted;
> @@ -9374,10 +9374,6 @@ static int sctp_wait_for_sndbuf(struct
> sctp_association *asoc,
>
>         return err;
>
> -do_dead:
> -       err =3D -ESRCH;
> -       goto out;
> -
>  do_error:
>         err =3D -EPIPE;
>         goto out;
>
> Thanks.
