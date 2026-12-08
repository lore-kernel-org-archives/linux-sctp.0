Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796747954;
	b=4AjiQMxkY8GQohZeIv6JTCi6Owsk1UcjhrN2J5ddpzOqvOvaFDSv4NIzzOPWejJFJZYp
	 HepZWIcLN9nfKOt40/6AWtE+1FO8cFyoOLpjdv9BwuCg1anOoidzcE2OB3p6xxgVOYI/A
	 xKeCDjsZ7d8GsAVOFuWoub5fdMOO8a6aL3QcHc26dIZQo0PC2AsBQ6U9Lg8xYE9Ne1hTH
	 VKBPcZWEnLlU/16Ul/m7MMzYd5xth/byD4ccbFIiZ07r7dhBxGdCdjwWvPaINMSrf93U2
	 ra6DHgMZLIDDRNQoKgnuZNQbipSb3Vp4k0NJpVW+g6TwoU5zI7ISkjqSf4CQyboVfcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+tDJet35d4fgbAycegBlO003ewEnzRx1U9GKroO1rbE=;
	b=J4XcBOEC9C+i0F1SxgFNZglDyHDqW3RnjllxS9/bhCjLOlyIj0aCdj0ITQld4C/SA2zl
	 E6dDRdGkGAzIs/1TgBQlzTmjS4uT1gGVtD0I7VIVkILCRI3wf5E6PKyXtYHm+CgfdShHh
	 9mUnMVLaZOUZoLgJ+KoFfoz+t40LnzvsD5YQ8ElAd5zPqFSVlcugH6Lul50z3LvKitztT
	 dXpeFZmY6GVcBs6SBYrXahGBO5lZ5+KhvubBPR3Pw1XEXxAKTngXqvkvZi3ve+L9aTVmm
	 PQoB3HNZ91bDmj0nLG63MC2lj9mba2mfOBheZDI46WM2KQzQctg2q2LHoeG1zCAgW8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uD7E+rCb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D25D606A32D
	for <linux-sctp@vger.kernel.org>; Tue,  8 Dec 2026 16:39:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D25D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uD7E+rCb
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cde4b4e936fso621900a12.1
        for <linux-sctp@vger.kernel.org>; Tue, 08 Dec 2026 08:39:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796747951; cv=none;
        d=google.com; s=arc-20260327;
        b=Zf7oClliFDTR3svxn5m69/atx+9JG2e7Xztn5C8gN/RJgOmeLrhwZcM5f+GLlef4tt
         Ws4f5CyzdUGmd70SbG4sKWJeD/hAZ6gADKMnqkM6gm8fiP3R2rB4HqiHMmpIRlxxwuWB
         PFd2I2ECsl0fw6staX/KXohyPbR2XIriSQJpeOy9tJjpWBR6cgYJsIx++60JhNbeuTj4
         9c9cQr6DIIxVnsy1qDEoomeWcTIyAjzsvbyf5tP6hFzwIrS4idNiJZP/eI/lBPGdbj8A
         nvCKYLGojhsu6mzOcbFksvY9FLXfglpJRWLvyR4MrorYxMVwl3Uz7eY7CpVa7Z1aDMgy
         UzyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+tDJet35d4fgbAycegBlO003ewEnzRx1U9GKroO1rbE=;
        fh=xh3sTFT0Pqr4cg6QwjZgrEaSdDaxx49VAe36TsBGits=;
        b=BgT+fInwfBE8iN9eQ+xf1uTYsJCJz71AbZM/v+e1jKPZgrYJbQ1xSWhbQU3p+RnOsP
         tuX+Pov9uxCOOMJYYpfzQnWr9KH95tns+L0ZULvrlJbWb0YYxT9LOL7f1qdWPZqlzSKn
         SyPyz6cFhN/BYMjsi1jYa0klvDZeef0Ob9ugzAsVz5OhUuBtcXDrQosN2Ywn/mpEmrRR
         ZHexdwmwkMsLVXjmCh6SEbmS98Xp/qQHw6mSoamhoElGqIS5pHWvJJ4m1/72SjhVDDqg
         o3TWGbUCJHoAULr1QvhMHG/YCdtWkgSqXouLcPKqxFj9feEJbC2zvW0CmNFrW0YhR/Yc
         auFg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747951; x=1797352751; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+tDJet35d4fgbAycegBlO003ewEnzRx1U9GKroO1rbE=;
        b=uD7E+rCbhrtvITPPxrtg18d4dWuiCGArlKv8XZtN0F/TDylrgwM1FurNKH4K94mtbf
         oIPmTlCMci+xV2RDiPBihCcizogQPT+xGHOzv/GaB8BQTFju28wpJwH/hMWHkwFHfeA8
         hmYnEsxSLzScAbghqsyPFTSqz8xIi8AGVNi9QJa+ljQx3sT4XtmR6fK+BrKAj4+1A++V
         fdDXzDU2ErHHDu5P+9MEaCZbPqUIEtjaG7bHHrpz1yQF8eOkgJAyM8Dg7vaY2kig4BTR
         AaYCJt7mFic7nZq8cMDKbXjNBwg2e2RQnQvumUlAntMFlWgqrFWw5n8OnsOBZSIuBsqn
         Q6fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747951; x=1797352751;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+tDJet35d4fgbAycegBlO003ewEnzRx1U9GKroO1rbE=;
        b=YacRw7XMzPTZYyGdJG2woHDPuwLxTvbS1EhZ6MCygzItBxXiKpLkK8Qbc7T1nzS8oj
         Zxf/5eBtB3sRtqOSB/kNYnqD8j0nDtq6hiIPQJlRvM2KAZmhxxaOXHyfxdUjneaiCn0X
         aVUVrXOBARqO8TUcM0FvEg0u9IYTr4gEaDCPllcVaY1FkjXZSCsnzjEcNRj1XB3bDpY8
         U0ntd6D4AYWc/W2FVGgwPOVsG1JxEOkWbvSNSIFpbaCgYvYSEDEodDuocBSRqbsl4Vxx
         TTAAtEUgdyqoxoEJ14vFprXg3gNV/m7gttgNra+/yj8M99y21vkK1XuiKpvbpx723pBY
         dqSA==
X-Forwarded-Encrypted: i=1; AL+hErEXVJUWZcYjIuVHz3orWi8lCwvZcT3xFP0YfYhNKcIgI+z/nFWYf+8doJPpn1w8pzeGnvxgofC8uuaF@vger.kernel.org
X-Gm-Message-State: APuU4Z/Oi03yYy7s7zcthTiCedLieBitG+x7XzAmdh81ZFOuJ6x0rJuB
	gAmO1h+3BxT3yb9JrcrYa55ZeGzY2XgS+PxKTbvXAmbL4ebrmYipk85vQxxtVkKeTtFkvoT6h5L
	o5wRFeRH/JNenrQJVuEvmNXKszg0zJSw=
X-Gm-Gg: AZFdTZf/kQlbb3QblwSIfFbSxXERv/HNm+9cz5zR8FdzZfrvPJvVEaeOQiOp6o4QUdb
	5obhiwG6oVui+uxm4XfAPYrneReIMw2NxEEhQdfT/Ea5r9usv57OSyTAPKt2ScP8j/rZ55r0i10
	IlgBefaE86FrcRTVbKTCXilTydJP8tFzJKEomPyEmCBwydVVpE16XUFy8rUem0Pa/onq0dWEsQu
	poyUIhSWyDb0RJ7jfG+J341rQ5w3Kp90Egb76lxOc3XBkRLpVh1/E5lBeIeKyxUXC13hpwhiyrr
	ST8bcMm9cluOU1pUCRTnpKyqzPcPjookUcVEwXw6haMR1gTiepTRdJQv+wIH4oZ9yIBH1Ip0tms
	HoeWKhJ+ZEWH31s++qs6RZlG4FXmvWtLmpnVy38KsIchK5ioLe5wU/edVhZU8O8VUC9lPbIoY+s
	PF4gmXrBtvta/RtXSXWgdtjir7RC6dE4Yrwy5QMg==
X-Received: by 2002:a05:6a20:7fa8:b0:3eb:3c15:48f with SMTP id
 adf61e73a8af0-41ac5a49d24mr2832985637.32.1796747951475; Tue, 08 Dec 2026
 08:39:11 -0800 (PST)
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
In-Reply-To: <20261207195516.1108605-1-ryosuke@ikotaslabs.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Tue, 8 Dec 2026 11:38:58 -0500
X-Gm-Features: Aa3M54ppVrbNRSpHDIngJ44GRU-KD6zkHHBVsBQRJL2F2Qo1Iq_cZnlEpI0lEfg
Message-ID: <CADvbK_c68GhNw8Ek2TcXmVDugVDFn-+dx_mq2WpbXXjcWL-2Bg@mail.gmail.com>
Subject: Re: [PATCH net] sctp: only roll back unused implicit associations on
 send errors
To: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, linux-sctp@vger.kernel.org, 
	netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Yudai Fujiwara <yudai@ikotaslabs.com>, Satoki Tsuji <satoki@ikotaslabs.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 2:55=E2=80=AFPM Ryosuke Iwahashi <ryosuke@ikotaslabs=
.com> wrote:
>
> An addressed send can create an association and wait for send buffer
> space with the socket lock dropped. Its peer transport is already
> visible to other senders. If another sender queues a record before
> the creating send fails, rollback tears down an association that can
> still have receive events on the socket. With message interleaving, a
> peer can also deliver data before the initiating send copies its record.
>

Hi, Ryosuke,

Can you try fixing by rolling back only a still-unused implicit
association in sctp_sendmsg()? like changing the check under the
'if (new)' branch to:

                if (err < 0 && asoc->base.sk =3D=3D sk && !asoc->base.dead =
&&
                    sctp_state(asoc, CLOSED))
                        sctp_association_free(asoc);


Also, as it's checking !asoc->base.dead with the fix, as a improvement you =
can
delete these ESRCH returns for already dead asoc in sctp_sendmsg_to_asoc():

@@ -1886,15 +1886,11 @@ static int sctp_sendmsg_to_asoc(struct
sctp_association *asoc,
                if (asoc->ep->intl_enable) {
                        timeo =3D sock_sndtimeo(sk, 0);
                        err =3D sctp_wait_for_connect(asoc, transport, &tim=
eo);
-                       if (err || sk->sk_shutdown & RCV_SHUTDOWN) {
-                               err =3D -ESRCH;
+                       if (err || asoc->base.dead)
                                goto err;
-                       }
                        err =3D sctp_sendmsg_check_stream(asoc, sinfo);
-                       if (err) {
-                               err =3D -ESRCH;
+                       if (err)
                                goto err;
-                       }
                } else {
                        wait_connect =3D true;
                }

and in sctp_wait_for_sndbuf():
@@ -9340,11 +9341,10 @@ static int sctp_wait_for_sndbuf(struct
sctp_association *asoc,
        for (;;) {
                prepare_to_wait_exclusive(&asoc->wait, &wait,
                                          TASK_INTERRUPTIBLE);
-               if (asoc->base.dead)
-                       goto do_dead;
                if ((!*timeo_p) || (transport && transport->dead))
                        goto do_nonblock;
-               if (sk->sk_err || asoc->state >=3D SCTP_STATE_SHUTDOWN_PEND=
ING)
+               if (sk->sk_err || asoc->state >=3D SCTP_STATE_SHUTDOWN_PEND=
ING ||
+                   asoc->base.dead)
                        goto do_error;
                if (signal_pending(current))
                        goto do_interrupted;
@@ -9374,10 +9374,6 @@ static int sctp_wait_for_sndbuf(struct
sctp_association *asoc,

        return err;

-do_dead:
-       err =3D -ESRCH;
-       goto out;
-
 do_error:
        err =3D -EPIPE;
        goto out;

Thanks.
