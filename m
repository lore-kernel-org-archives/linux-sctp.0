Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798058170;
	b=yFGqdqtUMIzprkLf8VDBHq4Lg0xDhBcYJ51CT8P2UCJnRkgPHP8hDSYpRFsgoRzfOGmq
	 tWkl6unONlRq2bRaLJ+QgeuCIIMJqsRXRecdg6mBjp2vfqJ719+Q8dHBy6HJNaQvlMuVA
	 VI9oxxkgt2wcb2DoKe/VagWDmruG26wg/ype2RhTvuI7NAWlMnwSMHW4ttLpeOu2Ioph7
	 JxP2qAuEUuwnH0oGVlAWVw+I6huJhvixder+3hcZ7eK7Yrupn/1m1YF16NWVCzOfmsu1k
	 X5yrPYf1i3NWR/WiHu1mPwRoTf9dRRlc5wnZe1hluc9nRa3wHq+upQCrEMxbTZgjCrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798058170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/bprFDRoOlT+YLP5GiUOpKFeylRwmfLiazcYq4W7Ykc=;
	b=dvoLEvGGzoNZM+GNxOEEa6thY6G7UfBbfSV/d2k8l5SXCeT08ndn3Fm2T9QwyBEfXogO
	 y/zdnIS2qjj34HgDxMFD39JQGw42zLRkcGm6b8GVaMEyJQ0t04QpFWqagP/ZdysWgYs8a
	 YI5DiLYR+yFI2810t3OuKFWkpzw3gKAeBF0h7ZXgs4GGwG7hlkERFXFoMGYlr1LjAmdV+
	 z9X4OTuCVqSTcuHUnjo5JJUJEkOFEmzziPGrSdBm23gPvU2Nm/v8hlZ3ax3vM2Nm3byey
	 fW4SDAbX7POskFKBLTIumu7YbGkSUvzcd8bn84TSM5llTLZVkfIx7TAC/9ntvZlo/dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dozo4e+E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B23606A31A
	for <linux-sctp@vger.kernel.org>; Wed, 23 Dec 2026 20:36:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68B23606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dozo4e+E
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so917364b3a.0
        for <linux-sctp@vger.kernel.org>; Wed, 23 Dec 2026 12:36:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798058169; cv=none;
        d=google.com; s=arc-20260327;
        b=eG/BWkj81nTrVp9XiBqfinnkfHxG9vpjVKq03kHVwaBIC6rbiex7Jo2fIzoG1oHe6G
         roJyHQlc2OC25DkbBI5w+ZvX3rK4YWEyp9i+62oT9n46tocadnw5HdBr8OcXXAnjqUTW
         48SAHuqq20Tu5TB4p5avIMwMNGsBZROfFWKIlJoUaq9cCRbmLXor0pY+FYAO/w5eCgj9
         rdRfZ/JYZ1iSHIDZTLkaaHnsIb4F7ZE/3Ah4fwuT+97tModiLFAwohUberdh4e24MNtQ
         6SYczLvORVYcOU32B2Pu4whHtyDCkpWV54CxFIL129cvq+gELZ0b2iq/KtDgKAGWKxS1
         so5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/bprFDRoOlT+YLP5GiUOpKFeylRwmfLiazcYq4W7Ykc=;
        fh=nv4iaTDW3cqDUcn6zavw4xfYYS0gA8pvgJkRH4Kgtw8=;
        b=Q7/UHLsA4QKuc8I3n080N4Y8IU2RUNpHUbWYeEjrsQXmHsM37+gL2tD4/JulYeA5DQ
         EcXeiaT7bfiFDJRFZ+XAjKIPgxfvCuSeBzquwV279GQ6rJgvLCq3sQZ/vIV9I0Rli5Rw
         L4HKU+3omPMzRoIIKiW2a+fyzlFvD8nBWLW7agPFrFKA89cNeWHfa6F8HEkMpEohW2vS
         3Vm9nf2Od7HOSvIzICmZ8+cDitpA99Yw2HbhkCSu40FBHHJyYLmt59E0YBbLfHRyo5uG
         vIYj3WKdr/mjo1C6f9lJ+i6JHroJC7eXSR+ISGRIwyeJh37HZ/1rNwxH2tm0bfexhtz0
         A6sg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798058169; x=1798662969; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/bprFDRoOlT+YLP5GiUOpKFeylRwmfLiazcYq4W7Ykc=;
        b=dozo4e+EuQMi50HTiRrMm7+DviDkRxamM/xU1eKGXPYMYe3tiwadcf725ma6O3A6n0
         xJKjrwKkvlgHjHBirzf/YrNzlmgLm0WFTBRw2ddSGrUsZ1yC+p3ZipQekXgQDgY2J734
         L8NoZD+863aFzzlulPpq97bAaxfJ2gd6qWdC0TyJL/h9SvisZrqi0es/Hs+S7Yyo3+1/
         HTFHDcSAgclQd7zne3Uh44aVkjuXsulNe6IC1ELt8kO8DJWb0JNenHY8Cnz7nCbyBbCV
         TgIGUQFADb507MWuBN3wBz2gjTHFspN/Km2KNEWgJQmNXJ7mQQDjMrYsN390avj8GvzM
         7bYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798058169; x=1798662969;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/bprFDRoOlT+YLP5GiUOpKFeylRwmfLiazcYq4W7Ykc=;
        b=cjeYOMoHaTS3saGTS2rNUQZP6+QDMwDIcYXFjK/DJnVoAibkJvoJIvIghPbcBQq4SS
         Krhq+tD6Abq8Jwh7/kdu34yIp+iCzORi5zyZ3sl4C0yy3OV7Y80YcCzAZDhySk1D9MhB
         znawZaKSSbHN0VffjGyDELcP6dr2cvJD+IGJOvVDET4ih8VKAHWgc/9erKwuasD8qbTa
         pHi8+ppUHJq6E1kdFMNnLri1dbhrWpjmNc7azHwG8jV0YVpDfMM+Og3a9P5ok6Xo+Dxu
         vtKIfmoh3dfSuKZg9q7ormNy5rUps6pRyrQ+leAcvhSl9LN0X6qMycFXsWr+TDp6vPhB
         dXrA==
X-Forwarded-Encrypted: i=1; AL+hErGNS/xrftDS8G0RmcHMhUCIPPxK6DEUnUn0EbOYmD9oUfVorQqnSMk2gqtveQcLCDFLPFfER+23jmUo@vger.kernel.org
X-Gm-Message-State: AB4q+uG7IgHrTstwSaezaGnAj2zb8ak0QnJ0qB2YNpP+KGahDeiyVdZ+
	x0MZ1h88d2dmI5+Zuqx8HFkmqWaxy/cyv7BuIlh0xYqdD0Oszsl9wAQ64FcKU+9/nrAV/0IyISj
	f5P5h0Waw613la4gsujspcjnlpn8BUWU=
X-Gm-Gg: AZFdTZdjgpAWrefv/RDspvnhvFr2u5h3ASGMYJiMxFfPZ+jSyvFRe//hbZOleipnNVT
	JMmLbJ7VLrw/RCU3oTvr4Tt+D1SYhSFCujhjF/jVHv/suQQT93jTXbBFtmEGQZTOsMNbW+r44c4
	hjxt8wUQi6t9Jd6gDn4YSHf5EqShAiK4h+p9x2aOoQf7xIdmQaCUPMx3GlGLPAQ3bChC2ACPLjJ
	uBuuH5m7vXqBjSe+7a3RioO+OwwVm47EGy2Ba4fivgSI8/2ObkR9ykCdqEx9aXilHFcfZvd9QL1
	OQIOEYV2kzLc1iOxHCw+MtL0wqCdZXxh3yvFMhnuwu1FghgjmaAWlstNRvyDiZMbOaBaALIoSkV
	wa/bjFSNSDInDrDI/txsaSx0BeAIIver19Euf5GEWMc7tibap27TLzaUnMPfPTuC8oBDm1PzYUA
	1sPaUNA5SxAqUIPtb7mESXo2Mpe0HESKerzfb5jolZQ//jEC4USCFnvFi14rs=
X-Received: by 2002:a05:6a00:4517:b0:8f2:272d:aa71 with SMTP id
 d2e1a72fcca58-8f274e08084mr5135336b3a.38.1798058168671; Wed, 23 Dec 2026
 12:36:08 -0800 (PST)
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219191600.90451-1-xy@heapracer.io>
In-Reply-To: <20261219191600.90451-1-xy@heapracer.io>
From: Xin Long <lucien.xin@gmail.com>
Date: Wed, 23 Dec 2026 15:35:57 -0500
X-Gm-Features: Aa3M54o5qnz3Fn_trIvm5ayORvYuBCs_3BCRM39Dpipp9yNPezO2zVNdi_3MGK4
Message-ID: <CADvbK_d8s9Q1VXedHHUwSvZstfH6FZ_aYQSN9msZRkJb5tpCvQ@mail.gmail.com>
Subject: Re: [PATCH net] sctp: clear stale outbound stream state on shrink
To: Xin Yi Hsu <xy@heapracer.io>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Kent Overstreet <kent.overstreet@gmail.com>, Wyatt Feng <bronzed_45_vested@icloud.com>, 
	linux-sctp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 2:16=E2=80=AFPM Xin Yi Hsu <xy@heapracer.io> wrote:
>
> When outbound streams are shrunk in sctp_stream_outq_migrate() -- either
> when INIT-ACK clamps the negotiated stream count in sctp_stream_init()
> or when a denied ADD_OUT_STREAMS request is rolled back in
> sctp_process_strreset_resp() -- two pieces of stale per-stream state
> remain behind:
>
> 1. Since commit 2075e50caf5e ("sctp: convert to genradix"), shrinking
>    stream->outcnt no longer frees or zeroes the removed struct
>    sctp_stream_out slots.  Slots previously marked SCTP_STREAM_OPEN
>    during initial setup retain state =3D=3D SCTP_STREAM_OPEN as well as a=
ny
>    mid/mid_uo sequence numbers (affecting both standard DATA and
>    interleaved I-DATA streams).  A subsequent ADD_OUT_STREAMS re-exposes
>    those slots as already open before the peer confirms the request,
>    allowing DATA chunks to be transmitted on unconfirmed streams and,
>    for non-interleaved associations (!peer.intl_capable), setting
>    stream->out_curr to one of those streams when a fragmented message
>    is partially transmitted.
>
> 2. sctp_stream_outq_migrate() drops unsent DATA chunks for sid >=3D outcn=
t
>    via sctp_stream_shrink_out() (without calling sctp_sched_dequeue_done(=
))
>    and frees/clears their per-stream ext via sctp_stream_free_ext(), but
>    never clears stream->out_curr.  If stream->out_curr pointed to a
>    removed stream, the next outbound dequeue with a non-empty
>    out_chunk_list on any stream scheduler (FCFS, RR, PRIO, FC, WFQ)
>    dereferences the stale stream->out_curr->ext, leading to a NULL
>    pointer dereference or, if a fresh empty ext is later allocated for
>    that sid, treating the empty ext->outq list head as a struct
>    sctp_chunk (list_del corruption).
>
> Fix both as a single logical teardown step in sctp_stream_outq_migrate()
> for removed streams (sid >=3D outcnt): clear stream->out_curr if it point=
s
> to the removed stream, free its ext, and zero the struct sctp_stream_out
> entry so it returns to SCTP_STREAM_CLOSED with zeroed sequence numbers.
> Surviving streams (sid < outcnt) keep stream->out_curr intact.
> sctp_stream_update(), which replaces the genradix, only runs in
> COOKIE_WAIT, where stream->out_curr is always NULL: no DATA is
> dequeued before COOKIE_ECHOED, and the stale-cookie fallback from
> COOKIE_ECHOED purges the outqueue before returning to COOKIE_WAIT.
>
> Note on tooling and testing: AI-assisted analysis was used to identify
> the root cause and draft this patch, which was reviewed by the author.
> The bug was reproduced by an unprivileged user on an unmodified v7.4-rc7
> KASAN kernel (no kernel modifications or fault injection).  Built with
> W=3D1 (0 warnings) on v7.4-rc7 with KASAN, PROVE_LOCKING,
> DEBUG_MUTEXES, and DEBUG_ATOMIC_SLEEP enabled, and verified in QEMU/KVM
> against the private unprivileged loopback SCTP reproducer with no KASAN,
> lockdep, or list-debug warnings (kernel selftests were not run).  The
> standalone reproducer is available privately to maintainers upon request
> (omitted from the public post per
> Documentation/process/security-bugs.rst).
>
> Fixes: 2075e50caf5e ("sctp: convert to genradix")
> Fixes: a5f8a90ac9f7 ("sctp: stream: fully roll back denied add-stream sta=
te")
> Cc: stable@vger.kernel.org
> Signed-off-by: Xin Yi Hsu <xy@heapracer.io>
> ---
>  net/sctp/stream.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>
> diff --git a/net/sctp/stream.c b/net/sctp/stream.c
> index 30037d0ca160..49d8bda80b3f 100644
> --- a/net/sctp/stream.c
> +++ b/net/sctp/stream.c
> @@ -98,8 +98,14 @@ static void sctp_stream_outq_migrate(struct sctp_strea=
m *stream,
>                 }
>         }
>
> -       for (i =3D outcnt; i < stream->outcnt; i++)
> +       for (i =3D outcnt; i < stream->outcnt; i++) {
> +               struct sctp_stream_out *sout =3D SCTP_SO(stream, i);
> +
> +               if (stream->out_curr =3D=3D sout)
> +                       stream->out_curr =3D NULL;
>                 sctp_stream_free_ext(stream, i);
> +               memset(sout, 0, sizeof(*sout));
> +       }
>  }
>
>  static int sctp_stream_alloc_out(struct sctp_stream *stream, __u16 outcn=
t,
> --
> 2.43.0

Acked-by: Xin Long <lucien.xin@gmail.com>
