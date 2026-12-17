Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477122;
	b=eVxfmu1ZgfWPKksN8yt4/CQI2qrou3TdSY1hdlj4HJMI5XCAHMy5c5y+x2/i2Rts1Uq8
	 0POZ2I9FrT0k6gxnW1tA/P3LQzs/d5VqrvPBHZozs7nwSNlkTYGs5UaNPZwvBeJZXruxe
	 tEjp3prtEoC1q83GzklY4+CJdWsH4x2kvcixi3iGSIxKMZt55z7YkVvT6OoM2rKtYjGni
	 WLc8RJy4kxW1assYpyKcoN8GbzhixxODSqRYh9FC1nu1TWSwJ4YtKQKkZvtta6wgvqrR8
	 MCMfQd4+VrAqgAmJT4fIOGOXNjZ+Uxn9a7T2vHLZJFtHOE/AOOzK0e0S1aHZ0QlYvyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477122;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=dBKwznMbzu3B57lI8ry7aBhF8Q9kJddUyo1HUc3lapk=;
	b=m7EMrKYyWxy1nkPyiO7rWEJbquUJwOpT0eA38kzSW76CmWSUZQJ3bLswlh+zSDtx3cDl
	 mvFGS/F15ha3m9ko5hj9N4xVwGq/8khPOneYqRND0QdVuXIF/c8SE+xCwLXSn4t51tHN7
	 tloj6XUUm13g6ClK/3Rp2dLUrFtpjx08K57zUBvd8cpeYJiYxqYoo2v4Mcuvxlp2cyEeT
	 +MebKsfm2F/BlZD8/BOkoan58woMZife8SOHAaAgNtcBkUo1O4hKVJI3eyrKEvFdO/msF
	 L/sl25MjAehWzA6dkELliOUVQoWbFs9N9uDVQrI5V9AY7Hig0QHW5qmCVno3eT6E+Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IoI3aHNi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78288606A31D;
	Thu, 17 Dec 2026 03:12:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IoI3aHNi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44CA71F00936;
	Thu, 17 Dec 2026 03:12:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797477122;
	bh=dBKwznMbzu3B57lI8ry7aBhF8Q9kJddUyo1HUc3lapk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=IoI3aHNiwcf7wpWZ69oxlEivw02l9XoVvZcI6VAtJZVYyExJWL4B6kLUHMpKLnlUf
	 PoKV9NtaLuSgocMzr9y/AV4gIPNx0qLAyADecM4gDeZ5933RkyzUQgyfx64O2Of6Hs
	 K7MFDZC8j10n4pP3UkKdL7EuFpeL+XFBjZfUd378soFJZ4IQx7dyBrSZWApU9o+sTy
	 NJDIinRTqCSp57MgXSOj5yFnHvp5Lw4MOn0g3ewma4m/hSxlLM+HegqW58FGx/ZN2c
	 9jRwz4n84wl0/kRMJisBGK0cYYHFmb4SCikXGiqJ7b+ez9axL5JWuWWf976N2y4l+J
	 TNhT9Z1lv6xsA==
Subject: Re: [PATCH net 1/9] sctp: send a FORWARD TSN for the unsent rest of
 an abandoned message
From: netdev-bot+sashiko@kernel.org
To: austin.linux@gmail.com
Cc: lucien.xin@gmail.com, marcelo.leitner@gmail.com,
 linux-sctp@vger.kernel.org, netdev@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 willemb@google.com, shuah@kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Thu, 17 Dec 2026 03:12:00 +0000
Message-ID: <179747712078.3147.15012062240315640166@kernel.org>
In-Reply-To: <20261213211121.1036527-2-austin.linux@gmail.com>
References: <20261213211121.1036527-2-austin.linux@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix only covers one of the four places that abandon a sent
  fragment, so the hang it claims to fix can still happen.
- [Medium] sctp: assigning TSNs to all unsent fragments jumps next_tsn
  past TSN map

--

sctp: send a FORWARD TSN for the unsent rest of an abandoned message

When a SACK abandons the sent fragments of a partly sent message,
sctp_check_transmitted() now also assigns TSNs to the unsent fragments
and puts them on the abandoned list, so the FORWARD TSN that follows
skips the whole message. The FORWARD TSN and I-FORWARD-TSN generators
are limited to the peer's TSN map size. SCTP_SEND_FAILED now reports
sent or unsent from sent_count instead of has_tsn.

> diff --git a/net/sctp/outqueue.c b/net/sctp/outqueue.c
> index 3dafa6e6cab3b..8523b6663e0af 100644
> --- a/net/sctp/outqueue.c
> +++ b/net/sctp/outqueue.c

[ ... ]

> @@ -1466,6 +1499,7 @@ static void sctp_check_transmitted(struct sctp_outq *q,
>  		if (sctp_chunk_abandoned(tchunk)) {
>  			/* Move the chunk to abandoned list. */
>  			sctp_insert_list(&q->abandoned, lchunk);
> +			sctp_outq_abandon_unsent(q, tchunk->msg);

[Severity: High]
Is sctp_check_transmitted() the only place that needs this call? The
commit message says:

  The other places that abandon sent chunks only see ones above the
  cumulative TSN, so a FORWARD TSN is sent for those already.

Three other sites move sent fragments onto q->abandoned without calling
sctp_outq_abandon_unsent():

  sctp_prsctp_prune_sent()
  sctp_retransmit_mark()
  __sctp_outq_flush_rtx()

Those fragments are usually still in flight when they are abandoned, so
the next SACK can cum-ack them. generate_ftsn() is only called from
sctp_outq_sack() and from the T3 case in sctp_retransmit():

    if (reason == SCTP_RTXR_T3_RTX)
        q->asoc->stream.si->generate_ftsn(q, q->asoc->ctsn_ack_point);

Take SCTP_PR_SCTP_PRIO with a full send buffer as an example:

sctp_sendmsg_to_asoc()
  sctp_prsctp_prune()
    sctp_prsctp_prune_sent()    <- sent fragments moved to q->abandoned
    sctp_prsctp_prune_unsent()  <- unsent rest freed without TSNs

Then the next SACK does this:

sctp_outq_sack()
  sctp_check_transmitted()  <- never sees chunks already on q->abandoned
  sctp_generate_fwdtsn()
      if (TSN_lte(tsn, ctsn)) {
          list_del_init(lchunk);
          sctp_chunk_free(chunk);
      }

adv_peer_ack_point stays equal to ctsn, so no FORWARD TSN is built. The
peer is left holding the first fragments of the message.

The PMTUD, T1 and FAST_RTX reasons in sctp_retransmit_mark() look the
same. They skip generate_ftsn(), and the flush that follows frees the
unsent rest in sctp_outq_flush_data():

    if (sctp_chunk_abandoned(chunk)) {
        sctp_sched_dequeue_done(ctx->q, chunk);
        sctp_chunk_fail(chunk, 0);
        sctp_chunk_free(chunk);
        continue;
    }

__sctp_outq_flush_rtx() has the same problem. It can move expired
chunks from q->retransmit to q->abandoned before any SACK arrives.

Once another path has freed the tail, sctp_outq_abandon_unsent() returns
early here, so it can't recover the message later:

    if (chunk->has_tsn || list_empty(&chunk->list))
        return;

The T3 path has a weaker form of the problem. Suppose a spurious T3
sends its single FORWARD TSN, that packet is lost, and the fragments were
in fact received. The next SACK then cum-acks and frees them, and nothing
sends the FORWARD TSN again. If the unsent rest had TSNs above ctsn,
every later SACK would generate it again.

Can the stream stall this patch fixes still happen through these paths?
The later patches in the series seem to add only sctp_chunk_stop_rtt()
at these sites, plus receiver-side changes. Neither helps when no
FORWARD TSN is sent.

Would it make sense to call sctp_outq_abandon_unsent() from every site
that abandons sent chunks? Could the commit message also be corrected,
so stable backporters know which cases are covered?

>  
>  			/* If this chunk has not been acked, stop
>  			 * considering it as 'outstanding'.

[ ... ]

> @@ -342,6 +342,39 @@ static void sctp_insert_list(struct list_head *head, struct list_head *new)
>  		list_add_tail(new, head);
>  }
>  
> +/* RFC 3758 A3: abandon the unsent rest of a message along with what was
> + * sent, giving it TSNs so that a FORWARD TSN can skip the whole message.
> + */
> +static void sctp_outq_abandon_unsent(struct sctp_outq *q,
> +				     struct sctp_datamsg *msg)
> +{
> +	struct sctp_stream *stream = &q->asoc->stream;
> +	struct sctp_chunk *chunk;
> +
> +	/* Fragments are sent in order: nothing to do if the last one has a
> +	 * TSN, or was already freed unsent by another path.
> +	 */
> +	chunk = list_last_entry(&msg->chunks, struct sctp_chunk, frag_list);
> +	if (chunk->has_tsn || list_empty(&chunk->list))
> +		return;
> +
> +	if (stream->out_curr == SCTP_SO(stream, sctp_chunk_stream_no(chunk)))
> +		stream->out_curr = NULL;
> +
> +	q->sched->unsched_all(stream);
> +	list_for_each_entry(chunk, &msg->chunks, frag_list) {
> +		if (chunk->has_tsn || list_empty(&chunk->list))
> +			continue;
> +
> +		sctp_sched_dequeue_common(q, chunk);
> +		sctp_chunk_fail(chunk, 0);
> +		sctp_chunk_assign_tsn(chunk);
> +		/* Newest TSN, so it goes last. */
> +		list_add_tail(&chunk->transmitted_list, &q->abandoned);
> +	}
> +	q->sched->sched_all(stream);
> +}
> +
>  static int sctp_prsctp_prune_sent(struct sctp_association *asoc,
>  				  struct sctp_sndrcvinfo *sinfo,
>  				  struct list_head *queue, int msg_len)

[Severity: Medium]
Does giving every unsent fragment its own TSN here move next_tsn
further than the FORWARD TSN is allowed to follow?

For a message with K unsent fragments, this loop advances
asoc->next_tsn by K in one step. The new limit in
sctp_generate_fwdtsn() and sctp_generate_iftsn() only lets each
FORWARD TSN or I-FORWARD-TSN reach ctsn + SCTP_TSN_MAP_SIZE - 1.

Right after sctp_outq_sack() returns, sctp_outq_flush() queues the
capped FORWARD TSN. sctp_outq_flush_data() then dequeues the next
message on the queue. That message gets TSN ctsn + K + 1 from the
advanced next_tsn and goes out immediately. On a Linux peer,
sctp_eat_data() checks it with sctp_tsnmap_check():

    if (!TSN_lt(tsn, map->base_tsn + SCTP_TSN_MAP_SIZE))
        return -1;

Once the FORWARD TSN has been processed, base_tsn is ctsn + 4096. Any
DATA or I-DATA chunk at ctsn + 8192 or above is then silently dropped.
If that FORWARD TSN is lost, reordered behind the DATA, or sent on
another path, the threshold falls to ctsn + 4097. The unsent_tail_long
cases in this series already use an unsent rest longer than the TSN
map, so K this large is not hypothetical.

The peer never gap-acks a chunk it dropped this way, so the sender
has to wait for T3-rtx, and cwnd collapses on a link with no loss.
If the following message has a short PR-SCTP lifetime, or uses
SCTP_PR_SCTP_RTX with no retransmissions allowed, it is abandoned
instead of resent. That message is then lost too, which is the kind
of stall this patch is trying to fix.

While this drains, each SACK only lets the FORWARD TSN advance by
another 4096. All K skbs therefore stay on q->abandoned for several
round trips. sctp_sack_update_unack_data() also derives a __u16 from
next_tsn - ctsn_ack_point, which a large K can wrap.

SCTP_TSN_MAP_SIZE is also only the Linux receiver's map size. The
sender cannot know it for an arbitrary peer, so a peer with a smaller
map could still drop the FORWARD TSN or the data that follows.

The SSN or MID was already assigned to every fragment when the first
one was sent. Would it be enough to give a TSN to only one of the
unsent fragments and free the rest here with sctp_chunk_free()? The
FORWARD TSN skip entry or the I-FORWARD-TSN MID would still cover the
whole message, and next_tsn would advance by only one. This case
would then no longer need the TSN map limit at all. Or is there a
reason the peer has to see a TSN skipped for each unsent fragment?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261213211121.1036527-1-austin.linux%40gmail.com
