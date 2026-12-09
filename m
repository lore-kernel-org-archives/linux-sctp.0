Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796783017;
	b=KstlclGM09bYULcJt7FQwEV8Qgg0ZU4ovt5cu70xlVihvPZZhDln/SNymF1I80FRdmsE
	 /5aTMTjIZr5tW30sTYEd2fYhSnHK8EN3KQhEOJ+rTf3w7I3EYSKZ2A++BuAaKbkGG6P6R
	 S/jz5QUbeYrXjs7erEDI/AwInhp+FFdDqTqBMipTFdB9Ea2LrDLlMTc21n8aCg6c5e5rd
	 ZiRq6yYJkE+lgJ9/KfuwP34pcPC8HdXVnaQDSTIfWtgoiZRXQbeQDLgQhcICi2Do1Yp4m
	 qQMN/GFZpyeQMUCws95IItwcBXboWKg3ZDwfZRaQE2oUdId6gwxFBxrlx9xNHu4Pn9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XRCGgOMdy9v7aFikj51RfCMztaMIRPG5dSBbbT5dyYo=;
	b=lkw/aasRXRNFBi2GIqBmfpfre+1Q30t8hX55neO+sFvJNWqyuGUQs+/dkKJTOXQbU/kp
	 xhZHkYWO5vxSggS666qn6D5uLrjZzIoN45KE0cNkrpudMI9oaFekZXVZ0uMlWg9trqixp
	 BgFu+ycIM0IsJ42gb6g+FNnzin7n9f952lj8l8wMDfO3rqvo24KKE+w4tsgXHEXeE1cwK
	 98XVTGm0M0CKuD3p7KawI3b8Gl/GofTyQUvGaO87Wm3m3qXsigQHXbEsS4LI36PWbLj7F
	 PQiMhtxJxOye0H6brR9RNNWwaSC+f1MJhLUaXMhvd9Awdip8HGV76Ggg/bILBSOjkpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a7lWTdQd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74BB3606A32D
	for <linux-sctp@vger.kernel.org>; Wed,  9 Dec 2026 02:23:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74BB3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a7lWTdQd
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so326064a91.1
        for <linux-sctp@vger.kernel.org>; Tue, 08 Dec 2026 18:23:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796783015; cv=none;
        d=google.com; s=arc-20260327;
        b=N77Ka0reYpsqoIlCQLuc3RPkouJxpwHNv35LmqVuH/0JrtcMS4hpvaXvBT1pqO8KMQ
         +bD9Vg+QOnNJdFFN0d4ow0vfhvi0vMQDrEkFS5IKQ6E64mcd56fKxItZYz9xvqza6Vo5
         9TaTsAHnGKu2PGuZ55kaaQQK/ZXN2iCVffNqYhUn1R0o+vUY2z3O0Am+tr9PkLll72Ab
         6CDUc2IgLmmHl79BKSHZwBSp/16v5FfnHnS7drJp1cqPOcAAgjvIuZ+mPqqtlNNh2bW0
         NUjBHA+RFLlalFinZVO6l9KuhoMDPGX/SVxB/fz0Wz9lkD0tqPF+2P49D0auT/VxVC5R
         VCuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XRCGgOMdy9v7aFikj51RfCMztaMIRPG5dSBbbT5dyYo=;
        fh=ZkNKdos54VITgOmVfYLNMNd6q+UXNFuzPkNAOQFy3A4=;
        b=gAf1TyyXVlKaZHZOIRC3KEAOuLQa4cxm7DXZJFrpF3qXukC8Nc9rT5sZz/HG9GXnXR
         TI9wPU2OCTsfSrg0osXDpLj5SG1/FxmQcFag2bbW4yZ04P8Oxrn0SmM9PQ6fu0JLOVJk
         VsXeq5bWd+B934i4DBh9d0rgE1G4b2lgl3zvyhs4PgNCIFYbUCmBk+PCKaoOj+1BTTwC
         zYc+Ce3D3nzeMk0QAv4DuIh9Ml0tpGdX5//tOfiymQgoH+vclHSj/e0IEgKAGSwwBC6a
         6QvNgDIqvXUmhZudDn7Bmco8fCKgsfb2epfKZg22atZwE39yBSPjiKbHKZ/+NWeFp5VI
         /vkQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796783015; x=1797387815; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XRCGgOMdy9v7aFikj51RfCMztaMIRPG5dSBbbT5dyYo=;
        b=a7lWTdQdRegdNqoiI6wwSc4Eea1PUKFW1eTUgLbUzTdyxE7fB/fRN7mdX6OuP1NVHm
         /pZ6RnZ+Ln8RzPkcta+TDnfqJNdADgydJgfKj/GY9aNmWo/f/3H/QC4Hb0rY6phCeJmk
         D+BrOxYoxAq11IKxRckttimRJMLWZD4jP0vUCVlVVF2Z7GuNREp5dfcBYdYv4ywW4fSn
         tu/dWvac12LEK5KeCS5EFEK7NQZ953sDV0tVshLytkL8+4Fu2kWLjAejGpp7oEhFrkUO
         UgS8hWplwCnavBvGAH33eZlMt0Sou8xSe9jocJrLaBQXWrAqH16wBtRw/jvpHUbiSGRO
         8rbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796783015; x=1797387815;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XRCGgOMdy9v7aFikj51RfCMztaMIRPG5dSBbbT5dyYo=;
        b=u1vrPt++QUXKlnktqhfdubtNy7Zs6EgLI1vpL5VNxKlANhbAkhu+5ltZeO7wHYK7W9
         TXB83amsn321vMJfYhF4Np20eXvEmFchsggcbLcBMh4ouOPAvp8BxlfVDCFaR7G0Ud5+
         tL6H9qHfnsteRJlutwORXrdL7tdnMsGved/1R9LyPRxkvRQ8LW/EfZfsB5xvLiYgpRkA
         o2wYoJGSz099dbXQsMpp5RhUSHIY4eckVePU81G/Y0/cfVrBAv65mkGkWnuuzKO9XeNr
         aGW9GpyBSQtIqavju9WKedrwslp7bf1MTToia7cV/86Y1CO6DWqApKW4uEtylV/kJW+C
         TAuw==
X-Forwarded-Encrypted: i=1; AL+hErFLZB65LvcSA8z11Kx+hreVTnB2bHcH9OcbqWtMdVRfv7OG1nP32LKM0I0GuSuo3Myk200zz8v5HOoP@vger.kernel.org
X-Gm-Message-State: AB4q+uGsRJroIXI5dhgz05EYEMPrN3yMo6T/rhafkvMarTNxQE9CJICy
	2lwiSM5Cq5c5vdD3Uh2CW9ctyyq1dvHlJQKP5ZfkrIJ4VS0IXrm/zgMi5PGzmzkLK8n/oWD5zEi
	oAJRdQ20Z9P42puJWmbK0cOESpzGpyGg=
X-Gm-Gg: AZFdTZf19H0rSMlBoFDQ1WnyT//v5H1jgteOa+Fq2UHSg5pfa+Rf8jjkUZHht0uIvJ2
	JIuN34W+jC0tbyq/enW/GXy8GsegXbz1tTtAtRGDM/W5UgQHYakOtbtgclg4NB1fITyzLwIdlxZ
	+wuTKr0f/Vlzs93haXLOmYVr3iHM7RDaqGJOQAlA9UFe1gH+SP/ho+vSUCM4k+W5vvHMW/i8FoF
	ySo+/aeEr7gvbacssU+X5tKmfZGu2b3gs1UmMchn7/RY4IKzsoXUuyE5k0gGal7YUL9pWn+UP4J
	usLKKxOhS/4/6iizV07FWEgFfGaeQbunTNvDOkuZ29cD9K5UMkmrYAep9wTfLAxkU34FOOUZgXR
	qOH8pzFDWJPsHxy0mxMtpYNq5ZXlHwNjE6Lw3G34SMVSq30ERtzrpnAm6vb7WG8De3uAqyZ0M67
	9HUoCtr0Ax3CAZp98I4W8YXo+bPzKsAJHBYzZwPBsbrL5eEA9SUfsEJfxK1g==
X-Received: by 2002:a17:90b:2689:b0:3ac:ffb8:183b with SMTP id
 98e67ed59e1d1-3b86f4e5982mr1620813a91.51.1796783014628; Tue, 08 Dec 2026
 18:23:34 -0800 (PST)
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207195516.1108605-1-ryosuke@ikotaslabs.com>
 <CADvbK_c68GhNw8Ek2TcXmVDugVDFn-+dx_mq2WpbXXjcWL-2Bg@mail.gmail.com> <CAN2NGG4+_VQ-jUQ2rqjNZH659+drSzD_RKiTAm4Hrg9NGDt6eQ@mail.gmail.com>
In-Reply-To: <CAN2NGG4+_VQ-jUQ2rqjNZH659+drSzD_RKiTAm4Hrg9NGDt6eQ@mail.gmail.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Tue, 8 Dec 2026 21:23:23 -0500
X-Gm-Features: Aa3M54qUo2R72SgqegP5PMSksPivgtez7C1eDdI_XUm8wKIOEgpkE3bUUnVUvbA
Message-ID: <CADvbK_fhqLUFnj_h68B8f9CifeA7X9w602JvLSj1Rrs173cPDw@mail.gmail.com>
Subject: Re: [PATCH net] sctp: only roll back unused implicit associations on
 send errors
To: ryosuke@ikotaslabs.com
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, linux-sctp@vger.kernel.org, 
	netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Yudai Fujiwara <yudai@ikotaslabs.com>, Satoki Tsuji <satoki@ikotaslabs.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 6:09=E2=80=AFPM <ryosuke@ikotaslabs.com> wrote:
>
> Hi Xin,
>
> Thanks for the suggestion. I tested it on 13781efe819f (x86-64, KASAN
> and lockdep) in three builds with the same .config: the unmodified
> base, the base with everything from your mail (the CLOSED check and
> both ESRCH cleanups), and the posted patch.
>
> Your version fixes the reported case. With two senders to the same
> destination, where the second queues a record and the association is
> established before the first send times out, the association survived
> the timeout in 3/3 runs (base 0/3, posted patch 3/3).
>
> The interleaving cleanup also looks fine. With intl_enable=3D1, an
> interrupted handshake wait returns EINTR instead of ESRCH. The
> association stays usable if the peer completes the handshake, and is
> reclaimed by the T1 timer if the peer does not respond. I tried both
> orders of the two senders.
>
> No KASAN or lockdep reports appeared on any build.
>
Hi, Ryosuke

Thanks for the testing and analysis.

> Two cases behave differently from the posted patch. Both are IPv4
> loopback as UID 65534 with intl_enable=3D0 and sndbuf_policy=3D0, and eac=
h
> result was the same in 3/3 runs per build.
>
> 1) First send fails after ASSOCIATE
>
> sctp_sendmsg_to_asoc() calls sctp_primitive_ASSOCIATE() before
> sctp_datamsg_from_user(), so the association has already left CLOSED
> when the copy fails. On a new SOCK_SEQPACKET socket with no
> association, a single one-byte sendto() from an unreadable buffer
> returns EFAULT on all builds. With your version the listener still
> accepted the association and sent a 41-byte record back, which
> recvfrom() on the original socket returned intact with the right
> address and port. On the base and with the posted patch the
> association is removed: the peer address lookup returned EINVAL and
> the listener did not become readable within two seconds.
>

I think this is acceptable, since EFAULT and ENOMEM are very rare cases.
Even if this happens, it won't stop users from calling sendmsg() again
to send the messages.

Unless Marcelo has different opinions?

> 2) Another send waiting on the same CLOSED association
>
> Two sends wait for send-buffer space on the same new association,
> still CLOSED. A signal interrupts the creator, which returns EINTR
> while the other send is still waiting. On the base and with your
> version the destination lookup returns EINVAL right away. With the
> posted patch the association is still there (ID still 0). I then made
> room in the buffer and sent another one-byte record to the same
> destination to wake writers. That record arrived on every build. The
> waiting send returned ESRCH on the base, timed out with EAGAIN with
> your version, and succeeded with the posted patch, with its own record
> delivered too.
>

We can avoid this by not applying the improvement of ESRCH clean ups
at the time.

Thanks.

> The second case already fails on mainline, and your version changes
> its errno from ESRCH to EAGAIN. The first is a change from mainline: a
> failed sendto() now leaves an established association behind. The
> initiating_sends counter in the posted patch is there for these two
> cases.
>
> If both are acceptable to you, your version is the much smaller fix.
> Which would you prefer for net?
>
> Thanks,
> Ryosuke
>
>
> On Tue, 08 Dec 2026 11:38:58 -0500, Xin Long <lucien.xin@gmail.com> wrote=
:
> > On Mon, Dec 7, 2026 at 2:55=E2=80=AFPM Ryosuke Iwahashi <ryosuke@ikotas=
labs.com> wrote:
> > >
> > > An addressed send can create an association and wait for send buffer
> > > space with the socket lock dropped. Its peer transport is already
> > > visible to other senders. If another sender queues a record before
> > > the creating send fails, rollback tears down an association that can
> > > still have receive events on the socket. With message interleaving, a
> > > peer can also deliver data before the initiating send copies its reco=
rd.
> > >
> >
> > Hi, Ryosuke,
> >
> > Can you try fixing by rolling back only a still-unused implicit
> > association in sctp_sendmsg()? like changing the check under the
> > 'if (new)' branch to:
> >
> >                 if (err < 0 && asoc->base.sk =3D=3D sk && !asoc->base.d=
ead &&
> >                     sctp_state(asoc, CLOSED))
> >                         sctp_association_free(asoc);
> >
> >
> > Also, as it's checking !asoc->base.dead with the fix, as a improvement =
you can
> > delete these ESRCH returns for already dead asoc in sctp_sendmsg_to_aso=
c():
> >
> > @@ -1886,15 +1886,11 @@ static int sctp_sendmsg_to_asoc(struct
> > sctp_association *asoc,
> >                 if (asoc->ep->intl_enable) {
> >                         timeo =3D sock_sndtimeo(sk, 0);
> >                         err =3D sctp_wait_for_connect(asoc, transport, =
&timeo);
> > -                       if (err || sk->sk_shutdown & RCV_SHUTDOWN) {
> > -                               err =3D -ESRCH;
> > +                       if (err || asoc->base.dead)
> >                                 goto err;
> > -                       }
> >                         err =3D sctp_sendmsg_check_stream(asoc, sinfo);
> > -                       if (err) {
> > -                               err =3D -ESRCH;
> > +                       if (err)
> >                                 goto err;
> > -                       }
> >                 } else {
> >                         wait_connect =3D true;
> >                 }
> >
> > and in sctp_wait_for_sndbuf():
> > @@ -9340,11 +9341,10 @@ static int sctp_wait_for_sndbuf(struct
> > sctp_association *asoc,
> >         for (;;) {
> >                 prepare_to_wait_exclusive(&asoc->wait, &wait,
> >                                           TASK_INTERRUPTIBLE);
> > -               if (asoc->base.dead)
> > -                       goto do_dead;
> >                 if ((!*timeo_p) || (transport && transport->dead))
> >                         goto do_nonblock;
> > -               if (sk->sk_err || asoc->state >=3D SCTP_STATE_SHUTDOWN_=
PENDING)
> > +               if (sk->sk_err || asoc->state >=3D SCTP_STATE_SHUTDOWN_=
PENDING ||
> > +                   asoc->base.dead)
> >                         goto do_error;
> >                 if (signal_pending(current))
> >                         goto do_interrupted;
> > @@ -9374,10 +9374,6 @@ static int sctp_wait_for_sndbuf(struct
> > sctp_association *asoc,
> >
> >         return err;
> >
> > -do_dead:
> > -       err =3D -ESRCH;
> > -       goto out;
> > -
> >  do_error:
> >         err =3D -EPIPE;
> >         goto out;
> >
> > Thanks.
