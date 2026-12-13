Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193373;
	b=Cbr/ZHnLKQZqudxyAHeyPFD9sGdTBBzYW0uvyCyaeQ8n5homDfMi2cNnQjoBBhlYh1kr
	 4Hbfu5hppqHpQnk2bRBG4PY+sQDgjvfYOSymwdonEyZOWmifjbI1Wxk70GD+Teecfc10c
	 1Eo8sOSLEM01HEHTGhcf9J6TahSdFRpJj5nx23qdssYRZKl0brTyr4qXkZdVR8gO8FDY6
	 JKeyMy2z5r4miDSCFf+KVRnzUBubw33DJaRbLlKYlTuiUPf0dCon79cC39tR8aPLTzCw/
	 BBG5OZ1T1n4bmAmoyaUnOVwq2yCnHL18JnEGZYfk7cE8txH055rYdsnJJSeUBD7ypyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193373;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=1mu1qJz5LTGmdx4gWPOlCaPlGEXa7BPGr3L/K3gv9ko=;
	b=mX2ysD248/UIAUJmBoO1AMoiS1I59ZaEicGeFfabz2u4oOETXS8sPfcm4zA+g1xcqTbG
	 Pblh5Dkjm9f7+YICkAoENNS0D3wuhcUeVrEDTsob09SDGpBStuSCmqEWonia/aZBq8YFu
	 EZsKjQ1ThACwYFD9SNkYrL64BrKIf8XQUeV+WoGmuiz9nBgvDuDhiSzs/53ASEVyny4ot
	 kCkFkKwN1DpQupRuanlJG4sUP7zDuH5O4PYgYGsiuewA8fg98jtSK3P/5gBR8RRjQv75o
	 k0rKVj8FQMk6WwMJ58zMkyhw7rctHK7F9/uDu35tM/Rb0Mpp18JZihevfFP5dJWNKqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AV7jly8A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52BC4606A682;
	Sun, 13 Dec 2026 20:22:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AV7jly8A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EB4E1F01563;
	Sun, 13 Dec 2026 20:22:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193372;
	bh=1mu1qJz5LTGmdx4gWPOlCaPlGEXa7BPGr3L/K3gv9ko=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AV7jly8AilxICQcbkF0jnga6at2oQKXDxnWGnkSuLoEFNpWkf/wjJcvqKCJk+2JwZ
	 Y+crQUZpWnyhB8yi4eLiArR1oy/uqYFtYiIxB63YgejjbVRLBIUmSD2GwwC4jOYL78
	 54ZsgZPzAZNzQdoTye0bxFR/E9PSIWu3/Ul7s+kfN3l/UXb9w0XWHMB4ZFPRxxWmjx
	 ebInPk42lmAIDzVE5bNYHKYo/SGBcH3tH1N7Gc3flOgsMJVDsbHCIbZDSvtKQ9J1DA
	 jr5K7Bvgx4/CgivcfWtQWkuFgKKk3K0w8Q3sggdWWqaXK8q7Beq8rxFsz2jtTrTfIz
	 Nh1JlBlHjYiFw==
Subject: Re: [PATCH net v5 2/2] sctp: drop a pending stream reconf request on
 peer restart
From: netdev-bot+sashiko@kernel.org
To: wbriggs@cellusys.com
Cc: marcelo.leitner@gmail.com, lucien.xin@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, linux-sctp@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Sun, 13 Dec 2026 20:22:51 +0000
Message-ID: <179719337181.3136.17691656860070138149@kernel.org>
In-Reply-To: <20261209191707.3301-3-wbriggs@cellusys.com>
References: <20261209191707.3301-3-wbriggs@cellusys.com>
X-sashiko-severity: Critical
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

Critical: 1 · High: 1 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Critical] sctp: sctp_stream_reconf_purge() leaves stream->out_curr
  dangling on rollback
- [High] sctp_stream_reconf_purge() (net/sctp/stream.c) does not handle
  the one case the commit message says it covers: a RECONF request that…
- [Medium] sctp: sctp_assoc_update() updates prsctp_capable before reconf
  purge

--

sctp: drop a pending stream reconf request on peer restart

This patch adds sctp_stream_reconf_purge() and calls it from the
established branch of sctp_assoc_update(). When the peer's verification
tag changes, it drops a pending stream reconfiguration request, undoes the
request's local effects, reports it to the user as failed and releases
asoc->strreset_chunk. The parameter walk moves into
__sctp_chunk_lookup_strreset_param(), so requests that were never
transmitted can be purged too.

> diff --git a/net/sctp/associola.c b/net/sctp/associola.c
> index 9a78fd8ec80c3..49a02567c8abd 100644
> --- a/net/sctp/associola.c
> +++ b/net/sctp/associola.c
> @@ -1147,6 +1147,7 @@ int sctp_assoc_update(struct sctp_association *asoc,
>  		asoc->adv_peer_ack_point = new->adv_peer_ack_point;
>  		asoc->addip_serial = new->addip_serial;
>  		asoc->strreset_outseq = new->strreset_outseq;
> +		sctp_stream_reconf_purge(asoc);
>  
>  		/* Reinitialize SSN for both local streams
>  		 * and peer's streams.
> diff --git a/net/sctp/stream.c b/net/sctp/stream.c
> index 30037d0ca160e..94ee96adc6f97 100644
> --- a/net/sctp/stream.c
> +++ b/net/sctp/stream.c

[Severity: Medium]
Does calling the purge here run sctp_stream_shrink_out() against the
wrong prsctp_capable value?

sctp_outq_tail() only counts a chunk in asoc->sent_cnt_removable if
the peer was PR-SCTP capable when the chunk was queued:

	if (chunk->asoc->peer.prsctp_capable &&
	    SCTP_PR_PRIO_ENABLED(chunk->sinfo.sinfo_flags))
		chunk->asoc->sent_cnt_removable++;

sctp_assoc_update() copies new->peer.prsctp_capable into the
association at the top of the function, before it reaches the
established branch. sctp_stream_reconf_purge() may then roll back a
pending ADD_OUT_STREAMS request. In that case
sctp_stream_outq_migrate() calls sctp_stream_shrink_out(), which
drops the unsent chunks on the added streams. It uncounts them using
the restarted peer's capability, not the old one:

	if (asoc->peer.prsctp_capable &&
	    SCTP_PR_PRIO_ENABLED(ch->sinfo.sinfo_flags))
		asoc->sent_cnt_removable--;

Chunks for the added streams can sit on out_chunk_list while the
request is pending, because sctp_sendmsg_check_stream() only checks
the sid against the already grown outcnt.

Suppose the restarted peer advertises Forward-TSN support and the old
one did not. Then each SCTP_PR_SCTP_PRIO chunk on those streams takes
sent_cnt_removable below zero. In the other direction, chunks that
were counted are dropped without being uncounted.

Nothing on the restart path resets the counter. sctp_prsctp_prune()
then either keeps scanning the queues under send buffer pressure, or
stops pruning once later PRIO chunks bring a negative counter back to
zero.

Could the purge run before the peer parameters are copied? For
example, at the start of sctp_assoc_update() when asoc->state >=
SCTP_STATE_ESTABLISHED. Or is there a reason it has to follow the
strreset_outseq assignment?

[ ... ]

> +void sctp_stream_reconf_purge(struct sctp_association *asoc)
> +{
> +	struct sctp_chunk *chunk = asoc->strreset_chunk;

[ ... ]

> +	if (SCTP_STRRESET_TEST(asoc, SCTP_PARAM_RESET_OUT_REQUEST) ||
> +	    SCTP_STRRESET_TEST(asoc, SCTP_PARAM_RESET_TSN_REQUEST))
> +		for (i = 0; i < stream->outcnt; i++)
> +			SCTP_SO(stream, i)->state = SCTP_STREAM_OPEN;
> +
> +	t = chunk->transport;
> +	if (t && timer_delete(&t->reconf_timer))
> +		sctp_transport_put(t);
> +
> +	sctp_chunk_put(asoc->strreset_chunk);
> +	asoc->strreset_chunk = NULL;
> +	asoc->strreset_outstanding = 0;
> +}

[Severity: High]
Can the RECONF chunk still reach the peer after this purge?

This only drops the reference held through asoc->strreset_chunk. A request
that was never transmitted is still on asoc->outqueue.control_chunk_list,
and the outqueue holds its own reference to it. One way to get there is
src_out_of_asoc_ok, which sctp_send_asconf_del_ip() sets when the last
address is deleted, holding the chunk back:

net/sctp/outqueue.c:sctp_outq_flush_ctrl() {
    ...
		if (ctx->asoc->src_out_of_asoc_ok &&
		    chunk->chunk_hdr->type != SCTP_CID_ASCONF)
			continue;
    ...
}

On the peer restart path the leftover chunk gets freed anyway, because
sctp_sf_do_dupcook_a() queues an outqueue teardown that runs after the
update:

	sctp_add_cmd_sf(commands, SCTP_CMD_PURGE_OUTQUEUE, SCTP_NULL());

The commit message says sctp_sf_do_dupcook_b() also reaches this branch,
but that path queues no outqueue purge:

sctp_sf_do_dupcook_b()
  sctp_sf_do_assoc_update()
    sctp_assoc_update()
      sctp_stream_reconf_purge()

Later, sctp_process_asconf_ack() clears src_out_of_asoc_ok. Wouldn't the
stale chunk then be sent with its old request_seq and the new peer vtag?
By that point the user has already been told the request failed, and
outcnt and the stream states have been rolled back.

The chunk no longer matches asoc->strreset_chunk, so sctp_outq_flush_ctrl()
arms no reconf timer for it:

			if (chunk == ctx->asoc->strreset_chunk)
				sctp_transport_reset_reconf_timer(ctx->transport);

The peer's answer is also never matched to a request.

The previous patch sets strreset_outseq from new->strreset_outseq, which is
our retained initial TSN. If the stale request was the first one on the
association, its request_seq is the one the peer expects. Could the peer
then perform a stream reset, add-streams or TSN reset that we already
reported as failed and rolled back?

Our next request would reuse that sequence number. The peer would treat it
as a retransmission and answer with the cached result, and we would accept
that answer for the new request. The two endpoints would then disagree on
stream and TSN state.

Would it make sense to unlink and free the chunk if it is still queued,
before dropping the association's reference? For example:

	if (sctp_chunk_pending(chunk)) {
		list_del_init(&chunk->list);
		sctp_chunk_free(chunk);
	}

[ ... ]

> @@ -522,6 +518,146 @@ static struct sctp_paramhdr *sctp_chunk_lookup_strreset_param(
>  	return NULL;
>  }
>  
> +static struct sctp_paramhdr *
> +sctp_chunk_lookup_strreset_param(struct sctp_association *asoc,
> +				 __be32 resp_seq, __be16 type, bool match_seq)
> +{
> +	struct sctp_chunk *chunk = asoc->strreset_chunk;
> +
> +	if (!chunk || !chunk->transport)
> +		return NULL;
> +
> +	return __sctp_chunk_lookup_strreset_param(chunk, resp_seq, type,
> +						  match_seq);
> +}
> +
> +static void sctp_stream_reconf_event(struct sctp_association *asoc,
> +				     struct sctp_ulpevent *ev)
> +{
> +	if (ev)
> +		asoc->stream.si->enqueue_event(&asoc->ulpq, ev);
> +}
> +
> +/* The peer's verification tag has changed, so the peer has no record of
> + * a stream reconfiguration request still waiting for its answer. Drop
> + * the request, undo what sending it did and report it to the user as
> + * failed, as a failed answer would. The request may not have been
> + * transmitted yet, so it is looked up without the transport check.
> + */
> +void sctp_stream_reconf_purge(struct sctp_association *asoc)
> +{
> +	struct sctp_chunk *chunk = asoc->strreset_chunk;
> +	struct sctp_stream *stream = &asoc->stream;
> +	struct sctp_strreset_addstrm *addstrm;
> +	struct sctp_strreset_outreq *outreq;
> +	struct sctp_strreset_inreq *inreq;
> +	struct sctp_ulpevent *ev;
> +	struct sctp_transport *t;
> +	__u16 i, nums, flags;
> +	__be16 *str_p;
> +	__be16 type;
> +
> +	if (!chunk)
> +		return;
> +
> +	if (SCTP_STRRESET_TEST(asoc, SCTP_PARAM_RESET_OUT_REQUEST)) {
> +		type = SCTP_PARAM_RESET_OUT_REQUEST;
> +		outreq = (struct sctp_strreset_outreq *)
> +			__sctp_chunk_lookup_strreset_param(chunk, 0, type,
> +							   false);
> +		if (outreq) {
> +			flags = SCTP_STREAM_RESET_OUTGOING_SSN |
> +				SCTP_STREAM_RESET_FAILED;
> +			str_p = outreq->list_of_streams;
> +			nums = (ntohs(outreq->param_hdr.length) -
> +				sizeof(*outreq)) / sizeof(__u16);
> +			ev = sctp_ulpevent_make_stream_reset_event(asoc, flags,
> +								   nums, str_p,
> +								   GFP_ATOMIC);
> +			sctp_stream_reconf_event(asoc, ev);
> +		}
> +	}
> +
> +	if (SCTP_STRRESET_TEST(asoc, SCTP_PARAM_RESET_IN_REQUEST)) {
> +		type = SCTP_PARAM_RESET_IN_REQUEST;
> +		inreq = (struct sctp_strreset_inreq *)
> +			__sctp_chunk_lookup_strreset_param(chunk, 0, type,
> +							   false);
> +		if (inreq) {
> +			flags = SCTP_STREAM_RESET_INCOMING_SSN |
> +				SCTP_STREAM_RESET_FAILED;
> +			str_p = inreq->list_of_streams;
> +			nums = (ntohs(inreq->param_hdr.length) -
> +				sizeof(*inreq)) / sizeof(__u16);
> +			ev = sctp_ulpevent_make_stream_reset_event(asoc, flags,
> +								   nums, str_p,
> +								   GFP_ATOMIC);
> +			sctp_stream_reconf_event(asoc, ev);
> +		}
> +	}
> +
> +	if (SCTP_STRRESET_TEST(asoc, SCTP_PARAM_RESET_TSN_REQUEST)) {
> +		flags = SCTP_ASSOC_RESET_FAILED;
> +		ev = sctp_ulpevent_make_assoc_reset_event(asoc, flags, 0, 0,
> +							  GFP_ATOMIC);
> +		sctp_stream_reconf_event(asoc, ev);
> +	}
> +
> +	if (SCTP_STRRESET_TEST(asoc, SCTP_PARAM_RESET_ADD_OUT_STREAMS)) {
> +		type = SCTP_PARAM_RESET_ADD_OUT_STREAMS;
> +		addstrm = (struct sctp_strreset_addstrm *)
> +			__sctp_chunk_lookup_strreset_param(chunk, 0, type,
> +							   false);
> +		if (addstrm) {
> +			const struct sctp_sched_ops *sched;
> +			__u16 number;
> +
> +			nums = ntohs(addstrm->number_of_streams);
> +			number = stream->outcnt - nums;
> +
> +			sched = sctp_sched_ops_from_stream(stream);
> +			sched->unsched_all(stream);
> +			sctp_stream_outq_migrate(stream, NULL, number);
> +			sched->sched_all(stream);
> +			stream->outcnt = number;
> +
> +			flags = SCTP_STREAM_CHANGE_FAILED;
> +			ev = sctp_ulpevent_make_stream_change_event(asoc, flags,
> +								    0, nums,
> +								    GFP_ATOMIC);
> +			sctp_stream_reconf_event(asoc, ev);
> +		}
> +	}
> +
> +	if (SCTP_STRRESET_TEST(asoc, SCTP_PARAM_RESET_ADD_IN_STREAMS)) {
> +		type = SCTP_PARAM_RESET_ADD_IN_STREAMS;
> +		addstrm = (struct sctp_strreset_addstrm *)
> +			__sctp_chunk_lookup_strreset_param(chunk, 0, type,
> +							   false);
> +		if (addstrm) {
> +			flags = SCTP_STREAM_CHANGE_FAILED;
> +			nums = ntohs(addstrm->number_of_streams);
> +			ev = sctp_ulpevent_make_stream_change_event(asoc, flags,
> +								    nums, 0,
> +								    GFP_ATOMIC);
> +			sctp_stream_reconf_event(asoc, ev);
> +		}
> +	}
> +
> +	if (SCTP_STRRESET_TEST(asoc, SCTP_PARAM_RESET_OUT_REQUEST) ||
> +	    SCTP_STRRESET_TEST(asoc, SCTP_PARAM_RESET_TSN_REQUEST))
> +		for (i = 0; i < stream->outcnt; i++)
> +			SCTP_SO(stream, i)->state = SCTP_STREAM_OPEN;
> +
> +	t = chunk->transport;
> +	if (t && timer_delete(&t->reconf_timer))
> +		sctp_transport_put(t);
> +
> +	sctp_chunk_put(asoc->strreset_chunk);
> +	asoc->strreset_chunk = NULL;
> +	asoc->strreset_outstanding = 0;
> +}
> +
>  static void sctp_update_strreset_result(struct sctp_association *asoc,
>  					__u32 result)
>  {

[Severity: Critical]
Can this rollback leave asoc->stream.out_curr pointing at a stream
whose ext has just been freed?

sctp_sched_dequeue_done() sets stream->out_curr when the chunk it
dequeued is not the last fragment of its message. A partially sent
message on one of the added streams therefore leaves out_curr pointing
at that stream's SCTP_SO() entry.

Normally the added streams stay SCTP_STREAM_CLOSED until the peer
answers. However, sctp_stream_alloc_out() does not reinitialise slots
it re-exposes. If sctp_process_init() shrank outcnt during the
handshake, a later add-streams request grows it over the old genradix
entries, which are still marked SCTP_STREAM_OPEN.
sctp_outq_flush_data() will then send fragments on them before the
request completes.

The request can be ours via SCTP_ADD_STREAMS. It can also be the one
sctp_process_strreset_addstrm_in() sends when the peer asks for more
streams.

sctp_stream_outq_migrate() then frees the remaining fragments in
sctp_stream_shrink_out() without calling dequeue_done, since its
comment assumes they are not scheduled. sctp_stream_free_ext() frees
the ext of each dropped stream and sets it to NULL. Neither clears
out_curr.

On the peer restart path sctp_sf_do_dupcook_a() has already queued
SCTP_CMD_PURGE_OUTQUEUE, which runs right after the update:

sctp_outq_teardown()
  __sctp_outq_teardown()
    sctp_outq_dequeue_data()
      sctp_sched_fcfs_dequeue()

The other schedulers' dequeue callbacks do the same as FCFS:

	if (stream->out_curr) {
		ch = list_entry(stream->out_curr->ext->outq.next,
				struct sctp_chunk, stream_list);

Wouldn't that be a NULL pointer dereference in softirq context as
soon as any chunk for the remaining streams is queued? If
out_chunk_list happens to be empty, out_curr survives the teardown and
the next sendmsg() hits the same dereference.

The failure path of sctp_process_strreset_resp() shrinks outcnt the
same way, so the underlying problem predates this patch. The purge
now makes it reachable from a peer restart, though.

Should sctp_stream_outq_migrate() clear stream->out_curr when it
points at a slot at or above the new outcnt? Should
sctp_stream_alloc_out() also reset re-exposed slots to
SCTP_STREAM_CLOSED with mid and mid_uo zeroed? Or would you rather
handle out_curr only in the purge?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209191707.3301-1-wbriggs%40cellusys.com
