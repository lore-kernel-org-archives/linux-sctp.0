Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797797473;
	b=WgspECyLcHkeL1VWAGfZP9NwkmsXcfbSdt4N5bnsLzj52sE8gPvL4fTyFMkNEZthWpYH
	 mx7qnJQ2MHcBZevN6seFUDq/tU1QMCI48k2sQyxHrTEH/44ccPvtMTRtEpRpgOW9UKMO3
	 T0Fa7BmJBUKDaCP8bFwE5zPk2SjbQNpovV94wq1Wke7jbokx21xcxjZxwQefOclx7tAEv
	 1w2a7Y4xCueiMUYDLD7EHIXh3v/xinYI+txH/5E28ZS6SRbGQwDTvEWx3FCqailr4lhmR
	 eFqTyoDORgV7Uendzdi2gcTtNXnfMp9Q6yeA/cQ9qHogml+MfNr4s3HDhLTmdmedW4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797797473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UgiIzYcsAmEZUjyyc8X3Nm6Ar8PMzEldJj3DbXbIFUs=;
	b=W67r0jZMPmaz5GjY+fGjmOJbumDK1L6/lOK1tuC91f9327RPqiDwpjkQRom/Ph+sQt7b
	 esXjVczcsBMBwyn6Xh8NCKBKfBfEFoCgmwKgRUla9nGaKXoS/bpi2GC4yTpqwV8X3lBfU
	 lWQmjw435NoXo/gCMgSB8GFXKUrz2thopxatYImzvoYiUiHVv0HMyAPyG+7pvU4ROS14j
	 tc3e+8leMTZT38pzI3T21N/a+pQZ7qX2qAk9viNfpPBnU51+S2P8XcK/Cc05nhp1ZGCqS
	 sVh/yZN3NWTWiIFBf6PCFEhiMdeW0WarE/2+haYvg9OJ0ykGWxh8hcm4LAt+mb+IIyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZfYbqLxr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4CF3606A31A
	for <linux-sctp@vger.kernel.org>; Sun, 20 Dec 2026 20:11:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4CF3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZfYbqLxr
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so2085233a91.2
        for <linux-sctp@vger.kernel.org>; Sun, 20 Dec 2026 12:11:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797797471; cv=none;
        d=google.com; s=arc-20260327;
        b=gwwiXE4TjXyUOqAgajjhEFKUHnlO2uLCRzD+ybkUD3CVcXDOEYEJuqOkyu2tCoRWXf
         4DKF6EE4+L/K54OWLH8tMo8a0Oq4cYE8WHJDjJQaCrD6sLW8o6dQ6vNjD/w74OL4+Kpg
         Jbl27E1fw1fE84f3s9DF6udOCTQSLXPd/L41q2MB/cF4HQhO4hZRKv5IF1sy3eNo7JED
         b7nqKQ6aHXHv+3QZIzPk4NsorR5TCwOHg/HpDySS5aJeyC1SnUGQMo3WBvzHRNQk3YGn
         ncwinnCPFPKBCCU9gKpXCeYiha8VlMAy3J0sFPD9kCbPCggHHWmq9NHwHoWwDorKukI1
         RfxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UgiIzYcsAmEZUjyyc8X3Nm6Ar8PMzEldJj3DbXbIFUs=;
        fh=ul+Tk/u29T8YdjRyC5pv+PkINq+EB64QzoGoxrggMxw=;
        b=ZxdIrxY0rBGR2vR6k0oIq5BfynEgKZlEKKmeUzHRaTJsriMQqxSLVDUoR76EpPQIdb
         lkTRDokrwGLFDp/UVuWPucvU5o9v+xDgTWfzkKVVkA57/8tUGt/KEk3U6/PZrveOfEPX
         H40WKI8fSwIsQjIGhdnC9WDS3vGeDWSdKbmrM3fS39lfpxzMW/yy6JrrbManqLsXAlSJ
         mPKVWNb7MbMyTWzfy9RdiDlVqG0jcwLXiRs1TwD65fiMXJxpsdN6vVbWVrstYXB8dfiZ
         INmf9J1VZzvlQNR+IOpiOuv741w+uXa2oNK9W8o0mfDf7S61mf33XvkeehUPvU0t2mNk
         xlDA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797797471; x=1798402271; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UgiIzYcsAmEZUjyyc8X3Nm6Ar8PMzEldJj3DbXbIFUs=;
        b=ZfYbqLxrEEIA4FX7wExFWzH95FnUAF26St3++57alY2bxQ1E2OR+RQW+ktxsWGfcyd
         ilD/J95ilgU5ZiWvfIrUYmHhSPPEkWdB18rYQGoz5zhjFejPbIntpChVAV6SrqzNd6QI
         tAKPeogpWPjh3JbSvdS+b8B5Au47E7Q+l+vALkNgywiBOmjr3BafIfqrJfOyC+gnNNHr
         In8FHVSqFajOoJlUKkRu81ILJA8Mrz+a/hr7iomNvV9BAy7qskZICeuGLaBskyTxv1gv
         ZxRBYW6LSu5Xjui1H9aKEbyHhZHgONQOHMCjeeIdhJQuv567DU+z5yhpE6K5LS8wtb8D
         5y5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797797471; x=1798402271;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UgiIzYcsAmEZUjyyc8X3Nm6Ar8PMzEldJj3DbXbIFUs=;
        b=0ff83XGiechau0q5YJWiylwwUj17kkLWjtlj0CCAK2nZ+rIlDUa5yj237gB6lA+flR
         vibrc15cu3SjNwcpMoiO/Ok4HYcOPw2YPWAtush9h0EujRo1uLZTzZ5TV80fvlQXcCJw
         5VJELifz8KjocGNad4QutR+C0xH9B6y8pFayLrFVtMHqLyb8njPyi6u/oi8i6njc1QUo
         iKJ0GNK/yldqgD+pLVN4JmqXVysnSuogrqamNO22K4cZMCz/u5PpZ3lj4JnlngKWeYuP
         fMdi9GGD+2ciAb30k0juzezVK1+//lhMxvenCDl4c4FAQqWk16ShI+OEQ/72tTalCjUP
         27LQ==
X-Forwarded-Encrypted: i=1; AL+hErG/WFbTSUzaPVT5bPgJM0WjFxN7Fg8jRbPc47/kkJvLNPvfQrhmT/fT9JEn+smBec0wr9e26PGAET1u@vger.kernel.org
X-Gm-Message-State: AB4q+uGxKyC/EZgAGom+8sz00CmKmO0wyV74yPDAdnjz2V19kz9JSWTd
	A2nIuRcQto7TbhvgqVq/qMOIWEWZBd+hTVVwgnwslXWycwcqp5WixoASrLrNqfGof41j27qjn4P
	VKqoF6hmGF9UUU0AIEsQMRPSjo2ZXbRY=
X-Gm-Gg: AZFdTZd82VjwpQhUaLs9rMT4TL2LvHGPM3VyJHQsGul/ntOW2c5CCybCeFfBrzDi40Z
	7XF6QN9YdRPpnAhZSXXAatKkKjVUrOuHt9V1pTq3OSD9+JzKLsQTytfLvHOxb4rGe6BZ00w86I2
	3s8JpmQEIjLwsBKNtvFfXW8Jcqk0j3g6devGF+vWrvJwb8Gs0YNwP3Ug7DA7qkvuqbtK2y2fKy/
	lKCGukFcz2genh+hvOGSW5hPAahA1bRVwQp5Ev3C2iL03cc5YbIkfbiMpQumjloRht1izPKEiY1
	u4Nlo3F0oF/N2fAxOG5DllPxZv4ua0jyLke/Uz0IaxDrjHLEczkqWKpXu/xR0/a0vUOUj0MWOLR
	T02rCzwU05O3xyK8Wgv1Hx738qECpD6I/HNjLHazKzSkgy25aOG5ZdSGmW6l+jnqRSLOq/o99+7
	plJ4dkjNUI8ArCmDhm+qF5hWUIwvcoNSgx0qgYo47BJsSjisCDVRVlWrHeJg==
X-Received: by 2002:a17:90b:2704:b0:3b3:ec88:72a6 with SMTP id
 98e67ed59e1d1-3b9b6540e30mr3619106a91.3.1797797471067; Sun, 20 Dec 2026
 12:11:11 -0800 (PST)
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216182843.515742-1-ryosuke@ikotaslabs.com>
In-Reply-To: <20261216182843.515742-1-ryosuke@ikotaslabs.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Sun, 20 Dec 2026 15:10:57 -0500
X-Gm-Features: Aa3M54r5xF9m3fXH3I8heBTP9kuSnoLSJ43tNVrDfEZ5elESiNLTw4WOsN3a3UU
Message-ID: <CADvbK_eOeYx7v9kTwuW=LBOA5WvCrypk1m0T7cY2NH5R_4wxDQ@mail.gmail.com>
Subject: Re: [PATCH net v3] sctp: preserve linked associations on send errors
To: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
Cc: marcelo.leitner@gmail.com, linux-sctp@vger.kernel.org, 
	netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 1:28=E2=80=AFPM Ryosuke Iwahashi <ryosuke@ikotaslab=
s.com> wrote:
>
> An addressed send can create an implicit association and then drop
> the socket lock in sctp_wait_for_sndbuf(). Another sender can find
> the association through the transport hash and establish it. If the
> creating send times out, sctp_sendmsg() frees the association and
> the other sender loses its connection. Holding a reference keeps
> the object allocated but does not prevent this teardown.
>
> Check whether the association is linked to the endpoint instead of
> inferring this from the error code. On error, free a new association
> only if this socket still owns it, it is alive and its list node is
> empty.
>
> The association state alone is insufficient. If building INIT fails,
> the association can reach COOKIE_WAIT without being linked. Conversely,
> a linked association can return to CLOSED when T1-init expires.
>
> A single send that fails with -EFAULT after registration can now
> leave the association alive. If both sends wait for buffer space
> before registration, the creating send can still free the association
> and the other send can still fail with -ESRCH.
>
> On IPv4 loopback, the established association survived the creating
> send's timeout in six of six runs with the fix and none of six without
> it. The IPv4 and IPv6 SCTP VRF selftests passed on x86-64 with KASAN
> and lockdep enabled.
>
> Fixes: 4f0087812648 ("sctp: apply rhashtable api to send/recv path")
> Suggested-by: Xin Long <lucien.xin@gmail.com>
> Cc: stable@vger.kernel.org
> Signed-off-by: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
> ---
> v3:
>   - Check endpoint list membership in sctp_sendmsg() in place of
>     the CLOSED test. Update the comment and put the two-waiter
>     limitation in the commit message.
>   - Sashiko flagged two regressions in v2. I reproduced both and
>     tested v3. After an oversized INIT failed with ENOMEM, rebinding
>     the port after close succeeded in 3/3 runs on v3 and 0/3 on v2.
>     With listen() during an interleaved handshake followed by T1-init
>     expiry, the next incoming connection succeeded in 3/3 runs on v3
>     and 0/3 on v2.
>
> v2:
>   - Limit the change to sctp_sendmsg() as suggested by Xin Long.
>
> v2: https://lore.kernel.org/netdev/20261215163547.1009512-1-ryosuke@ikota=
slabs.com/
> v1: https://lore.kernel.org/netdev/20261207195516.1108605-1-ryosuke@ikota=
slabs.com/
>
> Codex helped identify the original race, implement the change and
> test it in local VMs. Codex, Claude and Gemini assisted with drafting
> based on the diff, review and test results.
>
>  net/sctp/socket.c | 9 +++++----
>  1 file changed, 5 insertions(+), 4 deletions(-)
>
> diff --git a/net/sctp/socket.c b/net/sctp/socket.c
> index e97eb78e2..c807c5b09 100644
> --- a/net/sctp/socket.c
> +++ b/net/sctp/socket.c
> @@ -2066,9 +2066,9 @@ static int sctp_sendmsg(struct sock *sk, struct msg=
hdr *msg, size_t msg_len)
>
>                         asoc =3D transport->asoc;
>                         new =3D true;
> -                       /* sctp_sendmsg_to_asoc() may release the socket =
lock,
> -                        * and the new asoc can be peeled off meanwhile. =
 Hold
> -                        * it, and free it on error only if sk still owns=
 it.
> +                       /* sctp_sendmsg_to_asoc() may drop the socket loc=
k.
> +                        * Hold the asoc across the call. Another sender =
may
> +                        * have added it to the endpoint in the meantime.
>                          */
>                         sctp_association_hold(asoc);
>                 }
> @@ -2093,7 +2093,8 @@ static int sctp_sendmsg(struct sock *sk, struct msg=
hdr *msg, size_t msg_len)
>         /* Send msg to the asoc */
>         err =3D sctp_sendmsg_to_asoc(asoc, msg, msg_len, transport, sinfo=
);
>         if (new) {
> -               if (err < 0 && err !=3D -ESRCH && asoc->base.sk =3D=3D sk=
)
> +               if (err < 0 && asoc->base.sk =3D=3D sk && !asoc->base.dea=
d &&
> +                   list_empty(&asoc->asocs))
>                         sctp_association_free(asoc);
>                 sctp_association_put(asoc);
>         }

Acked-by: Xin Long <lucien.xin@gmail.com>

Thank you!
