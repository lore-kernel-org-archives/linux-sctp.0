Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643789;
	b=NbX5KmJ4XA4Ow5rVOf3yJKTrAqn/7jwg+qXuNrV+5IvYkqKBaSqZoG5K2REwJfNoKLaK
	 lB2t5+VBMvNiUPOcqnnJC3su3RLNkBgVXkZBAdqUQd/v+2bmzThyME12hB1vdzNHeh6CJ
	 UrMWVByjydHeRZCI8VUswIqjnsVFh1oautWY4TrglR/6rbAFYG0s7y3T4ZZ5lbEYhYn7Y
	 UbKJWuI+aWQtd6ItnwEX6YhzhT/8jnLCcL+FUrAuwguagKmVwAmwH6LF5NcShuURscrxg
	 3NejHT2UQbS1QWpGS98tkLUoPtcWlEiWon4dunf4fMuvp4hwrr5tg15dFLxg+gHHzeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643789;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=34+BGNxkBD1KFt3VyOB8LUzhw5Cc8olylOSKcj1Bo88=;
	b=dOSR2PhnNhnj6+ejisP2EtUa5Vjz6fRDLo/+Nlbh4S3HTiRuAurByaGGFTf37cVSaYbG
	 CXbaACVzTusEMIq7r9mM0mBfuLtY/89N5K6lrQXQppUMQZionVTwpwkzk4yHHWFGawizf
	 Rq0HFc6BfJmBHaAA8Z5H/+/a2RwE44NcCEcE0XqkRooeYA/xQl8MHIBw835PxRoQPZE1p
	 VpaQgpjQyp9xy1+ygL1z1EIrKBfngcXwDeFzd4His+lYWLsu2WnulJ3XjjKlaKmgRkMpt
	 zvb0RjYp5H5aHhqgy0d0UL2x4rsVnRZKaQ1sFtiMmpiOmbIVjAzZLRY73k01AfY2ktg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZFR6gk0j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19FF4606A685;
	Wed, 30 Dec 2026 15:16:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZFR6gk0j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF9D71F000DA;
	Wed, 30 Dec 2026 15:16:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798643788;
	bh=34+BGNxkBD1KFt3VyOB8LUzhw5Cc8olylOSKcj1Bo88=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ZFR6gk0jCv3XVt4qRj2dfq4nzj9rTmxjMAqkmfxVqeDBSFpqfTy86vz7ODRveGS0B
	 N1fM4bjdcKXswWXw0lDsl1TP74GRNKq6ZUFel3Bz8LyQMT0UiEhlDvyLUF4IOA41Hd
	 NLJivOtkDYSzWwwejwMHUCpC6utJO6QdqpYMr/0TGeafkM3rH2xdcgozXgfNyo8e70
	 KQ52aUyWMdVHccxjfYOYsDD3FEFPWJUWJ+9LYvc80cUZkKDI+ABa1uAcaKrCfUecJZ
	 eRl0/i49zeWNu+a+pfhiCxeVWXVGchrzGDjqonN+bxovma1c7vjxgDjg3fnRopJa4b
	 ks/LgQYesYBNw==
Subject: Re: [PATCH net v3 02/10] sctp: restart RTT measurement when the timed
 chunk is abandoned
From: netdev-bot+sashiko@kernel.org
To: austin.linux@gmail.com
Cc: lucien.xin@gmail.com, marcelo.leitner@gmail.com,
 linux-sctp@vger.kernel.org, netdev@vger.kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 willemb@google.com, shuah@kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, zhangminghui01@kylinos.cn
Date: Wed, 30 Dec 2026 15:16:27 +0000
Message-ID: <179864378756.2435140.7091250933877789865@kernel.org>
In-Reply-To: <20261226231437.304988-3-austin.linux@gmail.com>
References: <20261226231437.304988-3-austin.linux@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 (2) · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] In sctp_check_transmitted() (net/sctp/outqueue.c), the new
  sctp_chunk_stop_rtt(tchunk) call cancels the RTT measurement before…
- [Low] sctp_chunk_stop_rtt() (net/sctp/outqueue.c) treats a chunk's
  rtt_in_progress bit as proof that the chunk owns its transport's…
- [Low] sctp: sctp_retransmit_mark() duplicates sctp_chunk_stop_rtt()

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but rto_pending
  can still be left set with no measurement able to finish it when a…
- [Medium] This problem wasn't introduced by this patch, but
  sctp_chunk_stop_rtt() (net/sctp/outqueue.c) adds another…

--

sctp: restart RTT measurement when the timed chunk is abandoned

This commit clears rtt_in_progress on a timed DATA chunk, and rto_pending on
its transport, when PR-SCTP abandons that chunk. A new helper,
sctp_chunk_stop_rtt(), is called from sctp_prsctp_prune_sent(),
sctp_retransmit_mark() and sctp_check_transmitted(). The goal is to let a
later chunk be timed so that the RTO keeps following the path.

> diff --git a/net/sctp/outqueue.c b/net/sctp/outqueue.c
> index 2bb803a83c8f0..187aa77c7d357 100644
> --- a/net/sctp/outqueue.c
> +++ b/net/sctp/outqueue.c
> @@ -394,6 +394,16 @@ static int sctp_outq_abandon_unsent(struct sctp_outq *q,
>  	return n;
>  }
>  
> +/* An abandoned chunk never gets acked, so it can't finish an RTT measurement. */
> +static void sctp_chunk_stop_rtt(struct sctp_chunk *chunk)
> +{
> +	if (chunk->rtt_in_progress) {

[Severity: Low]
This isn't a bug, but could the retransmit branch further down in
sctp_retransmit_mark() use the new helper as well?

That branch still open-codes the same cancellation:

	if (chunk->rtt_in_progress) {
		chunk->rtt_in_progress = 0;
		transport->rto_pending = 0;
	}

so the function now has two copies of the logic that ends an RTT
measurement, one through sctp_chunk_stop_rtt() and one by hand. A later
change to how rtt_in_progress and rto_pending are paired would have to
be made in both places.

The two look equivalent here. A chunk on transport->transmitted with
rtt_in_progress set has chunk->transport == transport, and
sctp_assoc_rm_peer() clears rtt_in_progress when it sets
chunk->transport to NULL.

If the helper is reused there, its comment would need to cover
retransmitted chunks too, since it currently only talks about abandoned
ones. Or was the open-coded version left alone on purpose, to keep the
fix small for stable?

[Severity: Medium]
This is a pre-existing issue, but can rto_pending still be left set with
nothing able to finish the measurement when a heartbeat or its ACK is lost?

sctp_sf_heartbeat() in net/sctp/sm_statefuns.c queues SCTP_CMD_RTO_PENDING,
and the handler in net/sctp/sm_sideeffect.c does:

	t->rto_pending = 1;

No DATA chunk carries rtt_in_progress in that state, so neither this helper
nor the existing clear in sctp_retransmit_mark() fires.

If the heartbeat goes unanswered and the application then starts sending,
sctp_packet_pack() in net/sctp/output.c won't time any new chunk:

	if (!sctp_chunk_retransmitted(chunk) &&
	    !tp->rto_pending) {

sctp_generate_heartbeat_event() also keeps deferring the next heartbeat while
data is being sent.

Does RTT sampling from data then stay off on that transport until a later
heartbeat is acknowledged or the transport is reset?

> +		chunk->rtt_in_progress = 0;
> +		if (chunk->transport)
> +			chunk->transport->rto_pending = 0;

[Severity: Low]
Can sctp_chunk_stop_rtt() clear rto_pending while a different chunk is the one
being timed?

A heartbeat ACK breaks the pairing between the two flags.
sctp_cmd_transport_on() in net/sctp/sm_sideeffect.c calls
sctp_transport_update_rto(), which clears tp->rto_pending but leaves
rtt_in_progress set on a DATA chunk that is still outstanding.

With a heartbeat requested through SPP_HB_DEMAND while data is in flight:

  DATA A sent and timed       A->rtt_in_progress = 1, rto_pending = 1
  heartbeat ACK arrives       rto_pending = 0, A->rtt_in_progress still 1
  DATA B sent and timed       B->rtt_in_progress = 1, rto_pending = 1
  A expires and is abandoned  sctp_chunk_stop_rtt(A) sets rto_pending = 0
  DATA C sent and timed       B and C are now both being timed

Both B and C would then update the RTT estimator. Before this patch,
abandoning A left the measurement on B alone.

The retransmit branch in sctp_retransmit_mark() already has the same weakness.
Should the three abandonment sites avoid inheriting it?

> +	}
> +}
> +
>  static int sctp_prsctp_prune_sent(struct sctp_association *asoc,
>  				  struct sctp_sndrcvinfo *sinfo,
>  				  struct list_head *queue, int msg_len)
> @@ -410,6 +420,7 @@ static int sctp_prsctp_prune_sent(struct sctp_association *asoc,
>  			continue;
>  
>  		chk->msg->abandoned = 1;
> +		sctp_chunk_stop_rtt(chk);

[Severity: Medium]
This isn't a bug introduced by this patch, but can this write to rto_pending
race with the softirq write to pmtu_pending?

Both are 1-bit fields in the same __u32 of struct sctp_transport
(include/net/sctp/structs.h), so writing either one is a non-atomic
read-modify-write of both. The packet transmit code and
sctp_transport_update_rto() already write rto_pending this way, and this call
adds another writer.

sctp_prsctp_prune_sent() runs from sendmsg with the socket owned, but without
the sk_lock spinlock held. That is the case in which sctp_icmp_frag_needed()
in net/sctp/input.c writes the same word right away:

	if (sock_owned_by_user(sk) || sk != READ_ONCE(asoc->base.sk)) {
		atomic_set(&t->mtu_info, pmtu);
		asoc->pmtu_pending = 1;
		t->pmtu_pending = 1;
		return;
	}

If the sendmsg store lands last with a stale word, t->pmtu_pending is lost and
sctp_assoc_sync_pmtu() skips the transport.

If the ICMP store lands last with a stale word, rto_pending goes back to 1
with no chunk being timed, which is the state this patch is trying to remove.

Would it make sense to move t->pmtu_pending out of the shared bitfield, as is
already the case for asoc->pmtu_pending?

>  		list_del_init(&chk->transmitted_list);
>  		sctp_insert_list(&asoc->outqueue.abandoned,
>  				 &chk->transmitted_list);

[ ... ]

> @@ -1523,6 +1535,7 @@ static void sctp_check_transmitted(struct sctp_outq *q,
>  				    transmitted_list);
>  
>  		if (sctp_chunk_abandoned(tchunk)) {
> +			sctp_chunk_stop_rtt(tchunk);

[Severity: High]
Does this throw away a valid RTT sample when the SACK being processed is the
one that acknowledges tchunk?

In sctp_check_transmitted() (net/sctp/outqueue.c), the abandoned check runs
before the SACK is consulted, and the branch ends in a continue:

	if (sctp_chunk_abandoned(tchunk)) {
		sctp_chunk_stop_rtt(tchunk);
		...
		continue;
	}

	tsn = ntohl(tchunk->subh.data_hdr->tsn);
	if (sctp_acked(sack, tsn)) {
		...
				rtt = jiffies - tchunk->sent_at;
				sctp_transport_update_rto(transport,
							  rtt);

So sctp_transport_update_rto() is never reached for a chunk that
sctp_chunk_abandoned() reports as abandoned when its SACK arrives, even if the
chunk was only sent once.

Two PR-SCTP workloads look like they lose every sample this way:

- TTL policy with a lifetime shorter than the path RTT. Each timed chunk has
  already expired when its SACK arrives.

- RTX policy with pr_value 0. sent_count is 1 after the first transmission, so
  this test in sctp_chunk_abandoned() is true at the first SACK processed,
  whether or not that SACK covers the chunk:

	chunk->sent_count > chunk->sinfo.sinfo_timetolive

If an association carries only such traffic, does it still never get an RTT
sample from data, leaving the RTO stale or backed off after a T3-rtx as
described in the commit message?

The new comment says "An abandoned chunk never gets acked", and the commit
message says "it's never acked". Are those accurate for this path?
sctp_generate_fwdtsn() in the same file already handles acknowledged chunks on
the abandoned queue:

	/* Remove any chunks in the abandoned queue that are acked by
	 * the ctsn.
	 */

The preceding patch in the series, "sctp: send a FORWARD TSN for the unsent
rest of an abandoned message", also says "the SACK that acknowledges them
abandons them".

Could the abandoned branch take the RTT sample first when this SACK newly
acknowledges an un-retransmitted chunk with rtt_in_progress set, and cancel
the measurement only otherwise?

Chunks with an RTX limit of 0 that are abandoned by an earlier SACK not
covering them would need extra handling, or the limitation could be
documented.

>  			/* Move the chunk to abandoned list. */
>  			sctp_insert_list(&q->abandoned, lchunk);
>  			sctp_outq_abandon_unsent(q, tchunk->msg, NULL);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261226231437.304988-1-austin.linux%40gmail.com
