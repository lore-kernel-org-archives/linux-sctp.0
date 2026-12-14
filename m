Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797279576;
	b=DlUDvcB5Lckly5Tz/Ov5t2SnAp+Np2ESznvArLbzyb4gfxzvgsKeFtgOGxM2z/p9NwHx
	 X5NRKINlJZQSdDbMcJOYGJVeGjhWlKLVrB2CiBSFzAGvYX4nIDcd2O/m6GUF1mKRe+l6b
	 zZjAmOsgjOZ3UKYONjE5qbYOIRhU1WSJqKHAj4wtYEFjBeF+lkGrkzaoTE9hPQGMXn7a1
	 Uf+3R89aAdQL8pmagladq/De6vO+RR+Wy2fvVJRfxk0+L/n611lwn7U86zef60M9VTdF2
	 eQO9pXj5Ec9s2EmdTJEcyqjIvn3X76PnuJXE4THN7nyWKiUlCPUUXEyRq764EgasbLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=O/YTMOU7x6ezlztgXEeoIs3DvBQLjnhMzde6in501Eg=;
	b=DsmJGS6UbHA/80GStfARZk8aLwAcdd4AOXcKhOoatYGmxyXdLbo1zNycZFPfCGT2PpZh
	 SB9KXWO3slQ4RzNgW3CScbQxIye2QqQt5Oh0bL0FkYcixZ7qLrVur2c4sLVW+CLn3fP09
	 qEVMwFYgq5hoz1rKpgn/o7WbyDhQZG8BOT/6eDSQHCUCqDBjAps9IdRmJD4OurLg43BrE
	 EGHDhbiQ7kdR4KKI7PCDa9MvFRK34bH/ACM1xe8SgoZa9Fm3/yplw3F7RKNQEMDMvL7N1
	 yfNBoVT/ntQFlJRCyaXeK9G4H/X80VslkGqItBZ+s79Fkb4fyWftfGQKpQSMvxWuYCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xMaG/nfc";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2373E606A31D
	for <linux-sctp@vger.kernel.org>; Mon, 14 Dec 2026 20:19:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2373E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xMaG/nfc
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so1706546a91.0
        for <linux-sctp@vger.kernel.org>; Mon, 14 Dec 2026 12:19:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797279574; cv=none;
        d=google.com; s=arc-20260327;
        b=nHtxhOkUUu71GSxfTQQLuZSd8Z857ozQ7KIlqLXjcbNqrNLe5HUeHvpp6C2k9wuj+0
         Zxlyu5zMJa4x06O3XdtVNzsYd7z805RTsyl2IdycVOphEg6SDEFiYuaO2s2d/txtDIK1
         OWr1zAlbQRP4iii3R6WGwv7Jv0ROT6Ma/vK/JwNnZS2YgARkV5kedjTvbgfOKhYxifwM
         PCmS6jNoQe52J9xhc3KYFFluS2B6MBEGt5P2deDVh365b6SBbDx+iE8DzvwJMSnfqodt
         rjv6RG9QPF9+UpZOv7xztZGNB3j1njyYXdI4gxjrBD+LF2tmFaX1Z2O9GIm3RT/qD2Rq
         Zybg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=O/YTMOU7x6ezlztgXEeoIs3DvBQLjnhMzde6in501Eg=;
        fh=aA0RXdkj9RnpSAsfBPnyEA6omPGSmy3IZqwLsvjB89w=;
        b=n8xiYy9Uk6zvqmbZJAYrIuR2Z+MJ9DPfDmaEvqaE6/u21QQyloKx3ixuoA+Yh0rT16
         Kpcw6gUfVvKpFVlajxw1aw5V5hiQRg8ZT6iIW83RDebD7RFqIPHSy40j7THjGHPvFF0Q
         R5Tw/mkedJmU+UbsXiA1ZvVEd8XNDGjrNbOcN0vsiI5jrQQZStMyTd17ha+lqI+Cyyi5
         Y3dP0jOnmgZt4oEkdAO3ZxqMGhyL/rZvsOzY4iq6jI2rxnV5AWQ0Ak4ClXWTz5PfbIcd
         P//CsZFAMHkAG8efQqqPGHXYp9dbZzQPkoAwY+f2r+Hn8p9r3WNOwyycLJU6y0WN1h8l
         tNCw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797279574; x=1797884374; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O/YTMOU7x6ezlztgXEeoIs3DvBQLjnhMzde6in501Eg=;
        b=xMaG/nfc8E0rtbazZFo0FNid8mZdJBLeg/3jsQHHoEBJ2WaKAh1/cBY/CWnbGD76+D
         CYJEgHT1Q8GHz1OQ94H/WUcBQBUuAADm5VNNvKophcuP+VxCMfj5CoWYyAeTBHFy94yT
         4wcQ8uKGVJv34YcMgF74uzSkQ2FGhkzlijCgmnwEnOgsep+evNQdzUiTTEwh/xWMsyKy
         satXC34WHJgpirXYLkutdOi7vYTRRMsjpgki+DoK9BAGalHcyUD1abNyVinxXqLiCvja
         OfUglbPwzKtN57DqiHZjc0hFDOfV707XHUOnKqwKNauuljacbodQz/KHu/Z4IkRoTUNC
         34Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797279574; x=1797884374;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O/YTMOU7x6ezlztgXEeoIs3DvBQLjnhMzde6in501Eg=;
        b=uHql5CzHCUEKHO/mhstNHsPkfUdOBAAGHLGyB7jizpJmtlutjgjtbZR1GKvkLjDTNZ
         Rd4W1hAEmz+Jwyg/M7y+f6A6mI6mrVpmrgt6fYb2PbdwFM1+5yNym325R8/boZ+eDr/3
         ykiT26qr+TfYMAiSj2F/MQE44l4B8O4X1zJ9xfkhS3v9rufYtGOugDV19q7LstPkd3K1
         Y/G0Ao/G3xZ/eLmczenJwZ3e/Oe6J9mm6p0APyR945kgV8vJRFlBWxyiZmNSFM5+oyDc
         y93JMcfCVQCNtTPEhehq5V2fIoT7UZK3515tPbc6dmMrgAhdoc0Qo98xHSwPfwsfQOW7
         JAtA==
X-Forwarded-Encrypted: i=1; AL+hErF39DFwTDw+n1O5ePlD9dQyGI90zKD4wupVLKdnhEPNPnbNc3z1LGsDFJaKAfcNS5w72a0JTndT7vvS@vger.kernel.org
X-Gm-Message-State: AB4q+uFuV3iVaerKKgSdhejg40Syxwu7q8Xx8DYLGH9nUJ2j1lhR/I27
	SyVThZ3S/UiuAoMtUz00qbxWyKoGOo3GcM5EZi3kHkgPZIksbmWATww331WLhbuQJqpP8S0XxwU
	dygaE5L4MMWjEUwJoRqHJJld3A9zcf7I=
X-Gm-Gg: AZFdTZfmZVa+52qdY/zjvvH4Fh2/YzoHl1DtVWAT+0O+fDr2h0GmsyO4qMMYOSAwpq/
	I38Uvf/L7RE22jGMudW/te66NEb8blDNds/nzgCmL57rYL04sUAjEsCvX6ng9y8/Hp2zyONlsRQ
	ZjBbo/Brrn2UQw2QhUIQursTvWJa6qzw3bCGSaMRS7n4lA9qZXi/JcBiWDLFycibsBbt3EqQT/y
	XxXaQj1GbZRJA0hZxk7r5H4tZskTvZjAeIQ2QlI84Bb9spEj1Lbm/djcpMTK73m+VIK6Lop67rJ
	fY+2CoA+h5FxpKVFlH6cOf43rE7mSm6S5nP4nT2iZD0jYOa+DDKNgi/qLK5Hi+k4u568xy5ukw0
	wFi1yWgpDEE/Gemps4Ulw0KkbKOUvnPDAHTP1jh/f5R8pPR2nlDRsz4Gp8alSc/8cXEGTOLP8tR
	SqwinYzA5A9KJJsqAIYsxMJjfjnQVpkHnS+98Q
X-Received: by 2002:a17:90b:2d81:b0:3b0:9cc6:62ba with SMTP id
 98e67ed59e1d1-3b9314ac868mr85159a91.38.1797279574254; Mon, 14 Dec 2026
 12:19:34 -0800 (PST)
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
 <CADvbK_c68GhNw8Ek2TcXmVDugVDFn-+dx_mq2WpbXXjcWL-2Bg@mail.gmail.com>
 <CAN2NGG4+_VQ-jUQ2rqjNZH659+drSzD_RKiTAm4Hrg9NGDt6eQ@mail.gmail.com> <CADvbK_fhqLUFnj_h68B8f9CifeA7X9w602JvLSj1Rrs173cPDw@mail.gmail.com>
In-Reply-To: <CADvbK_fhqLUFnj_h68B8f9CifeA7X9w602JvLSj1Rrs173cPDw@mail.gmail.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Mon, 14 Dec 2026 15:19:21 -0500
X-Gm-Features: Aa3M54rdwI9YG0VN-FENbIg0nfdCFeI9O6KahsNXKOqU5ww_NC2ng5uulGAYQ0A
Message-ID: <CADvbK_dPaWBWdm7xTHTbQD6TPaVZO0srLWwPC2toR7G5HwUPEw@mail.gmail.com>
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

On Tue, Dec 8, 2026 at 9:23=E2=80=AFPM Xin Long <lucien.xin@gmail.com> wrot=
e:
>
> On Tue, Dec 8, 2026 at 6:09=E2=80=AFPM <ryosuke@ikotaslabs.com> wrote:
> >
> > Hi Xin,
> >
> > Thanks for the suggestion. I tested it on 13781efe819f (x86-64, KASAN
> > and lockdep) in three builds with the same .config: the unmodified
> > base, the base with everything from your mail (the CLOSED check and
> > both ESRCH cleanups), and the posted patch.
> >
> > Your version fixes the reported case. With two senders to the same
> > destination, where the second queues a record and the association is
> > established before the first send times out, the association survived
> > the timeout in 3/3 runs (base 0/3, posted patch 3/3).
> >
> > The interleaving cleanup also looks fine. With intl_enable=3D1, an
> > interrupted handshake wait returns EINTR instead of ESRCH. The
> > association stays usable if the peer completes the handshake, and is
> > reclaimed by the T1 timer if the peer does not respond. I tried both
> > orders of the two senders.
> >
> > No KASAN or lockdep reports appeared on any build.
> >
> Hi, Ryosuke
>
> Thanks for the testing and analysis.
>
> > Two cases behave differently from the posted patch. Both are IPv4
> > loopback as UID 65534 with intl_enable=3D0 and sndbuf_policy=3D0, and e=
ach
> > result was the same in 3/3 runs per build.
> >
> > 1) First send fails after ASSOCIATE
> >
> > sctp_sendmsg_to_asoc() calls sctp_primitive_ASSOCIATE() before
> > sctp_datamsg_from_user(), so the association has already left CLOSED
> > when the copy fails. On a new SOCK_SEQPACKET socket with no
> > association, a single one-byte sendto() from an unreadable buffer
> > returns EFAULT on all builds. With your version the listener still
> > accepted the association and sent a 41-byte record back, which
> > recvfrom() on the original socket returned intact with the right
> > address and port. On the base and with the posted patch the
> > association is removed: the peer address lookup returned EINVAL and
> > the listener did not become readable within two seconds.
> >
>
> I think this is acceptable, since EFAULT and ENOMEM are very rare cases.
> Even if this happens, it won't stop users from calling sendmsg() again
> to send the messages.
>
> Unless Marcelo has different opinions?
>
> > 2) Another send waiting on the same CLOSED association
> >
> > Two sends wait for send-buffer space on the same new association,
> > still CLOSED. A signal interrupts the creator, which returns EINTR
> > while the other send is still waiting. On the base and with your
> > version the destination lookup returns EINVAL right away. With the
> > posted patch the association is still there (ID still 0). I then made
> > room in the buffer and sent another one-byte record to the same
> > destination to wake writers. That record arrived on every build. The
> > waiting send returned ESRCH on the base, timed out with EAGAIN with
> > your version, and succeeded with the posted patch, with its own record
> > delivered too.
> >
>
> We can avoid this by not applying the improvement of ESRCH clean ups
> at the time.
>
> Thanks.
>
> > The second case already fails on mainline, and your version changes
> > its errno from ESRCH to EAGAIN. The first is a change from mainline: a
> > failed sendto() now leaves an established association behind. The
> > initiating_sends counter in the posted patch is there for these two
> > cases.
> >
> > If both are acceptable to you, your version is the much smaller fix.
> > Which would you prefer for net?
> >

Marcelo seems on vacation until next year.

Please go ahead with small change in sctp_sendmsg() only:

                if (err < 0 && asoc->base.sk =3D=3D sk && !asoc->base.dead =
&&
                    sctp_state(asoc, CLOSED))
                        sctp_association_free(asoc);

Thanks.

> > Thanks,
> > Ryosuke
> >
> >
> > On Tue, 08 Dec 2026 11:38:58 -0500, Xin Long <lucien.xin@gmail.com> wro=
te:
> > > On Mon, Dec 7, 2026 at 2:55=E2=80=AFPM Ryosuke Iwahashi <ryosuke@ikot=
aslabs.com> wrote:
> > > >
> > > > An addressed send can create an association and wait for send buffe=
r
> > > > space with the socket lock dropped. Its peer transport is already
> > > > visible to other senders. If another sender queues a record before
> > > > the creating send fails, rollback tears down an association that ca=
n
> > > > still have receive events on the socket. With message interleaving,=
 a
> > > > peer can also deliver data before the initiating send copies its re=
cord.
> > > >
> > >
> > > Hi, Ryosuke,
> > >
> > > Can you try fixing by rolling back only a still-unused implicit
> > > association in sctp_sendmsg()? like changing the check under the
> > > 'if (new)' branch to:
> > >
> > >                 if (err < 0 && asoc->base.sk =3D=3D sk && !asoc->base=
.dead &&
> > >                     sctp_state(asoc, CLOSED))
> > >                         sctp_association_free(asoc);
> > >
> > >
> > > Also, as it's checking !asoc->base.dead with the fix, as a improvemen=
t you can
> > > delete these ESRCH returns for already dead asoc in sctp_sendmsg_to_a=
soc():
> > >
> > > @@ -1886,15 +1886,11 @@ static int sctp_sendmsg_to_asoc(struct
> > > sctp_association *asoc,
> > >                 if (asoc->ep->intl_enable) {
> > >                         timeo =3D sock_sndtimeo(sk, 0);
> > >                         err =3D sctp_wait_for_connect(asoc, transport=
, &timeo);
> > > -                       if (err || sk->sk_shutdown & RCV_SHUTDOWN) {
> > > -                               err =3D -ESRCH;
> > > +                       if (err || asoc->base.dead)
> > >                                 goto err;
> > > -                       }
> > >                         err =3D sctp_sendmsg_check_stream(asoc, sinfo=
);
> > > -                       if (err) {
> > > -                               err =3D -ESRCH;
> > > +                       if (err)
> > >                                 goto err;
> > > -                       }
> > >                 } else {
> > >                         wait_connect =3D true;
> > >                 }
> > >
> > > and in sctp_wait_for_sndbuf():
> > > @@ -9340,11 +9341,10 @@ static int sctp_wait_for_sndbuf(struct
> > > sctp_association *asoc,
> > >         for (;;) {
> > >                 prepare_to_wait_exclusive(&asoc->wait, &wait,
> > >                                           TASK_INTERRUPTIBLE);
> > > -               if (asoc->base.dead)
> > > -                       goto do_dead;
> > >                 if ((!*timeo_p) || (transport && transport->dead))
> > >                         goto do_nonblock;
> > > -               if (sk->sk_err || asoc->state >=3D SCTP_STATE_SHUTDOW=
N_PENDING)
> > > +               if (sk->sk_err || asoc->state >=3D SCTP_STATE_SHUTDOW=
N_PENDING ||
> > > +                   asoc->base.dead)
> > >                         goto do_error;
> > >                 if (signal_pending(current))
> > >                         goto do_interrupted;
> > > @@ -9374,10 +9374,6 @@ static int sctp_wait_for_sndbuf(struct
> > > sctp_association *asoc,
> > >
> > >         return err;
> > >
> > > -do_dead:
> > > -       err =3D -ESRCH;
> > > -       goto out;
> > > -
> > >  do_error:
> > >         err =3D -EPIPE;
> > >         goto out;
> > >
> > > Thanks.
