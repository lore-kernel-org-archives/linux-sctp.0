Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193371;
	b=4wqJkXCrGBOzQxvsNZoZWdFhhoos8kEKytq7bqEBIbgFjvowf5o9zWIdZpa6iLWP1VJC
	 z5sX8XRSbnXTos1Hk9Bez+sOeqC5KfDkqTvUKasrZZbzTRr3OhcQ9WbFPeOcbXCoz6IlU
	 G/xuDziqd5V6MBKDtLvBymAX66K6Ilt3TEp1wPkS+O7pvREgjhjN2jXZvvjU17ojAzPpR
	 DC2iKO9nny4BDTtAqO/EwXvMUgKvlSFoxBD6b0LRfS3f6m5tcCAg+lFJ+t9JeBzKThnfL
	 a5qzL5GZuvXdiYTyjaEPrnxd0R25WPi8b6UZUqesAG1lrSunbMHVQs3IwjE2pCAhvmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193371;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=LmV8STpoFhVXQNl/lNWS5nEOeFBcLh2I+gdwo+qA//4=;
	b=mMIQm6rme4IhrFeUQgzCv9Ic8IdS17kDhq/XmBBU2rEvtcfYSuLNtZV4HkX+dQKNxNAj
	 7+gxpq3t5hytwt9ANihK9HJdYkIvyYw0TK99+L0sIWftV9HHopspmaKdm1TzwppYeB83F
	 bvkstILc6vDhPeNvXiOwquG/eC9bavLus8WOxz2v2ZJS+dzenohPuF40Mcc6XyMBnPmb8
	 mjEeJlIkKscaDNBEXauAiDbH0lrp/P8r33Fg5XJSFojE4lwIbumgQUy5HgxVlNqXMzPxr
	 nIvoDpTIJCYSws3aIqmi/x7nDWN3KGjVfiqzuzzDzDGzC0BEa4p3PoZ83qVOY8e++TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=okLavlzI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2038606A31D;
	Sun, 13 Dec 2026 20:22:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=okLavlzI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F29EE1F00936;
	Sun, 13 Dec 2026 20:22:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193371;
	bh=LmV8STpoFhVXQNl/lNWS5nEOeFBcLh2I+gdwo+qA//4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=okLavlzI8dVHOPqF9VsxqUeSfZx3k3pG/aJxqE5QvjC3sxgeUsDUoNz6odQ9Zb99o
	 eFzSQfLstr1m3C4TWWZrAjbNtv13hF1sG0ybax5+YbiW/objP1tSTIpZAYJfXYze5M
	 VHobPPX63hiI4rKq+BZVH3lShS6hEuK+69ekbRvw6xRZ6g+TRW+z3h/nusALKuwXRB
	 /wflE59OTXktOC2VwNerggE79MjDD1B6WdrGbTF1JU2qW7L393KTyccGGXn/5NhcnU
	 JNAlF7vjs5qqgPuYLiAdRsUDrFpWMTagBcFXGvMwIjU2BunHXFazdqz16s+TuQqkad
	 d15f5hVzllJTg==
Subject:
 Re: [PATCH net v5 1/2] sctp: carry peer capabilities across an INIT collision
From: netdev-bot+sashiko@kernel.org
To: wbriggs@cellusys.com
Cc: marcelo.leitner@gmail.com, lucien.xin@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, linux-sctp@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Sun, 13 Dec 2026 20:22:50 +0000
Message-ID: <179719337050.3136.17102278648351094932@kernel.org>
In-Reply-To: <20261209191707.3301-2-wbriggs@cellusys.com>
References: <20261209191707.3301-2-wbriggs@cellusys.com>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In sctp_assoc_update() (net/sctp/associola.c), the patch now
  rewinds the outbound ASCONF/RE-CONFIG counters in the `asoc->state >=…
- [Low] sctp: stale strreset_result cache after strreset_inseq reset

--

sctp: carry peer capabilities across an INIT collision

This patch makes sctp_assoc_update() copy more fields from the temporary
association: the remaining peer capability bits, the address type flags
and adaptation_ind. It also re-derives the inbound ASCONF and RE-CONFIG
sequence counters from the peer's Initial TSN. In the ESTABLISHED branch
it takes the outbound addip_serial and strreset_outseq from the new
association, so they match a restarted peer.

> diff --git a/net/sctp/associola.c b/net/sctp/associola.c
> index 4521be3bd85aa..9a78fd8ec80c3 100644
> --- a/net/sctp/associola.c
> +++ b/net/sctp/associola.c
> @@ -1107,8 +1107,19 @@ int sctp_assoc_update(struct sctp_association *asoc,

[ ... ]

>  	asoc->peer.i = new->peer.i;
>  
> +	/* Re-derive sequence counters from the peer's Initial TSN */
> +	asoc->peer.addip_serial = asoc->peer.i.initial_tsn - 1;
> +	asoc->strreset_inseq = asoc->peer.i.initial_tsn;
> +

[Severity: Low]
strreset_inseq now moves to the peer's new Initial TSN. The
duplicate-request cache indexed relative to it, asoc->strreset_result[],
is left as it was. Should it be cleared here as well?

All five inbound RE-CONFIG handlers treat a request_seq one or two
below strreset_inseq as a retransmission and answer it from the cache:
sctp_process_strreset_outreq(), sctp_process_strreset_inreq(),
sctp_process_strreset_tsnreq(), sctp_process_strreset_addstrm_out()
and sctp_process_strreset_addstrm_in().

net/sctp/stream.c:sctp_process_strreset_outreq() {
    ...
	} else if (TSN_lt(request_seq, asoc->strreset_inseq)) {
		i = asoc->strreset_inseq - request_seq - 1;
		result = asoc->strreset_result[i];
		goto err;
	}
    ...
}

This matters when the surviving association is already ESTABLISHED.
That covers the peer restart through sctp_sf_do_dupcook_a(), and case
B through sctp_sf_do_dupcook_b() in that state. There,
strreset_result[0] and [1] still hold the results of the last requests
processed under the old numbering. They are now served for request_seq
initial_tsn - 1 and initial_tsn - 2 of the new incarnation.

A freshly created association has them zeroed, which reads as
SCTP_STRRESET_NOTHING_TO_DO. Before this patch strreset_inseq was not
touched here, so the cache stayed consistent with it.

So a request in that window gets an answer that belongs to a
different request:

  - In sctp_process_strreset_tsnreq(), a stale
    SCTP_STRRESET_PERFORMED is reported together with the current
    next_tsn and init_tsn, as though the SSN/TSN reset had been
    carried out.

  - In sctp_process_strreset_inreq() and
    sctp_process_strreset_addstrm_in(), a stale
    SCTP_STRRESET_PERFORMED makes the handler return NULL, so the
    request is dropped without any response.

A compliant peer starts its requests after a restart at its Initial
TSN, so hitting this needs a misbehaving or crafted peer. Still, the
merged association should answer the same way a new one would.

Would clearing asoc->strreset_result next to the strreset_inseq
assignment be enough? Otherwise strreset_result[1] stays stale until
two requests have been processed after the merge.

[ ... ]

> @@ -1134,6 +1145,8 @@ int sctp_assoc_update(struct sctp_association *asoc,
>  		asoc->next_tsn = new->next_tsn;
>  		asoc->ctsn_ack_point = new->ctsn_ack_point;
>  		asoc->adv_peer_ack_point = new->adv_peer_ack_point;
> +		asoc->addip_serial = new->addip_serial;
> +		asoc->strreset_outseq = new->strreset_outseq;

[Severity: Medium]

Is this branch only reached on a peer restart? The commit message says:

  On a peer restart the surviving association is already established,
  [ ... ]
  They are therefore taken from the new association in the ESTABLISHED
  branch, next to next_tsn.

However, sctp_sf_do_dupcook_b() can also get here with an ESTABLISHED
association. In ESTABLISHED, a COOKIE-ECHO goes to
sctp_sf_do_5_2_4_dupcook(). sctp_tietags_compare() returns 'B' based on
the tags alone, without checking the state. dupcook_b already expects to
run in that state:

net/sctp/sm_statefuns.c:sctp_sf_do_dupcook_b() {
    ...
	if (asoc->state < SCTP_STATE_ESTABLISHED)
		SCTP_INC_STATS(net, SCTP_MIB_CURRESTAB);
	sctp_add_cmd_sf(commands, SCTP_CMD_HB_TIMERS_START, SCTP_NULL());

	/* Update the content of current association.  */
	if (sctp_sf_do_assoc_update((struct sctp_association *)asoc, new_asoc, commands))
    ...
}

On the restart path, sctp_sf_do_dupcook_a() tears down the ASCONF state
before the merge:

net/sctp/sm_statefuns.c:sctp_sf_do_dupcook_a() {
    ...
	sctp_add_cmd_sf(commands, SCTP_CMD_TIMER_STOP,
			SCTP_TO(SCTP_EVENT_TIMEOUT_T4_RTO));
	sctp_add_cmd_sf(commands, SCTP_CMD_PURGE_ASCONF_QUEUE, SCTP_NULL());
    ...
}

sctp_sf_do_dupcook_b() queues neither command. In case B on an
ESTABLISHED association, addip_last_asconf and anything in
addip_chunk_list keep the serials that sctp_make_asconf() gave them when
they were built:

	asconf.serial = htonl(asoc->addip_serial++);

Meanwhile asoc->addip_serial goes back to our initial TSN. Can later
ASCONF requests then reuse serials that were already sent on this
association?

Suppose the peer still has its cached ASCONF-ACK for a reused serial.
Its sctp_sf_do_asconf() E2 path (serial < peer.addip_serial + 1) would
return that cached ACK. sctp_sf_do_asconf_ack() matches only on the
serial. Would sctp_process_asconf_ack() then apply that ACK to a
different ADD_IP, DEL_IP or SET_PRIMARY request?

If the peer has no cached ACK, the chunk with the old serial is out of
window for it. Would T4 keep retransmitting that chunk, blocking the
requests queued behind it, until the error threshold aborts the
association?

On the receive side, peer.addip_serial is re-derived above from the
peer's initial TSN. On this path, though, asconf_ack_list still holds
ACKs cached under the old numbering.

Before this patch, addip_serial was not rewound here. Later in the
series, "sctp: drop a pending stream reconf request on peer restart"
handles the strreset_chunk side by calling sctp_stream_reconf_purge() in
this same branch, so that runs for both callers. Nothing in the series
does the same for the ASCONF state.

Would it work to rewind the outbound counters only in the restart case?
Alternatively, sctp_sf_do_dupcook_b() could also stop T4 and purge the
ASCONF queue when the association is already ESTABLISHED.

>  
>  		/* Reinitialize SSN for both local streams
>  		 * and peer's streams.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209191707.3301-1-wbriggs%40cellusys.com
