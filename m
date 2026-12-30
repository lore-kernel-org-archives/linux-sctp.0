Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643791;
	b=A8XsHjwvJqU9kfNDxyKYXxY7ciWNwzvvZgzcYKWn0XGD15RK/Uto1yIcMxG2Y6lLpMOc
	 qlPXcdaTJq+X3FPS+B1hxta5vjfSXnefoN4JOKYbwRPYTB2WmFSHJipi5sMO80vl1nD+w
	 JP37/xlWYDOrnsooYjWzH9dvtprF8nXZSMh76iCeil/hK2UEj506rGmK+c5z84bmgBVtX
	 7P2cf36zRof4qYCbF6fie4ONp1Z2BJ+x526Gb29gUz+zEdsofez7eB++TtRNbP1/Ee7xx
	 sh6IQkC+vOFt4W2ugu75TvYgncxMfSZHL85kVscKSPVRdwIcILoRGTEr+V3IrBXzTSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643791;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=LiVejelwML5KRJq9eVnh+pXV7riv6VT/T0OuXr+tOos=;
	b=ypCNR93hGRRCudVbikpUVHwWCu+d2jdiaPZLTyS61H1+pr548edI/s/ulYu2KaORWLD4
	 NYB/0fbHMAdudDR+8bZbRWtjADyDlnGywB1pXrFaeKJ/ckwlhFK57YzAcExEIW6wqETvL
	 BIXHdxPI3tsRXQevi5ro56wDmm21amHxzW4RIEMVTRFyZqKnyy/nQ3QyqxVK7kxtV9glg
	 TPniWQRAUqctF3NTAgq4mi7DVBaf9zwqnysYpNaVQZQaEfTWf0wuwIe/ZKM/jlpQhMPhR
	 cnntqJW9Pmu10UHw2IK6iBkrm9GJEtrMbkMBqxpRh6/r7O+/px5xiLeiE4y2ikmjLog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P9X2CtzL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5900606A69E;
	Wed, 30 Dec 2026 15:16:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P9X2CtzL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C120C1F000DA;
	Wed, 30 Dec 2026 15:16:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798643791;
	bh=LiVejelwML5KRJq9eVnh+pXV7riv6VT/T0OuXr+tOos=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=P9X2CtzLHFNc2UILDlWIxo2+EES9VEVW3kkI32KBIVQGq5rWHE5tDxQP6Ml1oRQz+
	 wko+teHw7ahiSO/2MNJeriC5zHUMx8AGCNo7AoSTThLIOL/7V+5IT56et9gan9BO5i
	 10oTY0rKgn/A+wZSApfwo1lppiUwSbbUHpL23oA6Yv5bsdL7jpA0vIfLdqRIiHn0/U
	 +DLyhuxsapeRxzy/fGuIKLrVSE4DTbvNMvHYsXZbmRHmBDUtDFb3JiLMPRFM7Qv+WN
	 aX62IcGMSiS8uoRiDi+5fg3jtAPh0rGzcFuLcDJ5x8syBJE+Yk5K0y5VNAEXYEqFNE
	 IQTG2r4yaoxRA==
Subject: Re: [PATCH net v3 04/10] sctp: deliver the lobby first when partial
 delivery ends
From: netdev-bot+sashiko@kernel.org
To: austin.linux@gmail.com
Cc: lucien.xin@gmail.com, marcelo.leitner@gmail.com,
 linux-sctp@vger.kernel.org, netdev@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 willemb@google.com, shuah@kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, zhangminghui01@kylinos.cn
Date: Wed, 30 Dec 2026 15:16:30 +0000
Message-ID: <179864379036.2435140.17121132150833603844@kernel.org>
In-Reply-To: <20261226231437.304988-5-austin.linux@gmail.com>
References: <20261226231437.304988-5-austin.linux@gmail.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 (2) · Medium: 1 (2) · Low: 1 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] With only this patch applied, a drained message can still
  overtake the partial delivery lobby on its own stream.
- [Low] The commit message justifies flushing the lobby first with "they
  all arrived before what the drain delivers".

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  sctp_cmd_assoc_failed() can start a new partial delivery that can…
- [High] This problem wasn't introduced by this patch, but
  sctp_ulpq_abort_pd() queues the SCTP_PARTIAL_DELIVERY_ABORTED event on…
- [Medium] This problem wasn't introduced by this patch, but
  sctp_sock_migrate() ignores the return value of sctp_clear_pd(oldsk,…
- [Medium] This problem wasn't introduced by this patch, but enabling
  SCTP_FRAGMENT_INTERLEAVE while another association is in partial…
- [Low] This problem wasn't introduced by this patch, but the comment
  block above sctp_clear_pd() does not match the function.

--

sctp: deliver the lobby first when partial delivery ends

This commit moves an association's messages out of the partial delivery lobby
before sctp_ulpq_clear_pd() drains the reassembly queue, so that drained
messages no longer overtake earlier SSNs when fragment interleave is on. It
also makes sctp_clear_pd() report messages moved out of the lobby while other
associations are still in partial delivery, so that sctp_ulpq_abort_pd() wakes
the reader.

> Move the association's messages out of the lobby first: they all arrived
> before what the drain delivers.  sp->pd_mode stays set for the drain as

[Severity: Low]
Is the statement that "they all arrived before what the drain delivers"
accurate?

During partial delivery, sctp_ulpq_reasm() in net/sctp/ulpqueue.c only calls
sctp_ulpq_retrieve_partial(), so another fragmented message that completes
stays in ulpq->reasm.

An unfragmented message on a different stream, an unordered message or a
notification can arrive after that and be placed on sp->pd_lobby by
sctp_ulpq_tail_event(). sctp_ulpq_clear_pd() then delivers that later arrival
first.

The change still looks right for ordered data, but for a different reason: a
message only reaches pd_lobby after sctp_ulpq_order() has accepted it, so a
drained ordered message on the same stream always has a later SSN.

Could the changelog use that argument instead, and mention that with fragment
interleave on, the relative order across streams, of unordered data and of
notifications can change?

> diff --git a/net/sctp/ulpqueue.c b/net/sctp/ulpqueue.c
> index 04c2c56fcd981..968d73725cce9 100644
> --- a/net/sctp/ulpqueue.c
> +++ b/net/sctp/ulpqueue.c
> @@ -118,6 +118,28 @@ int sctp_ulpq_tail_data(struct sctp_ulpq *ulpq, struct sctp_chunk *chunk,
>  	return event_eor;
>  }
>  
> +/* Move @asoc's messages from the partial delivery lobby to the receive
> + * queue.  Returns whether there were any.
> + */
> +static int sctp_pd_lobby_flush(struct sock *sk,
> +			       struct sctp_association *asoc)
> +{

[ ... ]

> +	sctp_skb_for_each(skb, &sp->pd_lobby, tmp) {
> +		event = sctp_skb2event(skb);
> +		if (event->asoc == asoc) {

[Severity: Medium]
This isn't a bug introduced by this patch, but can turning on
SCTP_FRAGMENT_INTERLEAVE while another association is in partial delivery
misorder an ordered stream?

sctp_setsockopt_fragment_interleave() in net/sctp/socket.c changes the policy
without handling messages already in the lobby:

	sctp_sk(sk)->frag_interleave = !!*val;

On a one-to-many socket that starts with interleave off:

association A enters partial delivery
association B's complete SSN 0 is queued on sp->pd_lobby
setsockopt() turns interleave on
association B's SSN 1 goes straight to sk_receive_queue
association A's partial delivery ends
  sctp_pd_lobby_flush() moves only A's messages
  sctp_clear_pd() splices B's SSN 0 behind B's SSN 1

> +			__skb_unlink(skb, &sp->pd_lobby);
> +			__skb_queue_tail(&sk->sk_receive_queue, skb);
> +			ret = 1;
> +		}
> +	}
> +	return ret;
> +}
> +
>  /* Add a new event for propagation to the ULP.  */
>  /* Clear the partial delivery mode for this socket.   Note: This
>   * assumes that no association is currently in partial delivery mode.

[Severity: Low]
This is a pre-existing issue, but could the comment above sctp_clear_pd() in
net/sctp/ulpqueue.c be corrected while this function is being changed?

The first line, "Add a new event for propagation to the ULP.", describes
sctp_ulpq_tail_event().

The note says no association is in partial delivery mode, while the else
branch rewritten below handles the case where sp->pd_mode is still nonzero.

The return value now reports moved messages in both branches, but neither
this comment nor the one in include/net/sctp/ulpqueue.h documents it.

> @@ -141,19 +163,8 @@ int sctp_clear_pd(struct sock *sk, struct sctp_association *asoc)
>  		 * associations that is exiting PD (all of its notifications
>  		 * are posted here).
>  		 */

[ ... ]

> +		if (asoc)
> +			return sctp_pd_lobby_flush(sk, asoc);
>  	}
>  
>  	return 0;

[Severity: Medium]
This problem wasn't introduced by this patch, but should sctp_sock_migrate()
in net/sctp/socket.c also use the return value of sctp_clear_pd()?

	if (assoc->ulpq.pd_mode)
		sctp_clear_pd(oldsk, NULL);

If the association being peeled off was the last one in partial delivery,
sctp_clear_pd() splices other associations' messages from the old socket's
pd_lobby onto oldsk->sk_receive_queue and returns 1. The return value is
dropped, and nothing on this path calls oldsk->sk_data_ready().

With fragment interleave off, can a thread already sleeping in
sctp_wait_for_packet(), or waiting in poll or epoll on the old socket, miss
the wakeup for those messages?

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

[Severity: Medium]
With only this patch applied, can a drained message still overtake the lobby
on its own stream through sctp_ulpq_renege()?

That function in net/sctp/ulpqueue.c drains the reassembly queue without
checking ulpq->pd_mode:

	else if (retval == 1)
		sctp_ulpq_reasm_drain(ulpq);

Suppose partial delivery of message Q started above a TSN gap, a different
fragmented message M is complete in ulpq->reasm, and an earlier SSN of M's
stream is waiting in sp->pd_lobby.

If the receive queue is empty and an unfragmented chunk at ctsn+1 arrives
under receive window or memory pressure, sctp_eat_data() selects
SCTP_CMD_RENEGE:

sctp_ulpq_renege()
  sctp_ulpq_tail_data() returns 1
  sctp_ulpq_reasm_drain()
    sctp_ulpq_tail_event() for M
      clear_pd = event->msg_flags & MSG_EOR;
      M is spliced onto sk_receive_queue
      sctp_ulpq_clear_pd()
        sctp_pd_lobby_flush()

The flush runs after M is already on the receive queue, so the earlier SSN is
delivered after M. Partial delivery of the unfinished Q is also cleared,
which strands Q's remaining fragments.

This appears to be resolved later in the series by "sctp: only start partial
delivery when the message can finish" and "sctp: only abort the partial
delivery a FORWARD TSN skips", so it is not a problem in the final tree.

Would it make sense to order the patches so that this one doesn't depend on
the later ones, or to note the dependency for stable?

>  	sctp_ulpq_reasm_drain(ulpq);

[Severity: High]
This is a pre-existing issue, but can this drain start a new partial delivery
that never finishes when the association has failed?

sctp_cmd_assoc_failed() in net/sctp/sm_sideeffect.c calls abort_pd() while the
reassembly queue is still populated. With fragment interleave on, and an
incomplete message that has reached pd_point at the head of ulpq->reasm:

sctp_cmd_assoc_failed()
  sctp_ulpq_abort_pd()
    sctp_ulpq_clear_pd()
      ulpq->pd_mode = 0;
      sctp_ulpq_reasm_drain()
        sctp_ulpq_retrieve_reassembled()
          sctp_ulpq_set_pd()         sp->pd_mode 1 -> 2
      sctp_clear_pd()                sp->pd_mode 2 -> 1

ulpq->pd_mode is set again at this point, so sctp_ulpq_tail_event() puts the
SCTP_COMM_LOST notification on sp->pd_lobby with no wakeup. The association
is then freed without adjusting sp->pd_mode.

Does the stranded notification then keep its association reference and its
receive buffer charge until the socket is closed?

The later patch "sctp: only start partial delivery when the message can
finish" closes the case caused by a TSN gap. The problem still looks reachable
at the end of the series if the peer sends a first fragment of at least
pd_point bytes on one stream, another one on a second stream, and then an
ABORT.

Could the abort path flush the reassembly queue or skip the drain when the
association has failed? The I-DATA path already calls sctp_ulpq_flush() in
sctp_intl_abort_pd().

> -	return sctp_clear_pd(ulpq->asoc->base.sk, ulpq->asoc);
> +	return sctp_clear_pd(sk, asoc) | ret;
>  }

[Severity: High]
This isn't a bug introduced by this patch, but does sctp_ulpq_abort_pd(), the
caller that uses this return value, leak the association and socket when it
runs after sctp_close() has purged the receive queue?

sctp_ulpq_abort_pd() in net/sctp/ulpqueue.c queues the
SCTP_PARTIAL_DELIVERY_ABORTED event without checking sk->sk_shutdown:

	if (ev)
		__skb_queue_tail(&sk->sk_receive_queue, sctp_event2skb(ev));

If the association is in partial delivery, SCTP_PARTIAL_DELIVERY_EVENT is
subscribed, and the socket is closed with unread data, a non-empty reassembly
queue or a zero linger timeout:

sctp_close()
  sk->sk_shutdown = SHUTDOWN_MASK;
  sctp_queue_purge_ulpevents(&sk->sk_receive_queue);
  sctp_queue_purge_ulpevents(&sctp_sk(sk)->pd_lobby);
  sctp_primitive_ABORT()
    sctp_cmd_assoc_failed()
      sctp_ulpq_abort_pd()
        __skb_queue_tail(&sk->sk_receive_queue, ...)

The event holds an association reference that only sctp_ulpevent_free()
drops, and nothing purges the ulpevents on this queue again. The skb
destructor, sctp_sock_rfree(), only undoes the memory accounting.

sctp_association_destroy() is then never reached, so its endpoint and socket
references are not dropped either. An ABORT from the peer after close()
reaches the same code.

sctp_intl_stream_abort_pd() in net/sctp/stream_interleave.c has the same
unconditional enqueue for I-DATA associations.

Could both skip creating the event when the socket is shut down, or apply the
same shutdown check as sctp_ulpq_tail_event()?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261226231437.304988-1-austin.linux%40gmail.com
