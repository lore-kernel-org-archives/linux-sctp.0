Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477126;
	b=f700HURMKz8OVG9Gs0xpM+7QDIYZDSSaBY5TDCvPaHSk3a1WuYVZ8DG6ALBNfZvu09p/
	 UJecSlaQQdZbhwC1KHuHetUSKqUPSXYckwjSFvVSupL5LGQBuX+1NNXcw+ZtGn6BDdajy
	 g8YzNZDyl5L4WacP5wzSh77buTn6htq7kKVD+Gb9eowxhX169B1JQ+xy5Zu9uWXztQmGE
	 Da7pxzscT19D1WmI4xizeChdaFSPfZPdB4eJtQGe3MU2sCYgSYg64Vz+R86yKXGW8fss9
	 7ib+0Dnu6CaxVcjvuT0x6iYkvhe/HV97lA7SABVctoYLqfZ5P8alpoKBEj5DR8s89/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477126;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2yfJvT6gUTjHwN7TaU6YUJIQgPCck1GoQOss1Z5nzV8=;
	b=nTJJIytKghVvXO8XkMrCK4wWcp2IW4lb0lHqhcYrlWEe7JYBzus5h9EXT0unCuGUM/5L
	 ZiGvd+MBC3OUbgioCx0Q3cMPPoObJ2Ua+BOvsafzrLN0cOCCjjCxT5NBAM4ofqo5sBwiq
	 uORKp4aBKNfr9eaupIWIDz/GGwDhg0H3zKjO1mIBjq1oYZzyLjs/d9H2dZ+PRAq5fMpqV
	 gLZd6RaRthxiihA0ak+j5ig3GVMHOLv1T2l0uWs85OnyCOMlZ+sAPz6qT45WyXqCmfz/n
	 VocWQC1wmsUHC3kY87LyuT8+i6ASD41mFyikV78Rh2eMg+292ZQPf3Bbjaq2tt7MvQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K9HctbX9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C325606A68B;
	Thu, 17 Dec 2026 03:12:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K9HctbX9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 751AB1F01566;
	Thu, 17 Dec 2026 03:12:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797477126;
	bh=2yfJvT6gUTjHwN7TaU6YUJIQgPCck1GoQOss1Z5nzV8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=K9HctbX94A0W2e07z3JVTAvl6jyErni+sPXlEM5hu5utDPU0S6aR3SlCQD0f2Qld/
	 uDTY2XvP7QLcG7ijqSYroy0sgFHRU1GPmxHmnTFi/x+8PmCDn2BO+1GqqbSnlguq+o
	 edeC16KqdaCt0VAKGbXlzMvvzzXk5fKZTr91xDSiFEEq+CqB3QWxF0E+XBiNP3as/0
	 qhnBBYwV6wN5dCaW/HhRvMIvmh2rrFume60Uo18IFL8Uv/sXV2Ew8IlG81LWbWg5mc
	 9DfRH33olrkRoWfgXN8Ic6/ZkFDXT8abty+lnyT8HDaFDtVZJlgdMJQWjF8eNdyQwS
	 l6o1aY7jRlTeA==
Subject:
 Re: [PATCH net 5/9] sctp: only abort the partial delivery a FORWARD TSN skips
From: netdev-bot+sashiko@kernel.org
To: austin.linux@gmail.com
Cc: lucien.xin@gmail.com, marcelo.leitner@gmail.com,
 linux-sctp@vger.kernel.org, netdev@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 willemb@google.com, shuah@kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Thu, 17 Dec 2026 03:12:05 +0000
Message-ID: <179747712505.3147.11634876844861292134@kernel.org>
In-Reply-To: <20261213211121.1036527-6-austin.linux@gmail.com>
References: <20261213211121.1036527-6-austin.linux@gmail.com>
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

Critical: 0 · High: 0 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] A FORWARD TSN can keep a live partial delivery (PD) running.
- [Medium] sctp: sctp_report_fwdtsn() misses FORWARD TSN stopping before
  pd_last_tsn

--

sctp: only abort the partial delivery a FORWARD TSN skips

With this patch, a FORWARD TSN no longer always aborts partial delivery.
The patch records which message is in partial delivery and the TSN of
the last fragment handed over. sctp_report_fwdtsn() now aborts only when
the new cumulative TSN reaches that fragment, and sctp_ulpq_skip() aborts
when the ordered PD message is skipped by stream and SSN.

> diff --git a/net/sctp/stream_interleave.c b/net/sctp/stream_interleave.c
> index 190615f766742..49d5805e245ed 100644
> --- a/net/sctp/stream_interleave.c
> +++ b/net/sctp/stream_interleave.c
> @@ -1257,8 +1257,13 @@ static void sctp_report_fwdtsn(struct sctp_ulpq *ulpq, __u32 ftsn)
>  	sctp_tsnmap_skip(&ulpq->asoc->peer.tsn_map, ftsn);
>  	/* purge the fragmentation queue */
>  	sctp_ulpq_reasm_flushtsn(ulpq, ftsn);
> -	/* Abort any in progress partial delivery. */
> -	sctp_ulpq_abort_pd(ulpq, GFP_ATOMIC);
> +	/* Only if this skips the message in partial delivery.  ftsn only
> +	 * moves over abandoned TSNs, so reaching a fragment handed over is
> +	 * enough: a sender may have freed the rest without TSNs.
> +	 * sctp_ulpq_skip() catches the message being named past ftsn.
> +	 */
> +	if (TSN_lte(ulpq->pd_last_tsn, ftsn))
> +		sctp_ulpq_abort_pd(ulpq, GFP_ATOMIC);
>  }

[Severity: Medium]
sctp_ulpq_retrieve_partial() calls sctp_ulpq_pd_track() on every step,
so ulpq->pd_last_tsn moves forward each time another run of fragments
is handed over. The check here only fires when ftsn reaches the newest
of those fragments.

The comment above says that reaching a fragment handed over is enough.
However, a FORWARD TSN whose new cumulative TSN lands on an earlier
handed-over fragment of the same message does not match this check.

Can that happen? sctp_sf_eat_fwd_tsn() only discards a new_cum_tsn that
is too high. A value at or below the local cumulative TSN still reaches
sctp_report_fwdtsn(). For example:

1. An unordered PR-SCTP message M is sent at TSN 100..103. The receiver
   gets 100 and 101, and partial delivery hands both over, leaving
   pd_last_tsn = 101. The SACK for 101 is lost.

2. On the sender, 100 sits on one transport's transmitted list, and 101
   is on another transport or on q->retransmit. M's lifetime expires
   and T3-rtx fires for the first transport. sctp_retransmit_mark()
   only walks that transport's transmitted list, so only 100 moves to
   q->abandoned. sctp_retransmit() then calls generate_ftsn(), which
   stops at 100. sctp_outq_flush_data() then frees 102 and 103 as
   abandoned without giving them TSNs.

3. The receiver gets FORWARD TSN(100). TSN_lte(101, 100) is false, so
   partial delivery is not aborted. M is unordered, so the chunk has no
   stream entry, and the new check in sctp_ulpq_skip() never runs.

4. The receiver SACKs 101. The sender then has nothing outstanding for
   M and sends no further FORWARD TSN.

After that, ulpq->pd_mode stays set for good. The rest of M never
arrives, and no SCTP_PARTIAL_DELIVERY_ABORTED event is queued.
sctp_ulpq_tail_event() keeps parking notifications and unfragmented
messages for this association in sp->pd_lobby. The unconditional abort
that this patch removes used to cover this case.

The fragments of a message get consecutive TSNs. Would it work to
record the TSN of the first fragment when partial delivery starts, in
sctp_ulpq_retrieve_reassembled() and sctp_ulpq_retrieve_first()? That
value would be left alone in sctp_ulpq_retrieve_partial(), and ftsn
would be compared against it here. A FORWARD TSN about an earlier
message would still stay below it.

[ ... ]

> diff --git a/net/sctp/ulpqueue.c b/net/sctp/ulpqueue.c
> index 96ac3490065e5..5301944a8767d 100644
> --- a/net/sctp/ulpqueue.c
> +++ b/net/sctp/ulpqueue.c

[ ... ]

> @@ -966,6 +986,11 @@ void sctp_ulpq_skip(struct sctp_ulpq *ulpq, __u16 sid, __u16 ssn)
>  	if (SSN_lt(ssn, sctp_ssn_peek(stream, in, sid)))
>  		return;
>  
> +	/* Its next fragment may be above the ftsn, see sctp_report_fwdtsn(). */
> +	if (ulpq->pd_mode && !ulpq->pd_unordered && ulpq->pd_sid == sid &&
> +	    !SSN_lt(ssn, ulpq->pd_ssn))
> +		sctp_ulpq_abort_pd(ulpq, GFP_ATOMIC);
> +
>  	/* Mark that we are no longer expecting this SSN or lower. */
>  	sctp_ssn_skip(stream, in, sid, ssn);
>  	sctp_stream_in(stream, sid)->skip_mid = ssn;

[Severity: Medium]

The abort in sctp_report_fwdtsn() is now conditional. That means
ulpq->pd_mode can still be set when sctp_handle_fwdtsn() calls
sctp_ulpq_skip() for the stream entries of the same FORWARD TSN chunk.

For an entry on a stream other than pd_sid, the new check above does not
match. sctp_ulpq_skip() then continues with partial delivery still active:

sctp_ulpq_skip()
  sctp_ssn_skip()
  sctp_ulpq_reap_ordered()
    sctp_ulpq_retrieve_ordered()
    sctp_ulpq_tail_event()

Is it safe to hand a lobby event to sctp_ulpq_tail_event() at that point?

A complete fragmented message on another stream carries the first
fragment's chunk flags. sctp_ulpevent_make_rcvmsg() ORs in
chunk->chunk_hdr->flags, and sctp_make_reassembled_event() returns the
first fragment's event. Its msg_flags are therefore
SCTP_DATA_FIRST_FRAG | MSG_EOR, and sctp_ulpq_tail_event() takes this
branch:

	if (ulpq->pd_mode) {
		...
		if ((event->msg_flags & MSG_NOTIFICATION) ||
		    (SCTP_DATA_NOT_FRAG ==
			    (event->msg_flags & SCTP_DATA_FRAG_MASK)))
			queue = &sp->pd_lobby;
		else {
			clear_pd = event->msg_flags & MSG_EOR;
			queue = &sk->sk_receive_queue;
		}

Would the other stream's message go straight onto sk_receive_queue
behind the partially delivered message? sctp_ulpq_clear_pd() would then
end partial delivery without an SCTP_PARTIAL_DELIVERY_ABORTED event. The
application would read that message as the MSG_EOR tail of the PD
message.

The remaining fragments of the PD message would stay in ulpq->reasm as
MIDDLE/LAST entries with no FIRST. sctp_ulpq_retrieve_reassembled() would
never deliver them, and that stream's peek SSN would never advance. Later
messages on that stream would then wait in ulpq->lobby forever.

Before this patch the abort in sctp_report_fwdtsn() was unconditional,
so pd_mode was always clear by the time sctp_ulpq_skip() reaped.

At this commit a conformant sender seems able to trigger this. It
happens when an earlier PR-SCTP message on another stream is lost and
partial delivery started above the cumulative TSN. The next patch in the
series, "sctp: only start partial delivery when the message can finish",
closes that path.

At the end of the series a peer can still reach it.
sctp_sf_eat_fwd_tsn() only discards a TSN that is too high:

	if (sctp_tsnmap_check(&asoc->peer.tsn_map, tsn) < 0)
		goto discard_noforce;

sctp_validate_fwdtsn() only checks the stream id. For example:

1. The peer sends Y, ordered, on stream 2 with SSN 1, fragmented at TSN
   T+1..T+3. It never sends SSN 0. sctp_ulpq_order() parks Y in
   ulpq->lobby.

2. The peer sends M on stream 1 with SSN 0, at TSN T+4..T+10. Partial
   delivery starts with pd_last_tsn = T+10.

3. The peer sends a FORWARD TSN with new_cum_tsn = T+3 and entry (2, 0).
   TSN_lte(T+10, T+3) is false, so sctp_report_fwdtsn() does not abort.
   sctp_ulpq_skip(2, 0) then reaps Y, which is delivered as the end of M.

Should sctp_ulpq_skip() also abort, or hold off reaping, when pd_mode is
still set and the reaped event is from a different stream?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213211121.1036527-1-austin.linux%40gmail.com
