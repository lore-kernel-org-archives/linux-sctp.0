Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796066393;
	b=RxOBAKW0NRIRvOPGGx4P/cNBtyRaHELkr41l1ReZfjRutwxLfDDCNwHvxDBrjVfxZO2+
	 5X5xEvMIMYidP7twFuOpIJuOCc2qVfyc/mZi2O4oVxKisFEBfXMEdJcj2WHRZ+Cmc/mG3
	 74TTlTt5ilAUgBT3rOOWzgx64cqDDVv36MAJU4FHl1bAnpd0jduK1j31FWfdQIQRmTsWx
	 Di0pqYhayiq4oH/+27yI3+j8TROcofZGUlzSsd7b98/jpbkoRCesamnuAcuiv3Ef1MpJ7
	 nSZYeY3VxIQ8EIAkTbqQIP+zJV29R2soLhg0tSydgRBPU47o0/6/bqx+oCAIl6taPtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796066393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Yj3C0x7lTCPqNLBF6+j8cxLSq2byE1o4ZB4wsRCdtJo=;
	b=m9Le8leTkFOX+5iiF6jXRJyjnolCgnTfqep9JQrDrs3YVpGiQHpu1IJl1psR8xIGwEZ4
	 PkJ0rfTupm5E8K9v3om5JcLdwZ8n05CYgfm1v2RDNCP7w+CBQ0tCMT+/YoVyfU6VUuvyw
	 kX80E/rHE4/jtkx32D+GuxTnd+/WVD9rriDXpOZEjTj2Suet8TROX01tiUAqC8VaPrgBQ
	 ldnT5nnoqq7S0esnPGo+HUgg4ii/3IUf3wgePB4JFcO714dSJvenfrrUQV8CM/MGi82qL
	 LnO8xrxJtFS7qQIrXenmXwypMY9ODom5goRqFgqFgN2rj0cZqdZZkMS4RQNtAmS7fjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Smgn+Ks0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 868B6606A31C
	for <linux-sctp@vger.kernel.org>; Mon, 30 Nov 2026 19:19:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 868B6606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Smgn+Ks0
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b58d6f67a5so5347082b3a.2
        for <linux-sctp@vger.kernel.org>; Mon, 30 Nov 2026 11:19:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796066392; cv=none;
        d=google.com; s=arc-20260327;
        b=hNQwPlKvCo8hR0wRSdcqk829N2wlDI6/IL0LOCcOK0OkJWHwz4HGzPorC1V2uC2/Om
         u4xT1djDwwri0o0Nn8iCPdp+HSY1WW1YOBqe+TrzHo8cjB33G1kmqAT2GmV1QWCB9Pao
         uHZSZ3yhBbVKXhormXabO4CjFEmF0n6xxMbvrKyYLNtBsxSpyzeJm79T+2+4A54lZ2F0
         KbVo3cY5Tq5HqXiL+41ub08tCBUA/oxfDao3GOxQCfuEad1RUAK8/09NpC8nacOA/B9/
         Vb5iUvjlfK9oNoJu2il5UvBS5gjJ06YsXIXzgXFXNOXMqE1R+pXVtoViiRjl3fuqN09j
         VBeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Yj3C0x7lTCPqNLBF6+j8cxLSq2byE1o4ZB4wsRCdtJo=;
        fh=tJLfqJ5NcgRhfA2suVnAvaGz9zRNauLSvDlEWKfPi5M=;
        b=M/XDWSuJQMqpxNpjnHRcge/b72ikGiYkAaOi4FwK2K8OtHEcKRNUXm1JwCGZCJh86g
         EQahkkwLQfsFadq/xFfeRx8nVXsGa9AE+8rWOE7wBDFEaKLXSOEoXbtcr0yBRdvjXeEf
         PkAoGFXDaof8mdTVGnPDPA1Ngh1bwj3vIT1aA/jgct3epUl64A0k/T7omB9aDsfGEJpV
         n0SaDGlaUYk1KoDv+vfYQ6GO54mJGxsDZVKbx/mCgrVfZsoKKViAlZunSMp9QcuEGFI3
         oyQXd7Gg9doMwl2d3TR4vPSVlS7N0W962/q3/16iSrfKWb2Xeca54RjgfLcoJQclEzYn
         fpTw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796066392; x=1796671192; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Yj3C0x7lTCPqNLBF6+j8cxLSq2byE1o4ZB4wsRCdtJo=;
        b=Smgn+Ks0Un+F/fg5c7TgJ0iIfjbUJokGBKNrS+RFTDDKsUk8J9I8KeFg+4j4LGU970
         2VcR21Vst2Y5egF1oi/tKcvSyejyFiQ/GhU8gXn/RzFSkQNww73cjmv9ylF3z5Utk2t2
         O4mdMYC5fnhO9l3JT6Wam87MwWcNLtXgBCRjIrhN/LpcfSwsf4pqpwa14y2G5OURlHBH
         zkkTWF16ZqWUKA0wNp8Fwv77VudTpv7nyhhwkOLSi3uWAHAlKUsaVwZsXY4mlm0Mn3tU
         ahybzCzygOfvPdI3LJdSw/LRJBg3OeYTo+dvLkTuTL5U6XztJtXno2TNngvwgKs3nxGI
         SRcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796066392; x=1796671192;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yj3C0x7lTCPqNLBF6+j8cxLSq2byE1o4ZB4wsRCdtJo=;
        b=Pm+cl7XpAe17R9mL6KogLq3lGxzYmKTEy6sZL37ySxwp1ru465SDb+nG49yqBw+LAg
         SCock4BSvKF8wUvTeQ3JoKmXnFgqvYpfVjbJmGZb5mAd4KMofaYQFOyJqQCwojLWVWP+
         dT40U3c94PgGdqZ9oETlNP8Ljy+POyRPPrIIml+0hEdB3Fm+Sr6LGOoarmt4kAOOnosb
         XaOTRNmPzCGmqttNko7EWNdP2cGcgtmqHSSM3cJiyCexwBQGEcxrquHLPCSMIZTe+kDl
         3rkyWPtCY3MVZxBm4eseUDJJYBYoopf+QIqcuIk5Qgcn8sb2xiCq5VxKIdzHWCktjCaq
         GQ3Q==
X-Forwarded-Encrypted: i=1; AL+hErG0nvzCSnHGkU8DNW72Q1xX/qkhsENYk8gHUJBsVj88tz0jkOx+yM7NDMIZpR1RFQ+FF5MnWv/DPnbV@vger.kernel.org
X-Gm-Message-State: APuU4Z9DBi8feGNdE8y6laIlUxtf9daH0mHFH5Ltw/3BMzGp6BbLkBjF
	/i+NE4G3ZJfE3iszd6H/lwF73/ajgITx0PNLKk0YqKIWWKeuIBdk8F5ZF5AWyPWCLExJ95i/HIY
	Burq1YTPwheKEVnDECDkNp0xOlUhArLA=
X-Gm-Gg: AZFdTZc2lWnLuZp6j7JImz7RX3Vsn9Bzj0zZPwh78okpjmL++f5cEvRLmm1d1xkHL6k
	WPkE/EY4EdNfF7ViB+rvHHpCEfInjyb4wPSjrpm1pI6zXtkIMpc1prgZGnIAcZtxly9TVAQ/Www
	z3ArxA242K5+CaTF/k2AU9tFD5ytPlHdo8ks8l16BCiNAhFu8vL+3771wRvyTIlJ4I6nOHNkm2X
	zqdR4BzTDSdrpOzrN5ECJ6rw51tOY1FKYFbgfrHGPxSH038inM3lz4ICe27qi0T0s9UUVUk6LSR
	sGB0OuX2FtsQRDa5Jc0AY93osEPTTd7R7PLDvRQBmIhc+Dz6mguqsFdZJJRpQW+gSRNGsvtQic6
	VWg8O1h7JN3jO5bFtD1+FiwMzIGJJcZmVBUmKtbLaUsOK1VAw05q5W7yC12ox6uZYxzr2fz4JVc
	RGC+NvmA8uxSm8kD9cF4B0CLYbjCGsmVHP0MTX
X-Received: by 2002:a05:6a00:ad05:b0:8c4:dd9f:1060 with SMTP id
 d2e1a72fcca58-8c87daf38aemr33851441b3a.54.1796066391800; Mon, 30 Nov 2026
 11:19:51 -0800 (PST)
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
In-Reply-To: <5d2a09ae8d660d10091942d426c0c8f1f82c1705.1795572890.git.kyuwoncho18@gmail.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Mon, 30 Nov 2026 14:19:39 -0500
X-Gm-Features: Aa3M54rPWa_QsBDozUoJ7e2kQ1v8-QtDrAstZQSgegyRXZFWLJBTh86bp5lmlBI
Message-ID: <CADvbK_f36Xbdv-ybXLH2Dz-_sk=YSk1htLncSP0g2k5NpZCzeQ@mail.gmail.com>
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

On Tue, Nov 24, 2026 at 9:36=E2=80=AFPM Kyuwon Cho <kyuwoncho18@gmail.com> =
wrote:
>
> sctp_sf_do_5_1C_ack() queues SCTP_CMD_PEER_INIT and SCTP_CMD_ASSOC_SHKEY.
> If either fails, sctp_cmd_interpreter() stops there, but the association
> stays: with the peer marked AUTH capable and asoc->shkey still NULL, a
> chunk that the peer wants authenticated, such as the ABORT built by
> close() with SO_LINGER {1, 0}, takes a reference on the NULL key:
>
>   BUG: KASAN: null-ptr-deref in sctp_auth_shkey_hold (net/sctp/auth.c:113=
)
>   Write of size 4 at addr 0000000000000018
>   Call Trace:
>    sctp_auth_shkey_hold (net/sctp/auth.c:113)
>    sctp_control_set_owner_w (net/sctp/sm_make_chunk.c:112)
>    sctp_make_abort_user (net/sctp/sm_make_chunk.c:1016)
>    sctp_close (net/sctp/socket.c:1564)
>
> Process the INIT-ACK and set up the association key directly in
> sctp_sf_do_5_1C_ack(), and abort the association with
> sctp_stop_t1_and_abort() if either step fails, as is done when the
> INIT-ACK fails verification. This also aborts when sctp_process_init()
> rejects a peer that is ASCONF capable but not AUTH capable, which used
> to drop the INIT-ACK and leave T1-init to expire. SCTP_CMD_PEER_INIT
> and SCTP_CMD_ASSOC_SHKEY have no other users, so remove them.
>
> Fixes: 1b1e0bc99474 ("sctp: add refcnt support for sh_key")
> Suggested-by: Xin Long <lucien.xin@gmail.com>
> Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
> ---
>  net/sctp/sm_statefuns.c | 16 ++++++++++------
>  1 file changed, 10 insertions(+), 6 deletions(-)
>
> diff --git a/net/sctp/sm_statefuns.c b/net/sctp/sm_statefuns.c
> index fd9f94c12d42..206fa0b6cd4b 100644
> --- a/net/sctp/sm_statefuns.c
> +++ b/net/sctp/sm_statefuns.c
> @@ -605,9 +605,11 @@ enum sctp_disposition sctp_sf_do_5_1C_ack(struct net=
 *net,
>
>         if (!sctp_process_init((struct sctp_association *)asoc, chunk,
>                                sctp_source(chunk), initchunk, GFP_ATOMIC)=
) {
> -               sctp_add_cmd_sf(commands, SCTP_CMD_INIT_FAILED,
> -                               SCTP_PERR(SCTP_ERROR_NO_RESOURCE));
> -               return SCTP_DISPOSITION_CONSUME;
> +               if (err_chunk)
> +                       sctp_chunk_free(err_chunk);
> +               return sctp_stop_t1_and_abort(net, commands,
> +                                             SCTP_ERROR_NO_RESOURCE, ENO=
MEM,
> +                                             asoc, chunk->transport);
>         }
>
>         /* SCTP-AUTH: generate the association shared keys so that
> @@ -615,9 +617,11 @@ enum sctp_disposition sctp_sf_do_5_1C_ack(struct net=
 *net,
>          */
>         if (sctp_auth_asoc_init_active_key((struct sctp_association *)aso=
c,
>                                            GFP_ATOMIC)) {
> -               sctp_add_cmd_sf(commands, SCTP_CMD_INIT_FAILED,
> -                               SCTP_PERR(SCTP_ERROR_NO_RESOURCE));
> -               return SCTP_DISPOSITION_CONSUME;
> +               if (err_chunk)
> +                       sctp_chunk_free(err_chunk);
> +               return sctp_stop_t1_and_abort(net, commands,
> +                                             SCTP_ERROR_NO_RESOURCE, ENO=
MEM,
> +                                             asoc, chunk->transport);
>         }
>
>         /* Reset init error count upon receipt of INIT-ACK.  */
> --
> 2.43.0
>

Interesting, I don't see this patch show up in the Clashiko review:

https://netdev-ai.bots.linux.dev/sashiko/

Maybe you should review the 0/1 cover and repost?

Thanks.
