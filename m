Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797796543;
	b=C26x3MYh7zkZqlFefdZL9iDWS9ClYOuPKCScSwAmJLR2vqGt5ttK+S49MC4N6ae27YQt
	 HsrJITulQtVzHcujJv+BKFahU6YXkUL1XE2cjWBOanWPxvDgufAPnr/zMz0sNAIW8s2GY
	 UCppkpay0IO5xgr5Vyf9vrxMAtwrgqBIzd5UHnDfRuIwT/SuaVw3IIUfk1ZOQSpJ55i/t
	 4wPK44pgK76XR6JJgivaD4yO5aA4AjPXakDsibvx/BQEGV2WDgLUkJGaADZCVQtK3/3Vz
	 8KQUUJPTVEDmxKJYkdF6Bd10LIu3NgLWMLAEfNRnXxkZSVOlM7af7bgM5WJcTORE3yg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797796543;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lPTSKzaXQJ5Ed61/DEH4XVs013lDDD1gJ13eIEt4qSc=;
	b=Avp2KWfTd8ZrCPURaQB/tfv0b1BIvzXo/lSGUZevOG61A/VQ+mYMSCYHX01GjbjK7RIg
	 BwZxy2X47b9DJndglLmNxRsA7IX3ny31DYugCyX0so3cw8j/ra+yeV2g4JyhvAXm46YHe
	 608Q9H+PucP5vGIOKvmZEbt3TBeEgmNASV07raaDgFDtUPldBYUxlUg7C4AwljE8Nv0vZ
	 NZ0EeNCVW85NQu78eBOpQPrUoIJ3zfMZXu4AUapK6n7YlqxEjrpyRIJ4LsEAAPHG7e5KX
	 HDS+fJz1B37/yWh5vz9045zP3mBiZ02tbpPS9PhE62Mpp+hphIH0HCHUzusW0SXqBJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z2gQjmJ2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F027F606A332
	for <linux-sctp@vger.kernel.org>; Sun, 20 Dec 2026 19:55:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F027F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z2gQjmJ2
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so1690935a91.1
        for <linux-sctp@vger.kernel.org>; Sun, 20 Dec 2026 11:55:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797796542; cv=none;
        d=google.com; s=arc-20260327;
        b=FBfv1aDFUNRxFhPkWbyj6igUV7zVvUeknnWai+tPl5tCs5WmvdWEgE48w3tS7L+/Bj
         ZkVlZtVWAA1YE0Ljs5hRjMWAcLvk4LfzVdNxWnMKOrxVJyMCdRxWmo+EajA2U48i4Tps
         4Ay64L+A1TmFQ3BFxsTT+sL+iX1SQAK7j57kuOV8STtky13csg0AYmS+QzJqDnOYG9MX
         QF9Q3+Gr8mwqx+POmzT/NL5lLpukI5il+5KExIXwalvmzLlgM05L5qxPm5E6Q0+EVMvW
         yfTLiFrAQzvdbZ+Q33qGhyWC4cfxHziYnrzlmMGxICvI4+AD3HJRqOU0+mDsJqnAAH2x
         dRPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lPTSKzaXQJ5Ed61/DEH4XVs013lDDD1gJ13eIEt4qSc=;
        fh=Ur6RbpRCxrt39wznsJt2uoNM8zN0YhSXmg8c+uo6FPc=;
        b=e2e/8vudGLJEmWPMArSiYZsVse27DYkmflnJrnEJk8zTcczzu05ZogAKexu68/lkeX
         evHLD/h8B3jvW9X6IZRX4HvWdEvxjanFTsw+Ssy7t60WJ0ABj4S6yw/7R7kOIUDLSGwH
         6JB8Qi2pv7D8GHwoToxHkkID7X9cAPJFHvPRRnqt6aZm4guU7F/saeUXhBY4FuhaRbkn
         b5EPMiPVI710md3c2wUPoRIgS60Fv7HBIbNF+9QEhS69qTW0udI94HI7C/nWZq08acOB
         0cZMurqXHzm3ZG8v1RszaaseHxYzndT/lOVM1DpDFUkGlAbu+uM04firkfL+ASYqwYa2
         pbRw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797796542; x=1798401342; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lPTSKzaXQJ5Ed61/DEH4XVs013lDDD1gJ13eIEt4qSc=;
        b=Z2gQjmJ2N/5C9zY7e3Ytpl225cDekAKrOcqeJ0GVTlDWpcdnPdTaZ4jfS19WOgs76W
         zm+9XQoqNEChGyzTJcHu/IDjNcKP78f6Q0JMrTk+PObD3sJ6L6TrjI091S0io0Qq6/+G
         tAxM7jPH3Hh6dfDDPXGFiVnAsBEyZRfdf1Q1F91fYTheUNpI22NHYNrXhNkI9/hoZ9qg
         KqMyFxy+Y7W4AdqTzqCzZo3WBYEaMr2fyVfF8Cga57EBX3CqNtOeUl151Vu009fx5G5Y
         V+qxPywbgdeZjdydmR4+nVahXs4X4FGvx+aQxhabZ0trlgZRYk4M1CbHQGtgeLN891te
         nS4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797796542; x=1798401342;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lPTSKzaXQJ5Ed61/DEH4XVs013lDDD1gJ13eIEt4qSc=;
        b=DShVaNLj3r8cu/UKWVRQxRcnV3MfsdJ84U4e6Ud3Fh/2bZeVwt9B3fYu5dsHkPboiE
         99GlJ2e8w85Om4DidDaBfzAKDoX1PzDiorRo6PUXR2Z8PWjgLkP9+K2bY0xk36dXAQzE
         XvPdSF3KwiK+oTUcbNHfps5FnFQlirnVXYhJMM8YH9uE1ZXVC5WcB8dKFtdtRUR1yUdu
         YM+/VJn7Rl3tPf4p79mhypK5qNV6FaRnG/NyaIzTN7uWMZLtmXWn/qpkcU2nAbht3szD
         aXeGHlIXpNMbVcmBRXmbjD4tY/C3Vx5XQKn5FERCueXow2kx8+GOnzfYqbNZAJ69AWWW
         NkVg==
X-Forwarded-Encrypted: i=1; AL+hErHE+SOnxbNU74bdI/6joJBtBeiNK10kJipXL18FXoqh7p/upNwPhTKf0frpZeulp9dvscpfTfak0lQa@vger.kernel.org
X-Gm-Message-State: AB4q+uGPXfEAuIGjSihayfnJNCtPIPOlRP+XNaEv+ZIj1PIZFerq+5IA
	VLBoeM3i020DpjCfdgYdRFPBM49nc5nYPYwKfG4i4kNC5KMz8+1d0/6q7zodsGLR9bVafNPogYe
	+HuJ5sVnEN02IqnH8J91tzffw6iOiDXO3nBW1onY=
X-Gm-Gg: AZFdTZfkWlLw6mO2nf4sPkvDsGC/M3zXGXATNZPtdP0v1IPUv5fbcaZwGhZ0IhfAGUa
	T6zn9fsfDrqDKJdCRneFdUk5C99teRVtKQeNnymZ1sJVfBpJzPMYGakDvqHDID/JADBVFGJ/bHy
	3kZvANDJvgBsPrZTujMT2g7gtkC6Wjhqtt6GFuryD5Dmwqhn3AXtuKrvoBGNjM2ysqCeT0ICHvH
	h4AKHvt8x+7yYUGmnEhovGyNj7gK0P95js3/CrjGeyBOOBYcKCUqXdD8QFhQHefvtqL89ms6+1B
	/gqtiZnRNDi8KQM1O7vdmyU80xH3oxvqBdK3mC8sCleZKuc1Xoj92h5hWUXL4GXwSw/YoKFwajK
	aG8GaPAO6uGxBNE9uNU1d/ZYpQ1NnnKtXolMxf+lNxB812y2zKyLJkN4SC6lxhHwboKgHIL4Hc1
	ObfUy1+RzZBbI3e2S4Bn3sFfxHRYBcojU0bswKG0cl8sjDG9JmaB8KrvhLXQ==
X-Received: by 2002:a17:90a:e7c8:b0:3ac:bc3d:6fe8 with SMTP id
 98e67ed59e1d1-3b9b3adaaa0mr3589558a91.34.1797796542349; Sun, 20 Dec 2026
 11:55:42 -0800 (PST)
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217011328.103012-1-z2ad0nam@gmail.com>
In-Reply-To: <20261217011328.103012-1-z2ad0nam@gmail.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Sun, 20 Dec 2026 14:55:29 -0500
X-Gm-Features: Aa3M54ojfXxG0H92QkQCo3WPDIrbJwrx9Yc-enGiPKTgx1YsDU5P6j6OoCUXQpA
Message-ID: <CADvbK_fOwLZCzqD0hEBqxqNw+4DFdv9opkcymPg5FrBnu93S1Q@mail.gmail.com>
Subject: Re: [PATCH net] sctp: ignore a late T1-cookie timer in COOKIE_WAIT
To: Sanghyun Park <z2ad0nam@gmail.com>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, linux-sctp@vger.kernel.org, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 8:13=E2=80=AFPM Sanghyun Park <z2ad0nam@gmail.com> =
wrote:
>
> A Stale Cookie ERROR received in COOKIE_ECHOED makes
> sctp_sf_do_5_2_6_stale() stop the T1-cookie timer and move the
> association back to COOKIE_WAIT. The timer is stopped with
> timer_delete(), which does not wait for a callback that is already
> running. If the timer has expired on another CPU and
> sctp_generate_timeout_event() is waiting for the socket lock held by
> the receive path, it gets the lock after the state change and runs the
> state machine with SCTP_EVENT_TIMEOUT_T1_COOKIE in COOKIE_WAIT. The
> state table has sctp_sf_bug() for that pair, so sctp_do_sm() calls
> BUG() in timer softirq context:
>
>   sctp: bug in state 1, event_type 2, event_id 1
>   kernel BUG at net/sctp/sm_sideeffect.c:1260!
>
> Apart from the unused TIMEOUT_NONE row, this is the only sctp_sf_bug()
> entry left in the timeout table. A late T1-cookie timer is already
> ignored in CLOSED and in every state after COOKIE_ECHOED, and a late
> T1-init timer is ignored in COOKIE_ECHOED. Ignore a late T1-cookie
> timer in COOKIE_WAIT as well.
>
> This was found with the help of an AI coding assistant. I reproduced
> the BUG() on unmodified x86_64 kernels in QEMU, with a reproducer that
> I can share privately. With this patch applied the reproducer no
> longer triggers it.
>
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>
> ---
>  net/sctp/sm_statetable.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/net/sctp/sm_statetable.c b/net/sctp/sm_statetable.c
> index 1816a4410..618b46274 100644
> --- a/net/sctp/sm_statetable.c
> +++ b/net/sctp/sm_statetable.c
> @@ -781,7 +781,7 @@ other_event_table[SCTP_NUM_OTHER_TYPES][SCTP_STATE_NU=
M_STATES] =3D {
>         /* SCTP_STATE_CLOSED */ \
>         TYPE_SCTP_FUNC(sctp_sf_timer_ignore), \
>         /* SCTP_STATE_COOKIE_WAIT */ \
> -       TYPE_SCTP_FUNC(sctp_sf_bug), \
> +       TYPE_SCTP_FUNC(sctp_sf_timer_ignore), \
>         /* SCTP_STATE_COOKIE_ECHOED */ \
>         TYPE_SCTP_FUNC(sctp_sf_t1_cookie_timer_expire), \
>         /* SCTP_STATE_ESTABLISHED */ \
> --
> 2.47.3
>

Acked-by: Xin Long <lucien.xin@gmail.com>
