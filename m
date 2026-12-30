Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643787;
	b=E6J8onfZhHEziRhRH16aIdxqu6GwYHgvqZt6VRNLdzOBMua+E0N0NTGY34ayLeAKLpa9
	 KpTBJ731lobruvhoMPOdubrn3rLQoeTk79OZ1UxZg7NtGmpOA77uOMjSdP3g0go1GqIuI
	 uCh6UhNqEK/L2gA3o454tYXb/UVounreWKpARCc4qZjS4aKufSdHo1nHscCRvfROVDLDu
	 KYl/MNNShK0dhd9n/edo67f7bejHG/fXicIkyr/y0r/V1yFHNtvMs9dXp5hIb1KGclp+Z
	 Wg5lz4fHLuncHbmzznhFxjhXnHwrwwG5By66lSBHc+x2Kd7IJDXC40dmY8aQS5HKWag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643787;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=R+Uz78dL/+xG73d23p3/8XazOmd4Bs07r/7jloKC4Tc=;
	b=OQ7JMJYf8r8lPJUB/xhrGIiegAEnDhiyCaO7cDZN8mk6oCF3tC4/Z64WtUaaUatp001L
	 QVUSe7UvsWTjAj+iVLin1tEEA5LYFn5pf/zIchOIAAOTZ0+iBQVVRhzpt9EZJmfK6w3gW
	 lyM5Gz4Y8lVqsAYipxdZIp6YfQVHD8QxWXkmAIJt/X5qV5gJjr4ultF7QD8ao4tK7eWDB
	 XuIqYvCE3G+it8o4J4smdrhfrpxXl7GCpbbog1YnmEqRZEx0yGFxcY3eg9Zi45ArDb65M
	 QmM3lYmeMN9WsjUMYtOteaR4AMmE/+oCq7D29lOazp3cjyV9gt/cK5TtEnR84gHH1Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j0RYcANC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8DB0606A684;
	Wed, 30 Dec 2026 15:16:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j0RYcANC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F9E61F000DE;
	Wed, 30 Dec 2026 15:16:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798643787;
	bh=R+Uz78dL/+xG73d23p3/8XazOmd4Bs07r/7jloKC4Tc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=j0RYcANCefvspHuGRxSmisuV/HndQ6zb5TeFjdk9RAPEOiW1+0C94CfX/6kx+KXFl
	 mNhRRjIUHw5ZlfT3Mri+qtPtYnJAfGcWxaGRrmqdkO1doapi6LAJ9DqAt1h6W61vYF
	 /PR85Uv6AR0n6f7cATDQGGym8+cKSGZkVK29PTWcSylIUnelONn/CcAd8BqaMvH6J+
	 0ch4zyJxfeMlHaVe5RAGTBUVgYTGayv5me+hvKNnx/BxoxuO0QOP+iiRH6slPuFyKr
	 oDtXp1F1rdkcjCngX+KAlBOuZxCGr2qpoHF3b5OlduBnKI8XNDZExR5Sk4tdl4WIQS
	 qMCnYUbIpXJTw==
Subject: Re: [PATCH net v3 01/10] sctp: send a FORWARD TSN for the unsent rest
 of an abandoned message
From: netdev-bot+sashiko@kernel.org
To: austin.linux@gmail.com
Cc: lucien.xin@gmail.com, marcelo.leitner@gmail.com,
 linux-sctp@vger.kernel.org, netdev@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 willemb@google.com, shuah@kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, zhangminghui01@kylinos.cn
Date: Wed, 30 Dec 2026 15:16:26 +0000
Message-ID: <179864378601.2435140.9560117402699088000@kernel.org>
In-Reply-To: <20261226231437.304988-2-austin.linux@gmail.com>
References: <20261226231437.304988-2-austin.linux@gmail.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 9 potential
issue(s) to consider.

Critical: 0 · High: 2 (1) · Medium: 4 (2) · Low: 3 (3)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] The stall this patch sets out to fix remains when the skip TSN
  lies across the 32-bit TSN wrap from the cumulative TSN.
- [High] When __sctp_outq_flush_rtx() finds every chunk on q->retransmit
  expired, it assigns the skip TSN, but no FORWARD TSN is generated and…
- [Medium] In sctp_prsctp_prune_sent(), the unsent tail is now taken off
  msg_len as soon as the first sent fragment is visited.
- [Medium] In SHUTDOWN_PENDING, abandoning the unsent tail during SACK
  processing lets shutdown start while the skip TSN is still…
- [Medium] If allocating the FORWARD TSN chunk fails after the last
  outstanding DATA has been acked, nothing schedules a retry.
- [Medium] sctp_outq_abandon_unsent() runs a full
  unsched_all()/sched_all() cycle for every partly sent message it…
- [Low] The changelog presents changed behaviour as preserved behaviour.
- [Low] The changelog says the patch gives one unsent fragment a TSN and
  will "free the others".
- [Low] Abandoning a partly sent message resets the round-robin position,
  so the same stream can be served twice in a row.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but sctp_wfree(),
  the skb destructor for outbound DATA chunks, calls…
- [Medium] This problem wasn't introduced by this patch, but PRIO pruning
  does not notify the application when a wholly unsent message is…
- [Medium] This problem wasn't introduced by this patch, but
  sctp_check_transmitted() tests sctp_chunk_abandoned() before checking…
- [Low] This problem wasn't introduced by this patch, but
  asoc->sent_cnt_removable is not decremented on the normal ack path.
- [Low] This problem wasn't introduced by this patch, but
  sprstat_abandoned_unsent uses different units depending on the PR-SCTP…
- [Low] This problem wasn't introduced by this patch, but a fragment that
  never reached the network can still be reported as SCTP_DATA_SENT.

--

sctp: send a FORWARD TSN for the unsent rest of an abandoned message

When a partly sent PR-SCTP message is abandoned, this patch also abandons its
unsent fragments, giving the first of them a TSN so that a FORWARD TSN can
skip the message. The new helper sctp_outq_abandon_unsent() is called from the
four places where sent fragments are abandoned. SCTP_SEND_FAILED events now
report sent or unsent based on sent_count rather than has_tsn.

> The rest of the message already has its SSN or MID, so one TSN above the
> cumulative TSN is enough for a FORWARD TSN to skip it: give it to the
> first unsent fragment, put that on the abandoned list, and free the
> others.

[Severity: Low]
This isn't a bug, but is "free the others" accurate? In
sctp_outq_abandon_unsent() in net/sctp/outqueue.c, the other fragments only
lose their queue reference.

The fragment kept on q->abandoned holds a reference on the datamsg, and
msg->chunks holds a reference on every fragment until sctp_datamsg_destroy()
runs. Until the peer acknowledges the skip TSN, these all stay pinned:

  - the skbs of the whole message
  - their send buffer charge, which is only dropped in sctp_wfree()
  - the SCTP_SEND_FAILED events for the message

When all sent fragments were cumulatively acked, the whole message used to be
released while that SACK was processed. It is now held for at least one more
round trip, or a T3-rtx period if the FORWARD TSN is lost.

Could the changelog mention this?

> When the message is pruned, the unsent fragments still count towards the
> space pruning frees and in the PRIO statistics, and are still reported
> in SCTP_SEND_FAILED events, as when sctp_outq_flush_data() freed them.

[Severity: Low]
This isn't a bug, but does "still" describe the old behaviour correctly? No
single path in net/sctp/outqueue.c seems to have done all of this before the
patch.

If sctp_prsctp_prune_unsent() freed the rest, the PRIO counters and the
pruning budget were updated, but sctp_chunk_fail() was never called, so no
SCTP_SEND_FAILED event was generated.

If sctp_outq_flush_data() freed the rest, events were generated, but
abandoned_unsent[PRIO] and sent_cnt_removable were not touched.

With sctp_outq_abandon_unsent() and the new accounting in
sctp_prsctp_prune_sent(), both now always happen. Applications can see new
events in the first case and different counters in the second.

Could a sentence be added to say that this is a user-visible change?

> diff --git a/net/sctp/chunk.c b/net/sctp/chunk.c
> index bdd716b79ad06..b23a47822af96 100644
> --- a/net/sctp/chunk.c
> +++ b/net/sctp/chunk.c
> @@ -89,7 +89,8 @@ static void sctp_datamsg_destroy(struct sctp_datamsg *msg)
>  
>  		asoc = chunk->asoc;
>  		error = msg->send_error ?: asoc->outqueue.error;
> -		sent = chunk->has_tsn ? SCTP_DATA_SENT : SCTP_DATA_UNSENT;
> +		/* Abandoned fragments can get a TSN without being sent. */
> +		sent = chunk->sent_count ? SCTP_DATA_SENT : SCTP_DATA_UNSENT;

[Severity: Low]
This is a pre-existing issue and was not introduced by this patch, but can
sctp_datamsg_destroy() still report SCTP_DATA_SENT for a fragment that never
reached the network?

__sctp_packet_append_chunk() in net/sctp/output.c increments sent_count when
the chunk is added to a packet. sctp_packet_transmit() can still fail after
that, for example when the transport has no dst or the head allocation fails:

	if (!head)
		goto out;

Those exits don't undo the increment. If the message then expires before a
retransmission succeeds, the fragment is reported as sent, while the uAPI
defines SCTP_DATA_SENT as data that was put on the wire.

The old has_tsn test gave the same answer in this case.

>  
>  		if (sctp_ulpevent_type_enabled(asoc->subscribe,
>  					       SCTP_SEND_FAILED)) {
> diff --git a/net/sctp/outqueue.c b/net/sctp/outqueue.c
> index 3dafa6e6cab3b..2bb803a83c8f0 100644
> --- a/net/sctp/outqueue.c
> +++ b/net/sctp/outqueue.c
> @@ -342,6 +342,58 @@ static void sctp_insert_list(struct list_head *head, struct list_head *new)

[ ... ]

> +static int sctp_outq_abandon_unsent(struct sctp_outq *q,
> +				    struct sctp_datamsg *msg, int *pruned)
> +{

[ ... ]

> +	if (stream->out_curr == SCTP_SO(stream, sctp_chunk_stream_no(chunk)))
> +		stream->out_curr = NULL;
> +
> +	q->sched->unsched_all(stream);

[Severity: Medium]
How expensive can this get when many partly sent messages are abandoned in one
pass? sctp_outq_abandon_unsent() does a full unsched_all()/sched_all() cycle
for each of them.

With I-DATA interleaving, many streams can each have a partly sent message at
the same time. If they have all expired, one SACK in sctp_check_transmitted()
or one T3-rtx expiry in sctp_retransmit_mark() rebuilds the whole schedule
once per message, in softirq with the socket spinlock held.

With the FC, WFQ and PRIO schedulers, each insertion can also walk the list of
scheduled streams or priorities, for example in sctp_sched_fc_sched():

	list_for_each_entry(pos, &stream->fc_list, fc_list)

For C queued chunks and M active streams, one rebuild can then cost
O(C + M^2), and abandoning M messages O(M*C + M^3). This is an estimate from
reading the code, not a measurement.

sctp_prsctp_prune_unsent() uses one unsched_all()/sched_all() pair around its
whole loop. Could the callers batch in a similar way, or could only the
affected stream be unscheduled?

[Severity: Low]
Does this also reset the round-robin position, so that the same stream can be
served twice in a row?

Take the RR scheduler without I-DATA, where stream A has a partly sent message
that expires, plus another message A2 queued ahead of a message on stream B.

Previously, sctp_outq_flush_data() passed the abandoned last fragment to
sctp_sched_dequeue_done(), and rr_next advanced to B:

sctp_sched_dequeue_done()
  sctp_sched_rr_dequeue_done()
    sctp_sched_rr_next_stream()

Now out_curr is cleared, unsched_all() leaves rr_next as NULL, and sched_all()
rebuilds the list in out_chunk_list order. A2 comes first there, so A is
chosen again before B.

> +	list_for_each_entry_safe(chunk, tmp, &msg->chunks, frag_list) {
> +		if (chunk->has_tsn || list_empty(&chunk->list))
> +			continue;
> +
> +		sctp_sched_dequeue_common(q, chunk);

[Severity: Medium]
Can this let shutdown start while the skip TSN is still unacknowledged?

If the association is in SHUTDOWN_PENDING and the partly sent message is the
last data, the SACK that abandons it empties out_qlen here. The skip TSN goes
on q->abandoned, which sctp_outq_is_empty() does not look at:

	return q->out_qlen == 0 && q->outstanding_bytes == 0 &&
	       list_empty(&q->retransmit);

sctp_cmd_process_sack() in net/sctp/sm_sideeffect.c then raises
SCTP_EVENT_NO_PENDING_TSN and the association moves to SHUTDOWN_SENT.

In that state T3-rtx is ignored and SACKs are discarded, and those are the
only triggers for generate_ftsn(). The FORWARD TSN and the SHUTDOWN are queued
together, so one lost packet can drop both, and sctp_sf_t2_timer_expire()
resends only the SHUTDOWN.

The peer may then never learn that the partial message was abandoned. The
changelog says the FORWARD TSN goes out "again with every SACK until that TSN
is acked". Does that hold in this case?

> +		n++;
> +		sctp_chunk_fail(chunk, 0);

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but should
sctp_prsctp_prune_unsent() call sctp_chunk_fail() as well?

When a higher priority message prunes a wholly unsent one,
sctp_prsctp_prune_unsent() in net/sctp/outqueue.c marks the message abandoned
and frees its fragments without that call. send_failed stays 0, and
sctp_datamsg_destroy() skips both event types:

	if (!msg->send_failed) {
		sctp_chunk_put(chunk);
		continue;
	}

A subscribed application gets neither SCTP_SEND_FAILED nor
SCTP_SEND_FAILED_EVENT for the dropped message. The unsent tail of a partly
sent message is now reported, so the two pruning paths differ.

> +		if (pruned)
> +			*pruned -= chunk->skb->truesize +
> +				   sizeof(struct sctp_chunk);

[Severity: Medium]
Can taking the tail off msg_len this early make sctp_prsctp_prune_sent() stop
before it has counted the other sent fragments of the same message?

Take a PRIO message with two transmitted fragments and an unsent tail, and a
deficit larger than the first fragment's charge but no larger than that charge
plus the tail's. The first iteration abandons the tail, counts one sent
fragment plus the tail, and exits here:

	if (msg_len <= 0)
		break;

The second transmitted fragment stays on its queue with msg->abandoned set.
The next SACK or T3-rtx moves it to q->abandoned, but sctp_chunk_abandoned()
returns early without any accounting:

	if (chunk->msg->abandoned)
		return 1;

Unless another prune runs first, sent_cnt_removable is never decremented for
it, and abandoned_sent[PRIO] is too low for both the association and the
stream. Those are visible through SCTP_PR_ASSOC_STATUS and
SCTP_PR_STREAM_STATUS.

The loop could already exit early when the first charge alone covered the
deficit, but for the deficit above it used to reach the second fragment.

> +		if (skip) {
> +			sctp_chunk_free(chunk);
> +			continue;
> +		}
> +		sctp_chunk_assign_tsn(chunk);

[Severity: High]
What happens when the TSN assigned here is on the other side of the 32-bit
wrap from the cumulative TSN?

sctp_generate_fwdtsn() in net/sctp/outqueue.c and sctp_generate_iftsn() in
net/sctp/stream_interleave.c both decide whether to send with a plain unsigned
comparison:

	if (asoc->adv_peer_ack_point > ctsn)

Suppose the last sent fragment has TSN 0xffffffff and is cumulatively acked,
and the first unsent fragment then gets TSN 0. adv_peer_ack_point advances to
0, the test 0 > 0xffffffff is false, and no FORWARD TSN is built.

TSN 0 was never transmitted, so only a FORWARD TSN can move the peer past it.
ctsn stays at 0xffffffff, later data can only be gap-acked, and the same test
fails on every later SACK and T3-rtx. That looks like the stall this patch is
meant to fix, but permanent for the association.

The comparison itself is older than this patch, but the skip now depends on
it. Should both checks be the following?

	if (TSN_lt(ctsn, asoc->adv_peer_ack_point))

> +		/* Newest TSN, so it goes last. */
> +		list_add_tail(&chunk->transmitted_list, &q->abandoned);

[Severity: Medium]
Is there anything that retries if the FORWARD TSN chunk for this fragment
can't be allocated?

sctp_make_fwdtsn() and sctp_make_ifwdtsn() allocate with GFP_ATOMIC and can
return NULL. sctp_generate_fwdtsn() and sctp_generate_iftsn() then queue
nothing:

	if (ftsn_chunk) {

If the SACK acked the last outstanding data, sctp_check_transmitted() has
already deleted T3-rtx because flight_size reached 0. sctp_outq_flush_ctrl()
re-arms it only after a FORWARD TSN chunk has been submitted.

On an otherwise idle association, the peer then stays stuck on the partial
message. The fragment kept on q->abandoned also pins the whole message and its
send buffer charge until another SACK arrives or the association is torn down.
Before the patch, that memory was released in this case.

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but can
freeing chunks from q->abandoned do a sleeping allocation in softirq?

sctp_wfree() in net/sctp/socket.c, the skb destructor for outbound DATA, does
this when the last chunk using a deactivated shared key goes away:

	ev = sctp_ulpevent_make_authkey(asoc, shkey->key_id,
					SCTP_AUTH_FREE_KEY,
					GFP_KERNEL);

The gfp argument goes straight to alloc_skb(). With SCTP-AUTH in use for DATA,
and the key deactivated while DATA using it is outstanding, this can be
reached from the timer with bh_lock_sock() held:

sctp_generate_t3_rtx_event()
  bh_lock_sock()
  sctp_do_sm()
    ...
      sctp_generate_fwdtsn()
        sctp_chunk_free()
          sctp_datamsg_destroy()
            sctp_wfree()

SACK processing in softirq can reach it the same way, as can
sctp_generate_iftsn(). The fragment this patch gives a TSN is now freed on
this path too.

Should the allocation use GFP_ATOMIC?

> +		skip = true;
> +	}
> +	q->sched->sched_all(stream);
> +
> +	return n;
> +}

[ ... ]

> @@ -360,11 +413,15 @@ static int sctp_prsctp_prune_sent(struct sctp_association *asoc,
>  		list_del_init(&chk->transmitted_list);
>  		sctp_insert_list(&asoc->outqueue.abandoned,
>  				 &chk->transmitted_list);
> +		unsent = sctp_outq_abandon_unsent(&asoc->outqueue, chk->msg,
> +						  &msg_len);
>  
>  		streamout = SCTP_SO(&asoc->stream, chk->sinfo.sinfo_stream);
> -		asoc->sent_cnt_removable--;
> +		asoc->sent_cnt_removable -= 1 + unsent;

[Severity: Low]
This is a pre-existing issue and was not introduced by this patch, but is
sent_cnt_removable ever decremented on the normal ack path?

sctp_outq_tail() increments it according to the DATA chunk's own sinfo_flags.
When sctp_outq_sack() in net/sctp/outqueue.c frees acked chunks from
q->sacked, it tests a different chunk:

	if (asoc->peer.prsctp_capable &&
	    SCTP_PR_PRIO_ENABLED(chunk->sinfo.sinfo_flags))
		asoc->sent_cnt_removable--;
	sctp_chunk_free(tchunk);

Here chunk is the received SACK, which carries no PRIO policy in sinfo, so the
decrement does not run. Should this test tchunk instead?

sctp_outq_flush_data() also frees abandoned PRIO chunks without decrementing.
The effect looks limited to the early exit in sctp_prsctp_prune() no longer
being taken once a PRIO chunk has been acked.

>  		asoc->abandoned_sent[SCTP_PR_INDEX(PRIO)]++;
>  		streamout->ext->abandoned_sent[SCTP_PR_INDEX(PRIO)]++;
> +		asoc->abandoned_unsent[SCTP_PR_INDEX(PRIO)] += unsent;
> +		streamout->ext->abandoned_unsent[SCTP_PR_INDEX(PRIO)] += unsent;

[Severity: Low]
This is a pre-existing issue and was not introduced by this patch, but which
unit is sprstat_abandoned_unsent meant to use?

For PRIO it counts fragments, both in sctp_prsctp_prune_unsent() and now in
sctp_prsctp_prune_sent().

For TTL and RTX, sctp_chunk_abandoned() in net/sctp/chunk.c counts once per
message, and for a partly sent message it increments only abandoned_sent. The
three non-PRIO callers of sctp_outq_abandon_unsent() discard its return value.

Abandoning a partly sent message with N unsent fragments therefore reports N
unsent for PRIO and 0 unsent for TTL or RTX, and SCTP_PR_SCTP_ALL adds up the
mixed units.

[ ... ]

> @@ -642,6 +700,7 @@ static int __sctp_outq_flush_rtx(struct sctp_outq *q, struct sctp_packet *pkt,
>  			list_del_init(&chunk->transmitted_list);
>  			sctp_insert_list(&q->abandoned,
>  					 &chunk->transmitted_list);
> +			sctp_outq_abandon_unsent(q, chunk->msg, NULL);
>  			continue;

[Severity: High]
If every chunk on q->retransmit is found expired here, what sends the FORWARD
TSN for the skip TSN that was just assigned?

generate_ftsn() is called only from sctp_retransmit(), before
sctp_outq_flush(), and from the end of sctp_outq_sack(), before the flush at
uncork. A message that expires between that call and the flush is missed.

This branch also does continue, so timer stays 0 in __sctp_outq_flush_rtx(),
and sctp_outq_flush_rtx() does not arm T3-rtx:

	if (start_timer) {
		sctp_transport_reset_t3_rtx(ctx->transport);

For example, on a T3-rtx expiry:

sctp_generate_t3_rtx_event()          T3-rtx is no longer pending
  sctp_retransmit()
    sctp_retransmit_mark()            jiffies == expires_at, not expired yet,
                                      chunks go to q->retransmit
    generate_ftsn()                   nothing is abandoned yet
    sctp_outq_flush()
      __sctp_outq_flush_rtx()         jiffies has advanced, all abandoned

sctp_sf_do_6_3_3_rtx() does not restart the timer either.

The SACK path looks similar. sctp_check_transmitted() deletes T3-rtx when
flight_size reaches 0, even with chunks left on q->retransmit, and those can
expire before the uncork flush.

If nothing else is outstanding or queued, no SACK or timer follows, and the
peer stays stuck on the partly received message until the application sends
more data. The changelog names this path as one it fixes.

Could this function generate the FORWARD TSN, or arm T3-rtx, when it abandons
chunks?

>  		}
>  
> @@ -1466,6 +1525,7 @@ static void sctp_check_transmitted(struct sctp_outq *q,
>  		if (sctp_chunk_abandoned(tchunk)) {
>  			/* Move the chunk to abandoned list. */
>  			sctp_insert_list(&q->abandoned, lchunk);
> +			sctp_outq_abandon_unsent(q, tchunk->msg, NULL);

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but should
sctp_check_transmitted() look at sctp_acked() before sctp_chunk_abandoned()?

Under the PR-SCTP RTX policy, a fragment that was delivered within its
retransmission limit is treated here as having exceeded it. With a limit of 0,
sent_count is already 1 after the first transmission, so this test in
sctp_chunk_abandoned() is true:

	chunk->sent_count > chunk->sinfo.sinfo_timetolive

The first SACK then abandons any message too large to be fully sent before it,
even with no packet loss. The new call discards the unsent tail at this point,
which sctp_outq_flush_data() did before the patch.

>  
>  			/* If this chunk has not been acked, stop
>  			 * considering it as 'outstanding'.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261226231437.304988-1-austin.linux%40gmail.com
