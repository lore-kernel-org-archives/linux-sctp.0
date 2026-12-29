Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798539642;
	b=BKX6dvRWrd8YSVLUW+Bg108VtZya0DGP7zn6CO4AgIgpW/57XfFc6X9XJm1sntnEz7Eb
	 zKunGDnRLYUJ1rJrJp0ICe2+IcBXHZotq9xJTnwQK7vmm+fo2GZD+nXAbEUjPSGML4EC5
	 s4uz8tEp79ZOh6LeIgH6VmUOsMAyNHltnenRKia+H2yYQjvwmoAadKuFRLWs6YR0X3b2t
	 S4bUHGdqBGGTFnP4hhXicDH5KvGzdNYMd9/HyTdLBXyqclAh1q30nbEYTVdO9He5Uhgef
	 zmbRev216k9JmxkCJew4XQbjswM72MYnN+TclgfqNApBYUlG9zG2e1JXyXOpe5Wdh2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798539642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EFKzM6jJwKkx/E4cmSOxjaSss/rt3NtkfihXLQ5GCfI=;
	b=oNr09kuxuSVdZ6WiKrzo0k/EHtvALXFr5hAEWrAk/sK5GkDXVfzVEizx5Hv28xkdroFB
	 9rdYqSD5DNvhwWYjtDbzKu+LUpOkEPAtZ7749QlWAZJC38weByqc6t/LwXGZuLYevXnli
	 d2z17CUCCdce11vdzBBXxIFb97HzoWhYIBp3OTzubM4gFqwmSbd3OfFFjusjMXZrqGqSy
	 Sxi1T8t9lmG+PqGXX09hAvrL/DuI2vjzhDPUSbHNKGLrwbqTZFYrtMYf+IaHnJhHdwzpc
	 /ASsSYyflOLD82kMZEYBNOfv/42pzmzOzI7yId8mADeplgBw2/YZdBdWPn+fzdv67tQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BBNGN0eO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1311F606A330
	for <linux-sctp@vger.kernel.org>; Tue, 29 Dec 2026 10:20:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1311F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BBNGN0eO
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-92110499585so67394976d6.0
        for <linux-sctp@vger.kernel.org>; Tue, 29 Dec 2026 02:20:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798539641; cv=none;
        d=google.com; s=arc-20260327;
        b=aYYu/38PXUqhGDfRYngcdy2xwXoVzFpSC8wIjIhAWJM1+RR3M3TcIsRN9YGMuWPgc0
         pCwa3sZU4YbIuWvVQJi6lAfplv5hHDVuzlZg+GrsOD3lNFDBgp4moHV8K82pigIhF1lY
         lA9OH+GWePuVyOGehmxPcUpBmI/MNCG/FwaEsEc9NRVhEjOZYXPcTZ0uQUxBIPbD/3aP
         nWdX4xmehAJqR5is3lx8B+znE87GVv4qKcQaYKMEBP5VB2v8VzDEIH2DCxRZYuudEF09
         4k9whIeOIOw3mz2pYP+XBVUx4nZbF+5KCI0Mk9bMjWRjuXHoMZ0Z76Ifbt+TgKJX0MXt
         cd3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EFKzM6jJwKkx/E4cmSOxjaSss/rt3NtkfihXLQ5GCfI=;
        fh=z+sUGhT72WH7U6+yRpwdPLlnI2ku9AwPIsmaq7Oi/aE=;
        b=PSB+fjTkCLsNH/vQFoOkvB60dxuHgqGI8QNmEh0Ry8skCFa8ZGUat+ZVtyLm8zdVaM
         srewD6drIi+rPz5VyXwERQ9cj9svkEuxI2znGRiC0WT8TP6uiyicy2VFHZjbH7W3wK9l
         AmiEat24LjuBdyUcqHGlriXnqoWytyj/ohyhYeU/98hW7JTbtWIwkt9VtqcO/Q3l3DWa
         Zgrxis3yn1H+lfviH3Hf/Gp31U3jh11oTPxnJXgJOVxjZ0uUqFlKi1bn0LMBpmQJQuaL
         BW6Z55IHUuj712FgV/tLBY2yBbDieK2+OJMLyuHT1tHYCnRL5kmzv1Wh6UVyYAo5Maen
         pBMA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798539641; x=1799144441; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EFKzM6jJwKkx/E4cmSOxjaSss/rt3NtkfihXLQ5GCfI=;
        b=BBNGN0eOQ46TiVkx/hCfZQ3x8QfR/QGrndcy+H/Uu2/VFHNMq7wksAFUWB/pW3G1fc
         1Vai8xTvwNm++NJUQ8MtT1PD3wH71N8fbcveIVJIPcBCRlJQ4WSp0RTaV1sorBeNHl5J
         BiDwjmunnYidH978bWB5t7q9aJF8pzePdI/fTzIXfnsvJAR/YxieGZhF8iYQI2bu3rS9
         wuX7BZ4gjGGBaomeAWDdIXY65MQnul+vEUHLC4sn8NErLH/LUBvJbdlWXaKbO4KtQ/sQ
         hzIj06UfAeLT3OZ5N7bFwJn8xdkstsBzb0CAu0SfZGT8Dfh+Sh8tnS8xzYrONTsNbsEh
         HpQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798539641; x=1799144441;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EFKzM6jJwKkx/E4cmSOxjaSss/rt3NtkfihXLQ5GCfI=;
        b=kae0lPeT7SUB4gGJF7uqCfCeivRClhZYa9PHtG1j9mYFwx66JVcBQoXvM/w1GloBqG
         gc0+utVhXvDbu3Ec6oNsNy/aB/PpxrdiQ3/qi2QsxbcYl4fDtOVc24/0BKXDpCi3gsJm
         HK0Qv+yKfnf0tw/FgG6UYh6QVQHYyw734/gE2LmjDEJGJls0Unt55Ispk6McbT5Xopd0
         Ua1l/2/9pe1ml7xXD649vc47hHIQEWFWIeI53e5Lcz8f3/2MUl8fk/VIKsM0S49r4LFr
         MKZvxBRWMJ4BPp1Pz5wh26ZlgT1QaX52YlHOfx7T5d7dKz0k7jYbjFGNL41D5ZPgi7g2
         qnMw==
X-Forwarded-Encrypted: i=1; AL+hErGwnYkr/154k+kF1PxCXTSYk21U15414idNHluJ8MU4uOF3YsGFYF9D26WfSlJsMWFMy7KDm+xwnR2w@vger.kernel.org
X-Gm-Message-State: AB4q+uEgIgupeXRlI4yLOIk4ZatYcpvy4WU64cW9hBuK9EDzoqokqVeR
	wtyEfZtpWxuuspWWOsG+bBMO1aEuiErGMije0tqs4wKs+ifnsZSetluGnBWDx8KiG8PRlIyKLza
	0cjwKa+HZhUQ3BapN6WuK4riU1WkU3AA=
X-Gm-Gg: AZFdTZcpRjn6Gh3ARNSyOqc6hyrzGlX5E2Lo3EI11+7jqYawUUN0IQvERceLLdYQk3w
	caZkkqkD7QFBv0swoGSYNnGDCzcX/TGmuPM/8mIIhBEFajfycwRN3W0Cfa4Y1/GBgMFHV2Y38qM
	6PbLSCRG2u58oa4bPGWaIv1RGooQvgbRk8B6Y2hg1/Ja7J78BdoPE/oYKwlJfCJExt7zs/85Vax
	esxvQIE89zgE1WhEKTMIibq9JPO2zj/Rcls75HjwLVXS/3hArS2gFfIostytsN60PoYyN9TVkyF
	FKRYaYP0QRQmGpWAQvqP2nveOgTHceG3hVfcm3roOrHWNtL+jL7RHsE1OWhqT7XrcyjETsB2jjZ
	STWx5tRVCQixtggUUdPoJ+sj68Y6ihO9vMrYiDpvcoWRy6R96Xuylf2hKsLXqKmAXCQFkktKRTb
	XvbumUO9MlA9y3U1AYu5iIAnHFRsVcW94AT6tZQaMI00IaqQ4o8c1qDESUz2e9slylobe+sVq4k
	ouOAxcNGn7yZAAJbA==
X-Received: by 2002:ad4:5609:0:b0:926:4f0f:c36 with SMTP id
 6a1803df08f44-9264f0f0ecdmr246085196d6.43.1798539640969; Tue, 29 Dec 2026
 02:20:40 -0800 (PST)
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228221204.3204097-1-valentin@devling.xyz> <20261228221204.3204097-4-valentin@devling.xyz>
In-Reply-To: <20261228221204.3204097-4-valentin@devling.xyz>
From: Austin Schuh <austin.linux@gmail.com>
Date: Tue, 29 Dec 2026 02:20:29 -0800
X-Gm-Features: Aa3M54o1Qm6MYdmJmg8bnhy3Q7jaoIS-cYOBi-inqmM-uyckTymg05_Uaa0k7Yw
Message-ID: <CABsbf=G6JEpM_BWFj6p_xg74QJEb2M+45NZ3OYPJo=MdSo2xTw@mail.gmail.com>
Subject: Re: [PATCH net 3/3] sctp: end partial delivery when the association
 shuts down
To: "Valentin D'Emmanuele" <valentin@devling.xyz>
Cc: netdev@vger.kernel.org, linux-sctp@vger.kernel.org, 
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, Xin Long <lucien.xin@gmail.com>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 2:12=E2=80=AFPM Valentin D'Emmanuele
<valentin@devling.xyz> wrote:
>
> If an association shuts down during partial delivery, the rest of the
> message never comes, but sp->pd_mode stays set. At the default
> SCTP_FRAGMENT_INTERLEAVE level, a one-to-many socket then delivers
> nothing more, for any association, until it is closed.
>
> Any peer that can set up an association can cause this, a Linux sender
> even by accident: it leaves a message unfinished when its lifetime
> expires halfway.
>
> Free what is left in the queues, as the deletion does, and end the
> partial delivery. The reader gets SCTP_PARTIAL_DELIVERY_ABORTED, if it
> subscribed to that event.
>
> Austin Schuh's patch "sctp: end partial delivery when the association
> restarts" fixes the same after a restart.
>
> Without the previous patch, more closed sockets would get the event.
>
> This patch was written and tested with the help of an AI coding
> assistant; I reviewed it.
>
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Signed-off-by: Valentin D'Emmanuele <valentin@devling.xyz>
> ---
>  net/sctp/sm_sideeffect.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/net/sctp/sm_sideeffect.c b/net/sctp/sm_sideeffect.c
> index d2e63d9fda..ca1793ada8 100644
> --- a/net/sctp/sm_sideeffect.c
> +++ b/net/sctp/sm_sideeffect.c
> @@ -919,6 +919,10 @@ static void sctp_cmd_delete_tcb(struct sctp_cmd_seq =
*cmds,
>  {
>         struct sock *sk =3D asoc->base.sk;
>
> +       sctp_ulpq_flush(&asoc->ulpq);
> +       /* That frees the rest of a message in partial delivery.  End it.=
 */
> +       asoc->stream.si->abort_pd(&asoc->ulpq, GFP_ATOMIC);
> +
>         /* If it is a non-temporary association belonging to a TCP-style
>          * listening socket that is not closed, do not free it so that ac=
cept()
>          * can pick it up later.

This fixes the block, but flushing first loses complete messages that
were already acknowledged.

Without I-DATA, a fragmented message that completes during another
message's partial delivery waits in ulpq->reasm.  abort_pd would
deliver it, but the flush has already freed it.  Unfragmented messages
wait in sp->pd_lobby and do get delivered.

I tested this with a scripted peer on a one-to-many socket:

  DATA  TSN 0, stream 1, first fragment, starts partial delivery
  DATA  TSN 1, stream 2, first fragment
  DATA  TSN 2, stream 2, last fragment
  SHUTDOWN

The stream 2 message is never delivered.  If the peer sends an ABORT
instead of the SHUTDOWN, it is delivered.

Calling abort before the flush fixes it.
(asoc->stream.si->abort_pd(&asoc->ulpq, GFP_ATOMIC);)

Austin
