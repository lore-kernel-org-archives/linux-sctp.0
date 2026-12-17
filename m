Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477125;
	b=VlaWmy+ZlVH2sGxELfhSTUN9bbu+G5Mrw61Lwzg2SwLlzkSTV1hGmplLj8AyE0sI19EL
	 z6fLLaG2q0f4INTn2OkJHq8RrJGzdhfoAz2xTpBPytSO5S7M/6NTrhloL8pc3pEObzX/k
	 IFEh2NrmWd5d0a8WvoPH2uR7I2eUAg2gF2z6M7uLXDkTwT052tNMlGVNnoaHfKGwcvMAX
	 yzdWNRTMI7XN79Dzr5PqSv60oNIqBTYKw+nNqGdTBha695pbEvzcWU2Xo9j2mue9LNE5y
	 b7xiPZQbBgwokOoJKuD8/LhgWN71ZlZR/eT0fH04EZZCmh6L79w/MoAlhqaG2/zO1rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477125;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=dB59StHfqYTeYFQjFud1P6M9EzIcktRvyZmePiDkmeg=;
	b=mN4EwsHV7ptKFef+DcfTx4a7aGo0KMsguZxkAcF8kQx1IQQWOTuXAVQUj4PTUNH8Nsg0
	 LL7XgqS57jBOqLAYDXEbS8OO3UkQ3f2i5/DrD9f7Vc8IIJqtFAKXNjnx/93VclJoGDvr3
	 QVh8lFkubdXbUNyHdw6UkRTCSvnojq6F9UjV6m64FJph4YPDJGMtzC7wBFFtUXXkZ3ikj
	 lPpkAvePRZ7pRhCgH7oX6mgGrIwrr/vPMj9N51aC+7qGrRNz4PEGFpBwX6Fnax8bFbGIr
	 WuDoO6dDiHXjITA41Ls9xSkgNNv/O//ncfjNSqEdq56TrpkQ2dT6//0A2BjDhDhYA1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OZfibv4p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 329FA606A336;
	Thu, 17 Dec 2026 03:12:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OZfibv4p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DCE21F00936;
	Thu, 17 Dec 2026 03:12:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797477124;
	bh=dB59StHfqYTeYFQjFud1P6M9EzIcktRvyZmePiDkmeg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=OZfibv4pG3t3jNnWlHhkZyoWz32xiqiCazAaP9iCco3ogXO0Bhk2lvCqJKf8U/Cts
	 F5cd5nw3KFUQE8/LnYxNr3tdZUIQRIHHt8HlB6Sp6YXRipo3Tj3OB/Eh1W7RUgAlGL
	 nU59t0x+uv1PIhx2N7qBRWXw2xGrR6tf5MAwozpc65TZJoTl7XlzFUnzLZW1lBNO2w
	 WmQ7TEFrIS2JYuyobF49V2pOE7ByA3bgWdTDMHKF4uxm5vF8/IloAtkgTfJadJUwjI
	 tNxzqS5zXdo0sEq1xOZilnTtKa0HWijYttGMc8OsbPmyXi+Cs/JSPDuNm3P6zQTbH3
	 Dn72N3A+cP6RA==
Subject:
 Re: [PATCH net 4/9] sctp: deliver the lobby first when partial delivery ends
From: netdev-bot+sashiko@kernel.org
To: austin.linux@gmail.com
Cc: lucien.xin@gmail.com, marcelo.leitner@gmail.com,
 linux-sctp@vger.kernel.org, netdev@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 willemb@google.com, shuah@kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Thu, 17 Dec 2026 03:12:03 +0000
Message-ID: <179747712367.3147.1124086255918403373@kernel.org>
In-Reply-To: <20261213211121.1036527-5-austin.linux@gmail.com>
References: <20261213211121.1036527-5-austin.linux@gmail.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] In net/sctp/ulpqueue.c, the patch adds the new static helper
  sctp_pd_lobby_flush() directly under a leftover one-line comment, "/*…

Pre-existing issues:
- [Medium] sctp_pd_lobby_flush() is documented as "Returns whether there
  were any" moved, and it does return that.

--

sctp: deliver the lobby first when partial delivery ends

This patch moves the association's messages out of sp->pd_lobby before
sctp_ulpq_clear_pd() drains the reassembly queue. Without that, messages
drained with fragment interleave on can overtake earlier SSNs that are
already waiting in the lobby. The lobby walk is also factored out into a
new helper, sctp_pd_lobby_flush().

> diff --git a/net/sctp/ulpqueue.c b/net/sctp/ulpqueue.c
> index b3f9bf3d4c02c..96ac3490065e5 100644
> --- a/net/sctp/ulpqueue.c
> +++ b/net/sctp/ulpqueue.c
> @@ -119,6 +119,28 @@ int sctp_ulpq_tail_data(struct sctp_ulpq *ulpq, struct sctp_chunk *chunk,
>  }
>  
>  /* Add a new event for propagation to the ULP.  */
> +/* Move @asoc's messages from the partial delivery lobby to the receive
> + * queue.  Returns whether there were any.
> + */
> +static int sctp_pd_lobby_flush(struct sock *sk,
> +			       struct sctp_association *asoc)

[Severity: Low]
This isn't a bug, but sctp_pd_lobby_flush() now has two comments stacked
above it. The first one, "Add a new event for propagation to the ULP.",
describes sctp_ulpq_tail_event() and appears with the same text on its
prototype in include/net/sctp/ulpqueue.h.

The new helper only moves skbs that are already queued from sp->pd_lobby
to sk->sk_receive_queue. Could the leftover line be dropped, or moved to
sctp_ulpq_tail_event()?

[ ... ]

> @@ -141,19 +163,8 @@ int sctp_clear_pd(struct sock *sk, struct sctp_association *asoc)

[ ... ]

> +		if (asoc)
> +			sctp_pd_lobby_flush(sk, asoc);
>  	}
>  
>  	return 0;
> @@ -171,9 +182,18 @@ static void sctp_ulpq_set_pd(struct sctp_ulpq *ulpq)
>  /* Clear the pd_mode and restart any pending messages waiting for delivery. */
>  static int sctp_ulpq_clear_pd(struct sctp_ulpq *ulpq)
>  {
> +	struct sctp_association *asoc = ulpq->asoc;
> +	struct sock *sk = asoc->base.sk;
> +	int ret;
> +
>  	ulpq->pd_mode = 0;
> +
> +	/* The lobby is already ordered and goes ahead of what the drain
> +	 * delivers, which with fragment interleave on bypasses it.
> +	 */
> +	ret = sctp_pd_lobby_flush(sk, asoc);
>  	sctp_ulpq_reasm_drain(ulpq);
> -	return sctp_clear_pd(ulpq->asoc->base.sk, ulpq->asoc);
> +	return sctp_clear_pd(sk, asoc) | ret;
>  }

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but can
the reader miss a wakeup here?

sctp_pd_lobby_flush() returns whether it moved anything. The else branch
of sctp_clear_pd() ignores that result and returns 0. In
sctp_ulpq_clear_pd(), ret only covers the flush before the drain. Anything
sctp_ulpq_reasm_drain() puts into the lobby, which sctp_clear_pd() then
moves, is not reported.

The only caller that uses the return value is sctp_ulpq_abort_pd():

	if ((sctp_ulpq_clear_pd(ulpq) || ev) && !sp->data_ready_signalled) {
		sp->data_ready_signalled = 1;
		sk->sk_data_ready(sk);
	}

This sequence on a one-to-many socket looks possible:

1. Two associations enter partial delivery with SCTP_FRAGMENT_INTERLEAVE
   on, so sp->pd_mode >= 2.
2. SCTP_FRAGMENT_INTERLEAVE is cleared with setsockopt().
   sctp_setsockopt_fragment_interleave() allows this at any time.
3. The peer sends a FORWARD TSN, so sctp_report_fwdtsn() calls
   sctp_ulpq_abort_pd(). Another abort_pd path, such as
   sctp_cmd_assoc_failed(), would work too.

sctp_ulpq_reasm_drain()->sctp_ulpq_tail_event() then queues complete
messages to sp->pd_lobby, because ulpq->pd_mode == 0, sp->pd_mode != 0
and frag_interleave is off. sctp_clear_pd() moves them to
sk_receive_queue in its else branch but returns 0.

Two more conditions are needed:

- the pre-drain flush found nothing;
- PDAPI events are not subscribed, so ev == NULL.

In that case sk_data_ready() is not called. A reader blocked in recvmsg()
or poll() is not woken, even though the data is already on the receive
queue.

The baseline had the same return 0 in the else branch and returned
sctp_clear_pd() directly, so this patch slightly improves things by
OR-ing in the pre-drain result. Could sctp_clear_pd() return the result
of sctp_pd_lobby_flush() in its else branch as well?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213211121.1036527-1-austin.linux%40gmail.com
